/**
 * File Name: alu.cpp
 * Author: Vishank Singh
 * Github: https://github.com/VishankSingh
 */

#include "processor/alu.h"
#include <cfenv>
#include <cmath>
#include <cstdint>
#include <cstring>

namespace Kites
{
namespace alu
{

[[nodiscard]] std::pair<uint64_t, bool> Alu::execute(AluOp op, uint64_t a, uint64_t b)
{
    switch (op)
    {
    case AluOp::ADD:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<int64_t>(b);
        int64_t result = sa + sb;
        bool overflow = __builtin_add_overflow(sa, sb, &result);
        return {static_cast<uint64_t>(result), overflow};
    }
    case AluOp::ADDW:
    {
        auto sa = static_cast<int32_t>(a);
        auto sb = static_cast<int32_t>(b);
        int32_t result = sa + sb;
        bool overflow = __builtin_add_overflow(sa, sb, &result);
        return {static_cast<uint64_t>(static_cast<int32_t>(result)), overflow};
    }
    case AluOp::SUB:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<int64_t>(b);
        int64_t result = sa - sb;
        bool overflow = __builtin_sub_overflow(sa, sb, &result);
        return {static_cast<uint64_t>(result), overflow};
    }
    case AluOp::SUBW:
    {
        auto sa = static_cast<int32_t>(a);
        auto sb = static_cast<int32_t>(b);
        int32_t result = sa - sb;
        bool overflow = __builtin_sub_overflow(sa, sb, &result);
        return {static_cast<uint64_t>(static_cast<int32_t>(result)), overflow};
    }
    case AluOp::MUL:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<int64_t>(b);
        int64_t result = sa * sb;
        bool overflow = __builtin_mul_overflow(sa, sb, &result);
        return {static_cast<uint64_t>(result), overflow};
    }
    case AluOp::MULH:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<int64_t>(b);
        // TODO: do something about this, msvc doesnt support __int128

#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpedantic"
        __int128 result = static_cast<__int128>(sa) * static_cast<__int128>(sb);
        auto high_result = static_cast<int64_t>(result >> 64);
#pragma GCC diagnostic pop

        return {static_cast<uint64_t>(high_result), false};
    }
    case AluOp::MULHSU:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<uint64_t>(b);

#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpedantic"
        __int128 result = static_cast<__int128>(sa) * static_cast<__int128>(sb);
        auto high_result = static_cast<int64_t>(result >> 64);
#pragma GCC diagnostic pop

        return {static_cast<uint64_t>(high_result), false};
    }
    case AluOp::MULHU:
    {
        auto ua = static_cast<uint64_t>(a);
        auto ub = static_cast<uint64_t>(b);

#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Wpedantic"
        __int128 result = static_cast<__int128>(ua) * static_cast<__int128>(ub);
        auto high_result = static_cast<int64_t>(result >> 64);
#pragma GCC diagnostic pop

        return {static_cast<uint64_t>(high_result), false};
    }
    case AluOp::MULW:
    {
        auto sa = static_cast<int32_t>(a);
        auto sb = static_cast<int32_t>(b);
        int64_t result = static_cast<int64_t>(sa) * static_cast<int64_t>(sb);
        auto lower_result = static_cast<int32_t>(result);
        bool overflow = (result != static_cast<int64_t>(static_cast<int32_t>(result)));
        return {static_cast<uint64_t>(lower_result), overflow};
    }
    case AluOp::DIV:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<int64_t>(b);
        if (sb == 0)
        {
            return {static_cast<uint64_t>(-1), false};
        }
        if (sa == INT64_MIN && sb == -1)
        {
            return {static_cast<uint64_t>(INT64_MIN), true};
        }
        int64_t result = sa / sb;
        return {static_cast<uint64_t>(result), false};
    }
    case AluOp::DIVW:
    {
        auto sa = static_cast<int32_t>(a);
        auto sb = static_cast<int32_t>(b);
        if (sb == 0)
        {
            return {static_cast<uint64_t>(static_cast<int64_t>(-1)), false};
        }
        if (sa == INT32_MIN && sb == -1)
        {
            return {static_cast<uint64_t>(static_cast<int64_t>(INT32_MIN)), true};
        }
        int32_t result = sa / sb;
        return {static_cast<uint64_t>(static_cast<int64_t>(result)), false};
    }
    case AluOp::DIVU:
    {
        if (b == 0)
        {
            return {UINT64_MAX, false};
        }
        uint64_t result = a / b;
        return {result, false};
    }
    case AluOp::DIVUW:
    {
        auto ua = static_cast<uint32_t>(a);
        auto ub = static_cast<uint32_t>(b);
        if (ub == 0)
        {
            return {static_cast<uint64_t>(static_cast<int64_t>(-1)), false};
        }
        auto result = static_cast<int32_t>(ua / ub);
        return {static_cast<uint64_t>(static_cast<int64_t>(result)), false};
    }
    case AluOp::REM:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<int64_t>(b);
        if (sb == 0)
        {
            return {static_cast<uint64_t>(sa), false};
        }
        if (sa == INT64_MIN && sb == -1)
        {
            return {0, true};
        }
        int64_t result = sa % sb;
        return {static_cast<uint64_t>(result), false};
    }
    case AluOp::REMW:
    {
        auto sa = static_cast<int32_t>(a);
        auto sb = static_cast<int32_t>(b);
        if (sb == 0)
        {
            return {static_cast<uint64_t>(static_cast<int64_t>(sa)), false};
        }
        if (sa == INT32_MIN && sb == -1)
        {
            return {0, true};
        }
        int32_t result = sa % sb;
        return {static_cast<uint64_t>(static_cast<int64_t>(result)), false};
    }
    case AluOp::REMU:
    {
        if (b == 0)
        {
            return {a, false};
        }
        uint64_t result = a % b;
        return {result, false};
    }
    case AluOp::REMUW:
    {
        auto ua = static_cast<uint32_t>(a);
        auto ub = static_cast<uint32_t>(b);
        if (ub == 0)
        {
            return {static_cast<uint64_t>(static_cast<int64_t>(static_cast<int32_t>(ua))), false};
        }
        auto result = static_cast<int32_t>(ua % ub);
        return {static_cast<uint64_t>(static_cast<int64_t>(result)), false};
    }
    case AluOp::AND:
    {
        return {static_cast<uint64_t>(a & b), false};
    }
    case AluOp::OR:
    {
        return {static_cast<uint64_t>(a | b), false};
    }
    case AluOp::XOR:
    {
        return {static_cast<uint64_t>(a ^ b), false};
    }
    case AluOp::SLL:
    {
        uint64_t result = a << (b & 63);
        return {result, false};
    }
    case AluOp::SLLW:
    {
        auto sa = static_cast<uint32_t>(a);
        auto sb = static_cast<uint32_t>(b);
        uint32_t result = sa << (sb & 31);
        return {static_cast<uint64_t>(static_cast<int32_t>(result)), false};
    }
    case AluOp::SRL:
    {
        uint64_t result = a >> (b & 63);
        return {result, false};
    }
    case AluOp::SRLI:
    {
        uint64_t result = a >> (b & 63);
        return {result, false};
    }
    case AluOp::SRLW:
    {
        auto sa = static_cast<uint32_t>(a);
        auto sb = static_cast<uint32_t>(b);
        uint32_t result = sa >> (sb & 31);
        return {static_cast<uint64_t>(static_cast<int32_t>(result)), false};
    }
    case AluOp::SRA:
    {
        auto sa = static_cast<int64_t>(a);
        return {static_cast<uint64_t>(sa >> (b & 63)), false};
    }
    case AluOp::SRAI:
    {
        auto sa = static_cast<int64_t>(a);
        return {static_cast<uint64_t>(sa >> (b & 63)), false};
    }
    case AluOp::SRAW:
    {
        auto sa = static_cast<int32_t>(a);
        return {static_cast<uint64_t>(sa >> (b & 31)), false};
    }
    case AluOp::SLT:
    {
        auto sa = static_cast<int64_t>(a);
        auto sb = static_cast<int64_t>(b);
        return {static_cast<uint64_t>(sa < sb), false};
    }
    case AluOp::SLTU:
    {
        return {static_cast<uint64_t>(a < b), false};
    }
    default:
        return {0, false};
    }
}

[[nodiscard]] std::pair<uint64_t, uint8_t> Alu::fpexecute(AluOp op, uint64_t ina, uint64_t inb,
                                                          uint64_t inc, uint8_t rm)
{
    float a, b, c;
    std::memcpy(&a, &ina, sizeof(float));
    std::memcpy(&b, &inb, sizeof(float));
    std::memcpy(&c, &inc, sizeof(float));
    float result = 0.0;
    uint64_t int_result = 0;
    bool is_int_result = false;
    // int_result is used for instructions like feq flt
    // where the result is either 0 or 1

    uint8_t fcsr = 0;

    int original_rm = std::fegetround();

    switch (rm)
    {
    case 0b000:
        std::fesetround(FE_TONEAREST);
        break; // RNE
    case 0b001:
        std::fesetround(FE_TOWARDZERO);
        break; // RTZ
    case 0b010:
        std::fesetround(FE_DOWNWARD);
        break; // RDN
    case 0b011:
        std::fesetround(FE_UPWARD);
        break; // RUP
               // 0b100 RMM, unsupported
    default:
        break;
    }

    std::feclearexcept(FE_ALL_EXCEPT);

    switch (op)
    {
    case AluOp::ADD:
    {
        auto sa = static_cast<int64_t>(ina);
        auto sb = static_cast<int64_t>(inb);
        int64_t res = sa + sb;
        // bool overflow = __builtin_add_overflow(sa, sb, &res); // TODO: check this
        return {static_cast<uint64_t>(res), 0};
    }
    case AluOp::FMADD_S:
    {
        result = std::fma(a, b, c);
        break;
    }
    case AluOp::FMSUB_S:
    {
        result = std::fma(a, b, -c);
        break;
    }
    case AluOp::FNMADD_S:
    {
        result = std::fma(-a, b, -c);
        break;
    }
    case AluOp::FNMSUB_S:
    {
        result = std::fma(-a, b, c);
        break;
    }
    case AluOp::FADD_S:
    {
        result = a + b;
        break;
    }
    case AluOp::FSUB_S:
    {
        result = a - b;
        break;
    }
    case AluOp::FMUL_S:
    {
        result = a * b;
        break;
    }
    case AluOp::FDIV_S:
    {
        if (b == 0.0f)
        {
            result = std::numeric_limits<float>::quiet_NaN();
            fcsr |= FCSR_DIV_BY_ZERO;
        }
        else
        {
            result = a / b;
        }
        break;
    }
    case AluOp::FSQRT_S:
    {
        if (a < 0.0f)
        {
            result = std::numeric_limits<float>::quiet_NaN();
            fcsr |= FCSR_INVALID_OP;
        }
        else
        {
            result = std::sqrt(a);
        }
        break;
    }
    case AluOp::FCVT_W_S:
    {
        if (!std::isfinite(a) || a > static_cast<float>(INT32_MAX) ||
            a < static_cast<float>(INT32_MIN))
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            auto res = static_cast<int64_t>(static_cast<int32_t>(a > 0 ? INT32_MAX : INT32_MIN));
            return {static_cast<uint64_t>(res), fcsr};
        }
        else
        {
            auto ires = static_cast<int32_t>(std::nearbyint(a));
            auto res = static_cast<int64_t>(ires); // sign-extend
            fesetround(original_rm);
            return {static_cast<uint64_t>(res), fcsr};
        }
        break;
    }
    case AluOp::FCVT_WU_S:
    {
        if (!std::isfinite(a) || a > static_cast<float>(UINT32_MAX) || a < 0.0f)
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            uint32_t saturate = (a < 0.0f) ? 0 : UINT32_MAX;
            auto res = static_cast<int64_t>(static_cast<int32_t>(saturate)); // sign-extend
            return {static_cast<uint64_t>(res), fcsr};
        }
        else
        {
            auto ires = static_cast<uint32_t>(std::nearbyint(a));
            auto res = static_cast<int64_t>(static_cast<int32_t>(ires)); // sign-extend
            fesetround(original_rm);
            return {static_cast<uint64_t>(res), fcsr};
        }
        break;
    }
    case AluOp::FCVT_L_S:
    {
        if (!std::isfinite(a) || a > static_cast<float>(INT64_MAX) ||
            a < static_cast<float>(INT64_MIN))
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            int64_t saturate = (a < 0.0f) ? INT64_MIN : INT64_MAX;
            return {static_cast<uint64_t>(saturate), fcsr};
        }
        else
        {
            auto ires = static_cast<int64_t>(std::nearbyint(a));
            fesetround(original_rm);
            return {static_cast<uint64_t>(ires), fcsr};
        }
        break;
    }
    case AluOp::FCVT_LU_S:
    {
        if (!std::isfinite(a) || a > static_cast<float>(UINT64_MAX) || a < 0.0f)
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            uint64_t saturate = (a < 0.0f) ? 0 : UINT64_MAX;
            return {saturate, fcsr};
        }
        else
        {
            auto ires = static_cast<uint64_t>(std::nearbyint(a));
            fesetround(original_rm);
            return {ires, fcsr};
        }
        break;
    }
    case AluOp::FCVT_S_W:
    {
        auto ia = static_cast<int32_t>(ina);
        result = static_cast<float>(ia);
        break;
    }
    case AluOp::FCVT_S_WU:
    {
        auto ua = static_cast<uint32_t>(ina);
        result = static_cast<float>(ua);
        break;
    }
    case AluOp::FCVT_S_L:
    {
        auto la = static_cast<int64_t>(ina);
        result = static_cast<float>(la);
        break;
    }
    case AluOp::FCVT_S_LU:
    {
        auto ula = static_cast<uint64_t>(ina);
        result = static_cast<float>(ula);
        break;
    }
    case AluOp::FSGNJ_S:
    {
        auto a_bits = static_cast<uint32_t>(ina);
        auto b_bits = static_cast<uint32_t>(inb);
        uint32_t temp = (a_bits & 0x7FFFFFFF) | (b_bits & 0x80000000);
        std::memcpy(&result, &temp, sizeof(float));
        break;
    }
    case AluOp::FSGNJN_S:
    {
        auto a_bits = static_cast<uint32_t>(ina);
        auto b_bits = static_cast<uint32_t>(inb);
        uint32_t temp = (a_bits & 0x7FFFFFFF) | (~b_bits & 0x80000000);
        std::memcpy(&result, &temp, sizeof(float));
        break;
    }
    case AluOp::FSGNJX_S:
    {
        auto a_bits = static_cast<uint32_t>(ina);
        auto b_bits = static_cast<uint32_t>(inb);
        uint32_t temp = (a_bits & 0x7FFFFFFF) | ((a_bits ^ b_bits) & 0x80000000);
        std::memcpy(&result, &temp, sizeof(float));
        break;
    }
    case AluOp::FMIN_S:
    {
        if (std::isnan(a) && !std::isnan(b))
        {
            result = b;
        }
        else if (!std::isnan(a) && std::isnan(b))
        {
            result = a;
        }
        else if (std::signbit(a) != std::signbit(b) && a == b)
        {
            result = -0.0f; // Both zero but with different signs — return -0.0
        }
        else
        {
            result = std::fmin(a, b);
        }
        break;
    }
    case AluOp::FMAX_S:
    {
        if (std::isnan(a) && !std::isnan(b))
        {
            result = b;
        }
        else if (!std::isnan(a) && std::isnan(b))
        {
            result = a;
        }
        else if (std::signbit(a) != std::signbit(b) && a == b)
        {
            result = 0.0f; // Both zero but with different signs — return +0.0
        }
        else
        {
            result = std::fmax(a, b);
        }
        break;
    }
    case AluOp::FEQ_S:
    {
        is_int_result = true;
        if (std::isnan(a) || std::isnan(b))
        {
            int_result = 0;
        }
        else
        {
            int_result = (a == b) ? 1 : 0;
        }
        break;
    }
    case AluOp::FLT_S:
    {
        is_int_result = true;
        if (std::isnan(a) || std::isnan(b))
        {
            int_result = 0;
        }
        else
        {
            int_result = (a < b) ? 1 : 0;
        }
        break;
    }
    case AluOp::FLE_S:
    {
        is_int_result = true;
        if (std::isnan(a) || std::isnan(b))
        {
            int_result = 0;
        }
        else
        {
            int_result = (a <= b) ? 1 : 0;
        }
        break;
    }
    case AluOp::FCLASS_S:
    {
        auto a_bits = static_cast<uint32_t>(ina);
        float af;
        std::memcpy(&af, &a_bits, sizeof(float));
        uint16_t res = 0;

        if (std::signbit(af) && std::isinf(af))
            res |= 1 << 0; // -inf
        else if (std::signbit(af) && std::fpclassify(af) == FP_NORMAL)
            res |= 1 << 1; // -normal
        else if (std::signbit(af) && std::fpclassify(af) == FP_SUBNORMAL)
            res |= 1 << 2; // -subnormal
        else if (std::signbit(af) && af == 0.0f)
            res |= 1 << 3; // -zero
        else if (!std::signbit(af) && af == 0.0f)
            res |= 1 << 4; // +zero
        else if (!std::signbit(af) && std::fpclassify(af) == FP_SUBNORMAL)
            res |= 1 << 5; // +subnormal
        else if (!std::signbit(af) && std::fpclassify(af) == FP_NORMAL)
            res |= 1 << 6; // +normal
        else if (!std::signbit(af) && std::isinf(af))
            res |= 1 << 7; // +inf
        else if (std::isnan(af) && (a_bits & 0x00400000) == 0)
            res |= 1 << 8; // signaling NaN
        else if (std::isnan(af))
            res |= 1 << 9; // quiet NaN

        std::fesetround(original_rm);
        return {res, fcsr};
    }
    case AluOp::FMV_X_W:
    {
        int32_t float_bits;
        std::memcpy(&float_bits, &ina, sizeof(float));
        auto sign_extended = static_cast<int64_t>(float_bits);
        return {static_cast<uint64_t>(sign_extended), fcsr};
    }
    case AluOp::FMV_W_X:
    {
        auto int_bits = static_cast<uint32_t>(ina & 0xFFFFFFFF);
        std::memcpy(&result, &int_bits, sizeof(float));
        break;
    }
    default:
        break;
    }

    int raised = std::fetestexcept(FE_ALL_EXCEPT);
    if (raised & FE_INVALID)
        fcsr |= FCSR_INVALID_OP;
    if (raised & FE_DIVBYZERO)
        fcsr |= FCSR_DIV_BY_ZERO;
    if (raised & FE_OVERFLOW)
        fcsr |= FCSR_OVERFLOW;
    if (raised & FE_UNDERFLOW)
        fcsr |= FCSR_UNDERFLOW;
    if (raised & FE_INEXACT)
        fcsr |= FCSR_INEXACT;

    std::fesetround(original_rm);
    if (is_int_result)
    {
        return {int_result, fcsr};
    }
    uint32_t result_bits = 0;
    std::memcpy(&result_bits, &result, sizeof(result));
    return {static_cast<uint64_t>(result_bits), fcsr};
}

[[nodiscard]] std::pair<uint64_t, bool> Alu::dfpexecute(AluOp op, uint64_t ina, uint64_t inb,
                                                        uint64_t inc, uint8_t rm)
{
    double a, b, c;
    std::memcpy(&a, &ina, sizeof(double));
    std::memcpy(&b, &inb, sizeof(double));
    std::memcpy(&c, &inc, sizeof(double));
    double result = 0.0;
    uint64_t int_result = 0;
    bool is_int_result = false;
    // int_result is used for instructions like feq flt
    // where the result is either 0 or 1

    uint8_t fcsr = 0;

    int original_rm = std::fegetround();

    switch (rm)
    {
    case 0b000:
        std::fesetround(FE_TONEAREST);
        break; // RNE
    case 0b001:
        std::fesetround(FE_TOWARDZERO);
        break; // RTZ
    case 0b010:
        std::fesetround(FE_DOWNWARD);
        break; // RDN
    case 0b011:
        std::fesetround(FE_UPWARD);
        break; // RUP
               // 0b100 RMM, unsupported
    default:
        break;
    }

    std::feclearexcept(FE_ALL_EXCEPT);

    switch (op)
    {
    case AluOp::ADD:
    {
        auto sa = static_cast<int64_t>(ina);
        auto sb = static_cast<int64_t>(inb);
        int64_t res = sa + sb;
        // bool overflow = __builtin_add_overflow(sa, sb, &res); // TODO: check this
        return {static_cast<uint64_t>(res), 0};
    }
    case AluOp::FMADD_D:
    {
        result = std::fma(a, b, c);
        break;
    }
    case AluOp::FMSUB_D:
    {
        result = std::fma(a, b, -c);
        break;
    }
    case AluOp::FNMADD_D:
    {
        result = std::fma(-a, b, -c);
        break;
    }
    case AluOp::FNMSUB_D:
    {
        result = std::fma(-a, b, c);
        break;
    }
    case AluOp::FADD_D:
    {
        result = a + b;
        break;
    }
    case AluOp::FSUB_D:
    {
        result = a - b;
        break;
    }
    case AluOp::FMUL_D:
    {
        result = a * b;
        break;
    }
    case AluOp::FDIV_D:
    {
        if (b == 0.0)
        {
            result = std::numeric_limits<double>::quiet_NaN();
            fcsr |= FCSR_DIV_BY_ZERO;
        }
        else
        {
            result = a / b;
        }
        break;
    }
    case AluOp::FSQRT_D:
    {
        if (a < 0.0)
        {
            result = std::numeric_limits<double>::quiet_NaN();
            fcsr |= FCSR_INVALID_OP;
        }
        else
        {
            result = std::sqrt(a);
        }
        break;
    }
    case AluOp::FCVT_W_D:
    {
        if (!std::isfinite(a) || a > static_cast<double>(INT32_MAX) ||
            a < static_cast<double>(INT32_MIN))
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            int32_t saturate = (a < 0.0) ? INT32_MIN : INT32_MAX;
            auto res = static_cast<int64_t>(saturate); // sign-extend to XLEN
            return {static_cast<uint64_t>(res), fcsr};
        }
        else
        {
            auto ires = static_cast<int32_t>(std::nearbyint(a));
            auto res = static_cast<int64_t>(ires); // sign-extend to XLEN
            fesetround(original_rm);
            return {static_cast<uint64_t>(res), fcsr};
        }
        break;
    }
    case AluOp::FCVT_WU_D:
    {
        if (!std::isfinite(a) || a > static_cast<double>(UINT32_MAX) || a < 0.0)
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            uint32_t saturate = (a < 0.0) ? 0 : UINT32_MAX;
            auto res = static_cast<int64_t>(static_cast<int32_t>(saturate)); // sign-extend per spec
            return {static_cast<uint64_t>(res), fcsr};
        }
        else
        {
            auto ires = static_cast<uint32_t>(std::nearbyint(a));
            auto res = static_cast<int64_t>(static_cast<int32_t>(ires)); // sign-extend
            fesetround(original_rm);
            return {static_cast<uint64_t>(res), fcsr};
        }
        break;
    }
    case AluOp::FCVT_L_D:
    {
        if (!std::isfinite(a) || a > static_cast<double>(INT64_MAX) ||
            a < static_cast<double>(INT64_MIN))
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            int64_t saturate = (a < 0.0) ? INT64_MIN : INT64_MAX;
            return {static_cast<uint64_t>(saturate), fcsr};
        }
        else
        {
            auto ires = static_cast<int64_t>(std::nearbyint(a));
            fesetround(original_rm);
            return {static_cast<uint64_t>(ires), fcsr};
        }
        break;
    }
    case AluOp::FCVT_LU_D:
    {
        if (!std::isfinite(a) || a > static_cast<double>(UINT64_MAX) || a < 0.0)
        {
            fcsr |= FCSR_INVALID_OP;
            fesetround(original_rm);
            uint64_t saturate = (a < 0.0) ? 0 : UINT64_MAX;
            return {saturate, fcsr};
        }
        else
        {
            auto ires = static_cast<uint64_t>(std::nearbyint(a));
            fesetround(original_rm);
            return {ires, fcsr};
        }
        break;
    }
    case AluOp::FCVT_D_W:
    {
        auto ia = static_cast<int32_t>(ina);
        result = static_cast<double>(ia);
        break;
    }
    case AluOp::FCVT_D_WU:
    {
        auto ua = static_cast<uint32_t>(ina);
        result = static_cast<double>(ua);
        break;
    }
    case AluOp::FCVT_D_L:
    {
        auto la = static_cast<int64_t>(ina);
        result = static_cast<double>(la);
        break;
    }
    case AluOp::FCVT_S_LU:
    {
        auto ula = static_cast<uint64_t>(ina);
        result = static_cast<double>(ula);
        break;
    }
    case AluOp::FSGNJ_D:
    {
        auto a_bits = static_cast<uint64_t>(ina);
        auto b_bits = static_cast<uint64_t>(inb);
        uint64_t temp = (a_bits & 0x7FFFFFFFFFFFFFFF) | (b_bits & 0x8000000000000000);
        std::memcpy(&result, &temp, sizeof(double));
        break;
    }
    case AluOp::FSGNJN_D:
    {
        auto a_bits = static_cast<uint64_t>(ina);
        auto b_bits = static_cast<uint64_t>(inb);
        uint64_t temp = (a_bits & 0x7FFFFFFFFFFFFFFF) | (~b_bits & 0x8000000000000000);
        std::memcpy(&result, &temp, sizeof(double));
        break;
    }
    case AluOp::FSGNJX_D:
    {
        auto a_bits = static_cast<uint64_t>(ina);
        auto b_bits = static_cast<uint64_t>(inb);
        uint64_t temp = (a_bits & 0x7FFFFFFFFFFFFFFF) | ((a_bits ^ b_bits) & 0x8000000000000000);
        std::memcpy(&result, &temp, sizeof(double));
        break;
    }
    case AluOp::FMIN_D:
    {
        if (std::isnan(a) && !std::isnan(b))
        {
            result = b;
        }
        else if (!std::isnan(a) && std::isnan(b))
        {
            result = a;
        }
        else if (std::signbit(a) != std::signbit(b) && a == b)
        {
            result = -0.0; // Both zero but with different signs — return -0.0
        }
        else
        {
            result = std::fmin(a, b);
        }
        break;
    }
    case AluOp::FMAX_D:
    {
        if (std::isnan(a) && !std::isnan(b))
        {
            result = b;
        }
        else if (!std::isnan(a) && std::isnan(b))
        {
            result = a;
        }
        else if (std::signbit(a) != std::signbit(b) && a == b)
        {
            result = 0.0; // Both zero but with different signs — return +0.0
        }
        else
        {
            result = std::fmax(a, b);
        }
        break;
    }
    case AluOp::FEQ_D:
    {
        is_int_result = true;
        if (std::isnan(a) || std::isnan(b))
        {
            int_result = 0;
        }
        else
        {
            int_result = (a == b) ? 1 : 0;
        }
        break;
    }
    case AluOp::FLT_D:
    {
        is_int_result = true;
        if (std::isnan(a) || std::isnan(b))
        {
            int_result = 0;
        }
        else
        {
            int_result = (a < b) ? 1 : 0;
        }
        break;
    }
    case AluOp::FLE_D:
    {
        is_int_result = true;
        if (std::isnan(a) || std::isnan(b))
        {
            int_result = 0;
        }
        else
        {
            int_result = (a <= b) ? 1 : 0;
        }
        break;
    }
    case AluOp::FCLASS_D:
    {
        uint64_t a_bits = ina;
        double af;
        std::memcpy(&af, &a_bits, sizeof(double));
        uint16_t res = 0;

        if (std::signbit(af) && std::isinf(af))
            res |= 1 << 0; // -inf
        else if (std::signbit(af) && std::fpclassify(af) == FP_NORMAL)
            res |= 1 << 1; // -normal
        else if (std::signbit(af) && std::fpclassify(af) == FP_SUBNORMAL)
            res |= 1 << 2; // -subnormal
        else if (std::signbit(af) && af == 0.0)
            res |= 1 << 3; // -zero
        else if (!std::signbit(af) && af == 0.0)
            res |= 1 << 4; // +zero
        else if (!std::signbit(af) && std::fpclassify(af) == FP_SUBNORMAL)
            res |= 1 << 5; // +subnormal
        else if (!std::signbit(af) && std::fpclassify(af) == FP_NORMAL)
            res |= 1 << 6; // +normal
        else if (!std::signbit(af) && std::isinf(af))
            res |= 1 << 7; // +inf
        else if (std::isnan(af) && (a_bits & 0x0008000000000000) == 0)
            res |= 1 << 8; // signaling NaN
        else if (std::isnan(af))
            res |= 1 << 9; // quiet NaN

        std::fesetround(original_rm);
        return {res, fcsr};
    }
    case AluOp::FCVT_D_S:
    {
        auto fa = static_cast<float>(ina);
        result = static_cast<double>(fa);
        break;
    }
    case AluOp::FCVT_S_D:
    {
        auto da = static_cast<double>(ina);
        result = static_cast<float>(da);
        break;
    }
    case AluOp::FMV_D_X:
    {
        uint64_t double_bits;
        std::memcpy(&double_bits, &ina, sizeof(double));
        return {double_bits, fcsr};
    }
    case AluOp::FMV_X_D:
    {
        uint64_t int_bits = ina & 0xFFFFFFFFFFFFFFFF;
        double out;
        std::memcpy(&out, &int_bits, sizeof(double));
        result = out;
        break;
    }
    default:
        break;
    }

    int raised = std::fetestexcept(FE_ALL_EXCEPT);
    if (raised & FE_INVALID)
        fcsr |= FCSR_INVALID_OP;
    if (raised & FE_DIVBYZERO)
        fcsr |= FCSR_DIV_BY_ZERO;
    if (raised & FE_OVERFLOW)
        fcsr |= FCSR_OVERFLOW;
    if (raised & FE_UNDERFLOW)
        fcsr |= FCSR_UNDERFLOW;
    if (raised & FE_INEXACT)
        fcsr |= FCSR_INEXACT;

    std::fesetround(original_rm);
    if (is_int_result)
    {
        return {int_result, fcsr};
    }

    uint64_t result_bits = 0;
    std::memcpy(&result_bits, &result, sizeof(result));
    return {result_bits, fcsr};
}

void Alu::setFlags(bool carry, bool zero, bool negative, bool overflow)
{
    carry_ = carry;
    zero_ = zero;
    negative_ = negative;
    overflow_ = overflow;
}

namespace
{
// Little-endian helpers for element i of width `bytes` inside a 128-bit vector register.
uint64_t loadLane(const VReg &r, uint64_t i, unsigned bytes)
{
    uint64_t v = 0;
    for (unsigned k = 0; k < bytes; ++k)
        v |= static_cast<uint64_t>(r[i * bytes + k]) << (8 * k);
    return v;
}

void storeLane(VReg &r, uint64_t i, unsigned bytes, uint64_t v)
{
    for (unsigned k = 0; k < bytes; ++k)
        r[i * bytes + k] = static_cast<uint8_t>((v >> (8 * k)) & 0xFF);
}

uint64_t laneMask(unsigned bytes)
{
    return bytes >= 8 ? ~0ULL : ((1ULL << (8 * bytes)) - 1);
}

int64_t signExtendLane(uint64_t v, unsigned bytes)
{
    if (bytes >= 8)
        return static_cast<int64_t>(v);
    const unsigned shift = 64 - 8 * bytes;
    return static_cast<int64_t>(v << shift) >> shift;
}

bool supportedSew(unsigned sew_bytes)
{
    return sew_bytes == 1 || sew_bytes == 2 || sew_bytes == 4 || sew_bytes == 8;
}
} // namespace

VReg Alu::executeVector(VecOp op, const VReg &vs2, const VReg &vs1, const VReg &old_vd,
                        uint64_t vl, unsigned sew_bytes)
{
    VReg result = old_vd; // lanes >= vl keep their old value (tail undisturbed)
    if (!supportedSew(sew_bytes))
        return result;
    const uint64_t max_lanes = result.size() / sew_bytes;
    if (vl > max_lanes)
        vl = max_lanes;

    if (op == VecOp::WREDSUMU)
    {
        // Widening reduction: scalar input/output are 2*SEW wide, element 0 of vs1 / vd.
        const unsigned wbytes = 2 * sew_bytes;
        if (vl == 0 || wbytes > 8)
            return result; // vl = 0: no operation. SEW = 64 would need a 128-bit sum.
        uint64_t acc = loadLane(vs1, 0, wbytes);
        for (uint64_t i = 0; i < vl; ++i)
            acc += loadLane(vs2, i, sew_bytes); // zero-extended
        storeLane(result, 0, wbytes, acc & laneMask(wbytes));
        return result;
    }

    const uint64_t mask = laneMask(sew_bytes);
    for (uint64_t i = 0; i < vl; ++i)
    {
        const uint64_t a = loadLane(vs2, i, sew_bytes); // vs2 element
        const uint64_t b = loadLane(vs1, i, sew_bytes); // vs1 element
        uint64_t r = 0;
        switch (op)
        {
        case VecOp::ADD:
            r = a + b;
            break;
        case VecOp::SUB:
            r = a - b; // vs2 - vs1
            break;
        case VecOp::MIN:
            r = (signExtendLane(a, sew_bytes) < signExtendLane(b, sew_bytes)) ? a : b;
            break;
        case VecOp::MAX:
            r = (signExtendLane(a, sew_bytes) > signExtendLane(b, sew_bytes)) ? a : b;
            break;
        case VecOp::MAXU:
            r = (a > b) ? a : b;
            break;
        case VecOp::ABD: // |a - b| on unsigned elements
            r = (a > b) ? (a - b) : (b - a);
            break;
        case VecOp::GRADMAG: // |gx| + |gy| on signed elements, saturated to SEW bits (unsigned)
        {
            // |x| computed in unsigned arithmetic so that INT64_MIN (SEW=64) does not overflow
            const int64_t gx = signExtendLane(a, sew_bytes);
            const int64_t gy = signExtendLane(b, sew_bytes);
            const uint64_t ax = gx < 0 ? (0 - static_cast<uint64_t>(gx)) : static_cast<uint64_t>(gx);
            const uint64_t ay = gy < 0 ? (0 - static_cast<uint64_t>(gy)) : static_cast<uint64_t>(gy);
            uint64_t mag = 0;
            if (__builtin_add_overflow(ax, ay, &mag))
                mag = UINT64_MAX; // 64-bit sum overflowed: saturate
            r = (mag > mask) ? mask : mag;
            break;
        }
        default:
            return result; // not a vector-vector operation
        }
        storeLane(result, i, sew_bytes, r & mask);
    }
    return result;
}

VReg Alu::executeVectorScalar(VecOp op, const VReg &vs2, uint64_t scalar, const VReg &old_vd,
                              uint64_t vl, unsigned sew_bytes)
{
    VReg result = old_vd;
    if (!supportedSew(sew_bytes))
        return result;
    const uint64_t max_lanes = result.size() / sew_bytes;
    if (vl > max_lanes)
        vl = max_lanes;

    const uint64_t mask = laneMask(sew_bytes);
    const uint64_t x = scalar & mask; // scalar truncated to SEW
    for (uint64_t i = 0; i < vl; ++i)
    {
        const uint64_t a = loadLane(vs2, i, sew_bytes);
        uint64_t r = 0;
        switch (op)
        {
        case VecOp::RSUB:
            r = x - a; // scalar - vs2
            break;
        case VecOp::SRL:
            r = a >> (scalar & (8 * sew_bytes - 1)); // shift amount = low log2(SEW) bits
            break;
        case VecOp::MUL:
            r = a * x;
            break;
        case VecOp::MACC:
            r = x * a + loadLane(old_vd, i, sew_bytes); // vd = x*vs2 + vd
            break;
        case VecOp::MV:
            r = x;
            break;
        default:
            return result; // not a vector-scalar operation
        }
        storeLane(result, i, sew_bytes, r & mask);
    }
    return result;
}

uint64_t Alu::vectorSad(const VReg &vs2, const VReg &vs1, uint64_t vl, unsigned sew_bytes)
{
    if (!supportedSew(sew_bytes))
        return 0;
    const uint64_t max_lanes = vs2.size() / sew_bytes;
    if (vl > max_lanes)
        vl = max_lanes;
    uint64_t sum = 0;
    for (uint64_t i = 0; i < vl; ++i)
    {
        const uint64_t a = loadLane(vs2, i, sew_bytes);
        const uint64_t b = loadLane(vs1, i, sew_bytes);
        sum += (a > b) ? (a - b) : (b - a);
    }
    return sum;
}

VReg Alu::executeRgb2Y(const VReg &r, const VReg &g, const VReg &b, const VReg &old_vd,
                       uint64_t vl, unsigned sew_bytes)
{
    VReg result = old_vd;
    if (!supportedSew(sew_bytes))
        return result;
    const uint64_t max_lanes = result.size() / sew_bytes;
    if (vl > max_lanes)
        vl = max_lanes;
    for (uint64_t i = 0; i < vl; ++i)
    {
        // 128-bit intermediate: at SEW=64 the weighted sum (up to 256 * 2^64) does not fit in 64 bits
        const unsigned __int128 sum =
            static_cast<unsigned __int128>(77) * loadLane(r, i, sew_bytes) +
            static_cast<unsigned __int128>(150) * loadLane(g, i, sew_bytes) +
            static_cast<unsigned __int128>(29) * loadLane(b, i, sew_bytes);
        const uint64_t y = static_cast<uint64_t>(sum >> 8);
        storeLane(result, i, sew_bytes, y & laneMask(sew_bytes));
    }
    return result;
}

VReg Alu::executeConv3(const VReg &x, uint64_t coeffs, const VReg &old_vd, uint64_t vl,
                       unsigned sew_bytes)
{
    VReg result = old_vd;
    if (!supportedSew(sew_bytes))
        return result;
    const uint64_t max_lanes = result.size() / sew_bytes;
    if (vl > max_lanes)
        vl = max_lanes;

    const int64_t c0 = static_cast<int8_t>(coeffs & 0xFF);
    const int64_t c1 = static_cast<int8_t>((coeffs >> 8) & 0xFF);
    const int64_t c2 = static_cast<int8_t>((coeffs >> 16) & 0xFF);
    const unsigned shift = static_cast<unsigned>((coeffs >> 24) & 0x1F);
    // 128-bit signed arithmetic so SEW=64 pixels (up to 2^64-1) cannot overflow
    const __int128 max_value = static_cast<__int128>(laneMask(sew_bytes));

    for (uint64_t i = 0; i < vl; ++i)
    {
        // zero padding at both ends of the active block [0, vl)
        const __int128 left = (i > 0) ? static_cast<__int128>(loadLane(x, i - 1, sew_bytes)) : 0;
        const __int128 mid = static_cast<__int128>(loadLane(x, i, sew_bytes));
        const __int128 right =
            (i + 1 < vl) ? static_cast<__int128>(loadLane(x, i + 1, sew_bytes)) : 0;
        __int128 y = (c0 * left + c1 * mid + c2 * right) >> shift; // arithmetic shift
        if (y < 0)
            y = 0;
        if (y > max_value)
            y = max_value;
        storeLane(result, i, sew_bytes, static_cast<uint64_t>(y));
    }
    return result;
}

int64_t Alu::vectorElement0Signed(const VReg &vs2, unsigned sew_bytes)
{
    if (!supportedSew(sew_bytes))
        return 0;
    return signExtendLane(loadLane(vs2, 0, sew_bytes), sew_bytes);
}

} // namespace alu
}//namespace Kites