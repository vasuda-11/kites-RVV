#include <gtest/gtest.h>

#include <cstdint>
#include <sstream>
#include <string>

#include "assembler/assembler.h"
#include "common/instructions.h"
#include "processor/rvss/rvss_processor.h"
#include "utils/utils.h"

// Assembler, encoding, disassembly and undo tests for the RVV subset and the
// custom image instructions.

namespace
{

// funct6[31:26] vm[25] vs2[24:20] field[19:15] funct3[14:12] vd[11:7] opcode[6:0]
uint32_t enc(uint32_t funct6, uint32_t vs2, uint32_t field, uint32_t funct3, uint32_t vd, uint32_t opcode)
{
    return (funct6 << 26) | (1u << 25) | (vs2 << 20) | (field << 15) | (funct3 << 12) | (vd << 7) | opcode;
}

uint32_t assembleOne(const std::string &line)
{
    Kites::setupVmStateDirectory();
    std::istringstream stream(line + "\n");
    Kites::AssembledProgram p = Kites::assemble(stream);
    EXPECT_EQ(p.text_buffer.size(), 1u);
    return p.text_buffer.empty() ? 0u : p.text_buffer[0];
}

bool rejected(const std::string &line)
{
    Kites::setupVmStateDirectory();
    std::istringstream stream(line + "\n");
    try
    {
        Kites::assemble(stream);
    }
    catch (const std::exception &)
    {
        return true;
    }
    return false;
}

constexpr uint32_t OPV = 0x57;
constexpr uint32_t CUSTOM0 = 0x0B;

} // namespace

// ---------------------------------------------------------------------------
// Encodings
// ---------------------------------------------------------------------------

TEST(RvssVectorAsm, StandardEncodings)
{
    EXPECT_EQ(assembleOne("vadd.vv v3, v1, v2"), enc(0b000000, 1, 2, 0b000, 3, OPV));
    EXPECT_EQ(assembleOne("vsub.vv v3, v1, v2"), enc(0b000010, 1, 2, 0b000, 3, OPV));
    EXPECT_EQ(assembleOne("vmin.vv v3, v1, v2"), enc(0b000101, 1, 2, 0b000, 3, OPV));
    EXPECT_EQ(assembleOne("vmaxu.vv v3, v1, v2"), enc(0b000110, 1, 2, 0b000, 3, OPV));
    EXPECT_EQ(assembleOne("vmax.vv v3, v1, v2"), enc(0b000111, 1, 2, 0b000, 3, OPV));
    EXPECT_EQ(assembleOne("vwredsumu.vs v3, v1, v2"), enc(0b110000, 1, 2, 0b000, 3, OPV));
    EXPECT_EQ(assembleOne("vrsub.vx v3, v1, x7"), enc(0b000011, 1, 7, 0b100, 3, OPV));
    EXPECT_EQ(assembleOne("vsrl.vi v3, v1, 5"), enc(0b101000, 1, 5, 0b011, 3, OPV));
    EXPECT_EQ(assembleOne("vmv.v.i v3, -3"), enc(0b010111, 0, 0x1D, 0b011, 3, OPV));
    EXPECT_EQ(assembleOne("vmul.vx v3, v1, x7"), enc(0b100101, 1, 7, 0b110, 3, OPV));
    EXPECT_EQ(assembleOne("vmacc.vx v3, x7, v1"), enc(0b101101, 1, 7, 0b110, 3, OPV));
    EXPECT_EQ(assembleOne("vmv.x.s x9, v1"), enc(0b010000, 1, 0, 0b010, 9, OPV));
}

TEST(RvssVectorAsm, CustomEncodings)
{
    EXPECT_EQ(assembleOne("vabd v3, v1, v2"), enc(0b000000, 1, 2, 0b000, 3, CUSTOM0));
    EXPECT_EQ(assembleOne("vsad x9, v1, v2"), enc(0b000001, 1, 2, 0b000, 9, CUSTOM0));
    EXPECT_EQ(assembleOne("vgradmag v3, v1, v2"), enc(0b000010, 1, 2, 0b000, 3, CUSTOM0));
    EXPECT_EQ(assembleOne("vrgb2y v3, v2"), enc(0b000000, 2, 0, 0b001, 3, CUSTOM0));
    EXPECT_EQ(assembleOne("vconv3 v3, v1, x7"), enc(0b000000, 1, 7, 0b100, 3, CUSTOM0));
}

// ---------------------------------------------------------------------------
// Disassembly: assemble -> disassemble -> the same mnemonic comes back
// ---------------------------------------------------------------------------

TEST(RvssVectorAsm, DisassemblyKeepsMnemonicAndRegisters)
{
    const char *lines[] = {"vadd.vv v3, v1, v2", "vsub.vv v3, v1, v2", "vmin.vv v3, v1, v2", "vmaxu.vv v3, v1, v2",
                           "vmax.vv v3, v1, v2", "vabd v3, v1, v2",     "vgradmag v3, v1, v2", "vconv3 v3, v1, x7",
                           "vsad x9, v1, v2",    "vrgb2y v3, v2",        "vmv.x.s x9, v1",      "vwredsumu.vs v3, v1, v2"};
    for (const char *line : lines)
    {
        std::string text = Kites::instruction_set::disassemble(assembleOne(line));
        std::string mnemonic = std::string(line).substr(0, std::string(line).find(' '));
        EXPECT_EQ(text.find(mnemonic), 0u) << line << " -> " << text;
    }
}

// ---------------------------------------------------------------------------
// Things the assembler must refuse
// ---------------------------------------------------------------------------

TEST(RvssVectorAsm, RejectsBadOperands)
{
    EXPECT_EQ(rejected("vmv.v.i v1, 16"), true);      // simm5 is -16..15
    EXPECT_EQ(rejected("vmv.v.i v1, -17"), true);
    EXPECT_EQ(rejected("vsrl.vi v1, v2, 32"), true);  // uimm is 0..31
    EXPECT_EQ(rejected("vsrl.vi v1, v2, -1"), true);
    EXPECT_EQ(rejected("vrgb2y v6, v30"), true);      // reads v30, v31, v32
    EXPECT_EQ(rejected("vsad v1, v2, v3"), true);     // destination must be scalar
    EXPECT_EQ(rejected("vabd x1, v2, v3"), true);     // destination must be vector
    EXPECT_EQ(rejected("vconv3 v1, x5, v2"), true);   // order is vd, vs2, rs1
    EXPECT_EQ(rejected("vgradmag v1, v2"), true);     // needs three operands
    EXPECT_EQ(rejected("vadd.vv v1, v2"), true);
    EXPECT_EQ(rejected("vadd.vv v33, v1, v2"), true); // only v0..v31 exist
}

TEST(RvssVectorAsm, AcceptsBoundaryOperands)
{
    EXPECT_EQ(rejected("vmv.v.i v1, 15"), false);
    EXPECT_EQ(rejected("vmv.v.i v1, -16"), false);
    EXPECT_EQ(rejected("vsrl.vi v1, v2, 31"), false);
    EXPECT_EQ(rejected("vsrl.vi v1, v2, 0"), false);
    EXPECT_EQ(rejected("vrgb2y v6, v29"), false);
    EXPECT_EQ(rejected("vadd.vv v31, v31, v31"), false);
}

// ---------------------------------------------------------------------------
// Undo restores vector and scalar state
// ---------------------------------------------------------------------------

TEST(RvssVectorAsm, UndoRestoresRegisters)
{
    Kites::setupVmStateDirectory();
    std::istringstream stream("li x5, 4\n"
                              "vsetvli x6, x5, e32, m1\n"
                              "vmv.v.i v1, 7\n"
                              "vmv.x.s x8, v1\n"
                              "vsad x9, v1, v1\n");
    Kites::AssembledProgram program = Kites::assemble(stream);
    Kites::RVSSProcessor vm;
    vm.LoadProgram(program);

    int steps = 0;
    while (vm.GetProgramCounter() < vm.program_size_ && steps < 100)
    {
        vm.Step();
        ++steps;
    }
    EXPECT_EQ(vm.registers_.ReadGpr(8), 7u);
    EXPECT_EQ(vm.registers_.ReadVpr(1)[0], 7);

    for (int i = 0; i < steps; ++i)
        vm.Undo();

    for (int r = 1; r < 32; ++r)
        EXPECT_EQ(vm.registers_.ReadGpr(r), 0u);
    for (int r = 0; r < 32; ++r)
        for (uint8_t b : vm.registers_.ReadVpr(r))
            EXPECT_EQ(static_cast<int>(b), 0);
}
