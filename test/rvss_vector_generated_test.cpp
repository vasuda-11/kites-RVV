// Generated test cases for the RVV subset and the custom image instructions on RVSS.
// Expected values come from an independent reference model (Python), not from the
// simulator, so a mismatch means the simulator disagrees with the instruction definition.
//
// Conventions: VLEN = 128, LMUL = 1, unmasked, tail undisturbed (tails are zero here
// because every register starts at zero). Data values avoid 0x7FFFF800..0x7FFFFFFF because
// the assembler's `li` pseudo-instruction mis-expands that range on 64-bit registers.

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

std::string storeArray(uint64_t base, const std::vector<int64_t> &values, int bytes)
{
    const char *store = bytes == 1 ? "sb" : bytes == 2 ? "sh" : "sw";
    std::ostringstream out;
    out << "li x19, " << base << "\n";
    for (size_t i = 0; i < values.size(); ++i)
        out << "li x20, " << values[i] << "\n" << store << " x20, " << i * bytes << "(x19)\n";
    return out.str();
}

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

TEST(RvssVectorGen, vadd_vv_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {30, 81, 128, 243, 131, 165, 220, 243, 26, 226, 57, 229, 153, 159, 142, 107}, 1) + storeArray(0x1100, {200, 146, 140, 215, 187, 198, 196, 125, 192, 197, 150, 112, 61, 0, 157, 20}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{230, 227, 12, 202, 62, 107, 160, 112, 218, 167, 207, 85, 214, 159, 43, 127}));
}

TEST(RvssVectorGen, vadd_vv_e8_vl5_rnd)
{
    auto vm = runSource(vset(5, 8) + storeArray(0x1000, {28, 73, 209, 25, 115}, 1) + storeArray(0x1100, {2, 208, 228, 175, 125}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{30, 25, 181, 200, 240, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vadd_vv_e8_vl16_edge)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {0, 1, 255, 128, 127, 2, 254, 3, 0, 1, 255, 128, 127, 2, 254, 3}, 1) + storeArray(0x1100, {3, 254, 2, 127, 128, 255, 1, 0, 3, 254, 2, 127, 128, 255, 1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{3, 255, 1, 255, 255, 1, 255, 3, 3, 255, 1, 255, 255, 1, 255, 3}));
}

TEST(RvssVectorGen, vadd_vv_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {44524, 20593, 13777, 26032, 16483, 22784, 64219, 65464}, 2) + storeArray(0x1100, {60903, 23372, 52765, 24664, 65513, 48887, 33658, 41793}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{39891, 43965, 1006, 50696, 16460, 6135, 32341, 41721}));
}

TEST(RvssVectorGen, vadd_vv_e16_vl3_edge)
{
    auto vm = runSource(vset(3, 16) + storeArray(0x1000, {0, 1, 65535}, 2) + storeArray(0x1100, {65535, 1, 0}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{65535, 2, 65535, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vadd_vv_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {327791474, -1189224999, 1461983573, 385108097}, 4) + storeArray(0x1100, {-1900735473, -1983996900, 1254653888, 1235240924}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{2722023297, 1121745397, 2716637461, 1620349021}));
}

TEST(RvssVectorGen, vadd_vv_e32_vl2_edge)
{
    auto vm = runSource(vset(2, 32) + storeArray(0x1000, {0, 1}, 4) + storeArray(0x1100, {1, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vadd.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{1, 1, 0, 0}));
}

TEST(RvssVectorGen, vsub_vv_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {117, 36, 224, 165, 180, 183, 147, 79, 6, 217, 181, 94, 93, 118, 108, 23}, 1) + storeArray(0x1100, {102, 228, 149, 141, 127, 222, 29, 108, 129, 205, 192, 221, 153, 224, 125, 101}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vsub.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{15, 64, 75, 24, 53, 217, 118, 227, 133, 12, 245, 129, 196, 150, 239, 178}));
}

TEST(RvssVectorGen, vsub_vv_e8_vl5_rnd)
{
    auto vm = runSource(vset(5, 8) + storeArray(0x1000, {234, 134, 66, 216, 107}, 1) + storeArray(0x1100, {144, 237, 251, 122, 131}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vsub.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{90, 153, 71, 94, 232, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vsub_vv_e8_vl16_edge)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {0, 1, 255, 128, 127, 2, 254, 3, 0, 1, 255, 128, 127, 2, 254, 3}, 1) + storeArray(0x1100, {3, 254, 2, 127, 128, 255, 1, 0, 3, 254, 2, 127, 128, 255, 1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vsub.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{253, 3, 253, 1, 255, 3, 253, 3, 253, 3, 253, 1, 255, 3, 253, 3}));
}

TEST(RvssVectorGen, vsub_vv_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {33946, 52767, 1663, 37717, 14714, 50189, 8454, 53617}, 2) + storeArray(0x1100, {3203, 63093, 46180, 34289, 58118, 43940, 6722, 47009}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vsub.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{30743, 55210, 21019, 3428, 22132, 6249, 1732, 6608}));
}

TEST(RvssVectorGen, vsub_vv_e16_vl3_edge)
{
    auto vm = runSource(vset(3, 16) + storeArray(0x1000, {0, 1, 65535}, 2) + storeArray(0x1100, {65535, 1, 0}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vsub.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{1, 0, 65535, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vsub_vv_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {-1622167509, 1844299882, 2018807828, 611657276}, 4) + storeArray(0x1100, {2070660038, -496901302, 983235129, -645839527}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vsub.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{602139749, 2341201184, 1035572699, 1257496803}));
}

TEST(RvssVectorGen, vsub_vv_e32_vl2_edge)
{
    auto vm = runSource(vset(2, 32) + storeArray(0x1000, {0, 1}, 4) + storeArray(0x1100, {1, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vsub.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{4294967295, 1, 0, 0}));
}

TEST(RvssVectorGen, vmin_vv_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {226, 31, 160, 179, 116, 172, 120, 182, 237, 245, 252, 250, 139, 64, 143, 102}, 1) + storeArray(0x1100, {171, 255, 78, 140, 204, 165, 128, 178, 122, 206, 226, 102, 110, 51, 75, 212}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vmin.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{171, 255, 160, 140, 204, 165, 128, 178, 237, 206, 226, 250, 139, 51, 143, 212}));
}

TEST(RvssVectorGen, vmax_vv_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {68, 2, 8, 38, 167, 225, 152, 245, 117, 205, 133, 237, 125, 92, 235, 51}, 1) + storeArray(0x1100, {66, 177, 124, 119, 130, 196, 211, 127, 206, 111, 142, 169, 232, 8, 212, 74}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vmax.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{68, 2, 124, 119, 167, 225, 211, 127, 117, 111, 142, 237, 125, 92, 235, 74}));
}

TEST(RvssVectorGen, vmaxu_vv_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {81, 117, 234, 207, 25, 112, 176, 183, 200, 246, 131, 66, 115, 236, 247, 46}, 1) + storeArray(0x1100, {247, 108, 215, 186, 122, 240, 16, 166, 68, 231, 127, 94, 24, 49, 191, 219}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vmaxu.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{247, 117, 234, 207, 122, 240, 176, 183, 200, 246, 131, 94, 115, 236, 247, 219}));
}

TEST(RvssVectorGen, vmin_vv_e8_vl7_edge)
{
    auto vm = runSource(vset(7, 8) + storeArray(0x1000, {0, 1, 255, 128, 127, 2, 254}, 1) + storeArray(0x1100, {254, 2, 127, 128, 255, 1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vmin.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{254, 1, 255, 128, 255, 1, 254, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmax_vv_e8_vl7_edge)
{
    auto vm = runSource(vset(7, 8) + storeArray(0x1000, {0, 1, 255, 128, 127, 2, 254}, 1) + storeArray(0x1100, {254, 2, 127, 128, 255, 1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vmax.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{0, 2, 127, 128, 127, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmaxu_vv_e8_vl7_edge)
{
    auto vm = runSource(vset(7, 8) + storeArray(0x1000, {0, 1, 255, 128, 127, 2, 254}, 1) + storeArray(0x1100, {254, 2, 127, 128, 255, 1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vmaxu.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{254, 2, 255, 128, 255, 2, 254, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmin_vv_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {26955, 9591, 29451, 60062, 919, 6040, 14, 29571}, 2) + storeArray(0x1100, {38052, 35821, 61091, 54811, 5443, 39985, 52020, 13028}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vmin.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{38052, 35821, 61091, 54811, 919, 39985, 52020, 13028}));
}

TEST(RvssVectorGen, vmax_vv_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {16242, 7917, 40702, 2926, 49273, 35812, 62676, 17598}, 2) + storeArray(0x1100, {43809, 49654, 41642, 23412, 10142, 336, 20541, 43554}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vmax.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{16242, 7917, 41642, 23412, 10142, 336, 20541, 17598}));
}

TEST(RvssVectorGen, vmaxu_vv_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {38211, 37636, 50431, 60699, 62254, 56406, 32242, 45203}, 2) + storeArray(0x1100, {47216, 61440, 8838, 35769, 14609, 30997, 38530, 8599}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vmaxu.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{47216, 61440, 50431, 60699, 62254, 56406, 38530, 45203}));
}

TEST(RvssVectorGen, vmin_vv_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {-179196931, -1725990967, -532602600, -1320503063}, 4) + storeArray(0x1100, {-2127205435, 1248461747, 362637880, 1794346860}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vmin.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{2167761861, 2568976329, 3762364696, 2974464233}));
}

TEST(RvssVectorGen, vmax_vv_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {-1423545983, 687716653, -278932708, 581307204}, 4) + storeArray(0x1100, {-930126890, -934537084, -365002893, -1777991088}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vmax.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{3364840406, 687716653, 4016034588, 581307204}));
}

TEST(RvssVectorGen, vmaxu_vv_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1314278591, -2114404278, 1769694667, 1676786620}, 4) + storeArray(0x1100, {-824655228, 637958556, -2061451508, -829324792}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vmaxu.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{3470312068, 2180563018, 2233515788, 3465642504}));
}

TEST(RvssVectorGen, vmin_vv_e32_vl3_edge)
{
    auto vm = runSource(vset(3, 32) + storeArray(0x1000, {0, 1, -1}, 4) + storeArray(0x1100, {-1, 1, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vmin.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{4294967295, 1, 4294967295, 0}));
}

TEST(RvssVectorGen, vmax_vv_e32_vl3_edge)
{
    auto vm = runSource(vset(3, 32) + storeArray(0x1000, {0, 1, -1}, 4) + storeArray(0x1100, {-1, 1, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vmax.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{0, 1, 0, 0}));
}

TEST(RvssVectorGen, vmaxu_vv_e32_vl3_edge)
{
    auto vm = runSource(vset(3, 32) + storeArray(0x1000, {0, 1, -1}, 4) + storeArray(0x1100, {-1, 1, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vmaxu.vv v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{4294967295, 1, 4294967295, 0}));
}

TEST(RvssVectorGen, vabd_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {50, 96, 3, 245, 27, 99, 227, 18, 13, 213, 88, 165, 90, 239, 197, 241}, 1) + storeArray(0x1100, {6, 6, 130, 121, 83, 174, 77, 115, 83, 233, 31, 127, 242, 119, 146, 158}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vabd v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{44, 90, 127, 124, 56, 75, 150, 97, 70, 20, 57, 38, 152, 120, 51, 83}));
}

TEST(RvssVectorGen, vabd_e8_vl4_edge)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {0, 1, 255, 128}, 1) + storeArray(0x1100, {128, 255, 1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vabd v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{128, 254, 254, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vabd_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {52752, 11189, 10085, 38748, 34053, 13565, 28416, 40851}, 2) + storeArray(0x1100, {22047, 30069, 39204, 15291, 44466, 46588, 4555, 35871}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vabd v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{30705, 18880, 29119, 23457, 10413, 33023, 23861, 4980}));
}

TEST(RvssVectorGen, vabd_e16_vl5_edge)
{
    auto vm = runSource(vset(5, 16) + storeArray(0x1000, {0, 1, 65535, 32768, 32767}, 2) + storeArray(0x1100, {32767, 32768, 65535, 1, 0}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vabd v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{32767, 32767, 0, 32767, 32767, 0, 0, 0}));
}

TEST(RvssVectorGen, vabd_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1714366571, 146684679, 839640056, -1515133658}, 4) + storeArray(0x1100, {-337346269, 744592332, 194289684, -1510837223}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vabd v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{2243254456, 597907653, 645350372, 4296435}));
}

TEST(RvssVectorGen, vabd_e32_vl2_edge)
{
    auto vm = runSource(vset(2, 32) + storeArray(0x1000, {0, 1}, 4) + storeArray(0x1100, {1, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vabd v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{1, 1, 0, 0}));
}

TEST(RvssVectorGen, vgradmag_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {139, 238, 214, 12, 115, 222, 193, 164, 48, 123, 182, 173, 224, 5, 33, 165}, 1) + storeArray(0x1100, {135, 55, 201, 225, 132, 229, 244, 35, 41, 169, 216, 47, 99, 69, 108, 136}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{238, 73, 97, 43, 239, 61, 75, 127, 89, 210, 114, 130, 131, 74, 141, 211}));
}

TEST(RvssVectorGen, vgradmag_e8_vl4_edge)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {0, 1, 255, 128}, 1) + storeArray(0x1100, {128, 255, 1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{128, 2, 2, 128, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vgradmag_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {27137, 56888, 5154, 25112, 19982, 12268, 22548, 11448}, 2) + storeArray(0x1100, {17265, 30403, 32610, 65486, 51134, 53411, 27245, 18852}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{44402, 39051, 37764, 25162, 34384, 24393, 49793, 30300}));
}

TEST(RvssVectorGen, vgradmag_e16_vl4_edge)
{
    auto vm = runSource(vset(4, 16) + storeArray(0x1000, {0, 1, 65535, 32768}, 2) + storeArray(0x1100, {32768, 65535, 1, 0}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{32768, 2, 2, 32768, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vgradmag_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {2008757844, 760047201, 1399254242, -2064439983}, 4) + storeArray(0x1100, {2070400934, 1909469009, 515849707, -2030437855}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{4079158778, 2669516210, 1915103949, 4094877838}));
}

TEST(RvssVectorGen, vgradmag_e32_vl3_edge)
{
    auto vm = runSource(vset(3, 32) + storeArray(0x1000, {0, 1, -1}, 4) + storeArray(0x1100, {-1, 1, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vgradmag v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{1, 2, 1, 0}));
}

TEST(RvssVectorGen, vrsub_vx_e8_vl16_x200)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {203, 134, 203, 70, 208, 24, 217, 54, 59, 1, 244, 23, 224, 116, 165, 84}, 1) + loadVec(1, 0x1000, 1) + "li x7, 200\nvrsub.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{253, 66, 253, 130, 248, 176, 239, 146, 141, 199, 212, 177, 232, 84, 35, 116}));
}

TEST(RvssVectorGen, vrsub_vx_e8_vl6_neg)
{
    auto vm = runSource(vset(6, 8) + storeArray(0x1000, {146, 202, 137, 55, 28, 158}, 1) + loadVec(1, 0x1000, 1) + "li x7, -7\nvrsub.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{103, 47, 112, 194, 221, 91, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vrsub_vx_e16_vl8_x300)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {14053, 37344, 19313, 36885, 17570, 43929, 36420, 8691}, 2) + loadVec(1, 0x1000, 2) + "li x7, 300\nvrsub.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{51783, 28492, 46523, 28951, 48266, 21907, 29416, 57145}));
}

TEST(RvssVectorGen, vrsub_vx_e16_vl4_neg1)
{
    auto vm = runSource(vset(4, 16) + storeArray(0x1000, {44862, 3960, 49749, 23347}, 2) + loadVec(1, 0x1000, 2) + "li x7, -1\nvrsub.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{20673, 61575, 15786, 42188, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vrsub_vx_e32_vl4_big)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {-1588766212, 456641031, -2119022178, 1346690908}, 4) + loadVec(1, 0x1000, 4) + "li x7, 100000\nvrsub.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{1588866212, 3838426265, 2119122178, 2948376388}));
}

TEST(RvssVectorGen, vmul_vx_e8_vl16_x200)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {74, 238, 80, 41, 66, 65, 16, 3, 105, 221, 229, 231, 198, 65, 106, 247}, 1) + loadVec(1, 0x1000, 1) + "li x7, 200\nvmul.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{208, 240, 128, 8, 144, 200, 128, 88, 8, 168, 232, 120, 176, 200, 208, 248}));
}

TEST(RvssVectorGen, vmul_vx_e8_vl6_neg)
{
    auto vm = runSource(vset(6, 8) + storeArray(0x1000, {199, 116, 155, 160, 167, 182}, 1) + loadVec(1, 0x1000, 1) + "li x7, -7\nvmul.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{143, 212, 195, 160, 111, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmul_vx_e16_vl8_x300)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {14131, 38932, 30321, 27926, 64167, 44297, 57567, 7827}, 2) + loadVec(1, 0x1000, 2) + "li x7, 300\nvmul.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{44996, 14192, 52332, 54728, 48052, 50828, 34132, 54340}));
}

TEST(RvssVectorGen, vmul_vx_e16_vl4_neg1)
{
    auto vm = runSource(vset(4, 16) + storeArray(0x1000, {25496, 19128, 62066, 53530}, 2) + loadVec(1, 0x1000, 2) + "li x7, -1\nvmul.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{40040, 46408, 3470, 12006, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmul_vx_e32_vl4_big)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1875789832, -522193143, 101633162, 1208736651}, 4) + loadVec(1, 0x1000, 4) + "li x7, 100000\nvmul.vx v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{581514496, 3193052064, 1423577664, 400488672}));
}

TEST(RvssVectorGen, vmacc_vx_e8_vl16_x200)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {245, 196, 204, 234, 31, 76, 196, 106, 81, 149, 231, 5, 138, 244, 87, 50}, 1) + loadVec(1, 0x1000, 1) + storeArray(0x1100, {143, 14, 184, 255, 28, 41, 158, 31, 30, 9, 32, 133, 90, 152, 165, 249}, 1) + loadVec(5, 0x1100, 1) + "li x7, 200\nvmacc.vx v5, x7, v1\n");
    EXPECT_EQ(lanes(*vm, 5, 1, 16), (Lanes{247, 46, 24, 207, 84, 137, 190, 239, 102, 113, 152, 109, 42, 56, 157, 9}));
}

TEST(RvssVectorGen, vmacc_vx_e8_vl6_neg)
{
    auto vm = runSource(vset(6, 8) + storeArray(0x1000, {167, 77, 7, 108, 148, 32}, 1) + loadVec(1, 0x1000, 1) + storeArray(0x1100, {91, 106, 98, 96, 61, 198}, 1) + loadVec(5, 0x1100, 1) + "li x7, -7\nvmacc.vx v5, x7, v1\n");
    EXPECT_EQ(lanes(*vm, 5, 1, 16), (Lanes{202, 79, 49, 108, 49, 230, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmacc_vx_e16_vl8_x300)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {27589, 43423, 14389, 50784, 8205, 12023, 35581, 1862}, 2) + loadVec(1, 0x1000, 2) + storeArray(0x1100, {43356, 47006, 61254, 35476, 44810, 36365, 26008, 58271}, 2) + loadVec(5, 0x1100, 2) + "li x7, 300\nvmacc.vx v5, x7, v1\n");
    EXPECT_EQ(lanes(*vm, 5, 2, 8), (Lanes{62520, 32242, 52578, 788, 15942, 38785, 17940, 27047}));
}

TEST(RvssVectorGen, vmacc_vx_e16_vl4_neg1)
{
    auto vm = runSource(vset(4, 16) + storeArray(0x1000, {16709, 51550, 9678, 14958}, 2) + loadVec(1, 0x1000, 2) + storeArray(0x1100, {1531, 1087, 18142, 35464}, 2) + loadVec(5, 0x1100, 2) + "li x7, -1\nvmacc.vx v5, x7, v1\n");
    EXPECT_EQ(lanes(*vm, 5, 2, 8), (Lanes{50358, 15073, 8464, 20506, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmacc_vx_e32_vl4_big)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {2056616305, 1794779953, 1133081580, -178331564}, 4) + loadVec(1, 0x1000, 4) + storeArray(0x1100, {1351818153, 595529184, -239539588, -1602977347}, 4) + loadVec(5, 0x1100, 4) + "li x7, 100000\nvmacc.vx v5, x7, v1\n");
    EXPECT_EQ(lanes(*vm, 5, 4, 4), (Lanes{2768316489, 497463936, 2386224636, 2239802941}));
}

TEST(RvssVectorGen, vsrl_vi_e8_vl16_imm3)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {151, 22, 214, 45, 141, 9, 166, 221, 246, 210, 131, 209, 67, 87, 162, 133}, 1) + loadVec(1, 0x1000, 1) + "vsrl.vi v3, v1, 3\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{18, 2, 26, 5, 17, 1, 20, 27, 30, 26, 16, 26, 8, 10, 20, 16}));
}

TEST(RvssVectorGen, vsrl_vi_e8_vl8_imm9)
{
    auto vm = runSource(vset(8, 8) + storeArray(0x1000, {193, 190, 81, 14, 168, 215, 2, 160}, 1) + loadVec(1, 0x1000, 1) + "vsrl.vi v3, v1, 9\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{96, 95, 40, 7, 84, 107, 1, 80, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vsrl_vi_e8_vl4_imm0)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {250, 62, 120, 14}, 1) + loadVec(1, 0x1000, 1) + "vsrl.vi v3, v1, 0\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{250, 62, 120, 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vsrl_vi_e16_vl8_imm7)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {63582, 14538, 44508, 33332, 56499, 9885, 60766, 48836}, 2) + loadVec(1, 0x1000, 2) + "vsrl.vi v3, v1, 7\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{496, 113, 347, 260, 441, 77, 474, 381}));
}

TEST(RvssVectorGen, vsrl_vi_e16_vl5_imm17)
{
    auto vm = runSource(vset(5, 16) + storeArray(0x1000, {59378, 57129, 26153, 46351, 63974}, 2) + loadVec(1, 0x1000, 2) + "vsrl.vi v3, v1, 17\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{29689, 28564, 13076, 23175, 31987, 0, 0, 0}));
}

TEST(RvssVectorGen, vsrl_vi_e32_vl4_imm31)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1545892581, -210453818, -901240000, 998634558}, 4) + loadVec(1, 0x1000, 4) + "vsrl.vi v3, v1, 31\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{0, 1, 1, 0}));
}

TEST(RvssVectorGen, vsrl_vi_e32_vl3_imm16)
{
    auto vm = runSource(vset(3, 32) + storeArray(0x1000, {-1882955615, -734214863, 1184388562}, 4) + loadVec(1, 0x1000, 4) + "vsrl.vi v3, v1, 16\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{36804, 54332, 18072, 0}));
}

TEST(RvssVectorGen, vmv_v_i_e8_vl16_m16)
{
    auto vm = runSource(vset(16, 8) + "vmv.v.i v3, -16\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240}));
}

TEST(RvssVectorGen, vmv_v_i_e8_vl5_p15)
{
    auto vm = runSource(vset(5, 8) + "vmv.v.i v3, 15\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{15, 15, 15, 15, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmv_v_i_e16_vl8_m1)
{
    auto vm = runSource(vset(8, 16) + "vmv.v.i v3, -1\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{65535, 65535, 65535, 65535, 65535, 65535, 65535, 65535}));
}

TEST(RvssVectorGen, vmv_v_i_e16_vl3_p0)
{
    auto vm = runSource(vset(3, 16) + "vmv.v.i v3, 0\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmv_v_i_e32_vl4_m16)
{
    auto vm = runSource(vset(4, 32) + "vmv.v.i v3, -16\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{4294967280, 4294967280, 4294967280, 4294967280}));
}

TEST(RvssVectorGen, vmv_v_i_e32_vl4_p15)
{
    auto vm = runSource(vset(4, 32) + "vmv.v.i v3, 15\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{15, 15, 15, 15}));
}

TEST(RvssVectorGen, vmv_v_i_e32_vl2_m5)
{
    auto vm = runSource(vset(2, 32) + "vmv.v.i v3, -5\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{4294967291, 4294967291, 0, 0}));
}

TEST(RvssVectorGen, vmv_v_i_e8_vl1_p7)
{
    auto vm = runSource(vset(1, 8) + "vmv.v.i v3, 7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vmv_x_s_e8_vl4_h80)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {128, 87, 220, 51}, 1) + loadVec(1, 0x1000, 1) + "vmv.x.s x8, v1\n");
    EXPECT_EQ(gpr(*vm, 8), 18446744073709551488ull);
}

TEST(RvssVectorGen, vmv_x_s_e8_vl4_h7f)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {127, 95, 91, 117}, 1) + loadVec(1, 0x1000, 1) + "vmv.x.s x8, v1\n");
    EXPECT_EQ(gpr(*vm, 8), 127ull);
}

TEST(RvssVectorGen, vmv_x_s_e16_vl4_h8000)
{
    auto vm = runSource(vset(4, 16) + storeArray(0x1000, {32768, 41747, 29986, 35965}, 2) + loadVec(1, 0x1000, 2) + "vmv.x.s x8, v1\n");
    EXPECT_EQ(gpr(*vm, 8), 18446744073709518848ull);
}

TEST(RvssVectorGen, vmv_x_s_e16_vl2_h5)
{
    auto vm = runSource(vset(2, 16) + storeArray(0x1000, {5, 53178}, 2) + loadVec(1, 0x1000, 2) + "vmv.x.s x8, v1\n");
    EXPECT_EQ(gpr(*vm, 8), 5ull);
}

TEST(RvssVectorGen, vmv_x_s_e32_vl4_hfffffff0)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {-16, 2036083611, -442285960, -907831719}, 4) + loadVec(1, 0x1000, 4) + "vmv.x.s x8, v1\n");
    EXPECT_EQ(gpr(*vm, 8), 18446744073709551600ull);
}

TEST(RvssVectorGen, vmv_x_s_e32_vl4_h3e8)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1000, -1402721744, -1801396475, 1340861552}, 4) + loadVec(1, 0x1000, 4) + "vmv.x.s x8, v1\n");
    EXPECT_EQ(gpr(*vm, 8), 1000ull);
}

TEST(RvssVectorGen, vmv_x_s_e32_vl0_hfffffffe)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {-2, 1, 2, 3}, 4) + loadVec(1, 0x1000, 4) + "li x5, 0\nvsetvli x6, x5, e32, m1\n" + "vmv.x.s x8, v1\n");
    EXPECT_EQ(gpr(*vm, 8), 18446744073709551614ull);
}

TEST(RvssVectorGen, vsad_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {48, 40, 160, 105, 39, 124, 228, 1, 243, 90, 208, 244, 213, 133, 179, 104}, 1) + storeArray(0x1100, {203, 9, 163, 44, 21, 76, 95, 139, 187, 67, 35, 182, 189, 25, 255, 231}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 1236ull);
}

TEST(RvssVectorGen, vsad_e8_vl4_edge)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {0, 1, 255, 128}, 1) + storeArray(0x1100, {4, 136, 55, 217}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 428ull);
}

TEST(RvssVectorGen, vsad_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {55621, 45586, 38167, 20100, 37527, 2925, 62622, 25773}, 2) + storeArray(0x1100, {24941, 35322, 63120, 63641, 33855, 53218, 42208, 43369}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 201413ull);
}

TEST(RvssVectorGen, vsad_e16_vl3_edge)
{
    auto vm = runSource(vset(3, 16) + storeArray(0x1000, {0, 1, 65535}, 2) + storeArray(0x1100, {10357, 63252, 33342}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 105801ull);
}

TEST(RvssVectorGen, vsad_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {450634247, 367377426, 609422924, -1148577663}, 4) + storeArray(0x1100, {1671652020, 1432843807, -1943514089, 1122893737}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 6052010333ull);
}

TEST(RvssVectorGen, vsad_e32_vl2_edge)
{
    auto vm = runSource(vset(2, 32) + storeArray(0x1000, {0, 1}, 4) + storeArray(0x1100, {1333242809, 178621648}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 1511864456ull);
}

TEST(RvssVectorGen, vrgb2y_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {188, 151, 169, 201, 48, 41, 230, 74, 75, 138, 73, 91, 34, 249, 99, 48}, 1) + storeArray(0x1100, {249, 191, 161, 2, 216, 155, 165, 122, 240, 108, 91, 207, 197, 230, 198, 250}, 1) + storeArray(0x1200, {224, 255, 137, 43, 184, 132, 7, 45, 80, 138, 37, 41, 7, 227, 29, 131}, 1) + loadVec(2, 0x1000, 1) + loadVec(3, 0x1100, 1) + loadVec(4, 0x1200, 1) + "vrgb2y v5, v2\n");
    EXPECT_EQ(lanes(*vm, 5, 1, 16), (Lanes{227, 186, 160, 66, 161, 118, 166, 98, 172, 120, 79, 153, 126, 235, 149, 175}));
}

TEST(RvssVectorGen, vrgb2y_e8_vl4_edge)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {0, 1, 255, 128}, 1) + storeArray(0x1100, {170, 225, 180, 164}, 1) + storeArray(0x1200, {196, 0, 215, 95}, 1) + loadVec(2, 0x1000, 1) + loadVec(3, 0x1100, 1) + loadVec(4, 0x1200, 1) + "vrgb2y v5, v2\n");
    EXPECT_EQ(lanes(*vm, 5, 1, 16), (Lanes{121, 132, 206, 145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vrgb2y_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {4168, 24117, 19834, 14168, 34873, 10107, 39288, 39978}, 2) + storeArray(0x1100, {16263, 8291, 6964, 64555, 21383, 31756, 7038, 57276}, 2) + storeArray(0x1200, {54865, 47620, 4792, 24982, 17207, 40432, 19758, 42437}, 2) + loadVec(2, 0x1000, 2) + loadVec(3, 0x1100, 2) + loadVec(4, 0x1200, 2) + "vrgb2y v5, v2\n");
    EXPECT_EQ(lanes(*vm, 5, 2, 8), (Lanes{16997, 17506, 10589, 44916, 24967, 26227, 18179, 50392}));
}

TEST(RvssVectorGen, vrgb2y_e16_vl4_edge)
{
    auto vm = runSource(vset(4, 16) + storeArray(0x1000, {0, 1, 65535, 32768}, 2) + storeArray(0x1100, {7703, 22793, 31089, 59604}, 2) + storeArray(0x1200, {32686, 7925, 36411, 34009}, 2) + loadVec(2, 0x1000, 2) + loadVec(3, 0x1100, 2) + loadVec(4, 0x1200, 2) + "vrgb2y v5, v2\n");
    EXPECT_EQ(lanes(*vm, 5, 2, 8), (Lanes{8216, 14253, 42052, 48632, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vrgb2y_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1060972222, -735972029, 1540507578, -1359210954}, 4) + storeArray(0x1100, {-793364327, 1958220906, -353526231, -1781057763}, 4) + storeArray(0x1200, {1482274519, 354547282, 296502462, -948989684}, 4) + loadVec(2, 0x1000, 4) + loadVec(3, 0x1100, 4) + loadVec(4, 0x1200, 4) + "vrgb2y v5, v2\n");
    EXPECT_EQ(lanes(*vm, 5, 4, 4), (Lanes{2538754951, 2258037666, 2806382088, 2735050855}));
}

TEST(RvssVectorGen, vrgb2y_e32_vl2_edge)
{
    auto vm = runSource(vset(2, 32) + storeArray(0x1000, {0, 1}, 4) + storeArray(0x1100, {-105423600, 377385434}, 4) + storeArray(0x1200, {-822833958, 2125204819}, 4) + loadVec(2, 0x1000, 4) + loadVec(3, 0x1100, 4) + loadVec(4, 0x1200, 4) + "vrgb2y v5, v2\n");
    EXPECT_EQ(lanes(*vm, 5, 4, 4), (Lanes{2848138364, 461870136, 0, 0}));
}

TEST(RvssVectorGen, vconv3_e8_vl16_c1_2_1_sh2)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {199, 79, 67, 192, 169, 57, 43, 83, 110, 129, 143, 84, 82, 232, 229, 185}, 1) + loadVec(1, 0x1000, 1) + "li x7, 33620481\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{119, 106, 101, 155, 146, 81, 56, 79, 108, 127, 124, 98, 120, 193, 218, 149}));
}

TEST(RvssVectorGen, vconv3_e8_vl4_c10_10_10_sh0)
{
    auto vm = runSource(vset(4, 8) + storeArray(0x1000, {0, 1, 255, 128}, 1) + loadVec(1, 0x1000, 1) + "li x7, 657930\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{10, 255, 255, 255, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vconv3_e8_vl8_cm1_3_m1_sh1)
{
    auto vm = runSource(vset(8, 8) + storeArray(0x1000, {168, 219, 126, 103, 80, 45, 50, 206}, 1) + loadVec(1, 0x1000, 1) + "li x7, 33489919\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{142, 181, 28, 51, 46, 2, 0, 255, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vconv3_e16_vl8_c1_2_1_sh2)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {30343, 14429, 56716, 45164, 60276, 22842, 49730, 51588}, 2) + loadVec(1, 0x1000, 2) + "li x7, 33620481\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{18778, 28979, 43256, 51830, 47139, 38922, 43472, 38226}));
}

TEST(RvssVectorGen, vconv3_e16_vl5_cm2_5_m2_sh0)
{
    auto vm = runSource(vset(5, 16) + storeArray(0x1000, {22944, 26850, 54501, 52641, 38657}, 2) + loadVec(1, 0x1000, 2) + "li x7, 16647678\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 8), (Lanes{61020, 0, 65535, 65535, 65535, 0, 0, 0}));
}

TEST(RvssVectorGen, vconv3_e32_vl4_c1_2_1_sh2)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {800331, 446432, 323755, 926252}, 4) + loadVec(1, 0x1000, 4) + "li x7, 33620481\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{511773, 504237, 505048, 544064}));
}

TEST(RvssVectorGen, vconv3_e32_vl3_c3_m4_3_sh1)
{
    auto vm = runSource(vset(3, 32) + storeArray(0x1000, {267563, 904492, 561258}, 4) + loadVec(1, 0x1000, 4) + "li x7, 17038339\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 4), (Lanes{821612, 0, 234222, 0}));
}

TEST(RvssVectorGen, vconv3_e8_vl1_c1_1_1_sh0)
{
    auto vm = runSource(vset(1, 8) + storeArray(0x1000, {84}, 1) + loadVec(1, 0x1000, 1) + "li x7, 65793\nvconv3 v3, v1, x7\n");
    EXPECT_EQ(lanes(*vm, 3, 1, 16), (Lanes{84, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
}

TEST(RvssVectorGen, vwredsumu_e8_vl16_rnd)
{
    auto vm = runSource(vset(16, 8) + storeArray(0x1000, {213, 30, 81, 68, 215, 221, 113, 67, 37, 139, 160, 68, 59, 84, 248, 36}, 1) + storeArray(0x1100, {0, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vwredsumu.vs v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 1), (Lanes{1839}));
}

TEST(RvssVectorGen, vwredsumu_e8_vl3_edge)
{
    auto vm = runSource(vset(3, 8) + storeArray(0x1000, {0, 1, 255}, 1) + storeArray(0x1100, {1, 0}, 1) + loadVec(1, 0x1000, 1) + loadVec(2, 0x1100, 1) + "vwredsumu.vs v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 2, 1), (Lanes{257}));
}

TEST(RvssVectorGen, vwredsumu_e16_vl8_rnd)
{
    auto vm = runSource(vset(8, 16) + storeArray(0x1000, {36785, 50621, 8076, 17557, 19232, 37643, 30019, 41496}, 2) + storeArray(0x1100, {100, 0}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vwredsumu.vs v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 1), (Lanes{241529}));
}

TEST(RvssVectorGen, vwredsumu_e16_vl4_edge)
{
    auto vm = runSource(vset(4, 16) + storeArray(0x1000, {0, 1, 65535, 32768}, 2) + storeArray(0x1100, {0, 0}, 2) + loadVec(1, 0x1000, 2) + loadVec(2, 0x1100, 2) + "vwredsumu.vs v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 4, 1), (Lanes{98304}));
}

TEST(RvssVectorGen, vwredsumu_e32_vl4_rnd)
{
    auto vm = runSource(vset(4, 32) + storeArray(0x1000, {1723333516, 1715626004, 93290166, -1933877103}, 4) + storeArray(0x1100, {7, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vwredsumu.vs v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 8, 1), (Lanes{5893339886}));
}

TEST(RvssVectorGen, vwredsumu_e32_vl2_edge)
{
    auto vm = runSource(vset(2, 32) + storeArray(0x1000, {0, 1}, 4) + storeArray(0x1100, {0, 0}, 4) + loadVec(1, 0x1000, 4) + loadVec(2, 0x1100, 4) + "vwredsumu.vs v3, v1, v2\n");
    EXPECT_EQ(lanes(*vm, 3, 8, 1), (Lanes{1}));
}

TEST(RvssVectorGen, vsetvli_e8_avl0)
{
    auto vm = runSource("li x5, 0\nvsetvli x10, x5, e8, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 0u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 0u);
}

TEST(RvssVectorGen, vsetvli_e8_avl1)
{
    auto vm = runSource("li x5, 1\nvsetvli x10, x5, e8, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 1u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 1u);
}

TEST(RvssVectorGen, vsetvli_e8_avl3)
{
    auto vm = runSource("li x5, 3\nvsetvli x10, x5, e8, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 3u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 3u);
}

TEST(RvssVectorGen, vsetvli_e8_avl100)
{
    auto vm = runSource("li x5, 100\nvsetvli x10, x5, e8, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 16u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 16u);
}

TEST(RvssVectorGen, vsetvli_e16_avl0)
{
    auto vm = runSource("li x5, 0\nvsetvli x10, x5, e16, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 0u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 0u);
}

TEST(RvssVectorGen, vsetvli_e16_avl1)
{
    auto vm = runSource("li x5, 1\nvsetvli x10, x5, e16, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 1u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 1u);
}

TEST(RvssVectorGen, vsetvli_e16_avl3)
{
    auto vm = runSource("li x5, 3\nvsetvli x10, x5, e16, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 3u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 3u);
}

TEST(RvssVectorGen, vsetvli_e16_avl100)
{
    auto vm = runSource("li x5, 100\nvsetvli x10, x5, e16, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 8u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 8u);
}

TEST(RvssVectorGen, vsetvli_e32_avl0)
{
    auto vm = runSource("li x5, 0\nvsetvli x10, x5, e32, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 0u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 0u);
}

TEST(RvssVectorGen, vsetvli_e32_avl1)
{
    auto vm = runSource("li x5, 1\nvsetvli x10, x5, e32, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 1u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 1u);
}

TEST(RvssVectorGen, vsetvli_e32_avl3)
{
    auto vm = runSource("li x5, 3\nvsetvli x10, x5, e32, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 3u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 3u);
}

TEST(RvssVectorGen, vsetvli_e32_avl100)
{
    auto vm = runSource("li x5, 100\nvsetvli x10, x5, e32, m1\n");
    EXPECT_EQ(gpr(*vm, 10), 4u);
    EXPECT_EQ(vm->registers_.ReadCsr(0xC20), 4u);
}

TEST(RvssVectorGen, vle_vse_e8_vl1)
{
    auto vm = runSource(storeArray(0x1000, {183}, 1) + vset(1, 8) + loadVec(1, 0x1000, 1) + "li x19, 8192\nvse8.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 1, 16), (Lanes{183, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
    for (int i = 0; i < 1; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 1)), 0);
}

TEST(RvssVectorGen, vle_vse_e8_vl7)
{
    auto vm = runSource(storeArray(0x1000, {84, 172, 104, 86, 24, 173, 196}, 1) + vset(7, 8) + loadVec(1, 0x1000, 1) + "li x19, 8192\nvse8.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 1, 16), (Lanes{84, 172, 104, 86, 24, 173, 196, 0, 0, 0, 0, 0, 0, 0, 0, 0}));
    for (int i = 0; i < 7; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 7)), 0);
}

TEST(RvssVectorGen, vle_vse_e8_vl16)
{
    auto vm = runSource(storeArray(0x1000, {236, 126, 232, 173, 216, 162, 243, 215, 170, 195, 139, 132, 53, 108, 90, 165}, 1) + vset(16, 8) + loadVec(1, 0x1000, 1) + "li x19, 8192\nvse8.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 1, 16), (Lanes{236, 126, 232, 173, 216, 162, 243, 215, 170, 195, 139, 132, 53, 108, 90, 165}));
    for (int i = 0; i < 16; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 16)), 0);
}

TEST(RvssVectorGen, vle_vse_e16_vl1)
{
    auto vm = runSource(storeArray(0x1000, {21656}, 2) + vset(1, 16) + loadVec(1, 0x1000, 2) + "li x19, 8192\nvse16.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 2, 8), (Lanes{21656, 0, 0, 0, 0, 0, 0, 0}));
    for (int i = 0; i < 2; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 2)), 0);
}

TEST(RvssVectorGen, vle_vse_e16_vl3)
{
    auto vm = runSource(storeArray(0x1000, {3934, 60482, 26198}, 2) + vset(3, 16) + loadVec(1, 0x1000, 2) + "li x19, 8192\nvse16.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 2, 8), (Lanes{3934, 60482, 26198, 0, 0, 0, 0, 0}));
    for (int i = 0; i < 6; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 6)), 0);
}

TEST(RvssVectorGen, vle_vse_e16_vl8)
{
    auto vm = runSource(storeArray(0x1000, {47476, 11335, 689, 17501, 36629, 45986, 16526, 8558}, 2) + vset(8, 16) + loadVec(1, 0x1000, 2) + "li x19, 8192\nvse16.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 2, 8), (Lanes{47476, 11335, 689, 17501, 36629, 45986, 16526, 8558}));
    for (int i = 0; i < 16; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 16)), 0);
}

TEST(RvssVectorGen, vle_vse_e32_vl1)
{
    auto vm = runSource(storeArray(0x1000, {1434577858}, 4) + vset(1, 32) + loadVec(1, 0x1000, 4) + "li x19, 8192\nvse32.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 4, 4), (Lanes{1434577858, 0, 0, 0}));
    for (int i = 0; i < 4; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 4)), 0);
}

TEST(RvssVectorGen, vle_vse_e32_vl3)
{
    auto vm = runSource(storeArray(0x1000, {-1808389897, -1527433420, -1667684989}, 4) + vset(3, 32) + loadVec(1, 0x1000, 4) + "li x19, 8192\nvse32.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 4, 4), (Lanes{2486577399, 2767533876, 2627282307, 0}));
    for (int i = 0; i < 12; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 12)), 0);
}

TEST(RvssVectorGen, vle_vse_e32_vl4)
{
    auto vm = runSource(storeArray(0x1000, {1780789955, -717594950, -952618152, -850017314}, 4) + vset(4, 32) + loadVec(1, 0x1000, 4) + "li x19, 8192\nvse32.v v1, (x19)\n");
    EXPECT_EQ(lanes(*vm, 1, 4, 4), (Lanes{1780789955, 3577372346, 3342349144, 3444949982}));
    for (int i = 0; i < 16; ++i)
        EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + i)), static_cast<int>(vm->memory_controller_.readByte(0x1000 + i)));
    EXPECT_EQ(static_cast<int>(vm->memory_controller_.readByte(0x2000 + 16)), 0);
}
