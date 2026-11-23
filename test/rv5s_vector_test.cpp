#include <gtest/gtest.h>

#include <array>
#include <cstdint>
#include <memory>
#include <random>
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

// RVV (vsetvli, vle/vse 8..64, 19 standard instructions) and the five custom image instructions on
// the four 5-stage pipelines (hazard+forwarding, hazard only, forwarding only, neither).
//
// The architectural result of every program must equal the single-cycle processor (RVSS):
//  * H_F and H_NF detect hazards, so ANY program must give the RVSS result;
//  * NH_F and NH_NF have no hazard detection, so the programs are padded with nops exactly like
//    scalar code has to be (NH_F: one nop after loads, NH_NF: three nops after every instruction).

using namespace Kites;

namespace
{

enum class Mode
{
    Hazard,     // H_F, H_NF: run the program unchanged
    NhForward,  // NH_F: nop after loads (load-use is the only exposed hazard)
    NhNoFwd     // NH_NF: three nops after every instruction
};

using Lines = std::vector<std::string>;

std::string join(const Lines &lines)
{
    std::string out;
    for (const auto &l : lines)
        out += l + "\n";
    return out;
}

Lines pad(const Lines &lines, Mode mode)
{
    if (mode == Mode::Hazard)
        return lines;
    Lines out;
    for (const auto &l : lines)
    {
        out.push_back(l);
        if (mode == Mode::NhNoFwd)
        {
            out.insert(out.end(), 3, "nop");
        }
        else
        {
            const std::string mnemonic = l.substr(0, l.find(' '));
            if (mnemonic == "ld" || mnemonic.rfind("vle", 0) == 0)
                out.push_back("nop");
        }
    }
    return out;
}

// 64-bit constant built from primitive instructions only (so nop padding stays exact).
void loadConst(Lines &p, const std::string &reg, uint64_t value)
{
    p.push_back("addi " + reg + ", x0, " + std::to_string((value >> 56) & 0xFF));
    for (int shift = 48; shift >= 0; shift -= 8)
    {
        p.push_back("slli " + reg + ", " + reg + ", 8");
        p.push_back("ori " + reg + ", " + reg + ", " + std::to_string((value >> shift) & 0xFF));
    }
}

// x5/x6/x7 = 0x10000/0x10100/0x10200 and two 64-bit words of pseudo data in each of x5, x6.
Lines preamble(uint64_t seed)
{
    std::mt19937_64 rng(seed);
    Lines p = {"lui x5, 0x10", "lui x6, 0x10", "addi x6, x6, 0x100", "lui x7, 0x10",
               "addi x7, x7, 0x200"};
    for (int i = 0; i < 4; ++i)
    {
        loadConst(p, "x20", rng());
        p.push_back("sd x20, " + std::to_string(i * 8) + "(x5)");
        loadConst(p, "x20", rng());
        p.push_back("sd x20, " + std::to_string(i * 8) + "(x6)");
    }
    return p;
}

struct Snapshot
{
    std::array<uint64_t, 32> x{};
    std::array<std::array<uint8_t, 16>, 32> v{};
    uint64_t vl = 0;
    uint64_t vtype = 0;
    std::vector<uint8_t> mem;
    uint64_t cycles = 0;
};

template <class VM>
Snapshot snapshot(VM &vm)
{
    Snapshot s;
    for (int i = 0; i < 32; ++i)
    {
        s.x[i] = vm.registers_.ReadGpr(i);
        s.v[i] = vm.registers_.ReadVpr(i);
    }
    s.vl = vm.registers_.ReadCsr(0xC20);
    s.vtype = vm.registers_.ReadCsr(0xC21);
    for (uint64_t a = 0x10000; a < 0x10400; ++a)
        s.mem.push_back(vm.memory_controller_.readByte(a));
    s.cycles = vm.cycle_s_;
    return s;
}

template <class VM>
Snapshot runOn(const Lines &lines)
{
    setupVmStateDirectory();
    VM vm;
    std::istringstream stream(join(lines));
    AssembledProgram program = assemble(stream);
    vm.LoadProgram(program);
    vm.DebugRun();
    return snapshot(vm);
}

bool sameState(const Snapshot &a, const Snapshot &b)
{
    return a.x == b.x && a.v == b.v && a.vl == b.vl && a.vtype == b.vtype && a.mem == b.mem;
}

template <class VM>
void expectMatchesRvss(const Lines &lines, Mode mode)
{
    const Snapshot ref = runOn<RVSSProcessor>(lines);
    const Snapshot got = runOn<VM>(pad(lines, mode));
    EXPECT_EQ(sameState(ref, got), true);
    EXPECT_EQ(ref.x == got.x, true);
    EXPECT_EQ(ref.v == got.v, true);
    EXPECT_EQ(ref.mem == got.mem, true);
    EXPECT_EQ(ref.vl, got.vl);
    EXPECT_EQ(ref.vtype, got.vtype);
}

// ---- programs ------------------------------------------------------------------------------

Lines progE32Chain()
{
    Lines p = preamble(11);
    for (const char *l : {"vsetvli x8, x0, e32, m1", "vle32.v v1, (x5)", "vle32.v v2, (x6)",
                          "vadd.vv v3, v1, v2", "vsub.vv v4, v3, v1", "vmax.vv v5, v4, v3",
                          "vabd v6, v5, v2", "vgradmag v7, v6, v1", "vse32.v v7, (x7)",
                          "vmv.x.s x10, v7", "vsad x11, v6, v5", "add x12, x10, x11"})
        p.push_back(l);
    return p;
}

Lines progE64Chain()
{
    Lines p = preamble(22);
    for (const char *l :
         {"vsetvli x8, x0, e64, m1", "vle64.v v1, (x5)", "vle64.v v2, (x6)", "vadd.vv v3, v1, v2",
          "vsub.vv v4, v3, v1", "vmin.vv v5, v4, v3", "vmaxu.vv v6, v5, v2", "vabd v7, v6, v1",
          "vgradmag v8, v7, v2", "addi x10, x0, 77", "vrsub.vx v9, v8, x10", "vmul.vx v10, v9, x10",
          "vmacc.vx v10, x10, v9", "vsrl.vi v11, v10, 5", "vmv.v.i v12, -3", "vse64.v v11, (x7)",
          "vmv.x.s x11, v10", "vsad x12, v9, v10", "vwredsumu.vs v13, v1, v2", "vrgb2y v14, v1",
          "addi x13, x0, 0x102", "slli x13, x13, 16", "ori x13, x13, 0x201", "vconv3 v15, v14, x13",
          "vse64.v v15, (x7)"})
        p.push_back(l);
    return p;
}

Lines progLoadUse(int width)
{
    Lines p = preamble(33);
    p.push_back("vsetvli x8, x0, e" + std::to_string(width) + ", m1");
    p.push_back("vle" + std::to_string(width) + ".v v1, (x5)");
    for (const char *l : {"vadd.vv v2, v1, v1", "vadd.vv v3, v2, v1", "vmv.x.s x9, v3", "addi x10, x9, 1"})
        p.push_back(l);
    p.push_back("vse" + std::to_string(width) + ".v v3, (x7)");
    return p;
}

Lines progVsetvliBypass()
{
    Lines p = preamble(44);
    for (const char *l :
         {"addi x11, x0, 3", "vsetvli x8, x11, e8, m1", "vle8.v v1, (x5)", "vle8.v v2, (x6)",
          "vadd.vv v3, v1, v2", "vsetvli x9, x0, e64, m1", "vadd.vv v4, v1, v2",
          "addi x11, x0, 5", "vsetvli x10, x11, e16, m1", "vabd v5, v1, v2", "vsetvli x12, x0, e32, m1",
          "vmax.vv v6, v1, v2", "vse32.v v6, (x7)", "vmv.x.s x13, v6"})
        p.push_back(l);
    return p;
}

Lines progScalarToVector()
{
    Lines p = preamble(55);
    for (const char *l :
         {"vsetvli x8, x0, e32, m1", "vle32.v v1, (x5)", "vle32.v v2, (x6)", "addi x10, x0, 5",
          "vrsub.vx v3, v1, x10", "addi x11, x0, 9", "vmul.vx v4, v3, x11", "add x12, x10, x11",
          "vmacc.vx v4, x12, v1", "addi x13, x0, 0x102", "slli x13, x13, 16", "ori x13, x13, 0x201",
          "vconv3 v5, v4, x13", "vse32.v v5, (x7)"})
        p.push_back(l);
    return p;
}

Lines progVectorToScalar()
{
    Lines p = preamble(66);
    for (const char *l :
         {"vsetvli x8, x0, e16, m1", "vle16.v v1, (x5)", "vle16.v v2, (x6)", "vsad x10, v1, v2",
          "add x11, x10, x10", "vmv.x.s x12, v1", "sub x13, x12, x11", "sw x13, 0(x7)", "lw x14, 0(x7)",
          "vadd.vv v3, v1, v2", "vmv.x.s x15, v3", "vsad x16, v3, v1", "add x17, x16, x15"})
        p.push_back(l);
    return p;
}

Lines progRgb()
{
    Lines p = preamble(77);
    for (const char *l :
         {"vsetvli x8, x0, e8, m1", "vle8.v v1, (x5)", "vle8.v v2, (x6)", "addi x9, x5, 16",
          "vle8.v v3, (x9)", "vrgb2y v4, v1", "vse8.v v4, (x7)", "vrgb2y v5, v2", "vse8.v v5, (x6)"})
        p.push_back(l);
    return p;
}

Lines progTail()
{
    Lines p = preamble(88);
    for (const char *l :
         {"vsetvli x8, x0, e32, m1", "vmv.v.i v1, 9", "vle32.v v2, (x5)", "addi x9, x0, 1",
          "vsetvli x8, x9, e32, m1", "vadd.vv v1, v2, v2", "vmacc.vx v1, x9, v2", "vsetvli x8, x0, e32, m1",
          "vse32.v v1, (x7)"})
        p.push_back(l);
    return p;
}

// Random straight-line mix of every supported instruction with heavy register reuse.
Lines progRandom(uint32_t seed, int n)
{
    std::mt19937 rng(seed);
    auto pick = [&](int bound) { return static_cast<int>(rng() % static_cast<uint32_t>(bound)); };
    auto vr = [&] { return "v" + std::to_string(1 + pick(8)); };
    const char *gp[] = {"x10", "x11", "x12", "x13", "x14", "x15"};
    auto gr = [&] { return std::string(gp[pick(6)]); };
    Lines p = preamble(seed * 7919u);
    p.push_back("vsetvli x8, x0, e32, m1");
    const char *vv[] = {"vadd.vv", "vsub.vv", "vmin.vv", "vmaxu.vv", "vmax.vv", "vwredsumu.vs",
                        "vabd", "vgradmag"};
    const char *widths[] = {"8", "16", "32", "64"};
    const char *sews[] = {"e8", "e16", "e32", "e64"};
    for (int i = 0; i < n; ++i)
    {
        const int k = pick(100);
        if (k < 12)
        {
            const bool use_x0 = pick(2) == 0;
            if (!use_x0)
                p.push_back("addi x11, x0, " + std::to_string(pick(20)));
            p.push_back("vsetvli " + gr() + ", " + (use_x0 ? "x0" : "x11") + ", " + sews[pick(4)] + ", m1");
        }
        else if (k < 30)
            p.push_back(std::string("vle") + widths[pick(4)] + ".v " + vr() + ", (" + (pick(2) ? "x5" : "x6") + ")");
        else if (k < 40)
            p.push_back(std::string("vse") + widths[pick(4)] + ".v " + vr() + ", (" + (pick(2) ? "x6" : "x7") + ")");
        else if (k < 48)
            p.push_back("addi " + gr() + ", x0, " + std::to_string(pick(600) - 300));
        else if (k < 52)
            p.push_back("add " + gr() + ", " + gr() + ", " + gr());
        else if (k < 56)
            p.push_back("sd " + gr() + ", " + std::to_string(8 * pick(4)) + "(x7)");
        else if (k < 60)
            p.push_back("ld " + gr() + ", " + std::to_string(8 * pick(4)) + "(x5)");
        else
        {
            switch (pick(11))
            {
            case 0:
            case 1:
            case 2:
            case 3:
                p.push_back(std::string(vv[pick(8)]) + " " + vr() + ", " + vr() + ", " + vr());
                break;
            case 4:
                p.push_back((pick(2) ? "vrsub.vx " : "vmul.vx ") + vr() + ", " + vr() + ", " + gr());
                break;
            case 5:
                p.push_back("vmacc.vx " + vr() + ", " + gr() + ", " + vr());
                break;
            case 6:
                p.push_back("vsrl.vi " + vr() + ", " + vr() + ", " + std::to_string(pick(32)));
                break;
            case 7:
                p.push_back("vmv.v.i " + vr() + ", " + std::to_string(pick(32) - 16));
                break;
            case 8:
                p.push_back("vmv.x.s " + gr() + ", " + vr());
                break;
            case 9:
                p.push_back("vsad " + gr() + ", " + vr() + ", " + vr());
                break;
            default:
                if (pick(2))
                    p.push_back("vrgb2y " + vr() + ", v" + std::to_string(1 + pick(6)));
                else
                    p.push_back("vconv3 " + vr() + ", " + vr() + ", " + gr());
                break;
            }
        }
    }
    return p;
}

} // namespace

// Every scenario is run on all four pipelines; the macro keeps the test list readable.
#define PIPELINE_TESTS(NAME, PROGRAM)                                                       \
    TEST(RV5StageVectorHF, NAME) { expectMatchesRvss<RV5StageProcessorHF>(PROGRAM, Mode::Hazard); } \
    TEST(RV5StageVectorHNF, NAME) { expectMatchesRvss<RV5StageProcessorHNF>(PROGRAM, Mode::Hazard); } \
    TEST(RV5StageVectorNHF, NAME) { expectMatchesRvss<RV5StageProcessorNHF>(PROGRAM, Mode::NhForward); } \
    TEST(RV5StageVectorNHNF, NAME) { expectMatchesRvss<RV5StageProcessorNHNF>(PROGRAM, Mode::NhNoFwd); }

PIPELINE_TESTS(E32DependentChain, progE32Chain())
PIPELINE_TESTS(E64DependentChainAllInstructions, progE64Chain())
PIPELINE_TESTS(LoadUseE8, progLoadUse(8))
PIPELINE_TESTS(LoadUseE16, progLoadUse(16))
PIPELINE_TESTS(LoadUseE32, progLoadUse(32))
PIPELINE_TESTS(LoadUseE64, progLoadUse(64))
PIPELINE_TESTS(VsetvliThenImmediateVectorOp, progVsetvliBypass())
PIPELINE_TESTS(ScalarResultFeedsVectorInstruction, progScalarToVector())
PIPELINE_TESTS(VectorResultFeedsScalarInstruction, progVectorToScalar())
PIPELINE_TESTS(Vrgb2yPlanesLoadedJustBefore, progRgb())
PIPELINE_TESTS(TailUndisturbed, progTail())
PIPELINE_TESTS(Random1, progRandom(1, 60))
PIPELINE_TESTS(Random2, progRandom(2, 60))
PIPELINE_TESTS(Random3, progRandom(3, 60))
PIPELINE_TESTS(Random4, progRandom(4, 60))
PIPELINE_TESTS(Random5, progRandom(5, 60))
PIPELINE_TESTS(Random6, progRandom(6, 60))
PIPELINE_TESTS(Random7, progRandom(7, 80))
PIPELINE_TESTS(Random8, progRandom(8, 80))

// ---- stall counts --------------------------------------------------------------------------

namespace
{
Lines timing(const std::string &first, const std::string &second, const std::string &between = "")
{
    Lines p = preamble(99);
    p.push_back("vsetvli x8, x0, e64, m1");
    p.push_back("vle64.v v1, (x5)");
    p.push_back("vle64.v v2, (x6)");
    p.push_back("vadd.vv v8, v1, v2"); // spacing so the setup loads are not part of the hazard
    p.push_back("vadd.vv v8, v1, v2");
    p.push_back("vadd.vv v8, v1, v2");
    p.push_back(first);
    if (!between.empty())
        p.push_back(between);
    p.push_back(second);
    return p;
}
} // namespace

TEST(RV5StageVectorStalls, ForwardingRemovesVectorRawStalls)
{
    const auto dep = runOn<RV5StageProcessorHF>(timing("vadd.vv v3, v1, v2", "vadd.vv v4, v3, v2"));
    const auto indep = runOn<RV5StageProcessorHF>(timing("vadd.vv v3, v1, v2", "vadd.vv v4, v1, v2"));
    EXPECT_EQ(dep.cycles, indep.cycles);
}

TEST(RV5StageVectorStalls, ForwardingStallsOneCycleOnVectorLoadUse)
{
    const auto dep = runOn<RV5StageProcessorHF>(timing("vle64.v v3, (x5)", "vadd.vv v4, v3, v2"));
    const auto indep = runOn<RV5StageProcessorHF>(timing("vle64.v v3, (x5)", "vadd.vv v4, v1, v2"));
    EXPECT_EQ(dep.cycles, indep.cycles + 1);
}

TEST(RV5StageVectorStalls, NoForwardingStallsTwoCyclesOnBackToBackRaw)
{
    const auto dep = runOn<RV5StageProcessorHNF>(timing("vadd.vv v3, v1, v2", "vadd.vv v4, v3, v2"));
    const auto indep = runOn<RV5StageProcessorHNF>(timing("vadd.vv v3, v1, v2", "vadd.vv v4, v1, v2"));
    EXPECT_EQ(dep.cycles, indep.cycles + 2);
}

TEST(RV5StageVectorStalls, NoForwardingStallsOneCycleAtDistanceTwo)
{
    const auto dep = runOn<RV5StageProcessorHNF>(
        timing("vadd.vv v3, v1, v2", "vadd.vv v4, v3, v2", "vadd.vv v5, v1, v2"));
    const auto indep = runOn<RV5StageProcessorHNF>(
        timing("vadd.vv v3, v1, v2", "vadd.vv v4, v1, v2", "vadd.vv v5, v1, v2"));
    EXPECT_EQ(dep.cycles, indep.cycles + 1);
}

TEST(RV5StageVectorStalls, NoForwardingStallsOnVectorToScalarDependency)
{
    // vsad writes x10; the dependent add must wait for it in the hazard-detecting pipelines
    const auto dep = runOn<RV5StageProcessorHNF>(timing("vsad x10, v1, v2", "add x11, x10, x10"));
    const auto indep = runOn<RV5StageProcessorHNF>(timing("vsad x10, v1, v2", "add x11, x12, x12"));
    EXPECT_EQ(dep.cycles, indep.cycles + 2);
}

// ---- undo / redo ---------------------------------------------------------------------------

namespace
{
template <class VM>
void undoRedoRoundTrip()
{
    setupVmStateDirectory();
    VM vm;
    std::istringstream stream(join(progE64Chain()));
    AssembledProgram program = assemble(stream);
    vm.LoadProgram(program);
    uint64_t steps = 0;
    while (vm.GetProgramCounter() < vm.program_size_ && steps < 100000)
    {
        vm.Step();
        ++steps;
    }
    for (int i = 0; i < 12; ++i)
    {
        vm.Step();
        ++steps;
    }
    const Snapshot finalState = snapshot(vm);

    for (uint64_t i = 0; i < steps; ++i)
        vm.Undo();
    const Snapshot start = snapshot(vm);
    bool clean = start.vl == 0;
    for (int i = 1; i < 32; ++i)
        clean = clean && start.x[i] == 0;
    for (int i = 0; i < 32; ++i)
        for (auto b : start.v[i])
            clean = clean && b == 0;
    for (auto b : start.mem)
        clean = clean && b == 0;
    EXPECT_EQ(clean, true);

    for (uint64_t i = 0; i < steps; ++i)
        vm.Redo();
    EXPECT_EQ(sameState(finalState, snapshot(vm)), true);
}
} // namespace

TEST(RV5StageVectorUndoRedo, HF) { undoRedoRoundTrip<RV5StageProcessorHF>(); }
TEST(RV5StageVectorUndoRedo, HNF) { undoRedoRoundTrip<RV5StageProcessorHNF>(); }
TEST(RV5StageVectorUndoRedo, NHF) { undoRedoRoundTrip<RV5StageProcessorNHF>(); }
TEST(RV5StageVectorUndoRedo, NHNF) { undoRedoRoundTrip<RV5StageProcessorNHNF>(); }
