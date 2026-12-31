# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/BoomProbeUnit.sv:46 (fixed configuration)
class BoomProbeUnit < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "BoomProbeUnit"
  end

  input :clock
  input :reset
  output :io_req_ready
  input :io_req_valid
  input :io_req_bits_param, width: 2
  input :io_req_bits_size, width: 4
  input :io_req_bits_source, width: 2
  input :io_req_bits_address, width: 32
  input :io_rep_ready
  output :io_rep_valid
  output :io_rep_bits_param, width: 3
  output :io_rep_bits_size, width: 4
  output :io_rep_bits_source, width: 2
  output :io_rep_bits_address, width: 32
  input :io_meta_read_ready
  output :io_meta_read_valid
  output :io_meta_read_bits_idx, width: 6
  output :io_meta_read_bits_tag, width: 20
  input :io_meta_write_ready
  output :io_meta_write_valid
  output :io_meta_write_bits_idx, width: 6
  output :io_meta_write_bits_way_en, width: 4
  output :io_meta_write_bits_data_coh_state, width: 2
  output :io_meta_write_bits_data_tag, width: 20
  input :io_wb_req_ready
  output :io_wb_req_valid
  output :io_wb_req_bits_tag, width: 20
  output :io_wb_req_bits_idx, width: 6
  output :io_wb_req_bits_param, width: 3
  output :io_wb_req_bits_way_en, width: 4
  input :io_way_en, width: 4
  input :io_wb_rdy
  input :io_mshr_rdy
  output :io_mshr_wb_rdy
  input :io_block_state_state, width: 2
  input :io_lsu_release_ready
  output :io_lsu_release_valid
  output :io_lsu_release_bits_address, width: 32
  output :io_state_valid
  output :io_state_bits, width: 40

  wire :state, width: 4
  wire :req_param, width: 2
  wire :req_size, width: 4
  wire :req_source, width: 2
  wire :req_address, width: 32
  wire :way_en, width: 4
  wire :old_coh_state, width: 2
  wire :_r_T, width: 4
  wire :_r_T_26
  wire :_r_T_29
  wire :_r_T_33
  wire :_r_T_37
  wire :_r_T_41
  wire :_r_T_45
  wire :_r_T_49
  wire :_r_T_53
  wire :_r_T_57
  wire :_GEN
  wire :report_param, width: 3
  wire :io_req_ready_0
  wire :io_rep_valid_0
  wire :io_meta_read_valid_0
  wire :io_meta_write_valid_0
  wire :io_wb_req_valid_0
  wire :io_lsu_release_valid_0
  wire :_GEN_0
  wire :_GEN_1, width: 64

  sequential clock: :clock do
    state <= mux(reset, lit(0, width: 4), (_GEN_1 >> (state.resize(7) * lit(4, width: 7)).resize(7))[3..0])
    req_param <= mux(_GEN_0, io_req_bits_param, req_param)
    req_size <= mux(_GEN_0, io_req_bits_size, req_size)
    req_source <= mux(_GEN_0, io_req_bits_source, req_source)
    req_address <= mux(_GEN_0, io_req_bits_address, req_address)
    _way_en_1 = (((io_req_ready_0 | io_meta_read_valid_0) | (state == lit(2, width: 4))) | (state != lit(3, width: 4)))
    way_en <= mux(_way_en_1, way_en, io_way_en)
    old_coh_state <= mux(_way_en_1, old_coh_state, io_block_state_state)
  end

  behavior do
    _r_T <= cat(req_param, mux(reduce_or(way_en), old_coh_state, lit(0, width: 2)))
    _r_T_26 <= (_r_T == lit(11, width: 4))
    _r_T_29 <= (_r_T == lit(4, width: 4))
    _r_T_33 <= (_r_T == lit(5, width: 4))
    _r_T_37 <= (_r_T == lit(6, width: 4))
    _r_T_41 <= (_r_T == lit(7, width: 4))
    _r_T_45 <= (_r_T == lit(0, width: 4))
    _r_T_49 <= (_r_T == lit(1, width: 4))
    _r_T_53 <= (_r_T == lit(2, width: 4))
    _r_T_57 <= (_r_T == lit(3, width: 4))
    _GEN <= (_r_T_57 | _r_T_53)
    _report_param_2 = case_expr(_r_T, {
      9 => lit(2, width: 3),
      8 => lit(5, width: 3)
    }, default: lit(0, width: 3), width: 3)
    _report_param_3 = mux(_r_T_29, lit(5, width: 3), mux((_r_T_26 | (_r_T == lit(10, width: 4))), lit(1, width: 3), _report_param_2))
    _report_param_4 = mux(_r_T_45, lit(5, width: 3), mux((_r_T_41 | _r_T_37), lit(0, width: 3), mux(_r_T_33, lit(4, width: 3), _report_param_3)))
    report_param <= mux(_GEN, lit(3, width: 3), mux(_r_T_49, lit(4, width: 3), _report_param_4))
    io_req_ready_0 <= (state == lit(0, width: 4))
    io_rep_valid_0 <= (state == lit(6, width: 4))
    io_meta_read_valid_0 <= (state == lit(1, width: 4))
    io_meta_write_valid_0 <= (state == lit(9, width: 4))
    io_wb_req_valid_0 <= (state == lit(7, width: 4))
    io_lsu_release_valid_0 <= (state == lit(5, width: 4))
    _GEN_0 <= (io_req_ready_0 & io_req_valid)
    __gen_1_5 = ((~((_r_T_53 | _r_T_49) | _r_T_45)) & (_r_T_41 | ((~((_r_T_37 | _r_T_33) | _r_T_29)) & _r_T_26)))
    _GEN_1 <= cat(
      state, state, state, state, state, lit(0, width: 4),
      mux((io_meta_write_ready & io_meta_write_valid_0), lit(10, width: 4), state),
      mux(io_wb_req_ready, lit(9, width: 4), state),
      mux((io_wb_req_ready & io_wb_req_valid_0), lit(8, width: 4), state),
      mux(io_rep_ready, mux(reduce_or(way_en), lit(9, width: 4), lit(0, width: 4)), state),
      mux((io_lsu_release_ready & io_lsu_release_valid_0), lit(6, width: 4), state),
      cat(lit(1, width: 2), (reduce_or(way_en) & (_r_T_57 | __gen_1_5)), lit(1, width: 1)),
      mux((io_mshr_rdy & io_wb_rdy), lit(4, width: 4), lit(1, width: 4)), lit(3, width: 4),
      mux((io_meta_read_ready & io_meta_read_valid_0), lit(2, width: 4), state),
      mux(_GEN_0, lit(1, width: 4), state)
    )
    io_req_ready <= io_req_ready_0
    io_rep_valid <= io_rep_valid_0
    io_rep_bits_param <= report_param
    io_rep_bits_size <= req_size
    io_rep_bits_source <= req_source
    io_rep_bits_address <= req_address
    io_meta_read_valid <= io_meta_read_valid_0
    io_meta_read_bits_idx <= req_address[11..6]
    io_meta_read_bits_tag <= req_address[31..12]
    io_meta_write_valid <= io_meta_write_valid_0
    io_meta_write_bits_idx <= req_address[11..6]
    io_meta_write_bits_way_en <= way_en
    _io_meta_write_bits_data_coh_state_6 = mux(_r_T_49, lit(1, width: 2), mux(_r_T_45, lit(0, width: 2), cat(lit(0, width: 1), ((_r_T_41 | _r_T_37) | _r_T_33))))
    io_meta_write_bits_data_coh_state <= mux(_GEN, lit(2, width: 2), _io_meta_write_bits_data_coh_state_6)
    io_meta_write_bits_data_tag <= req_address[31..12]
    io_wb_req_valid <= io_wb_req_valid_0
    io_wb_req_bits_tag <= req_address[31..12]
    io_wb_req_bits_idx <= req_address[11..6]
    io_wb_req_bits_param <= report_param
    io_wb_req_bits_way_en <= way_en
    _io_mshr_wb_rdy_7 = ((((io_rep_valid_0 | io_wb_req_valid_0) | (state == lit(8, width: 4))) | io_meta_write_valid_0) | (state == lit(10, width: 4)))
    io_mshr_wb_rdy <= (~_io_mshr_wb_rdy_7)
    io_lsu_release_valid <= io_lsu_release_valid_0
    io_lsu_release_bits_address <= req_address
    io_state_valid <= reduce_or(state)
    io_state_bits <= cat(lit(0, width: 8), req_address)
  end
end
