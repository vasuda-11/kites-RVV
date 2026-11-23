#include <gtest/gtest.h>

#include <array>
#include <cstdint>
#include <sstream>
#include <string>
#include <vector>

#include "assembler/assembler.h"
#include "processor/rv5s/rv5s_processor_h_f.h"
#include "processor/rv5s/rv5s_processor_h_nf.h"
#include "processor/rv5s/rv5s_processor_nh_f.h"
#include "processor/rv5s/rv5s_processor_nh_nf.h"
#include "processor/rvss/rvss_processor.h"
#include "utils/utils.h"

// The manual test program (examples/manual_test.s: standard RVV + all five custom instructions,
// e32, 4 lanes) with its expected results, run on RVSS and on the four 5-stage pipelines.
// NH_F / NH_NF have no hazard detection, so the program is padded with nops for them
// (NH_F: one nop after loads, NH_NF: three nops after every instruction).

using namespace Kites;

namespace
{
const std::vector<std::string> kProgram = {
    "lui  x5, 0x10",
    "lui  x6, 0x10",
    "addi x6, x6, 0x100",
    "lui  x7, 0x10",
    "addi x7, x7, 0x200",
    "addi x10, x0, 10",
    "sw x10, 0(x5)",
    "addi x10, x0, 200",
    "sw x10, 4(x5)",
    "addi x10, x0, 30",
    "sw x10, 8(x5)",
    "addi x10, x0, 255",
    "sw x10, 12(x5)",
    "addi x10, x0, 20",
    "sw x10, 0(x6)",
    "addi x10, x0, 100",
    "sw x10, 4(x6)",
    "addi x10, x0, 50",
    "sw x10, 8(x6)",
    "addi x10, x0, 5",
    "sw x10, 12(x6)",
    "vsetvli x8, x0, e32, m1",
    "vle32.v v1, (x5)",
    "vle32.v v2, (x6)",
    "vadd.vv v3, v1, v2",
    "vsub.vv v4, v1, v2",
    "vmaxu.vv v5, v1, v2",
    "addi x11, x0, 3",
    "vmul.vx v6, v1, x11",
    "vsrl.vi v7, v1, 1",
    "vmv.x.s x12, v3",
    "vabd v8, v1, v2",
    "vsad x13, v1, v2",
    "addi x14, x0, -7",
    "vmv.v.i v9, -7",
    "vgradmag v10, v1, v9",
    "lui x15, 0x2010",
    "addi x15, x15, 0x201",
    "vconv3 v11, v1, x15",
    "vmv.v.i v12, 10",
    "vmv.v.i v13, 10",
    "vmv.v.i v14, 10",
    "vrgb2y v15, v12",
    "vse32.v v3, (x7)",
    "addi x7, x7, 16",
    "vse32.v v8, (x7)",
    "addi x7, x7, 16",
    "vse32.v v10, (x7)",
    "addi x7, x7, 16",
    "vse32.v v11, (x7)",
    "addi x7, x7, 16",
    "vse32.v v15, (x7)"};

enum class Mode { Plain, NhForward, NhNoFwd };

std::string source(Mode mode)
{
    std::string out;
    for (const auto &l : kProgram)
    {
        out += l + "\n";
        if (mode == Mode::NhNoFwd)
            out += "nop\nnop\nnop\n";
        else if (mode == Mode::NhForward && l.rfind("vle", 0) == 0)
            out += "nop\n";
    }
    return out;
}

using Lanes = std::array<uint32_t, 4>;

template <class VM>
Lanes lanes(VM &vm, int reg)
{
    const std::array<uint8_t, 16> v = vm.registers_.ReadVpr(reg);
    Lanes out{};
    for (int i = 0; i < 4; ++i)
        out[i] = v[4 * i] | (v[4 * i + 1] << 8) | (v[4 * i + 2] << 16) | (static_cast<uint32_t>(v[4 * i + 3]) << 24);
    return out;
}

template <class VM>
void runAndCheck(Mode mode)
{
    setupVmStateDirectory();
    VM vm;
    std::istringstream stream(source(mode));
    AssembledProgram program = assemble(stream);
    vm.LoadProgram(program);
    vm.DebugRun();

    EXPECT_EQ(vm.registers_.ReadGpr(8), 4u);           // vl
    EXPECT_EQ(vm.registers_.ReadGpr(12), 30u);         // vmv.x.s of vadd lane 0
    EXPECT_EQ(vm.registers_.ReadGpr(13), 380u);        // vsad
    EXPECT_EQ(vm.registers_.ReadGpr(15), 0x02010201u); // vconv3 kernel

    EXPECT_EQ(lanes(vm, 1), (Lanes{10, 200, 30, 255}));
    EXPECT_EQ(lanes(vm, 2), (Lanes{20, 100, 50, 5}));
    EXPECT_EQ(lanes(vm, 3), (Lanes{30, 300, 80, 260}));                       // vadd.vv
    EXPECT_EQ(lanes(vm, 4), (Lanes{0xFFFFFFF6u, 100, 0xFFFFFFECu, 250}));     // vsub.vv
    EXPECT_EQ(lanes(vm, 5), (Lanes{20, 200, 50, 255}));                       // vmaxu.vv
    EXPECT_EQ(lanes(vm, 6), (Lanes{30, 600, 90, 765}));                       // vmul.vx
    EXPECT_EQ(lanes(vm, 7), (Lanes{5, 100, 15, 127}));                        // vsrl.vi
    EXPECT_EQ(lanes(vm, 8), (Lanes{10, 100, 20, 250}));                       // vabd
    EXPECT_EQ(lanes(vm, 10), (Lanes{17, 207, 37, 262}));                      // vgradmag
    EXPECT_EQ(lanes(vm, 11), (Lanes{55, 110, 128, 135}));                     // vconv3
    EXPECT_EQ(lanes(vm, 15), (Lanes{10, 10, 10, 10}));                        // vrgb2y

    const uint64_t base = 0x10200;
    const uint32_t expected[20] = {30, 300, 80, 260, 10, 100, 20, 250, 17, 207,
                                   37, 262, 55, 110, 128, 135, 10, 10, 10, 10};
    for (int i = 0; i < 20; ++i)
        EXPECT_EQ(vm.memory_controller_.readWord(base + 4 * i), expected[i]);
}
} // namespace

TEST(ManualProgram, RVSS) { runAndCheck<RVSSProcessor>(Mode::Plain); }
TEST(ManualProgram, HazardForwarding) { runAndCheck<RV5StageProcessorHF>(Mode::Plain); }
TEST(ManualProgram, HazardNoForwarding) { runAndCheck<RV5StageProcessorHNF>(Mode::Plain); }
TEST(ManualProgram, NoHazardForwarding) { runAndCheck<RV5StageProcessorNHF>(Mode::NhForward); }
TEST(ManualProgram, NoHazardNoForwarding) { runAndCheck<RV5StageProcessorNHNF>(Mode::NhNoFwd); }