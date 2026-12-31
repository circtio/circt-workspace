# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# // © IBM Corp. 2020
# // Licensed under the Apache License, Version 2.0 (the "License"), as modified by
# // the terms below; you may not use the files in this repository except in
# // compliance with the License as modified.
# // You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0
# //
# // Modified Terms:
# //
# //    1) For the purpose of the patent license granted to you in Section 3 of the
# //    License, the "Work" hereby includes implementations of the work of authorship
# //    in physical form.
# //
# //    2) Notwithstanding any terms to the contrary in the License, any licenses
# //    necessary for implementation of the Work that are available from OpenPOWER
# //    via the Power ISA End User License Agreement (EULA) are explicitly excluded
# //    hereunder, and may be obtained from OpenPOWER under the terms and conditions
# //    of the EULA.
# //
# // Unless required by applicable law or agreed to in writing, the reference design
# // distributed under the License is distributed on an "AS IS" BASIS, WITHOUT
# // WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. See the License
# // for the specific language governing permissions and limitations under the License.
# //
# // Additional rights, including the ability to physically implement a softcore that
# // is compliant with the required sections of the Power ISA Specification, are
# // available at no cost under the terms of the OpenPOWER Power ISA EULA, which can be
# // obtained (along with the Power ISA) here: https://openpowerfoundation.org.
#
# // *!****************************************************************
# // *! FILENAME    : tri_serial_scom2.v
# // *! DESCRIPTION : SCOM Satellite
# // *!               Only supports 1:1 ratio
# // *!
# // *!****************************************************************

# dev/verilog/trilib/tri_serial_scom2.v:40 (fixed configuration)
class TriSerialScom2 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tri_serial_scom2"
  end

  input :clk
  input :rst
  input :vdd
  input :gnd
  input :scom_func_thold
  input :sg
  input :act_dis_dc
  input :clkoff_dc_b
  input :mpw1_dc_b
  input :mpw2_dc_b
  input :d_mode_dc
  input :delay_lclkr_dc
  input :func_scan_in, width: 177
  output :func_scan_out, width: 177
  input :dcfg_scan_dclk
  input :dcfg_scan_lclk
  input :dcfg_d1clk
  input :dcfg_d2clk
  input :dcfg_lclk
  input :dcfg_scan_in, width: 2
  output :dcfg_scan_out, width: 2
  output :scom_local_act
  input :sat_id, width: 4
  input :scom_dch_in
  input :scom_cch_in
  output :scom_dch_out
  output :scom_cch_out
  output :sc_req
  input :sc_ack
  input :sc_ack_info, width: 2
  output :sc_r_nw
  output :sc_addr, width: 6
  output :addr_v, width: 64
  input :sc_rdata, width: 64
  output :sc_wdata, width: 64
  output :sc_wparity
  output :scom_err
  input :fsm_reset

  wire :is_idle
  wire :is_rec_head
  wire :is_check_before
  wire :is_rec_wdata
  wire :is_rec_wpar
  wire :is_exe_cmd
  wire :is_gen_ulinfo
  wire :is_send_ulinfo
  wire :is_send_rdata
  wire :is_send_0
  wire :is_send_1
  wire :is_filler_0
  wire :is_filler_1
  wire :next_state, width: 5
  wire :state_in, width: 5
  wire :state_lt, width: 5
  wire :dch_lt
  wire :cch_in, width: 2
  wire :cch_lt, width: 2
  wire :reset
  wire :got_head
  wire :gor_eofwdata
  wire :got_eofwpar
  wire :sent_rdata
  wire :got_ulhead
  wire :do_send_par
  wire :cntgtheadpluswidth
  wire :cntgteofwdataplusparity
  wire :p0_err
  wire :any_ack_error
  wire :match
  wire :do_write
  wire :do_read
  wire :cnt_in, width: 7
  wire :cnt_lt, width: 7
  wire :head_in, width: 13
  wire :head_lt, width: 13
  wire :tail_in, width: 5
  wire :tail_lt, width: 5
  wire :sc_ack_info_in, width: 2
  wire :sc_ack_info_lt, width: 2
  wire :head_mux
  wire :data_shifter_in, width: 64
  wire :data_shifter_lt, width: 64
  wire :data_shifter_lt_tmp, width: 64
  wire :datapar_shifter_in, width: 4
  wire :datapar_shifter_lt, width: 4
  wire :data_mux
  wire :par_mux
  wire :dch_out_internal_in
  wire :dch_out_internal_lt
  wire :parity_satid_regaddr
  wire :func_force
  wire :func_thold_b
  wire :d1clk
  wire :d2clk
  wire :local_act
  wire :local_act_int
  wire :scom_err_in
  wire :scom_err_lt
  wire :scom_local_act_in
  wire :scom_local_act_lt
  wire :wpar_err
  wire :par_data_in, width: 4
  wire :par_data_lt, width: 4
  wire :sc_rparity, width: 4
  wire :read_valid
  wire :write_valid
  wire :dec_addr_in, width: 64
  wire :dec_addr_q, width: 64
  wire :addr_nvld
  wire :write_nvld
  wire :read_nvld
  wire :state_par_error
  wire :sat_id_net, width: 4
  wire :spare_latch1_in
  wire :spare_latch1_lt
  wire :spare_latch2_in
  wire :spare_latch2_lt
  wire :unused, width: 2
  wire :unused_signals
  wire :parity_err_err_scan_in
  wire :parity_err_err_scan_out
  wire :parity_err_mode_scan_in
  wire :parity_err_mode_scan_out
  wire :state_scan_in, width: 5
  wire :state_scan_out, width: 5
  wire :counter_scan_in, width: 7
  wire :counter_scan_out, width: 7
  wire :data_shifter_scan_in, width: 64
  wire :data_shifter_scan_out, width: 64
  wire :datapar_shifter_scan_in, width: 4
  wire :datapar_shifter_scan_out, width: 4
  wire :head_lat_scan_in, width: 13
  wire :head_lat_scan_out, width: 13
  wire :tail_lat_scan_in, width: 5
  wire :tail_lat_scan_out, width: 5
  wire :dch_inlatch_scan_in
  wire :dch_inlatch_scan_out
  wire :ack_info_scan_in, width: 2
  wire :ack_info_scan_out, width: 2
  wire :dch_outlatch_scan_in
  wire :dch_outlatch_scan_out
  wire :cch_latches_scan_in, width: 2
  wire :cch_latches_scan_out, width: 2
  wire :scom_err_latch_scan_in
  wire :scom_err_latch_scan_out
  wire :scom_local_act_latch_scan_in
  wire :scom_local_act_latch_scan_out
  wire :spare_latch1_scan_in
  wire :spare_latch1_scan_out
  wire :spare_latch2_scan_in
  wire :spare_latch2_scan_out
  wire :func_scan_out_0_0
  wire :func_scan_out_1_1
  wire :func_scan_out_2_2
  wire :func_scan_out_3_3
  wire :func_scan_out_4_4
  wire :func_scan_out_5_5
  wire :func_scan_out_6_6
  wire :func_scan_out_7_7
  wire :func_scan_out_8_8
  wire :func_scan_out_9_9
  wire :func_scan_out_10_10
  wire :func_scan_out_11_11
  wire :func_scan_out_12_12
  wire :func_scan_out_13_13
  wire :func_scan_out_14_14
  wire :func_scan_out_15_15
  wire :func_scan_out_16_16
  wire :func_scan_out_17_17
  wire :func_scan_out_18_18
  wire :func_scan_out_19_19
  wire :func_scan_out_20_20
  wire :func_scan_out_21_21
  wire :func_scan_out_22_22
  wire :func_scan_out_23_23
  wire :func_scan_out_24_24
  wire :func_scan_out_25_25
  wire :func_scan_out_26_26
  wire :func_scan_out_27_27
  wire :func_scan_out_28_28
  wire :func_scan_out_29_29
  wire :func_scan_out_30_30
  wire :func_scan_out_31_31
  wire :func_scan_out_32_32
  wire :func_scan_out_33_33
  wire :func_scan_out_34_34
  wire :func_scan_out_35_35
  wire :func_scan_out_36_36
  wire :func_scan_out_37_37
  wire :func_scan_out_38_38
  wire :func_scan_out_39_39
  wire :func_scan_out_40_40
  wire :func_scan_out_41_41
  wire :func_scan_out_42_42
  wire :func_scan_out_43_43
  wire :func_scan_out_44_44
  wire :func_scan_out_45_45
  wire :func_scan_out_46_46
  wire :func_scan_out_47_47
  wire :func_scan_out_48_48
  wire :func_scan_out_49_49
  wire :func_scan_out_50_50
  wire :func_scan_out_51_51
  wire :func_scan_out_52_52
  wire :func_scan_out_53_53
  wire :func_scan_out_54_54
  wire :func_scan_out_55_55
  wire :func_scan_out_56_56
  wire :func_scan_out_57_57
  wire :func_scan_out_58_58
  wire :func_scan_out_59_59
  wire :func_scan_out_60_60
  wire :func_scan_out_61_61
  wire :func_scan_out_62_62
  wire :func_scan_out_63_63
  wire :func_scan_out_64_64
  wire :func_scan_out_68_65, width: 4
  wire :head_in_1_0, width: 2
  wire :head_in_12_2, width: 11
  wire :tail_in_0_0
  wire :tail_in_2_1, width: 2
  wire :tail_in_3_3
  wire :tail_in_4_4
  wire :par_data_in_0_0
  wire :par_data_in_1_1
  wire :par_data_in_2_2
  wire :par_data_in_3_3
  wire :sc_rparity_0_0
  wire :sc_rparity_1_1
  wire :sc_rparity_2_2
  wire :sc_rparity_3_3
  wire :dec_addr_q_0_0
  wire :dec_addr_q_1_1
  wire :dec_addr_q_2_2
  wire :dec_addr_q_3_3
  wire :dec_addr_q_4_4
  wire :dec_addr_q_5_5
  wire :dec_addr_q_6_6
  wire :dec_addr_q_7_7
  wire :dec_addr_q_8_8
  wire :dec_addr_q_9_9
  wire :dec_addr_q_10_10
  wire :dec_addr_q_11_11
  wire :dec_addr_q_12_12
  wire :dec_addr_q_13_13
  wire :dec_addr_q_14_14
  wire :dec_addr_q_15_15
  wire :dec_addr_q_16_16
  wire :dec_addr_q_17_17
  wire :dec_addr_q_18_18
  wire :dec_addr_q_19_19
  wire :dec_addr_q_20_20
  wire :dec_addr_q_21_21
  wire :dec_addr_q_22_22
  wire :dec_addr_q_23_23
  wire :dec_addr_q_24_24
  wire :dec_addr_q_25_25
  wire :dec_addr_q_26_26
  wire :dec_addr_q_27_27
  wire :dec_addr_q_28_28
  wire :dec_addr_q_29_29
  wire :dec_addr_q_30_30
  wire :dec_addr_q_31_31
  wire :dec_addr_q_32_32
  wire :dec_addr_q_33_33
  wire :dec_addr_q_34_34
  wire :dec_addr_q_35_35
  wire :dec_addr_q_36_36
  wire :dec_addr_q_37_37
  wire :dec_addr_q_38_38
  wire :dec_addr_q_39_39
  wire :dec_addr_q_40_40
  wire :dec_addr_q_41_41
  wire :dec_addr_q_42_42
  wire :dec_addr_q_43_43
  wire :dec_addr_q_44_44
  wire :dec_addr_q_45_45
  wire :dec_addr_q_46_46
  wire :dec_addr_q_47_47
  wire :dec_addr_q_48_48
  wire :dec_addr_q_49_49
  wire :dec_addr_q_50_50
  wire :dec_addr_q_51_51
  wire :dec_addr_q_52_52
  wire :dec_addr_q_53_53
  wire :dec_addr_q_54_54
  wire :dec_addr_q_55_55
  wire :dec_addr_q_56_56
  wire :dec_addr_q_57_57
  wire :dec_addr_q_58_58
  wire :dec_addr_q_59_59
  wire :dec_addr_q_60_60
  wire :dec_addr_q_61_61
  wire :dec_addr_q_62_62
  wire :dec_addr_q_63_63

  instance :lcbor_func, TriLcbor
  port :clkoff_dc_b => [:lcbor_func, :clkoff_b]
  port :scom_func_thold => [:lcbor_func, :thold]
  port :sg => [:lcbor_func, :sg]
  port :act_dis_dc => [:lcbor_func, :act_dis]
  port [:lcbor_func, :force_t] => :func_force
  port [:lcbor_func, :thold_b] => :func_thold_b

  instance :parity_err, TriErrRpt
  port :vdd => [:parity_err, :vd]
  port :gnd => [:parity_err, :gd]
  port :dcfg_d1clk => [:parity_err, :err_d1clk]
  port :dcfg_d2clk => [:parity_err, :err_d2clk]
  port :clk => [:parity_err, :clk]
  port :rst => [:parity_err, :rst]
  port :parity_err_err_scan_in => [:parity_err, :err_scan_in]
  port [:parity_err, :err_scan_out] => :parity_err_err_scan_out
  port :dcfg_scan_dclk => [:parity_err, :mode_dclk]
  port :dcfg_scan_lclk => [:parity_err, :mode_lclk]
  port :parity_err_mode_scan_in => [:parity_err, :mode_scan_in]
  port [:parity_err, :mode_scan_out] => :parity_err_mode_scan_out
  port :state_par_error => [:parity_err, :err_in]
  port [:parity_err, :err_out] => :scom_err_in

  instance :state, TriNlatScan
  port :vdd => [:state, :vd]
  port :gnd => [:state, :gd]
  port :d1clk => [:state, :d1clk]
  port :d2clk => [:state, :d2clk]
  port :clk => [:state, :clk]
  port :rst => [:state, :rst]
  port :state_in => [:state, :din]
  port :state_scan_in => [:state, :scan_in]
  port [:state, :q] => :state_lt
  port [:state, :scan_out] => :state_scan_out

  instance :counter, TriNlatScan377
  port :vdd => [:counter, :vd]
  port :gnd => [:counter, :gd]
  port :d1clk => [:counter, :d1clk]
  port :d2clk => [:counter, :d2clk]
  port :clk => [:counter, :clk]
  port :rst => [:counter, :rst]
  port :cnt_in => [:counter, :din]
  port :counter_scan_in => [:counter, :scan_in]
  port [:counter, :q] => :cnt_lt
  port [:counter, :scan_out] => :counter_scan_out

  instance :data_shifter, TriNlatScan378
  port :vdd => [:data_shifter, :vd]
  port :gnd => [:data_shifter, :gd]
  port :d1clk => [:data_shifter, :d1clk]
  port :d2clk => [:data_shifter, :d2clk]
  port :clk => [:data_shifter, :clk]
  port :rst => [:data_shifter, :rst]
  port :data_shifter_in => [:data_shifter, :din]
  port :data_shifter_scan_in => [:data_shifter, :scan_in]
  port [:data_shifter, :q] => :data_shifter_lt
  port [:data_shifter, :scan_out] => :data_shifter_scan_out

  instance :datapar_shifter, TriNlatScan379
  port :vdd => [:datapar_shifter, :vd]
  port :gnd => [:datapar_shifter, :gd]
  port :d1clk => [:datapar_shifter, :d1clk]
  port :d2clk => [:datapar_shifter, :d2clk]
  port :clk => [:datapar_shifter, :clk]
  port :rst => [:datapar_shifter, :rst]
  port :datapar_shifter_in => [:datapar_shifter, :din]
  port :datapar_shifter_scan_in => [:datapar_shifter, :scan_in]
  port [:datapar_shifter, :q] => :datapar_shifter_lt
  port [:datapar_shifter, :scan_out] => :datapar_shifter_scan_out

  instance :head_lat, TriNlatScan380
  port :vdd => [:head_lat, :vd]
  port :gnd => [:head_lat, :gd]
  port :d1clk => [:head_lat, :d1clk]
  port :d2clk => [:head_lat, :d2clk]
  port :clk => [:head_lat, :clk]
  port :rst => [:head_lat, :rst]
  port :head_in => [:head_lat, :din]
  port :head_lat_scan_in => [:head_lat, :scan_in]
  port [:head_lat, :q] => :head_lt
  port [:head_lat, :scan_out] => :head_lat_scan_out

  instance :tail_lat, TriNlatScan
  port :vdd => [:tail_lat, :vd]
  port :gnd => [:tail_lat, :gd]
  port :d1clk => [:tail_lat, :d1clk]
  port :d2clk => [:tail_lat, :d2clk]
  port :clk => [:tail_lat, :clk]
  port :rst => [:tail_lat, :rst]
  port :tail_in => [:tail_lat, :din]
  port :tail_lat_scan_in => [:tail_lat, :scan_in]
  port [:tail_lat, :q] => :tail_lt
  port [:tail_lat, :scan_out] => :tail_lat_scan_out

  instance :dch_inlatch, TriNlat
  port :vdd => [:dch_inlatch, :vd]
  port :gnd => [:dch_inlatch, :gd]
  port :d1clk => [:dch_inlatch, :d1clk]
  port :d2clk => [:dch_inlatch, :d2clk]
  port :clk => [:dch_inlatch, :clk]
  port :rst => [:dch_inlatch, :rst]
  port :dch_inlatch_scan_in => [:dch_inlatch, :scan_in]
  port :scom_dch_in => [:dch_inlatch, :din]
  port [:dch_inlatch, :q] => :dch_lt
  port [:dch_inlatch, :scan_out] => :dch_inlatch_scan_out

  instance :ack_info, TriNlatScan381
  port :vdd => [:ack_info, :vd]
  port :gnd => [:ack_info, :gd]
  port :d1clk => [:ack_info, :d1clk]
  port :d2clk => [:ack_info, :d2clk]
  port :clk => [:ack_info, :clk]
  port :rst => [:ack_info, :rst]
  port :sc_ack_info_in => [:ack_info, :din]
  port :ack_info_scan_in => [:ack_info, :scan_in]
  port [:ack_info, :q] => :sc_ack_info_lt
  port [:ack_info, :scan_out] => :ack_info_scan_out

  instance :dch_outlatch, TriNlat
  port :vdd => [:dch_outlatch, :vd]
  port :gnd => [:dch_outlatch, :gd]
  port :d1clk => [:dch_outlatch, :d1clk]
  port :d2clk => [:dch_outlatch, :d2clk]
  port :clk => [:dch_outlatch, :clk]
  port :rst => [:dch_outlatch, :rst]
  port :dch_outlatch_scan_in => [:dch_outlatch, :scan_in]
  port :dch_out_internal_in => [:dch_outlatch, :din]
  port [:dch_outlatch, :q] => :dch_out_internal_lt
  port [:dch_outlatch, :scan_out] => :dch_outlatch_scan_out

  instance :cch_latches, TriNlatScan381
  port :vdd => [:cch_latches, :vd]
  port :gnd => [:cch_latches, :gd]
  port :d1clk => [:cch_latches, :d1clk]
  port :d2clk => [:cch_latches, :d2clk]
  port :clk => [:cch_latches, :clk]
  port :rst => [:cch_latches, :rst]
  port :cch_in => [:cch_latches, :din]
  port :cch_latches_scan_in => [:cch_latches, :scan_in]
  port [:cch_latches, :q] => :cch_lt
  port [:cch_latches, :scan_out] => :cch_latches_scan_out

  instance :scom_err_latch, TriNlat
  port :vdd => [:scom_err_latch, :vd]
  port :gnd => [:scom_err_latch, :gd]
  port :d1clk => [:scom_err_latch, :d1clk]
  port :d2clk => [:scom_err_latch, :d2clk]
  port :clk => [:scom_err_latch, :clk]
  port :rst => [:scom_err_latch, :rst]
  port :scom_err_latch_scan_in => [:scom_err_latch, :scan_in]
  port :scom_err_in => [:scom_err_latch, :din]
  port [:scom_err_latch, :q] => :scom_err_lt
  port [:scom_err_latch, :scan_out] => :scom_err_latch_scan_out

  instance :scom_local_act_latch, TriNlat
  port :vdd => [:scom_local_act_latch, :vd]
  port :gnd => [:scom_local_act_latch, :gd]
  port :d1clk => [:scom_local_act_latch, :d1clk]
  port :d2clk => [:scom_local_act_latch, :d2clk]
  port :clk => [:scom_local_act_latch, :clk]
  port :rst => [:scom_local_act_latch, :rst]
  port :scom_local_act_latch_scan_in => [:scom_local_act_latch, :scan_in]
  port :scom_local_act_in => [:scom_local_act_latch, :din]
  port [:scom_local_act_latch, :q] => :scom_local_act_lt
  port [:scom_local_act_latch, :scan_out] => :scom_local_act_latch_scan_out

  instance :spare_latch1, TriNlat
  port :vdd => [:spare_latch1, :vd]
  port :gnd => [:spare_latch1, :gd]
  port :d1clk => [:spare_latch1, :d1clk]
  port :d2clk => [:spare_latch1, :d2clk]
  port :clk => [:spare_latch1, :clk]
  port :rst => [:spare_latch1, :rst]
  port :spare_latch1_scan_in => [:spare_latch1, :scan_in]
  port :spare_latch1_in => [:spare_latch1, :din]
  port [:spare_latch1, :q] => :spare_latch1_lt
  port [:spare_latch1, :scan_out] => :spare_latch1_scan_out

  instance :spare_latch2, TriNlat
  port :vdd => [:spare_latch2, :vd]
  port :gnd => [:spare_latch2, :gd]
  port :d1clk => [:spare_latch2, :d1clk]
  port :d2clk => [:spare_latch2, :d2clk]
  port :clk => [:spare_latch2, :clk]
  port :rst => [:spare_latch2, :rst]
  port :spare_latch2_scan_in => [:spare_latch2, :scan_in]
  port :spare_latch2_in => [:spare_latch2, :din]
  port [:spare_latch2, :q] => :spare_latch2_lt
  port [:spare_latch2, :scan_out] => :spare_latch2_scan_out

  behavior do
    d1clk <= local_act_int
    d2clk <= func_thold_b
    scom_err <= scom_err_lt
    sat_id_net <= sat_id
    cch_in <= cat(scom_cch_in, cch_lt[1])
    reset <= (((cch_lt[1] & (~scom_cch_in)) | fsm_reset) | scom_err_lt)
    local_act <= reduce_or(cat(scom_cch_in, cch_lt))
    local_act_int <= (local_act | scom_local_act_lt)
    scom_local_act_in <= local_act
    scom_local_act <= scom_local_act_lt
    scom_cch_out <= cch_lt[1]
    _dch_out_internal_in_1 = mux(((is_send_rdata & (~do_send_par)) == lit(1, width: 1)), data_shifter_lt[63], mux(((is_send_rdata & do_send_par) == lit(1, width: 1)), datapar_shifter_lt[3], dch_lt))
    _dch_out_internal_in_2 = mux((is_send_0 == lit(1, width: 1)), lit(0, width: 1), mux((is_send_1 == lit(1, width: 1)), lit(1, width: 1), _dch_out_internal_in_1))
    dch_out_internal_in <= mux((is_send_ulinfo == lit(1, width: 1)), head_lt[12], _dch_out_internal_in_2)
    scom_dch_out <= dch_out_internal_lt
    sc_req <= is_exe_cmd
    sc_addr <= head_lt[7..2]
    sc_r_nw <= head_lt[1]
    sc_wdata <= data_shifter_lt
    sc_wparity <= reduce_xor(datapar_shifter_lt)
    _next_state_3 = mux(((((~p0_err) & (~read_nvld)) & do_read) == lit(1, width: 1)), lit(10, width: 5), lit(6, width: 5))
    _next_state_4 = mux((match == lit(0, width: 1)), lit(30, width: 5), mux((((read_nvld | p0_err) & do_read) == lit(1, width: 1)), lit(12, width: 5), _next_state_3))
    _next_state_5 = mux(((got_eofwpar & (~p0_err)) == lit(1, width: 1)), lit(27, width: 5), mux(((got_eofwpar & p0_err) == lit(1, width: 1)), lit(12, width: 5), state_lt))
    _next_state_6 = mux((((got_ulhead & do_read) & (~any_ack_error)) == lit(1, width: 1)), lit(20, width: 5), state_lt)
    _next_state_7 = mux(((got_ulhead & (do_write | (do_read & any_ack_error))) == lit(1, width: 1)), lit(23, width: 5), _next_state_6)
    next_state <= case_expr(state_lt, {
      0 => mux((dch_lt == lit(1, width: 1)), lit(3, width: 5), state_lt),
      3 => mux((got_head == lit(1, width: 1)), lit(5, width: 5), state_lt),
      5 => _next_state_4,
      6 => mux((gor_eofwdata == lit(1, width: 1)), lit(9, width: 5), state_lt),
      9 => _next_state_5,
      27 => mux((wpar_err == lit(0, width: 1)), lit(10, width: 5), lit(15, width: 5)),
      10 => mux((sc_ack == lit(1, width: 1)), lit(15, width: 5), state_lt),
      12 => lit(15, width: 5),
      15 => lit(17, width: 5),
      17 => lit(18, width: 5),
      18 => _next_state_7,
      20 => mux((sent_rdata == lit(1, width: 1)), lit(23, width: 5), state_lt),
      23 => lit(24, width: 5),
      24 => lit(0, width: 5),
      30 => mux((cch_lt[1] == lit(0, width: 1)), lit(0, width: 5), state_lt)
    }, default: lit(0, width: 5), width: 5)
    state_in <= mux((local_act == lit(0, width: 1)), state_lt, mux((reset == lit(1, width: 1)), lit(0, width: 5), next_state))
    state_par_error <= reduce_xor(state_lt)
    is_idle <= (state_lt == lit(0, width: 5))
    is_rec_head <= (state_lt == lit(3, width: 5))
    is_check_before <= (state_lt == lit(5, width: 5))
    is_rec_wdata <= (state_lt == lit(6, width: 5))
    is_rec_wpar <= (state_lt == lit(9, width: 5))
    is_exe_cmd <= (state_lt == lit(10, width: 5))
    is_gen_ulinfo <= (state_lt == lit(17, width: 5))
    is_send_ulinfo <= (state_lt == lit(18, width: 5))
    is_send_rdata <= (state_lt == lit(20, width: 5))
    is_send_0 <= (state_lt == lit(23, width: 5))
    is_send_1 <= (state_lt == lit(24, width: 5))
    is_filler_0 <= (state_lt == lit(12, width: 5))
    is_filler_1 <= (state_lt == lit(15, width: 5))
    _cnt_in_8 = (((((is_rec_head | is_check_before) | is_rec_wdata) | is_rec_wpar) | is_send_ulinfo) | is_send_rdata)
    _cnt_in_9 = mux((((_cnt_in_8 | is_send_0) | is_send_1) == lit(1, width: 1)), (cnt_lt + lit(1, width: 7)).resize(7), cnt_lt)
    cnt_in <= mux(((is_idle | is_gen_ulinfo) == lit(1, width: 1)), lit(0, width: 7), _cnt_in_9)
    got_head <= (cat(lit(0, width: 1).replicate(25), cnt_lt) == lit(11, width: 32))
    got_ulhead <= (cat(lit(0, width: 1).replicate(25), cnt_lt) == lit(15, width: 32))
    gor_eofwdata <= (cat(lit(0, width: 1).replicate(25), cnt_lt) == lit(75, width: 32))
    got_eofwpar <= (cat(lit(0, width: 1).replicate(25), cnt_lt) == lit(79, width: 32))
    sent_rdata <= (cnt_lt == lit(83, width: 7))
    cntgtheadpluswidth <= (cat(lit(0, width: 1).replicate(25), cnt_lt) > lit(75, width: 32))
    cntgteofwdataplusparity <= (cat(lit(0, width: 1).replicate(25), cnt_lt) > lit(79, width: 32))
    do_send_par <= (cat(lit(0, width: 1).replicate(25), cnt_lt) > lit(79, width: 32))
    head_mux <= mux((is_rec_head == lit(1, width: 1)), head_lt[1], tail_lt[4])
    sc_ack_info_in <= mux(((is_exe_cmd & sc_ack) == lit(1, width: 1)), sc_ack_info, mux((is_idle == lit(1, width: 1)), lit(0, width: 2), sc_ack_info_lt))
    do_write <= (~do_read)
    do_read <= head_lt[1]
    match <= (head_lt[11..8] == sat_id_net)
    p0_err <= (is_check_before & reduce_xor(head_lt[11..0]))
    parity_satid_regaddr <= reduce_xor(cat(sat_id_net, head_lt[7..2]))
    any_ack_error <= reduce_or(sc_ack_info_lt)
    data_mux <= mux(((is_check_before | is_rec_wdata) == lit(1, width: 1)), dch_lt, lit(0, width: 1))
    _data_shifter_in_10 = (((is_check_before | (is_rec_wdata & (~cntgtheadpluswidth))) | is_send_rdata) == lit(1, width: 1))
    data_shifter_in <= mux(_data_shifter_in_10, cat(data_shifter_lt[62..0], data_mux), mux((((is_exe_cmd & sc_ack) & do_read) == lit(1, width: 1)), sc_rdata, data_shifter_lt))
    par_mux <= mux((is_rec_wpar == lit(1, width: 1)), dch_lt, lit(0, width: 1))
    _datapar_shifter_in_11 = (((is_rec_wpar & (~cntgteofwdataplusparity)) | (is_send_rdata & do_send_par)) == lit(1, width: 1))
    datapar_shifter_in <= mux(_datapar_shifter_in_11, cat(datapar_shifter_lt[2..0], par_mux), mux((is_filler_1 == lit(1, width: 1)), sc_rparity, datapar_shifter_lt))
    data_shifter_lt_tmp <= data_shifter_lt
    par_data_lt <= par_data_in
    wpar_err <= reduce_xor(cat(par_data_lt, datapar_shifter_lt))
    read_valid <= lit(1, width: 1)
    write_valid <= lit(1, width: 1)
    addr_nvld <= lit(0, width: 1)
    write_nvld <= lit(0, width: 1)
    read_nvld <= lit(0, width: 1)
    unused <= cat(write_valid, read_valid)
    addr_v <= dec_addr_q
    unused_signals <= reduce_or(cat(is_filler_0, is_filler_1, spare_latch1_lt, spare_latch2_lt, d_mode_dc))
    spare_latch1_in <= lit(0, width: 1)
    spare_latch2_in <= lit(0, width: 1)
    parity_err_err_scan_in <= dcfg_scan_in[1]
    parity_err_mode_scan_in <= dcfg_scan_in[0]
    state_scan_in <= func_scan_in[176..172]
    counter_scan_in <= func_scan_in[171..165]
    data_shifter_scan_in <= func_scan_in[164..101]
    datapar_shifter_scan_in <= func_scan_in[100..97]
    head_lat_scan_in <= func_scan_in[96..84]
    tail_lat_scan_in <= func_scan_in[83..79]
    dch_inlatch_scan_in <= func_scan_in[78]
    ack_info_scan_in <= func_scan_in[77..76]
    dch_outlatch_scan_in <= func_scan_in[75]
    cch_latches_scan_in <= func_scan_in[74..73]
    scom_err_latch_scan_in <= func_scan_in[72]
    scom_local_act_latch_scan_in <= func_scan_in[71]
    spare_latch1_scan_in <= func_scan_in[70]
    spare_latch2_scan_in <= func_scan_in[69]
    func_scan_out_0_0 <= func_scan_in[0]
    func_scan_out_1_1 <= func_scan_in[1]
    func_scan_out_2_2 <= func_scan_in[2]
    func_scan_out_3_3 <= func_scan_in[3]
    func_scan_out_4_4 <= func_scan_in[4]
    func_scan_out_5_5 <= func_scan_in[5]
    func_scan_out_6_6 <= func_scan_in[6]
    func_scan_out_7_7 <= func_scan_in[7]
    func_scan_out_8_8 <= func_scan_in[8]
    func_scan_out_9_9 <= func_scan_in[9]
    func_scan_out_10_10 <= func_scan_in[10]
    func_scan_out_11_11 <= func_scan_in[11]
    func_scan_out_12_12 <= func_scan_in[12]
    func_scan_out_13_13 <= func_scan_in[13]
    func_scan_out_14_14 <= func_scan_in[14]
    func_scan_out_15_15 <= func_scan_in[15]
    func_scan_out_16_16 <= func_scan_in[16]
    func_scan_out_17_17 <= func_scan_in[17]
    func_scan_out_18_18 <= func_scan_in[18]
    func_scan_out_19_19 <= func_scan_in[19]
    func_scan_out_20_20 <= func_scan_in[20]
    func_scan_out_21_21 <= func_scan_in[21]
    func_scan_out_22_22 <= func_scan_in[22]
    func_scan_out_23_23 <= func_scan_in[23]
    func_scan_out_24_24 <= func_scan_in[24]
    func_scan_out_25_25 <= func_scan_in[25]
    func_scan_out_26_26 <= func_scan_in[26]
    func_scan_out_27_27 <= func_scan_in[27]
    func_scan_out_28_28 <= func_scan_in[28]
    func_scan_out_29_29 <= func_scan_in[29]
    func_scan_out_30_30 <= func_scan_in[30]
    func_scan_out_31_31 <= func_scan_in[31]
    func_scan_out_32_32 <= func_scan_in[32]
    func_scan_out_33_33 <= func_scan_in[33]
    func_scan_out_34_34 <= func_scan_in[34]
    func_scan_out_35_35 <= func_scan_in[35]
    func_scan_out_36_36 <= func_scan_in[36]
    func_scan_out_37_37 <= func_scan_in[37]
    func_scan_out_38_38 <= func_scan_in[38]
    func_scan_out_39_39 <= func_scan_in[39]
    func_scan_out_40_40 <= func_scan_in[40]
    func_scan_out_41_41 <= func_scan_in[41]
    func_scan_out_42_42 <= func_scan_in[42]
    func_scan_out_43_43 <= func_scan_in[43]
    func_scan_out_44_44 <= func_scan_in[44]
    func_scan_out_45_45 <= func_scan_in[45]
    func_scan_out_46_46 <= func_scan_in[46]
    func_scan_out_47_47 <= func_scan_in[47]
    func_scan_out_48_48 <= func_scan_in[48]
    func_scan_out_49_49 <= func_scan_in[49]
    func_scan_out_50_50 <= func_scan_in[50]
    func_scan_out_51_51 <= func_scan_in[51]
    func_scan_out_52_52 <= func_scan_in[52]
    func_scan_out_53_53 <= func_scan_in[53]
    func_scan_out_54_54 <= func_scan_in[54]
    func_scan_out_55_55 <= func_scan_in[55]
    func_scan_out_56_56 <= func_scan_in[56]
    func_scan_out_57_57 <= func_scan_in[57]
    func_scan_out_58_58 <= func_scan_in[58]
    func_scan_out_59_59 <= func_scan_in[59]
    func_scan_out_60_60 <= func_scan_in[60]
    func_scan_out_61_61 <= func_scan_in[61]
    func_scan_out_62_62 <= func_scan_in[62]
    func_scan_out_63_63 <= func_scan_in[63]
    func_scan_out_64_64 <= func_scan_in[64]
    func_scan_out_68_65 <= func_scan_in[68..65]
    func_scan_out <= cat(
      state_scan_out, counter_scan_out, data_shifter_scan_out, datapar_shifter_scan_out,
      head_lat_scan_out, tail_lat_scan_out, dch_inlatch_scan_out, ack_info_scan_out,
      dch_outlatch_scan_out, cch_latches_scan_out, scom_err_latch_scan_out,
      scom_local_act_latch_scan_out, spare_latch1_scan_out, spare_latch2_scan_out,
      func_scan_out_68_65, func_scan_out_64_64, func_scan_out_63_63, func_scan_out_62_62,
      func_scan_out_61_61, func_scan_out_60_60, func_scan_out_59_59, func_scan_out_58_58,
      func_scan_out_57_57, func_scan_out_56_56, func_scan_out_55_55, func_scan_out_54_54,
      func_scan_out_53_53, func_scan_out_52_52, func_scan_out_51_51, func_scan_out_50_50,
      func_scan_out_49_49, func_scan_out_48_48, func_scan_out_47_47, func_scan_out_46_46,
      func_scan_out_45_45, func_scan_out_44_44, func_scan_out_43_43, func_scan_out_42_42,
      func_scan_out_41_41, func_scan_out_40_40, func_scan_out_39_39, func_scan_out_38_38,
      func_scan_out_37_37, func_scan_out_36_36, func_scan_out_35_35, func_scan_out_34_34,
      func_scan_out_33_33, func_scan_out_32_32, func_scan_out_31_31, func_scan_out_30_30,
      func_scan_out_29_29, func_scan_out_28_28, func_scan_out_27_27, func_scan_out_26_26,
      func_scan_out_25_25, func_scan_out_24_24, func_scan_out_23_23, func_scan_out_22_22,
      func_scan_out_21_21, func_scan_out_20_20, func_scan_out_19_19, func_scan_out_18_18,
      func_scan_out_17_17, func_scan_out_16_16, func_scan_out_15_15, func_scan_out_14_14,
      func_scan_out_13_13, func_scan_out_12_12, func_scan_out_11_11, func_scan_out_10_10,
      func_scan_out_9_9, func_scan_out_8_8, func_scan_out_7_7, func_scan_out_6_6, func_scan_out_5_5,
      func_scan_out_4_4, func_scan_out_3_3, func_scan_out_2_2, func_scan_out_1_1, func_scan_out_0_0
    )
    head_in_1_0 <= mux(((is_rec_head | (is_idle & dch_lt)) == lit(1, width: 1)), cat(head_lt[0], dch_lt), head_lt[1..0])
    head_in_12_2 <= mux(((is_rec_head | is_send_ulinfo) == lit(1, width: 1)), cat(head_lt[11..2], head_mux), head_lt[12..2])
    head_in <= cat(head_in_12_2, head_in_1_0)
    tail_in_0_0 <= mux((is_gen_ulinfo == lit(1, width: 1)), reduce_xor(cat(parity_satid_regaddr, tail_lt[4], (wpar_err & do_write), sc_ack_info_lt)), tail_lt[0])
    tail_in_2_1 <= mux((is_gen_ulinfo == lit(1, width: 1)), sc_ack_info_lt, mux((is_send_ulinfo == lit(1, width: 1)), tail_lt[1..0], tail_lt[2..1]))
    tail_in_3_3 <= mux((is_gen_ulinfo == lit(1, width: 1)), (wpar_err & do_write), mux((is_send_ulinfo == lit(1, width: 1)), tail_lt[2], tail_lt[3]))
    tail_in_4_4 <= mux((is_check_before == lit(1, width: 1)), (~p0_err), mux((is_send_ulinfo == lit(1, width: 1)), tail_lt[3], tail_lt[4]))
    tail_in <= cat(tail_in_4_4, tail_in_3_3, tail_in_2_1, tail_in_0_0)
    par_data_in_0_0 <= reduce_xor(data_shifter_lt_tmp[15..0])
    par_data_in_1_1 <= reduce_xor(data_shifter_lt_tmp[31..16])
    par_data_in_2_2 <= reduce_xor(data_shifter_lt_tmp[47..32])
    par_data_in_3_3 <= reduce_xor(data_shifter_lt_tmp[63..48])
    par_data_in <= cat(par_data_in_3_3, par_data_in_2_2, par_data_in_1_1, par_data_in_0_0)
    sc_rparity_0_0 <= reduce_xor(data_shifter_lt_tmp[15..0])
    sc_rparity_1_1 <= reduce_xor(data_shifter_lt_tmp[31..16])
    sc_rparity_2_2 <= reduce_xor(data_shifter_lt_tmp[47..32])
    sc_rparity_3_3 <= reduce_xor(data_shifter_lt_tmp[63..48])
    sc_rparity <= cat(sc_rparity_3_3, sc_rparity_2_2, sc_rparity_1_1, sc_rparity_0_0)
    dec_addr_in <= lit(0, width: 64)
    dec_addr_q_0_0 <= lit(0, width: 1)
    dec_addr_q_1_1 <= lit(0, width: 1)
    dec_addr_q_2_2 <= lit(0, width: 1)
    dec_addr_q_3_3 <= lit(0, width: 1)
    dec_addr_q_4_4 <= lit(0, width: 1)
    dec_addr_q_5_5 <= lit(0, width: 1)
    dec_addr_q_6_6 <= lit(0, width: 1)
    dec_addr_q_7_7 <= lit(0, width: 1)
    dec_addr_q_8_8 <= lit(0, width: 1)
    dec_addr_q_9_9 <= lit(0, width: 1)
    dec_addr_q_10_10 <= lit(0, width: 1)
    dec_addr_q_11_11 <= lit(0, width: 1)
    dec_addr_q_12_12 <= lit(0, width: 1)
    dec_addr_q_13_13 <= lit(0, width: 1)
    dec_addr_q_14_14 <= lit(0, width: 1)
    dec_addr_q_15_15 <= lit(0, width: 1)
    dec_addr_q_16_16 <= lit(0, width: 1)
    dec_addr_q_17_17 <= lit(0, width: 1)
    dec_addr_q_18_18 <= lit(0, width: 1)
    dec_addr_q_19_19 <= lit(0, width: 1)
    dec_addr_q_20_20 <= lit(0, width: 1)
    dec_addr_q_21_21 <= lit(0, width: 1)
    dec_addr_q_22_22 <= lit(0, width: 1)
    dec_addr_q_23_23 <= lit(0, width: 1)
    dec_addr_q_24_24 <= lit(0, width: 1)
    dec_addr_q_25_25 <= lit(0, width: 1)
    dec_addr_q_26_26 <= lit(0, width: 1)
    dec_addr_q_27_27 <= lit(0, width: 1)
    dec_addr_q_28_28 <= lit(0, width: 1)
    dec_addr_q_29_29 <= lit(0, width: 1)
    dec_addr_q_30_30 <= lit(0, width: 1)
    dec_addr_q_31_31 <= lit(0, width: 1)
    dec_addr_q_32_32 <= lit(0, width: 1)
    dec_addr_q_33_33 <= lit(0, width: 1)
    dec_addr_q_34_34 <= lit(0, width: 1)
    dec_addr_q_35_35 <= lit(0, width: 1)
    dec_addr_q_36_36 <= lit(0, width: 1)
    dec_addr_q_37_37 <= lit(0, width: 1)
    dec_addr_q_38_38 <= lit(0, width: 1)
    dec_addr_q_39_39 <= lit(0, width: 1)
    dec_addr_q_40_40 <= lit(0, width: 1)
    dec_addr_q_41_41 <= lit(0, width: 1)
    dec_addr_q_42_42 <= lit(0, width: 1)
    dec_addr_q_43_43 <= lit(0, width: 1)
    dec_addr_q_44_44 <= lit(0, width: 1)
    dec_addr_q_45_45 <= lit(0, width: 1)
    dec_addr_q_46_46 <= lit(0, width: 1)
    dec_addr_q_47_47 <= lit(0, width: 1)
    dec_addr_q_48_48 <= lit(0, width: 1)
    dec_addr_q_49_49 <= lit(0, width: 1)
    dec_addr_q_50_50 <= lit(0, width: 1)
    dec_addr_q_51_51 <= lit(0, width: 1)
    dec_addr_q_52_52 <= lit(0, width: 1)
    dec_addr_q_53_53 <= lit(0, width: 1)
    dec_addr_q_54_54 <= lit(0, width: 1)
    dec_addr_q_55_55 <= lit(0, width: 1)
    dec_addr_q_56_56 <= lit(0, width: 1)
    dec_addr_q_57_57 <= lit(0, width: 1)
    dec_addr_q_58_58 <= lit(0, width: 1)
    dec_addr_q_59_59 <= lit(0, width: 1)
    dec_addr_q_60_60 <= lit(0, width: 1)
    dec_addr_q_61_61 <= lit(0, width: 1)
    dec_addr_q_62_62 <= lit(0, width: 1)
    dec_addr_q_63_63 <= lit(0, width: 1)
    dec_addr_q <= cat(
      dec_addr_q_63_63, dec_addr_q_62_62, dec_addr_q_61_61, dec_addr_q_60_60, dec_addr_q_59_59,
      dec_addr_q_58_58, dec_addr_q_57_57, dec_addr_q_56_56, dec_addr_q_55_55, dec_addr_q_54_54,
      dec_addr_q_53_53, dec_addr_q_52_52, dec_addr_q_51_51, dec_addr_q_50_50, dec_addr_q_49_49,
      dec_addr_q_48_48, dec_addr_q_47_47, dec_addr_q_46_46, dec_addr_q_45_45, dec_addr_q_44_44,
      dec_addr_q_43_43, dec_addr_q_42_42, dec_addr_q_41_41, dec_addr_q_40_40, dec_addr_q_39_39,
      dec_addr_q_38_38, dec_addr_q_37_37, dec_addr_q_36_36, dec_addr_q_35_35, dec_addr_q_34_34,
      dec_addr_q_33_33, dec_addr_q_32_32, dec_addr_q_31_31, dec_addr_q_30_30, dec_addr_q_29_29,
      dec_addr_q_28_28, dec_addr_q_27_27, dec_addr_q_26_26, dec_addr_q_25_25, dec_addr_q_24_24,
      dec_addr_q_23_23, dec_addr_q_22_22, dec_addr_q_21_21, dec_addr_q_20_20, dec_addr_q_19_19,
      dec_addr_q_18_18, dec_addr_q_17_17, dec_addr_q_16_16, dec_addr_q_15_15, dec_addr_q_14_14,
      dec_addr_q_13_13, dec_addr_q_12_12, dec_addr_q_11_11, dec_addr_q_10_10, dec_addr_q_9_9,
      dec_addr_q_8_8, dec_addr_q_7_7, dec_addr_q_6_6, dec_addr_q_5_5, dec_addr_q_4_4, dec_addr_q_3_3,
      dec_addr_q_2_2, dec_addr_q_1_1, dec_addr_q_0_0
    )
    dcfg_scan_out <= cat(parity_err_err_scan_out, parity_err_mode_scan_out)
  end
end
