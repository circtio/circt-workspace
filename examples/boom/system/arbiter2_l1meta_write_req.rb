# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/Arbiter2_L1MetaWriteReq.sv:2 (fixed configuration)
class Arbiter2L1metaWriteReq < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "Arbiter2_L1MetaWriteReq"
  end

  output :io_in_0_ready
  input :io_in_0_valid
  input :io_in_0_bits_idx, width: 6
  input :io_in_0_bits_way_en, width: 4
  input :io_in_0_bits_data_coh_state, width: 2
  input :io_in_0_bits_data_tag, width: 20
  output :io_in_1_ready
  input :io_in_1_valid
  input :io_in_1_bits_idx, width: 6
  input :io_in_1_bits_way_en, width: 4
  input :io_in_1_bits_data_coh_state, width: 2
  input :io_in_1_bits_data_tag, width: 20
  input :io_out_ready
  output :io_out_valid
  output :io_out_bits_idx, width: 6
  output :io_out_bits_way_en, width: 4
  output :io_out_bits_data_coh_state, width: 2
  output :io_out_bits_data_tag, width: 20

  behavior do
    io_in_0_ready <= io_out_ready
    io_in_1_ready <= ((~io_in_0_valid) & io_out_ready)
    io_out_valid <= (io_in_0_valid | io_in_1_valid)
    io_out_bits_idx <= mux(io_in_0_valid, io_in_0_bits_idx, io_in_1_bits_idx)
    io_out_bits_way_en <= mux(io_in_0_valid, io_in_0_bits_way_en, io_in_1_bits_way_en)
    io_out_bits_data_coh_state <= mux(io_in_0_valid, io_in_0_bits_data_coh_state, io_in_1_bits_data_coh_state)
    io_out_bits_data_tag <= mux(io_in_0_valid, io_in_0_bits_data_tag, io_in_1_bits_data_tag)
  end
end
