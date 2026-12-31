# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/TLXbar_MasterXbar_BoomTile_i2_o1_a32d64s3k3z4c.sv:64 (fixed configuration)
class TlXbarMasterXbarBoomTileI2O1A32d64s3k3z4c < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "TLXbar_MasterXbar_BoomTile_i2_o1_a32d64s3k3z4c"
  end

  input :clock
  input :reset
  output :auto_anon_in_1_a_ready
  input :auto_anon_in_1_a_valid
  input :auto_anon_in_1_a_bits_address, width: 32
  output :auto_anon_in_1_d_valid
  output :auto_anon_in_1_d_bits_opcode, width: 3
  output :auto_anon_in_1_d_bits_size, width: 4
  output :auto_anon_in_1_d_bits_data, width: 64
  output :auto_anon_in_0_a_ready
  input :auto_anon_in_0_a_valid
  input :auto_anon_in_0_a_bits_opcode, width: 3
  input :auto_anon_in_0_a_bits_param, width: 3
  input :auto_anon_in_0_a_bits_size, width: 4
  input :auto_anon_in_0_a_bits_source, width: 2
  input :auto_anon_in_0_a_bits_address, width: 32
  input :auto_anon_in_0_a_bits_mask, width: 8
  input :auto_anon_in_0_a_bits_data, width: 64
  input :auto_anon_in_0_b_ready
  output :auto_anon_in_0_b_valid
  output :auto_anon_in_0_b_bits_param, width: 2
  output :auto_anon_in_0_b_bits_size, width: 4
  output :auto_anon_in_0_b_bits_source, width: 2
  output :auto_anon_in_0_b_bits_address, width: 32
  output :auto_anon_in_0_c_ready
  input :auto_anon_in_0_c_valid
  input :auto_anon_in_0_c_bits_opcode, width: 3
  input :auto_anon_in_0_c_bits_param, width: 3
  input :auto_anon_in_0_c_bits_size, width: 4
  input :auto_anon_in_0_c_bits_source, width: 2
  input :auto_anon_in_0_c_bits_address, width: 32
  input :auto_anon_in_0_c_bits_data, width: 64
  input :auto_anon_in_0_d_ready
  output :auto_anon_in_0_d_valid
  output :auto_anon_in_0_d_bits_opcode, width: 3
  output :auto_anon_in_0_d_bits_param, width: 2
  output :auto_anon_in_0_d_bits_size, width: 4
  output :auto_anon_in_0_d_bits_source, width: 2
  output :auto_anon_in_0_d_bits_sink, width: 3
  output :auto_anon_in_0_d_bits_data, width: 64
  output :auto_anon_in_0_e_ready
  input :auto_anon_in_0_e_valid
  input :auto_anon_in_0_e_bits_sink, width: 3
  input :auto_anon_out_a_ready
  output :auto_anon_out_a_valid
  output :auto_anon_out_a_bits_opcode, width: 3
  output :auto_anon_out_a_bits_param, width: 3
  output :auto_anon_out_a_bits_size, width: 4
  output :auto_anon_out_a_bits_source, width: 3
  output :auto_anon_out_a_bits_address, width: 32
  output :auto_anon_out_a_bits_mask, width: 8
  output :auto_anon_out_a_bits_data, width: 64
  output :auto_anon_out_b_ready
  input :auto_anon_out_b_valid
  input :auto_anon_out_b_bits_opcode, width: 3
  input :auto_anon_out_b_bits_param, width: 2
  input :auto_anon_out_b_bits_size, width: 4
  input :auto_anon_out_b_bits_source, width: 3
  input :auto_anon_out_b_bits_address, width: 32
  input :auto_anon_out_b_bits_mask, width: 8
  input :auto_anon_out_b_bits_corrupt
  input :auto_anon_out_c_ready
  output :auto_anon_out_c_valid
  output :auto_anon_out_c_bits_opcode, width: 3
  output :auto_anon_out_c_bits_param, width: 3
  output :auto_anon_out_c_bits_size, width: 4
  output :auto_anon_out_c_bits_source, width: 3
  output :auto_anon_out_c_bits_address, width: 32
  output :auto_anon_out_c_bits_data, width: 64
  output :auto_anon_out_d_ready
  input :auto_anon_out_d_valid
  input :auto_anon_out_d_bits_opcode, width: 3
  input :auto_anon_out_d_bits_param, width: 2
  input :auto_anon_out_d_bits_size, width: 4
  input :auto_anon_out_d_bits_source, width: 3
  input :auto_anon_out_d_bits_sink, width: 3
  input :auto_anon_out_d_bits_denied
  input :auto_anon_out_d_bits_data, width: 64
  input :auto_anon_out_d_bits_corrupt
  input :auto_anon_out_e_ready
  output :auto_anon_out_e_valid
  output :auto_anon_out_e_bits_sink, width: 3

  wire :requestDOI_0_1
  wire :portsBIO_filtered_0_valid
  wire :portsDIO_filtered_0_valid
  wire :portsDIO_filtered_1_valid
  wire :beatsLeft, width: 9
  wire :idle
  wire :readys_valid, width: 2
  wire :readys_mask, width: 2
  wire :_readys_filter_T_1, width: 2
  wire :readys_readys, width: 2
  wire :winner_0
  wire :winner_1
  wire :_out_0_a_valid_T
  wire :state_0
  wire :state_1
  wire :muxState_0
  wire :muxState_1
  wire :portsAOI_filtered_0_ready
  wire :portsAOI_filtered_1_0_ready
  wire :out_0_a_valid
  wire :_readys_mask_T, width: 2
  wire :latch
  wire :_beatsAI_decode_T, width: 27
  wire :monitor_io_in_b_bits_source, width: 2
  wire :monitor_io_in_d_bits_source, width: 2

  instance :monitor, TlMonitor38
  port :clock => [:monitor, :clock]
  port :reset => [:monitor, :reset]
  port :portsAOI_filtered_0_ready => [:monitor, :io_in_a_ready]
  port :auto_anon_in_0_a_valid => [:monitor, :io_in_a_valid]
  port :auto_anon_in_0_a_bits_opcode => [:monitor, :io_in_a_bits_opcode]
  port :auto_anon_in_0_a_bits_param => [:monitor, :io_in_a_bits_param]
  port :auto_anon_in_0_a_bits_size => [:monitor, :io_in_a_bits_size]
  port :auto_anon_in_0_a_bits_source => [:monitor, :io_in_a_bits_source]
  port :auto_anon_in_0_a_bits_address => [:monitor, :io_in_a_bits_address]
  port :auto_anon_in_0_a_bits_mask => [:monitor, :io_in_a_bits_mask]
  port :auto_anon_in_0_b_ready => [:monitor, :io_in_b_ready]
  port :portsBIO_filtered_0_valid => [:monitor, :io_in_b_valid]
  port :auto_anon_out_b_bits_opcode => [:monitor, :io_in_b_bits_opcode]
  port :auto_anon_out_b_bits_param => [:monitor, :io_in_b_bits_param]
  port :auto_anon_out_b_bits_size => [:monitor, :io_in_b_bits_size]
  port :monitor_io_in_b_bits_source => [:monitor, :io_in_b_bits_source]
  port :auto_anon_out_b_bits_address => [:monitor, :io_in_b_bits_address]
  port :auto_anon_out_b_bits_mask => [:monitor, :io_in_b_bits_mask]
  port :auto_anon_out_b_bits_corrupt => [:monitor, :io_in_b_bits_corrupt]
  port :auto_anon_out_c_ready => [:monitor, :io_in_c_ready]
  port :auto_anon_in_0_c_valid => [:monitor, :io_in_c_valid]
  port :auto_anon_in_0_c_bits_opcode => [:monitor, :io_in_c_bits_opcode]
  port :auto_anon_in_0_c_bits_param => [:monitor, :io_in_c_bits_param]
  port :auto_anon_in_0_c_bits_size => [:monitor, :io_in_c_bits_size]
  port :auto_anon_in_0_c_bits_source => [:monitor, :io_in_c_bits_source]
  port :auto_anon_in_0_c_bits_address => [:monitor, :io_in_c_bits_address]
  port :auto_anon_in_0_d_ready => [:monitor, :io_in_d_ready]
  port :portsDIO_filtered_0_valid => [:monitor, :io_in_d_valid]
  port :auto_anon_out_d_bits_opcode => [:monitor, :io_in_d_bits_opcode]
  port :auto_anon_out_d_bits_param => [:monitor, :io_in_d_bits_param]
  port :auto_anon_out_d_bits_size => [:monitor, :io_in_d_bits_size]
  port :monitor_io_in_d_bits_source => [:monitor, :io_in_d_bits_source]
  port :auto_anon_out_d_bits_sink => [:monitor, :io_in_d_bits_sink]
  port :auto_anon_out_d_bits_denied => [:monitor, :io_in_d_bits_denied]
  port :auto_anon_out_d_bits_corrupt => [:monitor, :io_in_d_bits_corrupt]
  port :auto_anon_out_e_ready => [:monitor, :io_in_e_ready]
  port :auto_anon_in_0_e_valid => [:monitor, :io_in_e_valid]
  port :auto_anon_in_0_e_bits_sink => [:monitor, :io_in_e_bits_sink]

  instance :monitor_1, TlMonitor39
  port :clock => [:monitor_1, :clock]
  port :reset => [:monitor_1, :reset]
  port :portsAOI_filtered_1_0_ready => [:monitor_1, :io_in_a_ready]
  port :auto_anon_in_1_a_valid => [:monitor_1, :io_in_a_valid]
  port :auto_anon_in_1_a_bits_address => [:monitor_1, :io_in_a_bits_address]
  port :portsDIO_filtered_1_valid => [:monitor_1, :io_in_d_valid]
  port :auto_anon_out_d_bits_opcode => [:monitor_1, :io_in_d_bits_opcode]
  port :auto_anon_out_d_bits_param => [:monitor_1, :io_in_d_bits_param]
  port :auto_anon_out_d_bits_size => [:monitor_1, :io_in_d_bits_size]
  port :auto_anon_out_d_bits_sink => [:monitor_1, :io_in_d_bits_sink]
  port :auto_anon_out_d_bits_denied => [:monitor_1, :io_in_d_bits_denied]
  port :auto_anon_out_d_bits_corrupt => [:monitor_1, :io_in_d_bits_corrupt]

  sequential clock: :clock do
    _beatsleft_1 = mux((winner_0 & (~auto_anon_in_0_a_bits_opcode[2])), (~_beatsAI_decode_T[11..3]), lit(0, width: 9))
    _beatsleft_2 = mux(latch, _beatsleft_1, (beatsLeft - cat(lit(0, width: 8), (auto_anon_out_a_ready & out_0_a_valid))))
    beatsLeft <= mux(reset, lit(0, width: 9), _beatsleft_2)
    _readys_mask_3 = mux((latch & reduce_or(readys_valid)), (_readys_mask_T | cat(_readys_mask_T[0], lit(0, width: 1))), readys_mask)
    readys_mask <= mux(reset, lit(3, width: 2), _readys_mask_3)
    state_0 <= mux(reset, lit(0, width: 1), mux(idle, winner_0, state_0))
    state_1 <= mux(reset, lit(0, width: 1), mux(idle, winner_1, state_1))
  end

  behavior do
    requestDOI_0_1 <= (auto_anon_out_d_bits_source == lit(4, width: 3))
    portsBIO_filtered_0_valid <= (auto_anon_out_b_valid & (~auto_anon_out_b_bits_source[2]))
    portsDIO_filtered_0_valid <= (auto_anon_out_d_valid & (~auto_anon_out_d_bits_source[2]))
    portsDIO_filtered_1_valid <= (auto_anon_out_d_valid & requestDOI_0_1)
    idle <= (beatsLeft == lit(0, width: 9))
    readys_valid <= cat(auto_anon_in_1_a_valid, auto_anon_in_0_a_valid)
    _readys_filter_T_1 <= (readys_valid & (~readys_mask))
    _readys_readys_4 = (cat(readys_mask[1], (_readys_filter_T_1[1] | readys_mask[0])) & (cat(_readys_filter_T_1[0], auto_anon_in_1_a_valid) | _readys_filter_T_1))
    readys_readys <= (~_readys_readys_4)
    winner_0 <= (readys_readys[0] & auto_anon_in_0_a_valid)
    winner_1 <= (readys_readys[1] & auto_anon_in_1_a_valid)
    _out_0_a_valid_T <= (auto_anon_in_0_a_valid | auto_anon_in_1_a_valid)
    muxState_0 <= mux(idle, winner_0, state_0)
    muxState_1 <= mux(idle, winner_1, state_1)
    portsAOI_filtered_0_ready <= (auto_anon_out_a_ready & mux(idle, readys_readys[0], state_0))
    portsAOI_filtered_1_0_ready <= (auto_anon_out_a_ready & mux(idle, readys_readys[1], state_1))
    out_0_a_valid <= mux(idle, _out_0_a_valid_T, ((state_0 & auto_anon_in_0_a_valid) | (state_1 & auto_anon_in_1_a_valid)))
    _readys_mask_T <= (readys_readys & readys_valid)
    latch <= (idle & auto_anon_out_a_ready)
    _beatsAI_decode_T <= (lit(0xfff, width: 27) << auto_anon_in_0_a_bits_size)
    auto_anon_in_1_a_ready <= portsAOI_filtered_1_0_ready
    auto_anon_in_1_d_valid <= portsDIO_filtered_1_valid
    auto_anon_in_1_d_bits_opcode <= auto_anon_out_d_bits_opcode
    auto_anon_in_1_d_bits_size <= auto_anon_out_d_bits_size
    auto_anon_in_1_d_bits_data <= auto_anon_out_d_bits_data
    auto_anon_in_0_a_ready <= portsAOI_filtered_0_ready
    auto_anon_in_0_b_valid <= portsBIO_filtered_0_valid
    auto_anon_in_0_b_bits_param <= auto_anon_out_b_bits_param
    auto_anon_in_0_b_bits_size <= auto_anon_out_b_bits_size
    auto_anon_in_0_b_bits_source <= auto_anon_out_b_bits_source[1..0]
    auto_anon_in_0_b_bits_address <= auto_anon_out_b_bits_address
    auto_anon_in_0_c_ready <= auto_anon_out_c_ready
    auto_anon_in_0_d_valid <= portsDIO_filtered_0_valid
    auto_anon_in_0_d_bits_opcode <= auto_anon_out_d_bits_opcode
    auto_anon_in_0_d_bits_param <= auto_anon_out_d_bits_param
    auto_anon_in_0_d_bits_size <= auto_anon_out_d_bits_size
    auto_anon_in_0_d_bits_source <= auto_anon_out_d_bits_source[1..0]
    auto_anon_in_0_d_bits_sink <= auto_anon_out_d_bits_sink
    auto_anon_in_0_d_bits_data <= auto_anon_out_d_bits_data
    auto_anon_in_0_e_ready <= auto_anon_out_e_ready
    auto_anon_out_a_valid <= out_0_a_valid
    auto_anon_out_a_bits_opcode <= (mux(muxState_0, auto_anon_in_0_a_bits_opcode, lit(0, width: 3)) | cat(muxState_1, lit(0, width: 2)))
    auto_anon_out_a_bits_param <= mux(muxState_0, auto_anon_in_0_a_bits_param, lit(0, width: 3))
    auto_anon_out_a_bits_size <= (mux(muxState_0, auto_anon_in_0_a_bits_size, lit(0, width: 4)) | mux(muxState_1, lit(6, width: 4), lit(0, width: 4)))
    auto_anon_out_a_bits_source <= (mux(muxState_0, cat(lit(0, width: 1), auto_anon_in_0_a_bits_source), lit(0, width: 3)) | cat(muxState_1, lit(0, width: 2)))
    auto_anon_out_a_bits_address <= (mux(muxState_0, auto_anon_in_0_a_bits_address, lit(0, width: 32)) | mux(muxState_1, auto_anon_in_1_a_bits_address, lit(0, width: 32)))
    auto_anon_out_a_bits_mask <= (mux(muxState_0, auto_anon_in_0_a_bits_mask, lit(0, width: 8)) | muxState_1.replicate(8))
    auto_anon_out_a_bits_data <= mux(muxState_0, auto_anon_in_0_a_bits_data, lit(0, width: 64))
    auto_anon_out_b_ready <= ((~auto_anon_out_b_bits_source[2]) & auto_anon_in_0_b_ready)
    auto_anon_out_c_valid <= auto_anon_in_0_c_valid
    auto_anon_out_c_bits_opcode <= auto_anon_in_0_c_bits_opcode
    auto_anon_out_c_bits_param <= auto_anon_in_0_c_bits_param
    auto_anon_out_c_bits_size <= auto_anon_in_0_c_bits_size
    auto_anon_out_c_bits_source <= cat(lit(0, width: 1), auto_anon_in_0_c_bits_source)
    auto_anon_out_c_bits_address <= auto_anon_in_0_c_bits_address
    auto_anon_out_c_bits_data <= auto_anon_in_0_c_bits_data
    auto_anon_out_d_ready <= (((~auto_anon_out_d_bits_source[2]) & auto_anon_in_0_d_ready) | requestDOI_0_1)
    auto_anon_out_e_valid <= auto_anon_in_0_e_valid
    auto_anon_out_e_bits_sink <= auto_anon_in_0_e_bits_sink
    monitor_io_in_b_bits_source <= auto_anon_out_b_bits_source[1..0]
    monitor_io_in_d_bits_source <= auto_anon_out_d_bits_source[1..0]
  end
end
