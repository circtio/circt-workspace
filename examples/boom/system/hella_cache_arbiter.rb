# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/HellaCacheArbiter.sv:2 (fixed configuration)
class HellaCacheArbiter < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "HellaCacheArbiter"
  end

  output :io_requestor_0_req_ready
  input :io_requestor_0_req_valid
  input :io_requestor_0_req_bits_addr, width: 40
  input :io_requestor_0_s1_kill
  output :io_requestor_0_s2_nack
  output :io_requestor_0_resp_valid
  output :io_requestor_0_resp_bits_data, width: 64
  output :io_requestor_0_s2_xcpt_ae_ld
  input :io_mem_req_ready
  output :io_mem_req_valid
  output :io_mem_req_bits_addr, width: 40
  output :io_mem_s1_kill
  input :io_mem_s2_nack
  input :io_mem_resp_valid
  input :io_mem_resp_bits_data, width: 64
  input :io_mem_s2_xcpt_ae_ld

  behavior do
    io_requestor_0_req_ready <= io_mem_req_ready
    io_requestor_0_s2_nack <= io_mem_s2_nack
    io_requestor_0_resp_valid <= io_mem_resp_valid
    io_requestor_0_resp_bits_data <= io_mem_resp_bits_data
    io_requestor_0_s2_xcpt_ae_ld <= io_mem_s2_xcpt_ae_ld
    io_mem_req_valid <= io_requestor_0_req_valid
    io_mem_req_bits_addr <= io_requestor_0_req_bits_addr
    io_mem_s1_kill <= io_requestor_0_s1_kill
  end
end
