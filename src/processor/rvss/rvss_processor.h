/**
 * @file rvss_vm.h
 * @brief RVSS VM definition
 * @author Vishank Singh, https://github.com/VishankSingh
 */
#ifndef RVSS_VM_H
#define RVSS_VM_H

#include "processor/processor_base.h"
#include "processor/processor_manager.h"
#include "rvss_control_unit.h"

#include <cstdint>
#include <iostream>
#include <stack>
#include <vector>
#include<array>


// TODO: use a circular buffer instead of a stack for undo/redo
namespace Kites
{
struct RVSingleStageStepDelta : public StepDelta
{
    // uint64_t old_pc;
    // uint64_t new_pc;
    // std::vector<RegisterChange> register_changes;
    // std::vector<MemoryChange> memory_changes;
};

class RVSSProcessor : public ProcessorBase
{
  public:
    RVSSControlUnit control_unit_;
    // intermediate variables
    int64_t execution_result_{};
    int64_t memory_result_{};
    // vsetvli results: computed in Execute(), committed in WriteBack()
    bool is_vsetvli_ = false;
    uint64_t vsetvli_vl_ = 0;
    uint64_t vsetvli_vtype_ = 0;
        // vector instruction state: set in Execute(), used in WriteMemory()/WriteBack()
    bool is_vector_alu_   = false;   // vector result goes to a vector register (vadd, vmul, vmv.v.i, ...)
    bool is_vector_to_gpr_ = false;  // vmv.x.s: vector element 0 goes to a general register
    std::array<uint8_t, 16> vector_result_{};
    // int64_t memory_address_{};
    // int64_t memory_data_{};
    uint64_t return_address_{};

    bool branch_flag_ = false;
    int64_t next_pc_{}; // for jal, jalr,

    // CSR intermediate variables
    uint16_t csr_target_address_{};
    uint64_t csr_old_value_{};
    uint64_t csr_write_val_{};
    uint8_t csr_uimm_{};

    std::stack<StepDelta> undo_stack_;
    std::stack<StepDelta> redo_stack_;

    RVSingleStageStepDelta current_delta_;

    // Temporary data for vector load operations.
    std::array<uint8_t, 16> vector_memory_data_{};

    void Fetch();

    void Decode();

    void Execute();
    void ExecuteFloat();
    void ExecuteDouble();
    void ExecuteCsr();
    void HandleSyscall();
    // Vector memory operation.
    void WriteMemoryVector();
    void WriteMemory();
    void WriteMemoryFloat();
    void WriteMemoryDouble();

    void WriteBack();
    void WriteBackFloat();
    void WriteBackDouble();
    void WriteBackCsr();

    RVSSProcessor();
    ~RVSSProcessor();

    void Run() override;
    void DebugRun() override;
    void Step() override;
    void Undo() override;
    void Redo() override;
    void Reset() override;

    void SetActiveWireNames() override;
    void setProcessorState() override;

    void PrintType()
    {
        std::cout << "rvssvm" << std::endl;
    }
};
}//namespace Kites
#endif // RVSS_VM_H
