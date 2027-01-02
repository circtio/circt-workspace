# frozen_string_literal: true

require 'spec_helper'
require_relative '../../../examples/riscv/hdl/alu'
require_relative '../../../examples/riscv/hdl/decoder'
require_relative '../../../examples/riscv/hdl/imm_gen'
require_relative '../../../examples/riscv/hdl/branch_cond'
require_relative '../../../examples/riscv/hdl/program_counter'
require_relative '../../../examples/riscv/hdl/register_file'
require_relative '../../../examples/riscv/hdl/memory'
require_relative '../../../examples/riscv/hdl/pipeline/if_id_reg'
require_relative '../../../examples/riscv/hdl/pipeline/id_ex_reg'
require_relative '../../../examples/riscv/hdl/pipeline/ex_mem_reg'
require_relative '../../../examples/riscv/hdl/pipeline/mem_wb_reg'
require_relative '../../../examples/riscv/hdl/pipeline/hazard_unit'
require_relative '../../../examples/riscv/hdl/pipeline/forwarding_unit'

RSpec.describe 'RISC-V Verilog Export' do
  def expect_async_reset_register(verilog)
    expect(verilog).to match(/\balways(?:_ff)?\s+@\(posedge clk or posedge rst\)\s+begin\s+if \(rst\)/)
  end

  describe 'Basic Components' do
    it 'exports ALU to Verilog' do
      expect_verilog_interface(RHDL::Examples::RISCV::ALU, 'riscv_alu')
    end

    it 'exports Decoder to Verilog' do
      expect_verilog_interface(RHDL::Examples::RISCV::Decoder, 'riscv_decoder')
    end

    it 'exports ImmGen to Verilog' do
      expect_verilog_interface(RHDL::Examples::RISCV::ImmGen, 'riscv_imm_gen')
    end

    it 'exports BranchCond to Verilog' do
      expect_verilog_interface(RHDL::Examples::RISCV::BranchCond, 'riscv_branch_cond')
    end

    it 'exports ProgramCounter to Verilog' do
      verilog = expect_verilog_interface(RHDL::Examples::RISCV::ProgramCounter, 'riscv_program_counter')
      expect_async_reset_register(verilog)
      expect(verilog).to match(/assign\s+pc\s*=/)
    end

    it 'exports RegisterFile to Verilog' do
      expect_verilog_interface(RHDL::Examples::RISCV::RegisterFile, 'riscv_register_file')
    end

    it 'supports the software memory peripheral only in the Ruby simulator' do
      klass = RHDL::Examples::RISCV::Memory
      memory = klass.new('ram', size: 64)
      memory.write_word(4, 0xA5B6_C7D8)
      memory.set_input(:addr, 4)
      memory.set_input(:funct3, RHDL::Examples::RISCV::Funct3::WORD)
      memory.set_input(:mem_read, 1)
      memory.propagate
      expect(memory.get_output(:read_data)).to eq(0xA5B6_C7D8)
      expect { klass.to_verilog }.to raise_error(
        CIRCT::Typed::Unsupported, %r{riscv_memory.*simulation-only propagate.*memory.rb:\d+}
      )
    end
  end

  describe 'Pipeline Registers' do
    it 'exports IF_ID_Reg to Verilog' do
      verilog = expect_verilog_interface(RHDL::Examples::RISCV::Pipeline::IF_ID_Reg, 'riscv_pipeline_if_id_reg')
      expect_async_reset_register(verilog)
      expect(verilog).to match(/assign\s+pc_out\s*=/)
      expect(verilog).to match(/assign\s+inst_out\s*=/)
    end

    it 'exports ID_EX_Reg to Verilog' do
      verilog = expect_verilog_interface(RHDL::Examples::RISCV::Pipeline::ID_EX_Reg, 'riscv_pipeline_id_ex_reg')
      expect_async_reset_register(verilog)
      expect(verilog).to match(/assign\s+rs1_data_out\s*=/)
    end

    it 'exports EX_MEM_Reg to Verilog' do
      verilog = expect_verilog_interface(RHDL::Examples::RISCV::Pipeline::EX_MEM_Reg, 'riscv_pipeline_ex_mem_reg')
      expect_async_reset_register(verilog)
      expect(verilog).to match(/assign\s+alu_result_out\s*=/)
    end

    it 'exports MEM_WB_Reg to Verilog' do
      verilog = expect_verilog_interface(RHDL::Examples::RISCV::Pipeline::MEM_WB_Reg, 'riscv_pipeline_mem_wb_reg')
      expect_async_reset_register(verilog)
      expect(verilog).to match(/assign\s+alu_result_out\s*=/)
      expect(verilog).to match(/assign\s+mem_data_out\s*=/)
    end
  end

  describe 'Control Units' do
    it 'exports HazardUnit to Verilog' do
      expect_verilog_interface(RHDL::Examples::RISCV::Pipeline::HazardUnit, 'riscv_pipeline_hazard_unit')
    end

    it 'exports ForwardingUnit to Verilog' do
      expect_verilog_interface(RHDL::Examples::RISCV::Pipeline::ForwardingUnit, 'riscv_pipeline_forwarding_unit')
    end
  end

  describe 'Verilog Syntax Validity' do
    it 'generates valid module declarations' do
      [
        RHDL::Examples::RISCV::ALU,
        RHDL::Examples::RISCV::Decoder,
        RHDL::Examples::RISCV::ProgramCounter,
        RHDL::Examples::RISCV::Pipeline::IF_ID_Reg,
        RHDL::Examples::RISCV::Pipeline::HazardUnit,
        RHDL::Examples::RISCV::Pipeline::ForwardingUnit
      ].each do |component|
        verilog = component.to_verilog
        expect(verilog).to match(/module\s+\w+/)
        expect(verilog).to match(/endmodule/)

        # Verify balanced parentheses
        open_parens = verilog.count('(')
        close_parens = verilog.count(')')
        expect(open_parens).to eq(close_parens), "Unbalanced parentheses in #{component}"

        # Verify balanced begin/end (some components may have none)
        begin_count = verilog.scan(/\bbegin\b/).length
        # Count 'end' that is not followed by 'module' (to exclude 'endmodule')
        end_count = verilog.scan(/\bend\b(?!module)/).length
        expect(begin_count).to eq(end_count), "Unbalanced begin/end in #{component}: #{begin_count} begins, #{end_count} ends"
      end
    end
  end
end
