#include <gtest/gtest.h>

#include <array>
#include <cstdint>
#include <memory>
#include <sstream>
#include <string>
#include <vector>

#include "assembler/assembler.h"
#include "processor/rvss/rvss_processor.h"
#include "utils/utils.h"

// SEW = 64 (e64) tests for the single-cycle processor: vsetvli, vle64.v / vse64.v, every standard
// RVV instruction of the project and the five custom image instructions, checked against a
// straightforward C++ reference. VLEN = 128, so one register holds two 64-bit elements.

namespace
{

using Lanes = std::vector<uint64_t>;

std::unique_ptr<Kites::RVSSProcessor> runSource(const std::string &source)
{
    Kites::setupVmStateDirectory();
    auto vm = std::make_unique<Kites::RVSSProcessor>();
    std::istringstream stream(source);
    Kites::AssembledProgram program = Kites::assemble(stream);
    vm->LoadProgram(program);
    vm->DebugRun();
    return vm;
}

// Writes `values` (64 bit each) to memory at `base`.
std::string storeArray64(uint64_t base, const Lanes &values)
{
    std::ostringstream out;
    out << "li x19, " << base << "\n";
    for (size_t i = 0; i < values.size(); ++i)
    {
        out << "li x20, " << static_cast<int64_t>(values[i]) << "\n"
            << "sd x20, " << i * 8 << "(x19)\n";
    }
    return out.str();
}

std::string loadVec64(int vreg, uint64_t base)
{
    std::ostringstream out;
    out << "li x19, " << base << "\nvle64.v v" << vreg << ", (x19)\n";
    return out.str();
}

std::string vset64(int vl)
{
    return "li x5, " + std::to_string(vl) + "\nvsetvli x6, x5, e64, m1\n";
}

Lanes lanes64(const Kites::RVSSProcessor &vm, int vreg)
{
    const std::array<uint8_t, 16> v = vm.registers_.ReadVpr(vreg);
    Lanes out;
    for (int i = 0; i < 2; ++i)
    {
        uint64_t x = 0;
        for (int b = 7; b >= 0; --b)
            x = (x << 8) | v[i * 8 + b];
        out.push_back(x);
    }
    return out;
}

uint64_t gpr(const Kites::RVSSProcessor &vm, int i) { return vm.registers_.ReadGpr(i); }

int64_t sx(uint64_t v) { return static_cast<int64_t>(v); }
uint64_t absu(int64_t v) { return v < 0 ? (0 - static_cast<uint64_t>(v)) : static_cast<uint64_t>(v); }

// Edge-heavy 64-bit operand pairs.
const Lanes kA = {0x8000000000000000ULL, 0x00000000FFFFFFFFULL};
const Lanes kB = {0x7FFFFFFFFFFFFFFFULL, 0xFFFFFFFFFFFFFFFFULL};
const Lanes kC = {1234567890123ULL, 0x0123456789ABCDEFULL};

std::string setup2(const Lanes &a, const Lanes &b)
{
    return vset64(2) + storeArray64(0x10000, a) + storeArray64(0x10100, b) + loadVec64(1, 0x10000) +
           loadVec64(2, 0x10100);
}

} // namespace

// ---------------------------------------------------------------------------
// vsetvli / vtype
// ---------------------------------------------------------------------------

TEST(RvssE64, VsetvliComputesVl)
{
    auto vm = runSource("li x5, 100\n"
                        "vsetvli x10, x5, e64, m1\n"
                        "li x5, 1\n"
                        "vsetvli x11, x5, e64, m1\n"
                        "li x5, 0\n"
                        "vsetvli x12, x5, e64, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 2u);
    EXPECT_EQ(gpr(*vm, 11), 1u);
    EXPECT_EQ(gpr(*vm, 12), 0u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC21), 0x18u); // vtype: vsew = 3 (e64), vlmul = 0
}

TEST(RvssE64, VsetvliX0AvlMeansVlmax)
{
    auto vm = runSource("vsetvli x10, x0, e64, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 2u);
}

TEST(RvssE64, VsetvliEncodingUsesVsew3)
{
    // vsetvli x10, x5, e64, m1  ->  vtypei = 0b000_011_000 = 0x18 in bits 30:20
    Kites::setupVmStateDirectory();
    std::istringstream stream("vsetvli x10, x5, e64, m1\n");
    Kites::AssembledProgram program = Kites::assemble(stream);
    EXPECT_EQ(program.text_buffer.size(), 1u);
    const uint32_t inst = program.text_buffer[0];
    EXPECT_EQ(inst & 0x7Fu, 0x57u);
    EXPECT_EQ((inst >> 12) & 7u, 7u);
    EXPECT_EQ((inst >> 20) & 0x7FFu, 0x18u);
}

// ---------------------------------------------------------------------------
// vle64.v / vse64.v
// ---------------------------------------------------------------------------

TEST(RvssE64, LoadStoreRoundTrip)
{
    auto vm = runSource(vset64(2) + storeArray64(0x10000, kA) + loadVec64(1, 0x10000) +
                        "li x21, 0x10200\nvse64.v v1, (x21)\n"
                        "ld x22, 0(x21)\nld x23, 8(x21)\n");
    EXPECT_EQ(lanes64(*vm, 1), kA);
    EXPECT_EQ(gpr(*vm, 22), kA[0]);
    EXPECT_EQ(gpr(*vm, 23), kA[1]);
}

TEST(RvssE64, LoadEncodingUsesWidth111)
{
    Kites::setupVmStateDirectory();
    std::istringstream stream("vle64.v v3, (x7)\nvse64.v v3, (x7)\n");
    Kites::AssembledProgram program = Kites::assemble(stream);
    EXPECT_EQ(program.text_buffer.size(), 2u);
    EXPECT_EQ(program.text_buffer[0] & 0x7Fu, 0x07u);
    EXPECT_EQ((program.text_buffer[0] >> 12) & 7u, 7u);
    EXPECT_EQ(program.text_buffer[1] & 0x7Fu, 0x27u);
    EXPECT_EQ((program.text_buffer[1] >> 12) & 7u, 7u);
}

TEST(RvssE64, TailUndisturbedOnShortLoad)
{
    // vl = 1: only element 0 is loaded, element 1 keeps its old value
    auto vm = runSource(vset64(2) + storeArray64(0x10000, kA) + storeArray64(0x10100, kB) +
                        loadVec64(1, 0x10000) + "li x5, 1\nvsetvli x6, x5, e64, m1\n" +
                        loadVec64(1, 0x10100));
    EXPECT_EQ(lanes64(*vm, 1), (Lanes{kB[0], kA[1]}));
}

TEST(RvssE64, StoreRespectsVl)
{
    auto vm = runSource(vset64(2) + storeArray64(0x10000, kA) + loadVec64(1, 0x10000) +
                        "li x5, 1\nvsetvli x6, x5, e64, m1\n"
                        "li x21, 0x10300\nli x22, 77\nsd x22, 8(x21)\n"
                        "vse64.v v1, (x21)\nld x23, 0(x21)\nld x24, 8(x21)\n");
    EXPECT_EQ(gpr(*vm, 23), kA[0]);
    EXPECT_EQ(gpr(*vm, 24), 77u); // element 1 not stored
}

TEST(RvssE64, UndoRestoresMemoryAndRegisters)
{
    Kites::setupVmStateDirectory();
    Kites::RVSSProcessor vm;
    std::istringstream stream(vset64(2) + storeArray64(0x10000, kA) + loadVec64(1, 0x10000) +
                              "li x21, 0x10400\nvse64.v v1, (x21)\n");
    Kites::AssembledProgram program = Kites::assemble(stream);
    vm.LoadProgram(program);
    long steps = 0;
    while (vm.GetProgramCounter() < vm.program_size_)
    {
        vm.Step();
        ++steps;
    }
    EXPECT_EQ(vm.memory_controller_.readDoubleWord(0x10400), kA[0]);
    for (long i = 0; i < steps; ++i)
        vm.Undo();
    EXPECT_EQ(vm.memory_controller_.readDoubleWord(0x10400), 0u);
    EXPECT_EQ(vm.registers_.ReadCsr(0xC20), 0u);
    bool zero = true;
    for (auto b : vm.registers_.ReadVpr(1))
        zero = zero && (b == 0);
    EXPECT_EQ(zero, true);
}

// ---------------------------------------------------------------------------
// standard RVV instructions at SEW = 64
// ---------------------------------------------------------------------------

TEST(RvssE64, VaddVsub)
{
    auto vm = runSource(setup2(kA, kB) + "vadd.vv v3, v1, v2\nvsub.vv v4, v1, v2\n");
    EXPECT_EQ(lanes64(*vm, 3), (Lanes{kA[0] + kB[0], kA[1] + kB[1]}));
    EXPECT_EQ(lanes64(*vm, 4), (Lanes{kA[0] - kB[0], kA[1] - kB[1]}));
}

TEST(RvssE64, MinMax)
{
    auto vm = runSource(setup2(kA, kB) + "vmin.vv v3, v1, v2\nvmax.vv v4, v1, v2\nvmaxu.vv v5, v1, v2\n");
    Lanes mn, mx, mxu;
    for (int i = 0; i < 2; ++i)
    {
        mn.push_back(sx(kA[i]) < sx(kB[i]) ? kA[i] : kB[i]);
        mx.push_back(sx(kA[i]) > sx(kB[i]) ? kA[i] : kB[i]);
        mxu.push_back(kA[i] > kB[i] ? kA[i] : kB[i]);
    }
    EXPECT_EQ(lanes64(*vm, 3), mn);
    EXPECT_EQ(lanes64(*vm, 4), mx);
    EXPECT_EQ(lanes64(*vm, 5), mxu);
}

TEST(RvssE64, ScalarForms)
{
    auto vm = runSource(setup2(kC, kB) + "li x10, 0x1000000000001\n"
                                         "vrsub.vx v3, v1, x10\n"
                                         "vmul.vx v4, v1, x10\n"
                                         "vmacc.vx v2, x10, v1\n"
                                         "vsrl.vi v5, v1, 7\n"
                                         "vmv.v.i v6, -5\n");
    const uint64_t x = 0x1000000000001ULL;
    EXPECT_EQ(lanes64(*vm, 3), (Lanes{x - kC[0], x - kC[1]}));
    EXPECT_EQ(lanes64(*vm, 4), (Lanes{x * kC[0], x * kC[1]}));
    EXPECT_EQ(lanes64(*vm, 2), (Lanes{x * kC[0] + kB[0], x * kC[1] + kB[1]}));
    EXPECT_EQ(lanes64(*vm, 5), (Lanes{kC[0] >> 7, kC[1] >> 7}));
    EXPECT_EQ(lanes64(*vm, 6), (Lanes{static_cast<uint64_t>(-5), static_cast<uint64_t>(-5)}));
}

TEST(RvssE64, VsrlImmediate)
{
    // vsrl.vi takes an unsigned 5-bit immediate (0..31), so the shift stays below 64
    auto vm = runSource(setup2(kA, kB) + "vsrl.vi v3, v1, 31\n");
    EXPECT_EQ(lanes64(*vm, 3), (Lanes{kA[0] >> 31, kA[1] >> 31}));
}

TEST(RvssE64, VmvXsReadsElement0)
{
    auto vm = runSource(setup2(kA, kB) + "vmv.x.s x10, v1\nvmv.x.s x11, v2\n");
    EXPECT_EQ(gpr(*vm, 10), kA[0]);
    EXPECT_EQ(gpr(*vm, 11), kB[0]);
}

TEST(RvssE64, VwredsumuIsNotSupportedAtSew64)
{
    // The widening sum would need a 128-bit result, which RV64 vector registers cannot hold
    // with ELEN = 64 (the instruction is reserved at e64): the destination is unchanged.
    auto vm = runSource(setup2(kA, kB) + "vmv.v.i v7, 3\nvwredsumu.vs v7, v1, v2\n");
    EXPECT_EQ(lanes64(*vm, 7), (Lanes{3, 3}));
}

// ---------------------------------------------------------------------------
// custom image instructions at SEW = 64
// ---------------------------------------------------------------------------

TEST(RvssE64, Vabd)
{
    auto vm = runSource(setup2(kA, kB) + "vabd v3, v1, v2\n");
    Lanes e;
    for (int i = 0; i < 2; ++i)
        e.push_back(kA[i] > kB[i] ? kA[i] - kB[i] : kB[i] - kA[i]);
    EXPECT_EQ(lanes64(*vm, 3), e);
}

TEST(RvssE64, VsadWrapsModulo2Pow64)
{
    auto vm = runSource(setup2(kA, kB) + "vsad x10, v1, v2\n");
    uint64_t sum = 0;
    for (int i = 0; i < 2; ++i)
        sum += kA[i] > kB[i] ? kA[i] - kB[i] : kB[i] - kA[i];
    EXPECT_EQ(gpr(*vm, 10), sum);
}

TEST(RvssE64, VsadSmallValuesExact)
{
    auto vm = runSource(setup2({100, 7}, {40, 20}) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 73u);
}

TEST(RvssE64, VgradmagSaturatesAtUnsigned64)
{
    // |INT64_MIN| + |INT64_MAX| = 2^64 - 1 (exactly representable); |INT64_MIN| + |INT64_MIN| saturates
    auto vm = runSource(setup2({0x8000000000000000ULL, 0x8000000000000000ULL},
                               {0x7FFFFFFFFFFFFFFFULL, 0x8000000000000000ULL}) +
                        "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes64(*vm, 3), (Lanes{0xFFFFFFFFFFFFFFFFULL, 0xFFFFFFFFFFFFFFFFULL}));
}

TEST(RvssE64, VgradmagTypicalValues)
{
    auto vm = runSource(setup2({static_cast<uint64_t>(-30), 400}, {static_cast<uint64_t>(-12), 5}) +
                        "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes64(*vm, 3), (Lanes{42, 405}));
}

TEST(RvssE64, Vrgb2yMatchesFormula)
{
    // v1,v2,v3 hold R,G,B planes
    const Lanes r = {255, 0xFFFFFFFFFFFFFFFFULL};
    const Lanes g = {10, 0xFFFFFFFFFFFFFFFFULL};
    const Lanes b = {200, 0xFFFFFFFFFFFFFFFFULL};
    auto vm = runSource(vset64(2) + storeArray64(0x10000, r) + storeArray64(0x10100, g) +
                        storeArray64(0x10200, b) + loadVec64(1, 0x10000) + loadVec64(2, 0x10100) +
                        loadVec64(3, 0x10200) + "vrgb2y v4, v1\n");
    // element 0: small values; element 1: all-ones inputs use the 128-bit intermediate and give 2^64-1
    EXPECT_EQ(lanes64(*vm, 4), (Lanes{(77 * 255 + 150 * 10 + 29 * 200) >> 8, 0xFFFFFFFFFFFFFFFFULL}));
}

TEST(RvssE64, Vconv3SmoothingKernel)
{
    // kernel (1,2,1) >> 2, packed as 0x02010201 ; pixels (100, 200): zero padding at both ends
    auto vm = runSource(setup2({100, 200}, {0, 0}) + "li x10, 0x02010201\nvconv3 v3, v1, x10\n");
    // y0 = (0*1 + 100*2 + 200*1) >> 2 = 100 ; y1 = (100*1 + 200*2 + 0) >> 2 = 125
    EXPECT_EQ(lanes64(*vm, 3), (Lanes{100, 125}));
}

TEST(RvssE64, Vconv3ClampsToZeroAndMax)
{
    // negative kernel on positive pixels clamps to 0; huge pixels with gain clamp to 2^64-1
    auto vm = runSource(setup2({1000, 2000}, {0xFFFFFFFFFFFFFFFFULL, 0xFFFFFFFFFFFFFFFFULL}) +
                        "li x10, 0x00FFFFFF\nvconv3 v3, v1, x10\n"  // (-1,-1,-1) >> 0
                        "li x11, 0x00010101\nvconv3 v4, v2, x11\n"); // (1,1,1) >> 0
    EXPECT_EQ(lanes64(*vm, 3), (Lanes{0, 0}));
    EXPECT_EQ(lanes64(*vm, 4), (Lanes{0xFFFFFFFFFFFFFFFFULL, 0xFFFFFFFFFFFFFFFFULL}));
}

TEST(RvssE64, CustomResultFeedsStandardInstruction)
{
    // custom instruction results feed standard ones (vabd -> vadd)
    auto vm = runSource(setup2(kC, {5, 6}) + "vabd v3, v1, v2\nvadd.vv v4, v3, v2\n");
    EXPECT_EQ(lanes64(*vm, 4), (Lanes{kC[0] - 5 + 5, kC[1] - 6 + 6}));
}

TEST(RvssE64, AssemblerAcceptsE64MemoryMnemonics)
{
    // the assembler accepts the new mnemonics and produces a program of the expected size
    Kites::setupVmStateDirectory();
    std::istringstream stream("vle64.v v1, (x5)\nvse64.v v1, (x5)\n");
    Kites::AssembledProgram program = Kites::assemble(stream);
    EXPECT_EQ(program.text_buffer.size(), 2u);
}
