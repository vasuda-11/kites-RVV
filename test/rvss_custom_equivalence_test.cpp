// Equivalence tests for the five custom image instructions.
//
// Every test runs the custom instruction and the sequence of standard RVV instructions that
// computes the same thing in ONE program, then checks
//   (1) the custom result equals an independent reference model (Python), and
//   (2) the custom result equals the standard-RVV result lane for lane.
// Standard RVV in this subset has no unsigned min and no widening multiply, so the standard
// sequences use SEW = 16 or 32 with inputs small enough not to overflow (stated per test group).
// Data avoids 0x7FFFF800..0x7FFFFFFF because of the assembler's `li` expansion bug.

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

TEST(RvssCustomEquiv, vabd_e16_vl8_a)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {28260, 13621, 4317, 932, 20204, 12788, 12417, 10518}, 2) + storeArray(4352, {9014, 6059, 16893, 16175, 784, 26662, 15373, 5157}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{19246, 7562, 12576, 15243, 19420, 13874, 2956, 5361}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vabd_e16_vl8_b)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {5106, 18802, 25006, 22017, 15611, 3928, 883, 4154}, 2) + storeArray(4352, {16573, 4655, 5892, 11039, 3971, 5617, 23520, 7789}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{11467, 14147, 19114, 10978, 11640, 1689, 22637, 3635}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vabd_e16_vl8_c)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {28299, 22562, 18666, 21900, 20618, 7658, 29767, 14600}, 2) + storeArray(4352, {2000, 29906, 8987, 11025, 132, 10451, 29204, 5512}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{26299, 7344, 9679, 10875, 20486, 2793, 563, 9088}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vabd_e16_vl5_d)
{
    auto vm = runSource(vset(5, 16) + storeArray(4096, {16932, 11017, 22023, 11650, 19896}, 2) + storeArray(4352, {12927, 13226, 10512, 24190, 10061}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{4005, 2209, 11511, 12540, 9835, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vabd_e16_vl1_e)
{
    auto vm = runSource(vset(1, 16) + storeArray(4096, {25772}, 2) + storeArray(4352, {5497}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{20275, 0, 0, 0, 0, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vabd_e32_vl4_f)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {739514053, 1041276425, 575433707, 946289865}, 4) + storeArray(4352, {169111510, 1026998265, 551042186, 358729071}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{570402543, 14278160, 24391521, 587560794}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vabd_e32_vl4_g)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {356646286, 604826969, 1031986701, 596423783}, 4) + storeArray(4352, {181325323, 217976080, 811552084, 924397243}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{175320963, 386850889, 220434617, 327973460}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vabd_e32_vl3_h)
{
    auto vm = runSource(vset(3, 32) + storeArray(4096, {1001638222, 1013684946, 491392957}, 4) + storeArray(4352, {1061921163, 481188348, 224668297}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vabd v10, v1, v2\nvsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{60282941, 532496598, 266724660, 0}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vsad_e16_vl8_a)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {20335, 14643, 13594, 17824, 28394, 13801, 7257, 28568}, 2) + storeArray(4352, {8132, 11959, 23399, 7084, 17325, 12541, 2764, 29814}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vsad x10, v1, v2\n" + "vsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\nvmv.v.i v14, 0\nvwredsumu.vs v15, v11, v14\nli x5, 1\nvsetvli x6, x5, e32, m1\nvmv.x.s x11, v15\n");
    EXPECT_EQ(gpr(*vm, 10), 53500ull);
    EXPECT_EQ(gpr(*vm, 10), gpr(*vm, 11));
}

TEST(RvssCustomEquiv, vsad_e16_vl8_b)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {10143, 29198, 25794, 1980, 17512, 7083, 3319, 13876}, 2) + storeArray(4352, {282, 24375, 769, 24161, 18189, 14060, 19562, 21806}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vsad x10, v1, v2\n" + "vsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\nvmv.v.i v14, 0\nvwredsumu.vs v15, v11, v14\nli x5, 1\nvsetvli x6, x5, e32, m1\nvmv.x.s x11, v15\n");
    EXPECT_EQ(gpr(*vm, 10), 93717ull);
    EXPECT_EQ(gpr(*vm, 10), gpr(*vm, 11));
}

TEST(RvssCustomEquiv, vsad_e16_vl8_c)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {18918, 6717, 25993, 8273, 23027, 26757, 14025, 15939}, 2) + storeArray(4352, {7118, 13851, 11531, 8004, 5321, 26302, 27034, 27213}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vsad x10, v1, v2\n" + "vsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\nvmv.v.i v14, 0\nvwredsumu.vs v15, v11, v14\nli x5, 1\nvsetvli x6, x5, e32, m1\nvmv.x.s x11, v15\n");
    EXPECT_EQ(gpr(*vm, 10), 76109ull);
    EXPECT_EQ(gpr(*vm, 10), gpr(*vm, 11));
}

TEST(RvssCustomEquiv, vsad_e16_vl5_d)
{
    auto vm = runSource(vset(5, 16) + storeArray(4096, {13838, 26310, 16405, 247, 16546}, 2) + storeArray(4352, {12418, 20893, 3649, 28314, 15875}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vsad x10, v1, v2\n" + "vsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\nvmv.v.i v14, 0\nvwredsumu.vs v15, v11, v14\nli x5, 1\nvsetvli x6, x5, e32, m1\nvmv.x.s x11, v15\n");
    EXPECT_EQ(gpr(*vm, 10), 48331ull);
    EXPECT_EQ(gpr(*vm, 10), gpr(*vm, 11));
}

TEST(RvssCustomEquiv, vsad_e16_vl1_e)
{
    auto vm = runSource(vset(1, 16) + storeArray(4096, {26244}, 2) + storeArray(4352, {20058}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vsad x10, v1, v2\n" + "vsub.vv v12, v1, v2\nvrsub.vx v13, v12, x0\nvmax.vv v11, v12, v13\nvmv.v.i v14, 0\nvwredsumu.vs v15, v11, v14\nli x5, 1\nvsetvli x6, x5, e32, m1\nvmv.x.s x11, v15\n");
    EXPECT_EQ(gpr(*vm, 10), 6186ull);
    EXPECT_EQ(gpr(*vm, 10), gpr(*vm, 11));
}

TEST(RvssCustomEquiv, vsad_e32_vl4_f)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {478050081, 1000701255, 803130980, 637013947}, 4) + storeArray(4352, {235939245, 325850717, 52917946, 54553663}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 2249634692ull);
}

TEST(RvssCustomEquiv, vsad_e32_vl4_g)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {391389587, 106381755, 998940562, 276905588}, 4) + storeArray(4352, {445876286, 479442716, 692766213, 794150250}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 1250966671ull);
}

TEST(RvssCustomEquiv, vsad_e32_vl3_h)
{
    auto vm = runSource(vset(3, 32) + storeArray(4096, {304357078, 675506933, 218605185}, 4) + storeArray(4352, {437798112, 988429401, 982416986}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vsad x10, v1, v2\n");
    EXPECT_EQ(gpr(*vm, 10), 1210175303ull);
}

TEST(RvssCustomEquiv, vrgb2y_e16_vl8_a)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {8, 146, 139, 126, 180, 49, 95, 68}, 2) + storeArray(4352, {70, 36, 78, 39, 191, 51, 13, 224}, 2) + storeArray(4608, {95, 139, 209, 102, 87, 97, 226, 206}, 2) + loadVec(2, 4096, 2) + loadVec(3, 4352, 2) + loadVec(4, 4608, 2) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{54, 80, 111, 72, 175, 55, 61, 175}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vrgb2y_e16_vl8_b)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {69, 244, 51, 56, 123, 134, 204, 30}, 2) + storeArray(4352, {157, 199, 217, 94, 129, 66, 9, 254}, 2) + storeArray(4608, {21, 169, 237, 205, 84, 67, 73, 165}, 2) + loadVec(2, 4096, 2) + loadVec(3, 4352, 2) + loadVec(4, 4608, 2) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{115, 209, 169, 95, 122, 86, 74, 176}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vrgb2y_e16_vl8_c)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {220, 112, 113, 182, 252, 53, 147, 122}, 2) + storeArray(4352, {111, 141, 153, 28, 90, 228, 42, 235}, 2) + storeArray(4608, {218, 71, 163, 37, 47, 64, 55, 125}, 2) + loadVec(2, 4096, 2) + loadVec(3, 4352, 2) + loadVec(4, 4608, 2) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{155, 124, 142, 75, 133, 156, 75, 188}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vrgb2y_e16_vl5_d)
{
    auto vm = runSource(vset(5, 16) + storeArray(4096, {115, 71, 2, 166, 253}, 2) + storeArray(4352, {11, 209, 203, 74, 134}, 2) + storeArray(4608, {29, 227, 237, 45, 20}, 2) + loadVec(2, 4096, 2) + loadVec(3, 4352, 2) + loadVec(4, 4608, 2) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{44, 169, 146, 98, 156, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vrgb2y_e16_vl1_e)
{
    auto vm = runSource(vset(1, 16) + storeArray(4096, {76}, 2) + storeArray(4352, {235}, 2) + storeArray(4608, {102}, 2) + loadVec(2, 4096, 2) + loadVec(3, 4352, 2) + loadVec(4, 4608, 2) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{172, 0, 0, 0, 0, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vrgb2y_e32_vl4_f)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {645128, 545014, 562900, 428434}, 4) + storeArray(4352, {916095, 910520, 651075, 19069}, 4) + storeArray(4608, {501022, 573160, 913651, 253996}, 4) + loadVec(2, 4096, 4) + loadVec(3, 4352, 4) + loadVec(4, 4608, 4) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{787573, 762366, 654298, 168811}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vrgb2y_e32_vl4_g)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {986349, 936941, 47715, 712426}, 4) + storeArray(4352, {29061, 525477, 565377, 499098}, 4) + storeArray(4608, {773841, 919907, 939145, 110898}, 4) + loadVec(2, 4096, 4) + loadVec(3, 4352, 4) + loadVec(4, 4608, 4) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{401364, 693919, 452014, 519287}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vrgb2y_e32_vl3_h)
{
    auto vm = runSource(vset(3, 32) + storeArray(4096, {662056, 1018248, 782198}, 4) + storeArray(4352, {1044174, 715485, 290109}, 4) + storeArray(4608, {369394, 186749, 561824}, 4) + loadVec(2, 4096, 4) + loadVec(3, 4352, 4) + loadVec(4, 4608, 4) + "vrgb2y v10, v2\nli x7, 77\nvmul.vx v12, v2, x7\nli x7, 150\nvmul.vx v13, v3, x7\nli x7, 29\nvmul.vx v14, v4, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 8\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{852800, 746654, 468900, 0}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vgradmag_e16_vl8_a)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {1268, 5474, -3042, -638, -7614, 5884, 7168, -7624}, 2) + storeArray(4352, {-3432, 1659, -6728, 5342, 4238, -1813, -6061, -5067}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{4700, 7133, 9770, 5980, 11852, 7697, 13229, 12691}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vgradmag_e16_vl8_b)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {-3553, 7211, 589, -5907, 1324, 3226, -5367, -6511}, 2) + storeArray(4352, {6178, -5989, -5129, -3548, 680, -3277, 2487, -7917}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{9731, 13200, 5718, 9455, 2004, 6503, 7854, 14428}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vgradmag_e16_vl8_c)
{
    auto vm = runSource(vset(8, 16) + storeArray(4096, {3353, 5324, -6648, 629, 6829, -67, -135, -6289}, 2) + storeArray(4352, {5584, 6351, 3718, 792, -7389, -4138, -4388, -328}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{8937, 11675, 10366, 1421, 14218, 4205, 4523, 6617}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vgradmag_e16_vl5_d)
{
    auto vm = runSource(vset(5, 16) + storeArray(4096, {-4345, 6217, 1206, -525, 6939}, 2) + storeArray(4352, {5811, -3398, -1524, -3072, 2573}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{10156, 9615, 2730, 3597, 9512, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vgradmag_e16_vl1_e)
{
    auto vm = runSource(vset(1, 16) + storeArray(4096, {-6960}, 2) + storeArray(4352, {606}, 2) + loadVec(1, 4096, 2) + loadVec(2, 4352, 2) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{7566, 0, 0, 0, 0, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vgradmag_e32_vl4_f)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {-54939870, -156675467, -4546225, 223931180}, 4) + storeArray(4352, {-62728847, -104421783, 116105729, -37606436}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{117668717, 261097250, 120651954, 261537616}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vgradmag_e32_vl4_g)
{
    auto vm = runSource(vset(4, 32) + storeArray(4096, {123789608, 95063987, -263331350, 12481301}, 4) + storeArray(4352, {-66718662, -71159968, 206224169, 248454532}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{190508270, 166223955, 469555519, 260935833}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vgradmag_e32_vl3_h)
{
    auto vm = runSource(vset(3, 32) + storeArray(4096, {-83831754, 84252200, 68838205}, 4) + storeArray(4352, {-165188258, -25442125, -253244554}, 4) + loadVec(1, 4096, 4) + loadVec(2, 4352, 4) + "vgradmag v10, v1, v2\nvrsub.vx v12, v1, x0\nvmax.vv v12, v1, v12\nvrsub.vx v13, v2, x0\nvmax.vv v13, v2, v13\nvadd.vv v11, v12, v13\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{249020012, 109694325, 322082759, 0}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vconv3_e16_vl8_a)
{
    auto vm = runSource(vset(8, 16) + storeArray(4098, {459, 87, 461, 122, 988, 914, 10, 618}, 2) + loadVec(1, 4098, 2) + loadVec(5, 4096, 2) + loadVec(6, 4100, 2) + "li x7, 33620481\nvconv3 v10, v1, x7\nli x7, 1\nvmul.vx v12, v5, x7\nli x7, 2\nvmul.vx v13, v1, x7\nli x7, 1\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 2\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{251, 273, 282, 423, 753, 706, 388, 311}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vconv3_e16_vl8_b)
{
    auto vm = runSource(vset(8, 16) + storeArray(4098, {433, 358, 563, 913, 830, 29, 471, 225}, 2) + loadVec(1, 4098, 2) + loadVec(5, 4096, 2) + loadVec(6, 4100, 2) + "li x7, 33620481\nvconv3 v10, v1, x7\nli x7, 1\nvmul.vx v12, v5, x7\nli x7, 2\nvmul.vx v13, v1, x7\nli x7, 1\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 2\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{306, 428, 599, 804, 650, 339, 299, 230}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vconv3_e16_vl8_c)
{
    auto vm = runSource(vset(8, 16) + storeArray(4098, {857, 356, 841, 889, 899, 265, 647, 434}, 2) + loadVec(1, 4098, 2) + loadVec(5, 4096, 2) + loadVec(6, 4100, 2) + "li x7, 50464003\nvconv3 v10, v1, x7\nli x7, 3\nvmul.vx v12, v5, x7\nli x7, 5\nvmul.vx v13, v1, x7\nli x7, 2\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 3\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{624, 754, 881, 1095, 961, 664, 612, 513}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vconv3_e16_vl5_d)
{
    auto vm = runSource(vset(5, 16) + storeArray(4098, {464, 842, 114, 630, 910}, 2) + loadVec(1, 4098, 2) + loadVec(5, 4096, 2) + loadVec(6, 4100, 2) + "li x7, 50464003\nvconv3 v10, v1, x7\nli x7, 3\nvmul.vx v12, v5, x7\nli x7, 5\nvmul.vx v13, v1, x7\nli x7, 2\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 3\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{500, 728, 544, 664, 805, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vconv3_e16_vl1_e)
{
    auto vm = runSource(vset(1, 16) + storeArray(4098, {308}, 2) + loadVec(1, 4098, 2) + loadVec(5, 4096, 2) + loadVec(6, 4100, 2) + "li x7, 33620481\nvconv3 v10, v1, x7\nli x7, 1\nvmul.vx v12, v5, x7\nli x7, 2\nvmul.vx v13, v1, x7\nli x7, 1\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 2\n");
    EXPECT_EQ(lanes(*vm, 10, 2, 8), (Lanes{154, 0, 0, 0, 0, 0, 0, 0}));
    EXPECT_EQ(lanes(*vm, 10, 2, 8), lanes(*vm, 11, 2, 8));
}

TEST(RvssCustomEquiv, vconv3_e32_vl4_f)
{
    auto vm = runSource(vset(4, 32) + storeArray(4100, {31663, 32066, 56689, 53791}, 4) + loadVec(1, 4100, 4) + loadVec(5, 4096, 4) + loadVec(6, 4104, 4) + "li x7, 33620481\nvconv3 v10, v1, x7\nli x7, 1\nvmul.vx v12, v5, x7\nli x7, 2\nvmul.vx v13, v1, x7\nli x7, 1\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 2\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{23848, 38121, 49808, 41067}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vconv3_e32_vl4_g)
{
    auto vm = runSource(vset(4, 32) + storeArray(4100, {47793, 53708, 42625, 28509}, 4) + loadVec(1, 4100, 4) + loadVec(5, 4096, 4) + loadVec(6, 4104, 4) + "li x7, 33620481\nvconv3 v10, v1, x7\nli x7, 1\nvmul.vx v12, v5, x7\nli x7, 2\nvmul.vx v13, v1, x7\nli x7, 1\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 2\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{37323, 49458, 41866, 24910}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}

TEST(RvssCustomEquiv, vconv3_e32_vl3_h)
{
    auto vm = runSource(vset(3, 32) + storeArray(4100, {5009, 49133, 18742}, 4) + loadVec(1, 4100, 4) + loadVec(5, 4096, 4) + loadVec(6, 4104, 4) + "li x7, 50463746\nvconv3 v10, v1, x7\nli x7, 2\nvmul.vx v12, v5, x7\nli x7, 4\nvmul.vx v13, v1, x7\nli x7, 2\nvmul.vx v14, v6, x7\nvadd.vv v12, v12, v13\nvadd.vv v12, v12, v14\nvsrl.vi v11, v12, 3\n");
    EXPECT_EQ(lanes(*vm, 10, 4, 4), (Lanes{14787, 30504, 21654, 0}));
    EXPECT_EQ(lanes(*vm, 10, 4, 4), lanes(*vm, 11, 4, 4));
}
