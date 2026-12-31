# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/L1MetadataArray.sv:46 (fixed configuration)
class L1metadataArray < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "L1MetadataArray"
  end

  input :clock
  input :reset
  output :io_read_ready
  input :io_read_valid
  input :io_read_bits_idx, width: 6
  output :io_write_ready
  input :io_write_valid
  input :io_write_bits_idx, width: 6
  input :io_write_bits_way_en, width: 4
  input :io_write_bits_data_coh_state, width: 2
  input :io_write_bits_data_tag, width: 20
  output :io_resp_0_coh_state, width: 2
  output :io_resp_0_tag, width: 20
  output :io_resp_1_coh_state, width: 2
  output :io_resp_1_tag, width: 20
  output :io_resp_2_coh_state, width: 2
  output :io_resp_2_tag, width: 20
  output :io_resp_3_coh_state, width: 2
  output :io_resp_3_tag, width: 20

  wire :tag_array_MPORT_1_en
  wire :wen
  wire :_tag_array_RW0_rdata, width: 88
  wire :rst_cnt, width: 7
  wire :_wdata_T_coh_state, width: 2
  wire :_wdata_T_tag, width: 20
  wire :tag_array_RW0_addr, width: 6
  wire :tag_array_RW0_en
  wire :tag_array_RW0_wdata, width: 88
  wire :tag_array_RW0_wmask, width: 4

  instance :tag_array, TagArray
  port :tag_array_RW0_addr => [:tag_array, :RW0_addr]
  port :tag_array_RW0_en => [:tag_array, :RW0_en]
  port :clock => [:tag_array, :RW0_clk]
  port :wen => [:tag_array, :RW0_wmode]
  port :tag_array_RW0_wdata => [:tag_array, :RW0_wdata]
  port [:tag_array, :RW0_rdata] => :_tag_array_RW0_rdata
  port :tag_array_RW0_wmask => [:tag_array, :RW0_wmask]

  sequential clock: :clock do
    rst_cnt <= mux(reset, lit(0, width: 7), mux(rst_cnt[6], rst_cnt, (rst_cnt + lit(1, width: 7)).resize(7)))
  end

  behavior do
    _wdata_T_coh_state <= mux(rst_cnt[6], io_write_bits_data_coh_state, lit(0, width: 2))
    _wdata_T_tag <= mux(rst_cnt[6], io_write_bits_data_tag, lit(0, width: 20))
    wen <= ((~rst_cnt[6]) | io_write_valid)
    tag_array_MPORT_1_en <= ((~wen) & io_read_valid)
    io_read_ready <= (~wen)
    io_write_ready <= rst_cnt[6]
    io_resp_0_coh_state <= _tag_array_RW0_rdata[21..20]
    io_resp_0_tag <= _tag_array_RW0_rdata[19..0]
    io_resp_1_coh_state <= _tag_array_RW0_rdata[43..42]
    io_resp_1_tag <= _tag_array_RW0_rdata[41..22]
    io_resp_2_coh_state <= _tag_array_RW0_rdata[65..64]
    io_resp_2_tag <= _tag_array_RW0_rdata[63..44]
    io_resp_3_coh_state <= _tag_array_RW0_rdata[87..86]
    io_resp_3_tag <= _tag_array_RW0_rdata[85..66]
    tag_array_RW0_addr <= mux(wen, mux(rst_cnt[6], io_write_bits_idx, rst_cnt[5..0]), io_read_bits_idx)
    tag_array_RW0_en <= (tag_array_MPORT_1_en | wen)
    tag_array_RW0_wdata <= cat(
      _wdata_T_coh_state, _wdata_T_tag, _wdata_T_coh_state, _wdata_T_tag, _wdata_T_coh_state,
      _wdata_T_tag, _wdata_T_coh_state, _wdata_T_tag
    )
    tag_array_RW0_wmask <= mux(rst_cnt[6], io_write_bits_way_en, lit(15, width: 4))
  end
end
