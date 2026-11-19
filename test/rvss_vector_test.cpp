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

// Tests for the RVV subset (vsetvli, vle/vse, vadd ... vwredsumu) and the five
// custom image instructions (vabd, vsad, vgradmag, vrgb2y, vconv3) on the
// single-cycle processor. VLEN = 128, LMUL = 1, unmasked.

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

// Assembly that writes `values` (each `bytes` wide) to memory at `base` using x20 as scratch.
std::string storeArray(uint64_t base, const Lanes &values, int bytes)
{
    const char *store = bytes == 1 ? "sb" : bytes == 2 ? "sh" : "sw";
    std::ostringstream out;
    out << "li x19, " << base << "\n";
    for (size_t i = 0; i < values.size(); ++i)
    {
        out << "li x20, " << static_cast<int64_t>(values[i]) << "\n"
            << store << " x20, " << i * bytes << "(x19)\n";
    }
    return out.str();
}

// Assembly that loads memory at `base` into vector register `vreg` at the given SEW.
std::string loadVec(int vreg, uint64_t base, int bytes)
{
    std::ostringstream out;
    out << "li x19, " << base << "\n"
        << "vle" << bytes * 8 << ".v v" << vreg << ", (x19)\n";
    return out.str();
}

std::string vset(int vl, int sew)
{
    return "li x5, " + std::to_string(vl) + "\nvsetvli x6, x5, e" + std::to_string(sew) + ", m1\n";
}

// Reads the first `count` lanes of a vector register at the given SEW (bytes).
Lanes lanes(const Kites::RVSSProcessor &vm, int vreg, int bytes, int count)
{
    const std::array<uint8_t, 16> v = vm.registers_.ReadVpr(vreg);
    Lanes out;
    for (int i = 0; i < count; ++i)
    {
        uint64_t x = 0;
        for (int b = bytes - 1; b >= 0; --b)
            x = (x << 8) | v[i * bytes + b];
        out.push_back(x);
    }
    return out;
}

uint64_t gpr(const Kites::RVSSProcessor &vm, int i) { return vm.registers_.ReadGpr(i); }

} // namespace

// ---------------------------------------------------------------------------
// vsetvli
// ---------------------------------------------------------------------------

TEST(RvssVector, VsetvliComputesVl)
{
    auto vm = runSource("li x5, 100\n"
                        "vsetvli x10, x5, e8, m1\n"
                        "vsetvli x11, x5, e16, m1\n"
                        "vsetvli x12, x5, e32, m1\n"
                        "li x5, 3\n"
                        "vsetvli x13, x5, e32, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 16u);
    EXPECT_EQ(gpr(*vm, 11), 8u);
    EXPECT_EQ(gpr(*vm, 12), 4u);
    EXPECT_EQ(gpr(*vm, 13), 3u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 3u); // vl
}

// ---------------------------------------------------------------------------
// vadd / vsub
// ---------------------------------------------------------------------------

TEST(RvssVector, VaddVsubE32)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1, 2, 3, 4}, 4) + storeArray(0x1100, {10, 20, 30, 40}, 4) +
                        loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) +
                        "vadd.vv v3, v1, v2\n"
                        "vsub.vv v4, v2, v1\n"
                        "vsub.vv v5, v1, v2\n"
                        "vadd.v v6, v1, v2\n"); // old spelling still accepted
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{11, 22, 33, 44}));
    EXPECT_EQ(lanes(*vm, 4, 4, 4), (Lanes{9, 18, 27, 36}));
    EXPECT_EQ(lanes(*vm, 5, 4, 4), (Lanes{0xFFFFFFF7, 0xFFFFFFEE, 0xFFFFFFE5, 0xFFFFFFDC}));
    EXPECT_EQ(lanes(*vm, 6, 4, 4), (Lanes{11, 22, 33, 44}));
}

TEST(RvssVector, VaddWrapsAtE8)
{
    auto vm = runSource(vset(2, 8) + storeArray(0x1000, {200, 255}, 1) + storeArray(0x1100, {100, 1}, 1) +
                        loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 2), (Lanes{44, 0})); // 300 mod 256, 256 mod 256
}

// ---------------------------------------------------------------------------
// vmin / vmax / vmaxu
// ---------------------------------------------------------------------------

TEST(RvssVector, MinMaxSignedAndUnsignedE8)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {0x80, 5, 0xFF, 1}, 1) +
                        storeArray(0x1100, {1, 0x80, 0xFE, 1}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) +
                        "vmin.vv v3, v1, v2\n"
                        "vmax.vv v4, v1, v2\n"
                        "vmaxu.vv v5, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 4), (Lanes{0x80, 0x80, 0xFE, 1}));
    EXPECT_EQ(lanes(*vm, 4, 1, 4), (Lanes{1, 5, 0xFF, 1}));
    EXPECT_EQ(lanes(*vm, 5, 1, 4), (Lanes{0x80, 0x80, 0xFF, 1}));
}

// ---------------------------------------------------------------------------
// vrsub.vx, vsrl.vi, vmul.vx, vmacc.vx
// ---------------------------------------------------------------------------

TEST(RvssVector, VrsubVmulVmaccE32)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1, 2, 3, 4}, 4) + loadVec(1, 0x1000, 4) +
                        "li x7, 10\n"
                        "vrsub.vx v3, v1, x7\n"  // x - v1
                        "vmul.vx v4, v1, x7\n"   // v1 * x
                        "vmv.v.i v5, 1\n"
                        "vmacc.vx v5, x7, v1\n"); // v5 += x * v1
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{9, 8, 7, 6}));
    EXPECT_EQ(lanes(*vm, 4, 4, 4), (Lanes{10, 20, 30, 40}));
    EXPECT_EQ(lanes(*vm, 5, 4, 4), (Lanes{11, 21, 31, 41}));
}

TEST(RvssVector, VsrlLogicalAndShiftModuloSew)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {0xF0, 0x80, 0x01, 0xFF}, 1) + loadVec(1, 0x1000, 1) +
                        "vsrl.vi v2, v1, 4\n"
                        "vsrl.vi v3, v1, 9\n"); // 9 mod 8 = 1
    EXPECT_EQ(lanes(*vm, 2, 1, 4), (Lanes{0x0F, 0x08, 0x00, 0x0F}));
    EXPECT_EQ(lanes(*vm, 3, 1, 4), (Lanes{0x78, 0x40, 0x00, 0x7F}));
}

// ---------------------------------------------------------------------------
// vmv.v.i / vmv.x.s
// ---------------------------------------------------------------------------

TEST(RvssVector, VmvImmediateAndMoveToScalar)
{
    auto vm = runSource(vset(8, 16) + "vmv.v.i v1, -3\n" "vmv.v.i v2, 7\n" "vmv.x.s x8, v1\n" "vmv.x.s x9, v2\n");
    EXPECT_EQ(lanes(*vm, 1, 2, 8), Lanes(8, 0xFFFD));
    EXPECT_EQ(lanes(*vm, 2, 2, 8), Lanes(8, 7));
    EXPECT_EQ(gpr(*vm, 8), 0xFFFFFFFFFFFFFFFDull); // sign-extended
    EXPECT_EQ(gpr(*vm, 9), 7u);
}

TEST(RvssVector, TailElementsAreUndisturbed)
{
    auto vm = runSource(vset(4, 32) + "vmv.v.i v3, 9\n" + vset(2, 32) + "vmv.v.i v3, 1\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{1, 1, 9, 9}));
}

// ---------------------------------------------------------------------------
// vwredsumu.vs
// ---------------------------------------------------------------------------

TEST(RvssVector, VwredsumuWidensTheSum)
{
    auto vm = runSource(vset(3, 8) + storeArray(0x1000, {200, 100, 50, 77}, 1) + storeArray(0x1100, {1, 0}, 1) +
                        loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vwredsumu.vs v3, v1, v2\n");
    // vs1[0] + 200 + 100 + 50 (only vl = 3 elements), held in a 16-bit lane.
    EXPECT_EQ(lanes(*vm, 3, 2, 1), (Lanes{351}));
}

TEST(RvssVector, VwredsumuWithZeroVlDoesNothing)
{
    auto vm = runSource(vset(4, 8) + "vmv.v.i v3, 5\n" + "li x5, 0\nvsetvli x6, x5, e8, m1\n" +
                        "vwredsumu.vs v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 4), Lanes(4, 5));
}

// ---------------------------------------------------------------------------
// vle / vse
// ---------------------------------------------------------------------------

TEST(RvssVector, LoadStoreStoresOnlyVlElements)
{
    Lanes data;
    for (int i = 0; i < 16; ++i)
        data.push_back(i + 1);
    auto vm = runSource(storeArray(0x1000, data, 1) + vset(5, 8) + loadVec(1, 0x1000, 1) +
                        "li x19, 8192\n"
                        "vse8.v v1, (x19)\n");
    for (int i = 0; i < 5; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), i + 1);
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2005)), 0);
}

TEST(RvssVector, LoadStoreRoundTrip16And32)
{
    auto vm = runSource(storeArray(0x1000, {0x1234, 0xABCD, 7, 0xFFFF}, 2) + vset(4, 16) + loadVec(1, 0x1000, 2) +
                        "li x19, 8192\nvse16.v v1, (x19)\n" + storeArray(0x1100, {100000, 2, 3, 4}, 4) + vset(4, 32) +
                        loadVec(2, 0x1100, 4) + "li x19, 8448\nvse32.v v2, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 2, 4), (Lanes{0x1234, 0xABCD, 7, 0xFFFF}));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000)), 0x34);
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2001)), 0x12);
    EXPECT_EQ(lanes(*vm, 2, 4, 4), (Lanes{100000, 2, 3, 4}));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2100)), 100000 & 0xFF);
}

// ---------------------------------------------------------------------------
// custom image instructions
// ---------------------------------------------------------------------------

TEST(RvssVectorCustom, VabdIsUnsignedAbsoluteDifference)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {10, 200, 0, 255}, 1) + storeArray(0x1100, {20, 100, 0, 1}, 1) +
                        loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vabd v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 4), (Lanes{10, 100, 0, 254}));
}

TEST(RvssVectorCustom, VsadSumsAbsoluteDifferencesIntoScalar)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {10, 200, 0, 255}, 1) + storeArray(0x1100, {20, 100, 0, 1}, 1) +
                        loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 364u); // 10 + 100 + 0 + 254
}

TEST(RvssVectorCustom, VsadWithZeroVlIsZero)
{
    auto vm = runSource("li x10, 99\nli x5, 0\nvsetvli x6, x5, e8, m1\nvsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 0u);
}

TEST(RvssVectorCustom, VgradmagSaturatesUnsigned)
{
    // gx = {-128, 3, 0, 127, -100}, gy = {-128, -4, 0, 127, -100}
    auto vm = runSource(vset(5, 8) + storeArray(0x1000, {0x80, 3, 0, 127, 0x9C}, 1) + storeArray(0x1100, {0x80, 0xFC, 0, 127, 0x9C}, 1) +
                        loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 5), (Lanes{255, 7, 0, 254, 200})); // 128 + 128 = 256 saturates to 255
}

TEST(RvssVectorCustom, Vrgb2yComputesLuma)
{
    // R in v2, G in v3, B in v4: (77R + 150G + 29B) >> 8
    auto vm = runSource(vset(2, 8) + storeArray(0x1000, {255, 10}, 1) + storeArray(0x1100, {255, 20}, 1) +
                        storeArray(0x1200, {255, 30}, 1) + loadVec(2, 0x1000, 1) + loadVec(3, 0x1100, 1) +
                        loadVec(4, 0x1200, 1) + "vrgb2y v5, v2\n");
    EXPECT_EQ(lanes(*vm, 5, 1, 2), (Lanes{255, 18}));
}

TEST(RvssVectorCustom, Vconv3ThreeTapConvolution)
{
    // coefficients 1,2,1, shift 2; zero padding outside [0, vl)
    const int64_t packed = 1 | (2 << 8) | (1 << 16) | (2 << 24);
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {1, 2, 3, 4}, 1) + loadVec(1, 0x1000, 1) + "li x7, " +
                        std::to_string(packed) + "\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 4), (Lanes{1, 2, 3, 2}));
}

TEST(RvssVectorCustom, Vconv3ClampsNegativeToZero)
{
    // coefficients -1,0,0 shift 0: y[i] = -x[i-1] -> negative -> clamped to 0
    const int64_t packed = 0xFF;
    auto vm = runSource(vset(3, 8) + storeArray(0x1000, {5, 6, 7}, 1) + loadVec(1, 0x1000, 1) + "li x7, " +
                        std::to_string(packed) + "\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 3), (Lanes{0, 0, 0}));
}

// ---------------------------------------------------------------------------
// scalar regression: negative I-type immediates must stay signed
// ---------------------------------------------------------------------------

TEST(RvssVector, NegativeImmediatesAreSignExtended)
{
    auto vm = runSource("addi x5, x0, -3\n"
                        "li x6, 100\n"
                        "addi x7, x6, -1\n");
    EXPECT_EQ(gpr(*vm, 5), 0xFFFFFFFFFFFFFFFDull);
    EXPECT_EQ(gpr(*vm, 7), 99u);
}
