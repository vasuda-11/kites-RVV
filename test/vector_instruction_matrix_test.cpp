#include <gtest/gtest.h>

#include <array>
#include <cstdint>
#include <functional>
#include <map>
#include <random>
#include <sstream>
#include <string>
#include <tuple>
#include <vector>

#include "assembler/assembler.h"
#include "processor/rv5s/rv5s_processor_h_f.h"
#include "processor/rv5s/rv5s_processor_h_nf.h"
#include "processor/rv5s/rv5s_processor_nh_f.h"
#include "processor/rv5s/rv5s_processor_nh_nf.h"
#include "processor/rvss/rvss_processor.h"
#include "utils/utils.h"

// Instruction-by-instruction test matrix for everything added for the vector extension.
//
//   instruction under test : vsetvli, vle8/16/32/64.v, vse8/16/32/64.v, vadd.vv, vsub.vv, vmin.vv,
//                            vmax.vv, vmaxu.vv, vwredsumu.vs, vrsub.vx, vmul.vx, vmacc.vx, vsrl.vi,
//                            vmv.v.i, vmv.x.s and the custom vabd, vsad, vgradmag, vrgb2y, vconv3
//   element width (SEW)    : 8, 16, 32, 64 bits
//   active length (vl)     : 0, 1, half, max-1, max  (lanes >= vl must stay untouched)
//   input data             : pseudo-random values and edge values (0, 1, max, min, max-1, ...)
//   processor              : RVSS, 5-stage H_F, H_NF, NH_F, NH_NF
//
// Every result is compared with an independent C++ reference model written in this file (it does not
// call the simulator's ALU).  One program is run per (processor, SEW, vl, data set) and cached, so
// every TEST below only inspects its own instruction's result registers.
//
// NH_F / NH_NF have no hazard detection, so their programs are nop-padded exactly like scalar code
// has to be (NH_F: one nop after loads, NH_NF: three nops after every instruction).

using namespace Kites;

namespace
{

// ------------------------------------------------------------------------------------------------
// Reference model
// ------------------------------------------------------------------------------------------------
using Bytes = std::array<uint8_t, 16>; // one VLEN=128 register
using u128 = unsigned __int128;
using s128 = __int128;

uint64_t maskOf(int bytes) { return bytes == 8 ? ~0ULL : ((1ULL << (8 * bytes)) - 1); }

uint64_t getLane(const Bytes &b, int i, int bytes)
{
    uint64_t v = 0;
    for (int k = 0; k < bytes; ++k)
        v |= static_cast<uint64_t>(b[i * bytes + k]) << (8 * k);
    return v;
}

void setLane(Bytes &b, int i, int bytes, uint64_t v)
{
    for (int k = 0; k < bytes; ++k)
        b[i * bytes + k] = static_cast<uint8_t>(v >> (8 * k));
}

int64_t sext(uint64_t v, int bytes)
{
    if (bytes == 8)
        return static_cast<int64_t>(v);
    const int sh = 64 - 8 * bytes;
    return static_cast<int64_t>(v << sh) >> sh;
}

// result = old, then lanes [0, vl) replaced by f(i)
Bytes mapLanes(const Bytes &old, int sew, int vl, const std::function<uint64_t(int)> &f)
{
    Bytes r = old;
    for (int i = 0; i < vl; ++i)
        setLane(r, i, sew, f(i) & maskOf(sew));
    return r;
}

struct Inputs
{
    Bytes a, b, c, d; // a -> v1, b -> v2, c -> v3, d = initial content of every destination register
    uint64_t scalar = 0; // x10 for the .vx forms
};

// ------------------------------------------------------------------------------------------------
// Test program
// ------------------------------------------------------------------------------------------------
enum class Proc
{
    Rvss,
    HF,
    HNF,
    NHF,
    NHNF
};

const char *procName(Proc p)
{
    switch (p)
    {
    case Proc::Rvss: return "RVSS";
    case Proc::HF: return "H_F";
    case Proc::HNF: return "H_NF";
    case Proc::NHF: return "NH_F";
    case Proc::NHNF: return "NH_NF";
    }
    return "?";
}

const std::vector<Proc> kProcs = {Proc::Rvss, Proc::HF, Proc::HNF, Proc::NHF, Proc::NHNF};
const std::vector<int> kSews = {1, 2, 4, 8}; // bytes

using Lines = std::vector<std::string>;

// Destination registers.  Sources are v1 (a), v2 (b), v3 (c).  vrgb2y reads v1,v2,v3 as R,G,B.
enum Dest
{
    D_ADD = 10, D_SUB, D_MIN, D_MAX, D_MAXU, D_ABD, D_GRAD, D_RSUB, D_MUL, D_MACC, D_SRL_A, D_SRL_B,
    D_MVI_NEG, D_MVI_POS, D_WREDSUM, D_RGB2Y, D_CONV_A, D_CONV_B, D_CONV_C, D_VLE_PARTIAL
};
const int kFirstDest = D_ADD;
const int kLastDest = D_VLE_PARTIAL;

// vsrl.vi shift amounts and vmv.v.i immediates used by the program
const int kSrlA = 3;
const int kSrlB = 31; // larger than SEW-1 for e8/e16: only the low log2(SEW) bits count
const int kImmNeg = -16;
const int kImmPos = 15;

// vconv3 coefficient words: c0 | c1<<8 | c2<<16 | shift<<24
const uint64_t kConvA = 0x02010201; // (1,2,1) >> 2   (smoothing)
const uint64_t kConvB = 0x00FF02FF; // (-1,2,-1) >> 0 (negative weights, clamps at 0)
const uint64_t kConvC = 0x017F7F7F; // (127,127,127) >> 1 (saturates at small SEW)

struct Case
{
    Proc proc;
    int sew;      // bytes
    int vl;       // active elements
    int data_set; // 0 = random, 1 = edge values
    int lanes() const { return 16 / sew; }
    std::string name() const
    {
        std::ostringstream o;
        o << procName(proc) << " e" << 8 * sew << " vl=" << vl << (data_set ? " edge-data" : " random-data");
        return o.str();
    }
};

// 64-bit constant built from primitive instructions only (so nop padding stays exact)
void loadConst(Lines &p, const std::string &reg, uint64_t value)
{
    p.push_back("addi " + reg + ", x0, " + std::to_string((value >> 56) & 0xFF));
    for (int shift = 48; shift >= 0; shift -= 8)
    {
        p.push_back("slli " + reg + ", " + reg + ", 8");
        p.push_back("ori " + reg + ", " + reg + ", " + std::to_string((value >> shift) & 0xFF));
    }
}

Inputs makeInputs(const Case &c)
{
    Inputs in;
    const int sew = c.sew;
    if (c.data_set == 0)
    {
        std::mt19937_64 rng(0xC0FFEEULL + 1000 * sew + 17 * c.vl);
        auto fill = [&](Bytes &b) {
            for (int w = 0; w < 2; ++w)
            {
                const uint64_t v = rng();
                for (int k = 0; k < 8; ++k)
                    b[w * 8 + k] = static_cast<uint8_t>(v >> (8 * k));
            }
        };
        fill(in.a);
        fill(in.b);
        fill(in.c);
        fill(in.d);
        in.scalar = rng();
    }
    else
    {
        const uint64_t m = maskOf(sew);
        const uint64_t half = 1ULL << (8 * sew - 1);
        const uint64_t pat[8] = {0, m, half, half - 1, 1, m - 1, half + 1, 2};
        for (int i = 0; i < c.lanes(); ++i)
        {
            setLane(in.a, i, sew, pat[(i + 0) % 8]);
            setLane(in.b, i, sew, pat[(i + 3) % 8]);
            setLane(in.c, i, sew, pat[(i + 5) % 8]);
            setLane(in.d, i, sew, pat[(i + 1) % 8] ^ 0x5A);
        }
        in.scalar = 0x8000000000000001ULL;
    }
    return in;
}

std::string vle(int sew) { return "vle" + std::to_string(8 * sew) + ".v"; }
std::string vse(int sew) { return "vse" + std::to_string(8 * sew) + ".v"; }
std::string vtype(int sew) { return "e" + std::to_string(8 * sew) + ", m1"; }

void storeBytes(Lines &p, const char *base_reg, const Bytes &b)
{
    for (int w = 0; w < 2; ++w)
    {
        uint64_t v = 0;
        for (int k = 0; k < 8; ++k)
            v |= static_cast<uint64_t>(b[w * 8 + k]) << (8 * k);
        loadConst(p, "x20", v);
        p.push_back("sd x20, " + std::to_string(w * 8) + "(" + base_reg + ")");
    }
}

Lines buildProgram(const Case &c, const Inputs &in)
{
    Lines p;
    // x5=A x6=B x28=C x29=D at 0x10000 + 0/16/32/48; x7 = 0x10200 (vse a), x27 = 0x10210 (vse vadd)
    p = {"lui x5, 0x10",      "addi x6, x5, 16",  "addi x28, x5, 32", "addi x29, x5, 48",
         "lui x7, 0x10",      "addi x7, x7, 0x200", "addi x27, x7, 16"};
    storeBytes(p, "x5", in.a);
    storeBytes(p, "x6", in.b);
    storeBytes(p, "x28", in.c);
    storeBytes(p, "x29", in.d);
    loadConst(p, "x10", in.scalar);
    loadConst(p, "x15", kConvA);
    loadConst(p, "x16", kConvB);
    loadConst(p, "x17", kConvC);

    // full-length loads of the sources and of the initial destination contents
    p.push_back("vsetvli x8, x0, " + vtype(c.sew));
    p.push_back(vle(c.sew) + " v1, (x5)");
    p.push_back(vle(c.sew) + " v2, (x6)");
    p.push_back(vle(c.sew) + " v3, (x28)");
    for (int d = kFirstDest; d <= kLastDest; ++d)
        p.push_back(vle(c.sew) + " v" + std::to_string(d) + ", (x29)");

    // active length under test (x11 != x0 so that vl = 0 is expressible)
    p.push_back("addi x11, x0, " + std::to_string(c.vl));
    p.push_back("vsetvli x8, x11, " + vtype(c.sew));

    auto V = [](int r) { return "v" + std::to_string(r); };
    p.push_back("vadd.vv " + V(D_ADD) + ", v1, v2");
    p.push_back(vse(c.sew) + " " + V(D_ADD) + ", (x27)"); // store right behind its producer
    p.push_back("vsub.vv " + V(D_SUB) + ", v1, v2");
    p.push_back("vmin.vv " + V(D_MIN) + ", v1, v2");
    p.push_back("vmax.vv " + V(D_MAX) + ", v1, v2");
    p.push_back("vmaxu.vv " + V(D_MAXU) + ", v1, v2");
    p.push_back("vabd " + V(D_ABD) + ", v1, v2");
    p.push_back("vgradmag " + V(D_GRAD) + ", v1, v2");
    p.push_back("vrsub.vx " + V(D_RSUB) + ", v1, x10");
    p.push_back("vmul.vx " + V(D_MUL) + ", v1, x10");
    p.push_back("vmacc.vx " + V(D_MACC) + ", x10, v1");
    p.push_back("vsrl.vi " + V(D_SRL_A) + ", v1, " + std::to_string(kSrlA));
    p.push_back("vsrl.vi " + V(D_SRL_B) + ", v1, " + std::to_string(kSrlB));
    p.push_back("vmv.v.i " + V(D_MVI_NEG) + ", " + std::to_string(kImmNeg));
    p.push_back("vmv.v.i " + V(D_MVI_POS) + ", " + std::to_string(kImmPos));
    p.push_back("vwredsumu.vs " + V(D_WREDSUM) + ", v1, v2");
    p.push_back("vrgb2y " + V(D_RGB2Y) + ", v1");
    p.push_back("vconv3 " + V(D_CONV_A) + ", v1, x15");
    p.push_back("vconv3 " + V(D_CONV_B) + ", v1, x16");
    p.push_back("vconv3 " + V(D_CONV_C) + ", v1, x17");
    p.push_back("vmv.x.s x12, v1");
    p.push_back("vmv.x.s x13, v2");
    p.push_back("vsad x14, v1, v2");
    p.push_back("vsad x18, v3, v2");
    p.push_back(vse(c.sew) + " v1, (x7)");
    p.push_back(vle(c.sew) + " " + V(D_VLE_PARTIAL) + ", (x5)"); // partial-vl load over prefilled dest
    return p;
}

Lines pad(const Lines &lines, Proc proc)
{
    if (proc == Proc::Rvss || proc == Proc::HF || proc == Proc::HNF)
        return lines;
    Lines out;
    for (const auto &l : lines)
    {
        out.push_back(l);
        if (proc == Proc::NHNF)
        {
            out.insert(out.end(), 3, "nop");
        }
        else
        {
            const std::string mn = l.substr(0, l.find(' '));
            if (mn == "ld" || mn.rfind("vle", 0) == 0)
                out.push_back("nop");
        }
    }
    return out;
}

struct Result
{
    std::array<uint64_t, 32> x{};
    std::array<Bytes, 32> v{};
    uint64_t vl = 0;
    uint64_t vtype = 0;
    Bytes store_a{};    // memory at 0x10200
    Bytes store_add{};  // memory at 0x10210
};

template <class VM>
Result runOn(const Lines &lines)
{
    setupVmStateDirectory();
    VM vm;
    std::string text;
    for (const auto &l : lines)
        text += l + "\n";
    std::istringstream stream(text);
    AssembledProgram program = assemble(stream);
    vm.LoadProgram(program);
    vm.DebugRun();

    Result r;
    for (int i = 0; i < 32; ++i)
    {
        r.x[i] = vm.registers_.ReadGpr(i);
        r.v[i] = vm.registers_.ReadVpr(i);
    }
    r.vl = vm.registers_.ReadCsr(0xC20);
    r.vtype = vm.registers_.ReadCsr(0xC21);
    for (int i = 0; i < 16; ++i)
    {
        r.store_a[i] = vm.memory_controller_.readByte(0x10200 + i);
        r.store_add[i] = vm.memory_controller_.readByte(0x10210 + i);
    }
    return r;
}

Result runProc(Proc proc, const Lines &lines)
{
    const Lines program = pad(lines, proc);
    switch (proc)
    {
    case Proc::Rvss: return runOn<RVSSProcessor>(program);
    case Proc::HF: return runOn<RV5StageProcessorHF>(program);
    case Proc::HNF: return runOn<RV5StageProcessorHNF>(program);
    case Proc::NHF: return runOn<RV5StageProcessorNHF>(program);
    case Proc::NHNF: return runOn<RV5StageProcessorNHNF>(program);
    }
    return {};
}

const Result &resultFor(const Case &c)
{
    static std::map<std::tuple<int, int, int, int>, Result> cache;
    const auto key = std::make_tuple(static_cast<int>(c.proc), c.sew, c.vl, c.data_set);
    auto it = cache.find(key);
    if (it == cache.end())
        it = cache.emplace(key, runProc(c.proc, buildProgram(c, makeInputs(c)))).first;
    return it->second;
}

std::vector<int> vlValues(int lanes)
{
    std::vector<int> v = {0, 1, lanes / 2, lanes - 1, lanes};
    std::vector<int> out;
    for (int x : v)
    {
        bool seen = false;
        for (int y : out)
            seen = seen || (x == y);
        if (!seen && x >= 0)
            out.push_back(x);
    }
    return out;
}

// Run `check` for every processor x SEW x vl x data set
void forEachCase(const std::function<void(const Case &, const Inputs &, const Result &)> &check)
{
    for (Proc proc : kProcs)
        for (int sew : kSews)
            for (int vl : vlValues(16 / sew))
                for (int ds = 0; ds < 2; ++ds)
                {
                    const Case c{proc, sew, vl, ds};
                    SCOPED_TRACE(c.name());
                    check(c, makeInputs(c), resultFor(c));
                }
}

std::string hex(const Bytes &b)
{
    static const char *d = "0123456789abcdef";
    std::string s;
    for (int i = 15; i >= 0; --i)
    {
        s += d[b[i] >> 4];
        s += d[b[i] & 15];
        if (i && i % 4 == 0)
            s += '_';
    }
    return s;
}

// compare a whole register (all 16 bytes: active lanes AND untouched tail)
void expectReg(const Result &r, int reg, const Bytes &expected, const char *what)
{
    EXPECT_EQ(std::string(what) + " v" + std::to_string(reg) + " = " + hex(r.v[reg]),
              std::string(what) + " v" + std::to_string(reg) + " = " + hex(expected));
}

// ---- reference implementations ------------------------------------------------------------------
Bytes refBinary(const Case &c, const Inputs &in, const std::function<uint64_t(uint64_t, uint64_t)> &f)
{
    return mapLanes(in.d, c.sew, c.vl, [&](int i) {
        return f(getLane(in.a, i, c.sew), getLane(in.b, i, c.sew));
    });
}

Bytes refGradMag(const Case &c, const Inputs &in)
{
    return mapLanes(in.d, c.sew, c.vl, [&](int i) {
        auto absv = [](int64_t x) { return x < 0 ? static_cast<u128>(-static_cast<s128>(x)) : static_cast<u128>(x); };
        const u128 sum = absv(sext(getLane(in.a, i, c.sew), c.sew)) + absv(sext(getLane(in.b, i, c.sew), c.sew));
        return static_cast<uint64_t>(sum > maskOf(c.sew) ? maskOf(c.sew) : sum);
    });
}

Bytes refRgb2y(const Case &c, const Inputs &in)
{
    return mapLanes(in.d, c.sew, c.vl, [&](int i) {
        const u128 s = static_cast<u128>(77) * getLane(in.a, i, c.sew) +
                       static_cast<u128>(150) * getLane(in.b, i, c.sew) +
                       static_cast<u128>(29) * getLane(in.c, i, c.sew);
        return static_cast<uint64_t>(s >> 8);
    });
}

Bytes refConv3(const Case &c, const Inputs &in, uint64_t coeffs)
{
    const int64_t c0 = static_cast<int8_t>(coeffs & 0xFF);
    const int64_t c1 = static_cast<int8_t>((coeffs >> 8) & 0xFF);
    const int64_t c2 = static_cast<int8_t>((coeffs >> 16) & 0xFF);
    const int shift = static_cast<int>((coeffs >> 24) & 0x1F);
    return mapLanes(in.d, c.sew, c.vl, [&](int i) {
        const s128 l = i > 0 ? static_cast<s128>(getLane(in.a, i - 1, c.sew)) : 0;     // zero padding
        const s128 m = static_cast<s128>(getLane(in.a, i, c.sew));
        const s128 r = i + 1 < c.vl ? static_cast<s128>(getLane(in.a, i + 1, c.sew)) : 0;
        s128 y = (c0 * l + c1 * m + c2 * r) >> shift;
        if (y < 0)
            y = 0;
        if (y > static_cast<s128>(maskOf(c.sew)))
            y = static_cast<s128>(maskOf(c.sew));
        return static_cast<uint64_t>(y);
    });
}

} // namespace

// ================================================================================================
// vsetvli
// ================================================================================================
namespace
{
void expectVsetvli(Proc proc, int sew, int avl, bool use_x0_for_max)
{
    const int max_vl = 16 / sew;
    const int expect_vl = use_x0_for_max ? max_vl : (avl < max_vl ? avl : max_vl);
    Lines p = {"addi x11, x0, " + std::to_string(avl),
               use_x0_for_max ? "vsetvli x8, x0, " + vtype(sew) : "vsetvli x8, x11, " + vtype(sew)};
    const Result r = runProc(proc, p);
    SCOPED_TRACE(std::string(procName(proc)) + " e" + std::to_string(8 * sew) + " avl=" + std::to_string(avl));
    EXPECT_EQ(r.x[8], static_cast<uint64_t>(expect_vl));     // rd = new vl
    EXPECT_EQ(r.vl, static_cast<uint64_t>(expect_vl));       // vl CSR
    const uint64_t vsew = sew == 1 ? 0 : sew == 2 ? 1 : sew == 4 ? 2 : 3;
    EXPECT_EQ(r.vtype, vsew << 3);                           // vtype CSR (LMUL=1, vill=0)
}
} // namespace

TEST(VectorMatrixVsetvli, AvlClampedToVlmax)
{
    for (Proc proc : kProcs)
        for (int sew : kSews)
            for (int avl : {0, 1, 3, 7, 16, 100})
                expectVsetvli(proc, sew, avl, false);
}

TEST(VectorMatrixVsetvli, Rs1X0MeansVlmax)
{
    for (Proc proc : kProcs)
        for (int sew : kSews)
            expectVsetvli(proc, sew, 0, true);
}

TEST(VectorMatrixVsetvli, ReconfigureBetweenInstructions)
{
    // each vsetvli must change vl/vtype for the vector instruction right behind it
    for (Proc proc : kProcs)
    {
        SCOPED_TRACE(procName(proc));
        const Lines p = {"lui x5, 0x10",
                         "addi x11, x0, 5",
                         "vsetvli x8, x11, e8, m1",
                         "vmv.v.i v1, 7",
                         "vsetvli x9, x0, e64, m1",
                         "vmv.v.i v2, 7",
                         "addi x11, x0, 3",
                         "vsetvli x10, x11, e16, m1",
                         "vmv.v.i v3, 9"};
        const Result r = runProc(proc, p);
        EXPECT_EQ(r.x[8], 5u);
        EXPECT_EQ(r.x[9], 2u);
        EXPECT_EQ(r.x[10], 3u);
        Bytes e1{}, e2{}, e3{};
        for (int i = 0; i < 5; ++i)
            setLane(e1, i, 1, 7);
        for (int i = 0; i < 2; ++i)
            setLane(e2, i, 8, 7);
        for (int i = 0; i < 3; ++i)
            setLane(e3, i, 2, 9);
        expectReg(r, 1, e1, "e8 vl=5");
        expectReg(r, 2, e2, "e64 vl=2");
        expectReg(r, 3, e3, "e16 vl=3");
    }
}

// ================================================================================================
// Loads and stores
// ================================================================================================
TEST(VectorMatrixMemory, VleFullLoadsAllElements)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, 1, in.a, "vle a");
        expectReg(r, 2, in.b, "vle b");
        expectReg(r, 3, in.c, "vle c");
    });
}

TEST(VectorMatrixMemory, VlePartialKeepsTail)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const Bytes e = mapLanes(in.d, c.sew, c.vl, [&](int i) { return getLane(in.a, i, c.sew); });
        expectReg(r, D_VLE_PARTIAL, e, "vle partial");
    });
}

TEST(VectorMatrixMemory, VseWritesOnlyActiveElements)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        Bytes e{}; // memory was zero before the store
        for (int i = 0; i < c.vl; ++i)
            setLane(e, i, c.sew, getLane(in.a, i, c.sew));
        EXPECT_EQ(hex(r.store_a), hex(e));
    });
}

TEST(VectorMatrixMemory, VseStoresResultOfImmediatelyPrecedingVadd)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        Bytes e{};
        for (int i = 0; i < c.vl; ++i)
            setLane(e, i, c.sew, (getLane(in.a, i, c.sew) + getLane(in.b, i, c.sew)) & maskOf(c.sew));
        EXPECT_EQ(hex(r.store_add), hex(e));
    });
}

// ================================================================================================
// Standard RVV arithmetic
// ================================================================================================
TEST(VectorMatrixArith, Vadd)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, D_ADD, refBinary(c, in, [](uint64_t a, uint64_t b) { return a + b; }), "vadd.vv");
    });
}

TEST(VectorMatrixArith, VsubIsVs2MinusVs1)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, D_SUB, refBinary(c, in, [](uint64_t a, uint64_t b) { return a - b; }), "vsub.vv");
    });
}

TEST(VectorMatrixArith, VminSigned)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const int sew = c.sew;
        expectReg(r, D_MIN, refBinary(c, in, [sew](uint64_t a, uint64_t b) { return sext(a, sew) < sext(b, sew) ? a : b; }),
                  "vmin.vv");
    });
}

TEST(VectorMatrixArith, VmaxSigned)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const int sew = c.sew;
        expectReg(r, D_MAX, refBinary(c, in, [sew](uint64_t a, uint64_t b) { return sext(a, sew) > sext(b, sew) ? a : b; }),
                  "vmax.vv");
    });
}

TEST(VectorMatrixArith, VmaxuUnsigned)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, D_MAXU, refBinary(c, in, [](uint64_t a, uint64_t b) { return a > b ? a : b; }), "vmaxu.vv");
    });
}

TEST(VectorMatrixArith, VrsubIsScalarMinusVs2)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const Bytes e = mapLanes(in.d, c.sew, c.vl, [&](int i) { return in.scalar - getLane(in.a, i, c.sew); });
        expectReg(r, D_RSUB, e, "vrsub.vx");
    });
}

TEST(VectorMatrixArith, VmulVx)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const Bytes e = mapLanes(in.d, c.sew, c.vl, [&](int i) { return in.scalar * getLane(in.a, i, c.sew); });
        expectReg(r, D_MUL, e, "vmul.vx");
    });
}

TEST(VectorMatrixArith, VmaccVxAccumulatesIntoDestination)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const Bytes e = mapLanes(in.d, c.sew, c.vl, [&](int i) {
            return in.scalar * getLane(in.a, i, c.sew) + getLane(in.d, i, c.sew);
        });
        expectReg(r, D_MACC, e, "vmacc.vx");
    });
}

TEST(VectorMatrixArith, VsrlViLogical)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const int bits = 8 * c.sew;
        for (int which = 0; which < 2; ++which)
        {
            const int sh = (which ? kSrlB : kSrlA) & (bits - 1); // only low log2(SEW) bits are used
            const Bytes e = mapLanes(in.d, c.sew, c.vl, [&](int i) { return getLane(in.a, i, c.sew) >> sh; });
            expectReg(r, which ? D_SRL_B : D_SRL_A, e, which ? "vsrl.vi (31)" : "vsrl.vi (3)");
        }
    });
}

TEST(VectorMatrixArith, VmvViSignExtendedImmediate)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        const Bytes neg = mapLanes(in.d, c.sew, c.vl, [&](int) { return static_cast<uint64_t>(static_cast<int64_t>(kImmNeg)); });
        const Bytes pos = mapLanes(in.d, c.sew, c.vl, [&](int) { return static_cast<uint64_t>(kImmPos); });
        expectReg(r, D_MVI_NEG, neg, "vmv.v.i -16");
        expectReg(r, D_MVI_POS, pos, "vmv.v.i 15");
    });
}

TEST(VectorMatrixArith, VwredsumuWideningReduction)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        Bytes e = in.d;
        const int wbytes = 2 * c.sew;
        if (wbytes <= 8 && c.vl > 0) // not defined at e64 (would need 128-bit); vl=0 -> no operation
        {
            uint64_t acc = getLane(in.b, 0, wbytes); // scalar start value = vs1[0], 2*SEW wide
            for (int i = 0; i < c.vl; ++i)
                acc += getLane(in.a, i, c.sew);      // zero-extended elements of vs2
            setLane(e, 0, wbytes, acc & maskOf(wbytes));
        }
        expectReg(r, D_WREDSUM, e, "vwredsumu.vs");
    });
}

TEST(VectorMatrixArith, VmvXsReadsElementZeroSignExtended)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        EXPECT_EQ(r.x[12], static_cast<uint64_t>(sext(getLane(in.a, 0, c.sew), c.sew)));
        EXPECT_EQ(r.x[13], static_cast<uint64_t>(sext(getLane(in.b, 0, c.sew), c.sew)));
    });
}

// ================================================================================================
// Custom instructions (custom-0, opcode 0x0B)
// ================================================================================================
TEST(VectorMatrixCustom, Vabd)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, D_ABD, refBinary(c, in, [](uint64_t a, uint64_t b) { return a > b ? a - b : b - a; }), "vabd");
    });
}

TEST(VectorMatrixCustom, VsadSumOfAbsoluteDifferencesToScalar)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        auto sad = [&](const Bytes &x, const Bytes &y) {
            uint64_t s = 0;
            for (int i = 0; i < c.vl; ++i)
            {
                const uint64_t a = getLane(x, i, c.sew), b = getLane(y, i, c.sew);
                s += a > b ? a - b : b - a;
            }
            return s;
        };
        EXPECT_EQ(r.x[14], sad(in.a, in.b));
        EXPECT_EQ(r.x[18], sad(in.c, in.b));
    });
}

TEST(VectorMatrixCustom, VgradmagAbsGxPlusAbsGySaturated)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, D_GRAD, refGradMag(c, in), "vgradmag");
    });
}

TEST(VectorMatrixCustom, Vrgb2yLumaFromThreeRegisters)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, D_RGB2Y, refRgb2y(c, in), "vrgb2y");
    });
}

TEST(VectorMatrixCustom, Vconv3ThreeTapConvolution)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, D_CONV_A, refConv3(c, in, kConvA), "vconv3 (1,2,1)>>2");
        expectReg(r, D_CONV_B, refConv3(c, in, kConvB), "vconv3 (-1,2,-1)>>0");
        expectReg(r, D_CONV_C, refConv3(c, in, kConvC), "vconv3 (127,127,127)>>1");
    });
}

// ================================================================================================
// Whole-register sanity: nothing outside the destination registers may change
// ================================================================================================
TEST(VectorMatrixIntegrity, SourceRegistersAreNeverModified)
{
    forEachCase([](const Case &c, const Inputs &in, const Result &r) {
        expectReg(r, 1, in.a, "source a");
        expectReg(r, 2, in.b, "source b");
        expectReg(r, 3, in.c, "source c");
    });
}

TEST(VectorMatrixIntegrity, VlAndVtypeAfterProgram)
{
    forEachCase([](const Case &c, const Inputs &, const Result &r) {
        EXPECT_EQ(r.vl, static_cast<uint64_t>(c.vl));
        EXPECT_EQ(r.x[8], static_cast<uint64_t>(c.vl));
        const uint64_t vsew = c.sew == 1 ? 0 : c.sew == 2 ? 1 : c.sew == 4 ? 2 : 3;
        EXPECT_EQ(r.vtype, vsew << 3);
    });
}

// ================================================================================================
// Dependent chain of every vector-vector instruction (back-to-back RAW hazards), full vl
// ================================================================================================
TEST(VectorMatrixChain, BackToBackDependentVectorInstructions)
{
    for (Proc proc : kProcs)
        for (int sew : kSews)
        {
            const Case c{proc, sew, 16 / sew, 0};
            SCOPED_TRACE(c.name());
            const Inputs in = makeInputs(c);
            Lines p = {"lui x5, 0x10", "addi x6, x5, 16"};
            storeBytes(p, "x5", in.a);
            storeBytes(p, "x6", in.b);
            p.push_back("vsetvli x8, x0, " + vtype(sew));
            p.push_back(vle(sew) + " v1, (x5)");
            p.push_back(vle(sew) + " v2, (x6)");
            for (const char *l : {"vadd.vv v3, v1, v2", "vsub.vv v4, v3, v1", "vmax.vv v5, v4, v3",
                                  "vabd v6, v5, v4", "vgradmag v7, v6, v5", "vmaxu.vv v8, v7, v6",
                                  "vmin.vv v9, v8, v7", "vmv.x.s x12, v9", "vsad x13, v9, v8",
                                  "vmv.x.s x14, v13"})
                p.push_back(l);
            // "vmv.x.s x14, v13" reads an untouched register: must be 0

            const Result r = runProc(proc, p);

            const Case cf = c;
            auto bin = [&](const Bytes &x, const Bytes &y, const std::function<uint64_t(uint64_t, uint64_t)> &f) {
                Bytes o{};
                for (int i = 0; i < cf.lanes(); ++i)
                    setLane(o, i, sew, f(getLane(x, i, sew), getLane(y, i, sew)) & maskOf(sew));
                return o;
            };
            const Bytes v3 = bin(in.a, in.b, [](uint64_t a, uint64_t b) { return a + b; });
            const Bytes v4 = bin(v3, in.a, [](uint64_t a, uint64_t b) { return a - b; });
            const Bytes v5 = bin(v4, v3, [sew](uint64_t a, uint64_t b) { return sext(a, sew) > sext(b, sew) ? a : b; });
            const Bytes v6 = bin(v5, v4, [](uint64_t a, uint64_t b) { return a > b ? a - b : b - a; });
            // vgradmag v7, v6, v5
            Inputs gi2;
            gi2.a = v6;
            gi2.b = v5;
            const Bytes v7b = refGradMag(Case{proc, sew, cf.lanes(), 0}, gi2);
            const Bytes v8 = bin(v7b, v6, [](uint64_t a, uint64_t b) { return a > b ? a : b; });
            const Bytes v9 = bin(v8, v7b, [sew](uint64_t a, uint64_t b) { return sext(a, sew) < sext(b, sew) ? a : b; });

            expectReg(r, 3, v3, "chain vadd");
            expectReg(r, 4, v4, "chain vsub");
            expectReg(r, 5, v5, "chain vmax");
            expectReg(r, 6, v6, "chain vabd");
            expectReg(r, 7, v7b, "chain vgradmag");
            expectReg(r, 8, v8, "chain vmaxu");
            expectReg(r, 9, v9, "chain vmin");
            EXPECT_EQ(r.x[12], static_cast<uint64_t>(sext(getLane(v9, 0, sew), sew)));
            uint64_t sad = 0;
            for (int i = 0; i < cf.lanes(); ++i)
            {
                const uint64_t a = getLane(v9, i, sew), b = getLane(v8, i, sew);
                sad += a > b ? a - b : b - a;
            }
            EXPECT_EQ(r.x[13], sad);
            EXPECT_EQ(r.x[14], 0u);
        }
}