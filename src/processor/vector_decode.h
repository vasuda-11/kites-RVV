/**
 * @file vector_decode.h
 * @brief Shared decoder for the supported RVV integer arithmetic subset and the five custom
 *        image-processing instructions (custom-0 opcode 0x0B).
 *
 * Used by the 5-stage pipelines (RV5S). The single-cycle processor (RVSS) keeps its own identical
 * copy inside rvss_processor.cpp; both must be kept in sync.
 */
#pragma once

#include "processor/alu.h"

#include <array>
#include <cstdint>

namespace Kites
{
namespace vecdec
{
// Shape of a supported RVV integer arithmetic instruction (opcode OP-V, vm = 1).
enum class VectorForm
{
    None,
    VectorVector,    // vd[i] = vs2[i] op vs1[i]
    VectorScalar,    // vd[i] = vs2[i] op x[rs1]
    VectorImmediate, // vd[i] = vs2[i] op imm5   (vmv.v.i: splat imm5)
    MoveToScalar,    // x[rd] = vs2[0]            (vmv.x.s)
    // custom image-processing extension (custom-0 opcode)
    SadToScalar,     // x[rd] = sum |vs2[i]-vs1[i]|  (vsad)
    Rgb2Gray,        // vd[i] = (77*R+150*G+29*B)>>8, R/G/B = vs2, vs2+1, vs2+2  (vrgb2y)
    Convolve3        // vd[i] = conv3(vs2, x[rs1])    (vconv3)
};

struct VectorArithDecode
{
    bool valid = false;
    alu::VecOp op = alu::VecOp::ADD;
    VectorForm form = VectorForm::None;
};

inline VectorArithDecode decodeVectorArith(uint32_t inst)
{
    VectorArithDecode d;
    const uint32_t opcode = inst & 0x7F;
    const uint32_t funct3 = (inst >> 12) & 0x7;
    const uint32_t funct6 = (inst >> 26) & 0x3F;
    const uint32_t vm = (inst >> 25) & 1;
    const uint32_t rs1 = (inst >> 15) & 0x1F;
    const uint32_t vs2 = (inst >> 20) & 0x1F;
    if (vm != 1)
        return d; // masked forms are not supported

    auto set = [&d](alu::VecOp op, VectorForm form)
    {
        d.valid = true;
        d.op = op;
        d.form = form;
    };

    if (opcode == 0b0001011) // custom-0: image-processing extension
    {
        if (funct3 == 0b000)
        { 
            if (funct6 == 0b000000)
                set(alu::VecOp::ABD, VectorForm::VectorVector); // vabd
            else if (funct6 == 0b000001)
                set(alu::VecOp::ABD, VectorForm::SadToScalar); // vsad (op unused)
            else if (funct6 == 0b000010)
                set(alu::VecOp::GRADMAG, VectorForm::VectorVector); // vgradmag
        }
        else if (funct3 == 0b001 && funct6 == 0 && rs1 == 0 && vs2 <= 29)
            set(alu::VecOp::ADD, VectorForm::Rgb2Gray); // vrgb2y (op unused)
        else if (funct3 == 0b100 && funct6 == 0)
            set(alu::VecOp::ADD, VectorForm::Convolve3); // vconv3 (op unused)
        return d;
    }

    if (opcode != 0b1010111)
        return d; // not OP-V

    switch (funct3)
    {
    case 0b000: // OPIVV
        switch (funct6)
        {
        case 0b000000: set(alu::VecOp::ADD, VectorForm::VectorVector); break;       // vadd.vv
        case 0b000010: set(alu::VecOp::SUB, VectorForm::VectorVector); break;       // vsub.vv
        case 0b000101: set(alu::VecOp::MIN, VectorForm::VectorVector); break;       // vmin.vv
        case 0b000110: set(alu::VecOp::MAXU, VectorForm::VectorVector); break;      // vmaxu.vv
        case 0b000111: set(alu::VecOp::MAX, VectorForm::VectorVector); break;       // vmax.vv
        case 0b110000: set(alu::VecOp::WREDSUMU, VectorForm::VectorVector); break;  // vwredsumu.vs
        default: break;
        }
        break;
    case 0b100: // OPIVX
        if (funct6 == 0b000011)
            set(alu::VecOp::RSUB, VectorForm::VectorScalar); // vrsub.vx
        break;
    case 0b011: // OPIVI
        if (funct6 == 0b101000)
            set(alu::VecOp::SRL, VectorForm::VectorImmediate); // vsrl.vi
        else if (funct6 == 0b010111 && vs2 == 0)
            set(alu::VecOp::MV, VectorForm::VectorImmediate); // vmv.v.i
        break;
    case 0b110: // OPMVX
        if (funct6 == 0b100101)
            set(alu::VecOp::MUL, VectorForm::VectorScalar); // vmul.vx
        else if (funct6 == 0b101101)
            set(alu::VecOp::MACC, VectorForm::VectorScalar); // vmacc.vx
        break;
    case 0b010: // OPMVV
        if (funct6 == 0b010000 && rs1 == 0)
            set(alu::VecOp::ADD, VectorForm::MoveToScalar); // vmv.x.s (op unused)
        break;
    default:
        break;
    }
    return d;
}

/// Vector register indices an instruction reads (sources) in the RV5S decode stage.
struct VectorSources
{
    std::array<uint8_t, 6> reg{};
    int count = 0;
    void add(unsigned r) { reg[count++] = static_cast<uint8_t>(r & 0x1F); }
};

/// True for the OP-V / custom-0 arithmetic forms that read a scalar register in field rs1.
inline bool readsGprRs1(const VectorArithDecode &d)
{
    return d.valid && (d.form == VectorForm::VectorScalar || d.form == VectorForm::Convolve3);
}

/// Vector source registers of a decoded vector arithmetic instruction (including the old value
/// of vd, which is merged for tail-undisturbed semantics and for vmacc).
inline VectorSources vectorSources(uint32_t inst, const VectorArithDecode &d)
{
    VectorSources s;
    if (!d.valid)
        return s;
    const unsigned vd = (inst >> 7) & 0x1F;
    const unsigned field = (inst >> 15) & 0x1F;
    const unsigned vs2 = (inst >> 20) & 0x1F;
    switch (d.form)
    {
    case VectorForm::VectorVector:
        s.add(vs2);
        s.add(field);
        s.add(vd);
        break;
    case VectorForm::VectorScalar:
    case VectorForm::VectorImmediate:
    case VectorForm::Convolve3:
        s.add(vs2);
        s.add(vd);
        break;
    case VectorForm::MoveToScalar:
        s.add(vs2);
        break;
    case VectorForm::SadToScalar:
        s.add(vs2);
        s.add(field);
        break;
    case VectorForm::Rgb2Gray:
        s.add(vs2);
        s.add(vs2 + 1);
        s.add(vs2 + 2);
        s.add(vd);
        break;
    default:
        break;
    }
    return s;
}

/// True when the instruction writes a vector register (vector ALU result).
inline bool writesVpr(const VectorArithDecode &d)
{
    return d.valid && d.form != VectorForm::MoveToScalar && d.form != VectorForm::SadToScalar;
}

/// True when the instruction writes a scalar register (vmv.x.s, vsad).
inline bool writesGpr(const VectorArithDecode &d)
{
    return d.valid && (d.form == VectorForm::MoveToScalar || d.form == VectorForm::SadToScalar);
}

/// Unit-stride vector memory width field (funct3): 000 e8, 101 e16, 110 e32, 111 e64.
inline bool isVectorMemFunct3(uint32_t funct3)
{
    return funct3 == 0b000 || funct3 == 0b101 || funct3 == 0b110 || funct3 == 0b111;
}
inline bool isVectorLoad(uint32_t inst)
{
    return (inst & 0x7F) == 0x07 && isVectorMemFunct3((inst >> 12) & 0x7);
}
inline bool isVectorStore(uint32_t inst)
{
    return (inst & 0x7F) == 0x27 && isVectorMemFunct3((inst >> 12) & 0x7);
}
/// Element size in bytes of a vector load/store.
inline unsigned vectorMemElementBytes(uint32_t inst)
{
    switch ((inst >> 12) & 0x7)
    {
    case 0b000: return 1;
    case 0b101: return 2;
    case 0b110: return 4;
    default:    return 8;
    }
}
} // namespace vecdec
} // namespace Kites
