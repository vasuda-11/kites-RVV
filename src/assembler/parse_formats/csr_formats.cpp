/**
 * File Name: csr_formats.cpp
 * Author: Vishank Singh
 * Github: https://github.com/VishankSingh
 */

#include "assembler/parser.h"
#include "common/instructions.h"
#include "utils/utils.h"
#include "processor/registers.h"

#include <string>
namespace Kites
{
bool Parser::parse_O_GPR_C_CSR_C_GPR()
{
    if (peekToken(1).line_number == currentToken().line_number &&
        peekToken(1).type == TokenType::GP_REGISTER &&
        peekToken(2).line_number == currentToken().line_number &&
        peekToken(2).type == TokenType::COMMA &&
        peekToken(3).line_number == currentToken().line_number &&
        peekToken(3).type == TokenType::CSR_REGISTER &&
        peekToken(4).line_number == currentToken().line_number &&
        peekToken(4).type == TokenType::COMMA &&
        peekToken(5).line_number == currentToken().line_number &&
        peekToken(5).type == TokenType::GP_REGISTER &&
        (peekToken(6).type == TokenType::EOF_ ||
         peekToken(6).line_number != currentToken().line_number))
    {
        ICUnit block;
        block.setOpcode(currentToken().value);
        block.setLineNumber(currentToken().line_number);
        block.setInstructionIndex(instruction_index_);
        std::string reg;

        reg = reg_alias_to_name.at(peekToken(1).value);
        block.setRd(reg);
        uint32_t csr_value = csr_to_address.at(peekToken(3).value);
        block.setCsr(csr_value);
        reg = reg_alias_to_name.at(peekToken(5).value);
        block.setRs1(reg);

        skipCurrentLine();
        intermediate_code_.emplace_back(block, true);
        instruction_number_line_number_mapping_[instruction_index_] = block.getLineNumber();
        instruction_index_++;
        return true;
    }
    return false;
}

bool Parser::parse_O_GPR_C_CSR_C_I()
{
    if (peekToken(1).line_number == currentToken().line_number &&
        peekToken(1).type == TokenType::GP_REGISTER &&
        peekToken(2).line_number == currentToken().line_number &&
        peekToken(2).type == TokenType::COMMA &&
        peekToken(3).line_number == currentToken().line_number &&
        peekToken(3).type == TokenType::CSR_REGISTER &&
        peekToken(4).line_number == currentToken().line_number &&
        peekToken(4).type == TokenType::COMMA &&
        peekToken(5).line_number == currentToken().line_number &&
        peekToken(5).type == TokenType::NUM &&
        (peekToken(6).type == TokenType::EOF_ ||
         peekToken(6).line_number != currentToken().line_number))
    {
        ICUnit block;
        block.setOpcode(currentToken().value);
        block.setLineNumber(currentToken().line_number);
        block.setInstructionIndex(instruction_index_);
        std::string reg;

        reg = reg_alias_to_name.at(peekToken(1).value);
        block.setRd(reg);
        uint32_t csr_value = csr_to_address.at(peekToken(3).value);
        block.setCsr(csr_value);
        int64_t imm = std::stoll(peekToken(5).value);
        if (0 <= imm && imm <= 31)
        {
            block.setImm(std::to_string(imm));
        }
        else
        {
            recordError(ParseError(peekToken(5).line_number, "Immediate value out of range"));
            errors_.all_errors.emplace_back(errors::ImmediateOutOfRangeError(
                "Immediate value out of range", "Expected:0 <= imm <= 31", filename_,
                peekToken(5).line_number, peekToken(5).column_number,
                GetLineFromFile(filename_, peekToken(5).line_number)));
            skipCurrentLine();
            return true;
        }

        skipCurrentLine();
        intermediate_code_.emplace_back(block, true);
        instruction_number_line_number_mapping_[instruction_index_] = block.getLineNumber();
        instruction_index_++;
        return true;
    }
    return false;
}

bool Parser::parse_O_GPR_C_GPR_C_SEW_C_LMUL()
{
    if (peekToken(1).line_number == currentToken().line_number &&
        peekToken(1).type == TokenType::GP_REGISTER &&
        peekToken(2).line_number == currentToken().line_number &&
        peekToken(2).type == TokenType::COMMA &&
        peekToken(3).line_number == currentToken().line_number &&
        peekToken(3).type == TokenType::GP_REGISTER &&
        peekToken(4).line_number == currentToken().line_number &&
        peekToken(4).type == TokenType::COMMA &&
        peekToken(5).line_number == currentToken().line_number &&
        peekToken(5).type == TokenType::LABEL_REF &&
        peekToken(6).line_number == currentToken().line_number &&
        peekToken(6).type == TokenType::COMMA &&
        peekToken(7).line_number == currentToken().line_number &&
        peekToken(7).type == TokenType::LABEL_REF &&
        (peekToken(8).type == TokenType::EOF_ ||
         peekToken(8).line_number != currentToken().line_number))
    {
        ICUnit block;
        block.setOpcode(currentToken().value);
        block.setLineNumber(currentToken().line_number);
        block.setInstructionIndex(instruction_index_);

        std::string reg;

        reg = reg_alias_to_name.at(peekToken(1).value);
        block.setRd(reg);

        reg = reg_alias_to_name.at(peekToken(3).value);
        block.setRs1(reg);

        std::string sew_token = peekToken(5).value;
        std::string lmul_token = peekToken(7).value;

        uint32_t vsew;

        if (sew_token == "e8")
            vsew = 0;
        else if (sew_token == "e16")
            vsew = 1;
        else if (sew_token == "e32")
            vsew = 2;
        else
        {
            recordError(ParseError(peekToken(5).line_number,
                                   "Unsupported SEW. Expected e8, e16 or e32"));
            skipCurrentLine();
            return true;
        }

        if (lmul_token != "m1")
        {
            recordError(ParseError(peekToken(7).line_number,
                                   "Unsupported LMUL. Only m1 is supported"));
            skipCurrentLine();
            return true;
        }

        uint32_t vtypei = (vsew << 3);
        block.setImm(std::to_string(vtypei));

        skipCurrentLine();
        intermediate_code_.emplace_back(block, true);
        instruction_number_line_number_mapping_[instruction_index_] = block.getLineNumber();
        instruction_index_++;

        return true;
    }

    return false;
}
bool Parser::parse_O_VEC_C_LP_GPR_RP()
{
    if (peekToken(1).line_number == currentToken().line_number &&
        peekToken(1).type == TokenType::VEC_REGISTER &&

        peekToken(2).line_number == currentToken().line_number &&
        peekToken(2).type == TokenType::COMMA &&

        peekToken(3).line_number == currentToken().line_number &&
        peekToken(3).type == TokenType::LPAREN &&

        peekToken(4).line_number == currentToken().line_number &&
        peekToken(4).type == TokenType::GP_REGISTER &&

        peekToken(5).line_number == currentToken().line_number &&
        peekToken(5).type == TokenType::RPAREN &&

        (peekToken(6).type == TokenType::EOF_ ||
         peekToken(6).line_number != currentToken().line_number))
    {
        ICUnit block;

        block.setOpcode(currentToken().value);
        block.setLineNumber(currentToken().line_number);
        block.setInstructionIndex(instruction_index_);

        // Vector destination/source register
        block.setRd(peekToken(1).value);

        // Base address register
        std::string reg = reg_alias_to_name.at(peekToken(4).value);
        block.setRs1(reg);

        skipCurrentLine();

        intermediate_code_.emplace_back(block, true);

        instruction_number_line_number_mapping_[instruction_index_] =
            block.getLineNumber();

        instruction_index_++;

        return true;
    }

    return false;
}
bool Parser::parse_O_VPR_C_VPR_C_VPR()
{
    if (peekToken(1).line_number == currentToken().line_number &&
        peekToken(1).type == TokenType::VEC_REGISTER &&

        peekToken(2).line_number == currentToken().line_number &&
        peekToken(2).type == TokenType::COMMA &&

        peekToken(3).line_number == currentToken().line_number &&
        peekToken(3).type == TokenType::VEC_REGISTER &&

        peekToken(4).line_number == currentToken().line_number &&
        peekToken(4).type == TokenType::COMMA &&

        peekToken(5).line_number == currentToken().line_number &&
        peekToken(5).type == TokenType::VEC_REGISTER &&

        (peekToken(6).type == TokenType::EOF_ ||
         peekToken(6).line_number != currentToken().line_number))
    {
        ICUnit block;

        block.setOpcode(currentToken().value);
        block.setLineNumber(currentToken().line_number);
        block.setInstructionIndex(instruction_index_);

        block.setRd (reg_alias_to_name.at(peekToken(1).value));  // vd
        block.setRs2(reg_alias_to_name.at(peekToken(3).value));  // vs2
        block.setRs1(reg_alias_to_name.at(peekToken(5).value));  // vs1

        skipCurrentLine();

        intermediate_code_.emplace_back(block, true);

        instruction_number_line_number_mapping_[instruction_index_] =
            block.getLineNumber();

        instruction_index_++;

        return true;
    }

    return false;
}
}// namespace Kites
