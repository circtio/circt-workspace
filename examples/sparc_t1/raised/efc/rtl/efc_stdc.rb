# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: efc_stdc.v
# // Copyright (c) 2006 Sun Microsystems, Inc.  All Rights Reserved.
# // DO NOT ALTER OR REMOVE COPYRIGHT NOTICES.
# //
# // The above named program is free software; you can redistribute it and/or
# // modify it under the terms of the GNU General Public
# // License version 2 as published by the Free Software Foundation.
# //
# // The above named program is distributed in the hope that it will be
# // useful, but WITHOUT ANY WARRANTY; without even the implied warranty of
# // MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
# // General Public License for more details.
# //
# // You should have received a copy of the GNU General Public
# // License along with this work; if not, write to the Free Software
# // Foundation, Inc., 51 Franklin St, Fifth Floor, Boston, MA 02110-1301, USA.
# //
# // ========== Copyright Header End ============================================

# design/sys/iop/efc/rtl/efc_stdc.v:31 (fixed configuration)
class EfcStdc < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "efc_stdc"
  end

  output :efc_ctu_data_out
  output :efc_spc1357_fuse_clk1
  output :efc_spc1357_fuse_clk2
  output :efc_spc0246_fuse_clk1
  output :efc_spc0246_fuse_clk2
  output :efc_spc1357_fuse_data
  output :efc_spc0246_fuse_data
  output :efc_spc7_ifuse_ashift
  output :efc_spc7_ifuse_dshift
  output :efc_spc7_dfuse_ashift
  output :efc_spc7_dfuse_dshift
  output :efc_spc6_ifuse_ashift
  output :efc_spc6_ifuse_dshift
  output :efc_spc6_dfuse_ashift
  output :efc_spc6_dfuse_dshift
  output :efc_spc5_ifuse_ashift
  output :efc_spc5_ifuse_dshift
  output :efc_spc5_dfuse_ashift
  output :efc_spc5_dfuse_dshift
  output :efc_spc4_ifuse_ashift
  output :efc_spc4_ifuse_dshift
  output :efc_spc4_dfuse_ashift
  output :efc_spc4_dfuse_dshift
  output :efc_spc3_ifuse_ashift
  output :efc_spc3_ifuse_dshift
  output :efc_spc3_dfuse_ashift
  output :efc_spc3_dfuse_dshift
  output :efc_spc2_ifuse_ashift
  output :efc_spc2_ifuse_dshift
  output :efc_spc2_dfuse_ashift
  output :efc_spc2_dfuse_dshift
  output :efc_spc1_ifuse_ashift
  output :efc_spc1_ifuse_dshift
  output :efc_spc1_dfuse_ashift
  output :efc_spc1_dfuse_dshift
  output :efc_spc0_ifuse_ashift
  output :efc_spc0_ifuse_dshift
  output :efc_spc0_dfuse_ashift
  output :efc_spc0_dfuse_dshift
  output :efc_sctag02_fuse_clk1
  output :efc_sctag02_fuse_clk2
  output :efc_sctag02_fuse_data
  output :efc_sctag13_fuse_clk1
  output :efc_sctag13_fuse_clk2
  output :efc_sctag13_fuse_data
  output :efc_sctag3_fuse_ashift
  output :efc_sctag3_fuse_dshift
  output :efc_sctag2_fuse_ashift
  output :efc_sctag2_fuse_dshift
  output :efc_sctag1_fuse_ashift
  output :efc_sctag1_fuse_dshift
  output :efc_sctag0_fuse_ashift
  output :efc_sctag0_fuse_dshift
  output :efc_scdata02_fuse_clk1
  output :efc_scdata02_fuse_clk2
  output :efc_scdata02_fuse_data
  output :efc_scdata13_fuse_clk1
  output :efc_scdata13_fuse_clk2
  output :efc_scdata13_fuse_data
  output :efc_scdata3_fuse_ashift
  output :efc_scdata3_fuse_dshift
  output :efc_scdata2_fuse_ashift
  output :efc_scdata2_fuse_dshift
  output :efc_scdata1_fuse_ashift
  output :efc_scdata1_fuse_dshift
  output :efc_scdata0_fuse_ashift
  output :efc_scdata0_fuse_dshift
  output :efc_iob_fuse_clk1
  output :efc_iob_fuse_data
  output :efc_iob_sernum0_dshift
  output :efc_iob_sernum1_dshift
  output :efc_iob_sernum2_dshift
  output :efc_iob_fusestat_dshift
  output :efc_iob_coreavail_dshift
  output :sbc_efa_read_en
  output :sbc_efa_word_addr, width: 6
  output :sbc_efa_bit_addr, width: 5
  output :sbc_efa_margin0_rd
  output :sbc_efa_margin1_rd
  output :pwr_ok
  output :por_n
  output :sbc_efa_sup_det_rd
  output :sbc_efa_power_down
  input :clk
  input :efc_rst_l
  input :jbus_arst_l
  input :testmode_l
  input :ctu_efc_rowaddr, width: 7
  input :ctu_efc_coladdr, width: 5
  input :ctu_efc_read_en
  input :ctu_efc_read_mode, width: 3
  input :ctu_efc_read_start
  input :ctu_efc_fuse_bypass
  input :ctu_efc_dest_sample
  input :ctu_efc_data_in
  input :ctu_efc_updatedr
  input :ctu_efc_shiftdr
  input :ctu_efc_capturedr
  input :tck
  input :spc7_efc_ifuse_data
  input :spc7_efc_dfuse_data
  input :spc6_efc_ifuse_data
  input :spc6_efc_dfuse_data
  input :spc5_efc_ifuse_data
  input :spc5_efc_dfuse_data
  input :spc4_efc_ifuse_data
  input :spc4_efc_dfuse_data
  input :spc3_efc_ifuse_data
  input :spc3_efc_dfuse_data
  input :spc2_efc_ifuse_data
  input :spc2_efc_dfuse_data
  input :spc1_efc_ifuse_data
  input :spc1_efc_dfuse_data
  input :spc0_efc_ifuse_data
  input :spc0_efc_dfuse_data
  input :sctag3_efc_fuse_data
  input :sctag2_efc_fuse_data
  input :sctag1_efc_fuse_data
  input :sctag0_efc_fuse_data
  input :scdata3_efc_fuse_data
  input :scdata2_efc_fuse_data
  input :scdata1_efc_fuse_data
  input :scdata0_efc_fuse_data
  input :efa_sbc_data, width: 32

  wire :tck_shft_data_ff, width: 32
  wire :efa_out_data, width: 32
  wire :local_efc_read_start
  wire :addr_cnt_nxt, width: 7
  wire :addr_cnt_en
  wire :addr_cnt_ff, width: 7
  wire :addr_cnt_inc1, width: 6
  wire :addr_cnt_max
  wire :shift_done
  wire :mrd_cnt_done
  wire :rd_array_done
  wire :recover_done
  wire :local_fuse_bypass
  wire :local_dest_sample
  wire :local_read_en
  wire :read_data_en
  wire :read_data_nxt, width: 32
  wire :read_data_ff, width: 32
  wire :seq_state_nxt, width: 4
  wire :enter_rsltshft
  wire :seq_state_ff, width: 4
  wire :seq_state_idle
  wire :seq_state_dump
  wire :seq_state_sglrd
  wire :seq_state_dest_smpl
  wire :seq_state_l2rr_smpl
  wire :seq_state_rsltshft
  wire :spc0_ifuse_dec
  wire :spc0_dfuse_dec
  wire :spc1_ifuse_dec
  wire :spc1_dfuse_dec
  wire :spc2_ifuse_dec
  wire :spc2_dfuse_dec
  wire :spc3_ifuse_dec
  wire :spc3_dfuse_dec
  wire :spc4_ifuse_dec
  wire :spc4_dfuse_dec
  wire :spc5_ifuse_dec
  wire :spc5_dfuse_dec
  wire :spc6_ifuse_dec
  wire :spc6_dfuse_dec
  wire :spc7_ifuse_dec
  wire :spc7_dfuse_dec
  wire :sctag0_fuse_dec
  wire :sctag1_fuse_dec
  wire :sctag2_fuse_dec
  wire :sctag3_fuse_dec
  wire :scdata_fuse_dec
  wire :scdata0_fuse_dec
  wire :scdata1_fuse_dec
  wire :scdata2_fuse_dec
  wire :scdata3_fuse_dec
  wire :iob_coreavail_dec
  wire :iob_sernum0_dec
  wire :iob_sernum1_dec
  wire :iob_sernum2_dec
  wire :iob_fusestat_dec
  wire :scdata0_read_dec
  wire :scdata1_read_dec
  wire :scdata2_read_dec
  wire :scdata3_read_dec
  wire :inhibit_power_down_snc_l
  wire :inhibit_power_down_l
  wire :efa_read_en_lt
  wire :enable_efa_por_nxt_l
  wire :enable_efa_por_ff_l
  wire :efa_array_power_down_ff
  wire :efa_array_power_down_nxt
  wire :update_dr_jbus
  wire :snc1_rowaddr, width: 7
  wire :mrd_state_nxt, width: 3
  wire :mrd_state_ff, width: 3
  wire :enter_rd_array
  wire :enter_ashift
  wire :enter_dshift
  wire :enter_recover
  wire :mrd_state_rd_array
  wire :mrd_state_ashift
  wire :mrd_state_dshift
  wire :mrd_state_shift
  wire :mrd_state_recover
  wire :mrd_cnt_ff, width: 9
  wire :mrd_cnt_nxt, width: 9
  wire :mrd_cnt_dec1, width: 9
  wire :l2rr_read_cnt, width: 6
  wire :valid_bits, width: 3
  wire :block_id, width: 6
  wire :computed_parity
  wire :good_parity
  wire :valid_row
  wire :row_error
  wire :read_data_shift, width: 32
  wire :read_data_l2shift, width: 32
  wire :read_data_shift_en
  wire :shift_in
  wire :l2rd_id_ff, width: 2
  wire :l2rd_id_en
  wire :valid
  wire :val_err
  wire :rslt_status_nxt, width: 64
  wire :rslt_status_ff, width: 64
  wire :rslt_status_en
  wire :rslt_status_set, width: 64
  wire :rslt_status_clr, width: 64
  wire :rslt_status_vect, width: 64
  wire :mrd_cnt_ge_12
  wire :mrd_cnt_ge_2
  wire :mrd_cnt_ge_1
  wire :local_fuse_clk1_nxt
  wire :local_fuse_ashift_nxt
  wire :local_fuse_dshift_nxt
  wire :fuse_data_bit_mux
  wire :fuse_rid_bit_mux
  wire :rslt_data_bit_mux
  wire :local_fuse_data_nxt
  wire :decode_enable
  wire :decode_enable_l2rr
  wire :local_fuse_clk1_ff
  wire :local_fuse_clk1_dly_ff
  wire :local_fuse_clk2_ff
  wire :local_fuse_data_ff
  wire :rid_data, width: 16
  wire :write_dest_data, width: 32
  wire :write_en
  wire :dest_iob
  wire :fuse_clk1
  wire :fuse_clk2
  wire :efctck_tck_shft_data_ff, width: 32
  wire :snc1_rowaddr_reg6_q
  wire :snc1_rowaddr_reg6_d
  wire :snc1_rowaddr_reg6_se
  wire :snc1_rowaddr_reg6_sd
  wire :snc1_rowaddr_reg5_q
  wire :snc1_rowaddr_reg5_d
  wire :snc1_rowaddr_reg5_se
  wire :snc1_rowaddr_reg5_sd
  wire :snc1_rowaddr_reg4_q
  wire :snc1_rowaddr_reg4_d
  wire :snc1_rowaddr_reg4_se
  wire :snc1_rowaddr_reg4_sd
  wire :snc1_rowaddr_reg3_q
  wire :snc1_rowaddr_reg3_d
  wire :snc1_rowaddr_reg3_se
  wire :snc1_rowaddr_reg3_sd
  wire :snc1_rowaddr_reg2_q
  wire :snc1_rowaddr_reg2_d
  wire :snc1_rowaddr_reg2_se
  wire :snc1_rowaddr_reg2_sd
  wire :snc1_rowaddr_reg1_q
  wire :snc1_rowaddr_reg1_d
  wire :snc1_rowaddr_reg1_se
  wire :snc1_rowaddr_reg1_sd
  wire :snc1_rowaddr_reg0_q
  wire :snc1_rowaddr_reg0_d
  wire :snc1_rowaddr_reg0_se
  wire :snc1_rowaddr_reg0_sd
  wire :inhbpwrdn_snc1_reg_d
  wire :inhbpwrdn_snc1_reg_se
  wire :inhbpwrdn_snc1_reg_sd
  wire :l2rd_id_reg_din, width: 2
  wire :spc0_ifuse_ashift_reg_din
  wire :spc0_ifuse_dshift_reg_din
  wire :spc0_dfuse_ashift_reg_din
  wire :spc0_dfuse_dshift_reg_din
  wire :spc1_ifuse_ashift_reg_din
  wire :spc1_ifuse_dshift_reg_din
  wire :spc1_dfuse_ashift_reg_din
  wire :spc1_dfuse_dshift_reg_din
  wire :spc2_ifuse_ashift_reg_din
  wire :spc2_ifuse_dshift_reg_din
  wire :spc2_dfuse_ashift_reg_din
  wire :spc2_dfuse_dshift_reg_din
  wire :spc3_ifuse_ashift_reg_din
  wire :spc3_ifuse_dshift_reg_din
  wire :spc3_dfuse_ashift_reg_din
  wire :spc3_dfuse_dshift_reg_din
  wire :spc4_ifuse_ashift_reg_din
  wire :spc4_ifuse_dshift_reg_din
  wire :spc4_dfuse_ashift_reg_din
  wire :spc4_dfuse_dshift_reg_din
  wire :spc5_ifuse_ashift_reg_din
  wire :spc5_ifuse_dshift_reg_din
  wire :spc5_dfuse_ashift_reg_din
  wire :spc5_dfuse_dshift_reg_din
  wire :spc6_ifuse_ashift_reg_din
  wire :spc6_ifuse_dshift_reg_din
  wire :spc6_dfuse_ashift_reg_din
  wire :spc6_dfuse_dshift_reg_din
  wire :spc7_ifuse_ashift_reg_din
  wire :spc7_ifuse_dshift_reg_din
  wire :spc7_dfuse_ashift_reg_din
  wire :spc7_dfuse_dshift_reg_din
  wire :sctag0_fuse_ashift_reg_din
  wire :sctag0_fuse_dshift_reg_din
  wire :sctag1_fuse_ashift_reg_din
  wire :sctag1_fuse_dshift_reg_din
  wire :sctag2_fuse_ashift_reg_din
  wire :sctag2_fuse_dshift_reg_din
  wire :sctag3_fuse_ashift_reg_din
  wire :sctag3_fuse_dshift_reg_din
  wire :scdata0_fuse_ashift_reg_din
  wire :scdata0_fuse_dshift_reg_din
  wire :scdata1_fuse_ashift_reg_din
  wire :scdata1_fuse_dshift_reg_din
  wire :scdata2_fuse_ashift_reg_din
  wire :scdata2_fuse_dshift_reg_din
  wire :scdata3_fuse_ashift_reg_din
  wire :scdata3_fuse_dshift_reg_din
  wire :iob_coreavail_dshift_reg_din
  wire :iob_sernum0_dshift_reg_din
  wire :iob_sernum1_dshift_reg_din
  wire :iob_sernum2_dshift_reg_din
  wire :iob_fusestat_dshift_reg_din
  wire :wdadlt_d, width: 6
  wire :wdadlt_q, width: 6
  wire :cladlt_q, width: 5
  wire :marglt_d, width: 2
  wire :marglt_q, width: 2
  wire :supllt_d

  instance :efctck, EfcTck
  port [:efctck, :tck_shft_data_ff] => :efctck_tck_shft_data_ff
  port [:efctck, :efc_ctu_data_out] => :efc_ctu_data_out
  port :read_data_ff => [:efctck, :read_data_ff]
  port :ctu_efc_data_in => [:efctck, :ctu_efc_data_in]
  port :ctu_efc_shiftdr => [:efctck, :ctu_efc_shiftdr]
  port :ctu_efc_capturedr => [:efctck, :ctu_efc_capturedr]
  port :tck => [:efctck, :tck]

  instance :updtdr, EfcSaed
  port [:updtdr, :rise_det] => :update_dr_jbus
  port :ctu_efc_updatedr => [:updtdr, :async_in]
  port :clk => [:updtdr, :clk]

  instance :read_en, EfcSaed
  port [:read_en, :rise_det] => :local_read_en
  port :ctu_efc_read_en => [:read_en, :async_in]
  port :clk => [:read_en, :clk]

  instance :read_start, EfcSaed
  port [:read_start, :rise_det] => :local_efc_read_start
  port :ctu_efc_read_start => [:read_start, :async_in]
  port :clk => [:read_start, :clk]

  instance :fuse_bypass, EfcSaed
  port [:fuse_bypass, :rise_det] => :local_fuse_bypass
  port :ctu_efc_fuse_bypass => [:fuse_bypass, :async_in]
  port :clk => [:fuse_bypass, :clk]

  instance :dest_sample, EfcSaed
  port [:dest_sample, :rise_det] => :local_dest_sample
  port :ctu_efc_dest_sample => [:dest_sample, :async_in]
  port :clk => [:dest_sample, :clk]

  instance :snc1_rowaddr_reg6, BwU1Syncff4x
  port [:snc1_rowaddr_reg6, :q] => :snc1_rowaddr_reg6_q
  port :clk => [:snc1_rowaddr_reg6, :ck]
  port :snc1_rowaddr_reg6_d => [:snc1_rowaddr_reg6, :d]
  port :snc1_rowaddr_reg6_se => [:snc1_rowaddr_reg6, :se]
  port :snc1_rowaddr_reg6_sd => [:snc1_rowaddr_reg6, :sd]

  instance :snc1_rowaddr_reg5, BwU1Syncff4x
  port [:snc1_rowaddr_reg5, :q] => :snc1_rowaddr_reg5_q
  port :clk => [:snc1_rowaddr_reg5, :ck]
  port :snc1_rowaddr_reg5_d => [:snc1_rowaddr_reg5, :d]
  port :snc1_rowaddr_reg5_se => [:snc1_rowaddr_reg5, :se]
  port :snc1_rowaddr_reg5_sd => [:snc1_rowaddr_reg5, :sd]

  instance :snc1_rowaddr_reg4, BwU1Syncff4x
  port [:snc1_rowaddr_reg4, :q] => :snc1_rowaddr_reg4_q
  port :clk => [:snc1_rowaddr_reg4, :ck]
  port :snc1_rowaddr_reg4_d => [:snc1_rowaddr_reg4, :d]
  port :snc1_rowaddr_reg4_se => [:snc1_rowaddr_reg4, :se]
  port :snc1_rowaddr_reg4_sd => [:snc1_rowaddr_reg4, :sd]

  instance :snc1_rowaddr_reg3, BwU1Syncff4x
  port [:snc1_rowaddr_reg3, :q] => :snc1_rowaddr_reg3_q
  port :clk => [:snc1_rowaddr_reg3, :ck]
  port :snc1_rowaddr_reg3_d => [:snc1_rowaddr_reg3, :d]
  port :snc1_rowaddr_reg3_se => [:snc1_rowaddr_reg3, :se]
  port :snc1_rowaddr_reg3_sd => [:snc1_rowaddr_reg3, :sd]

  instance :snc1_rowaddr_reg2, BwU1Syncff4x
  port [:snc1_rowaddr_reg2, :q] => :snc1_rowaddr_reg2_q
  port :clk => [:snc1_rowaddr_reg2, :ck]
  port :snc1_rowaddr_reg2_d => [:snc1_rowaddr_reg2, :d]
  port :snc1_rowaddr_reg2_se => [:snc1_rowaddr_reg2, :se]
  port :snc1_rowaddr_reg2_sd => [:snc1_rowaddr_reg2, :sd]

  instance :snc1_rowaddr_reg1, BwU1Syncff4x
  port [:snc1_rowaddr_reg1, :q] => :snc1_rowaddr_reg1_q
  port :clk => [:snc1_rowaddr_reg1, :ck]
  port :snc1_rowaddr_reg1_d => [:snc1_rowaddr_reg1, :d]
  port :snc1_rowaddr_reg1_se => [:snc1_rowaddr_reg1, :se]
  port :snc1_rowaddr_reg1_sd => [:snc1_rowaddr_reg1, :sd]

  instance :snc1_rowaddr_reg0, BwU1Syncff4x
  port [:snc1_rowaddr_reg0, :q] => :snc1_rowaddr_reg0_q
  port :clk => [:snc1_rowaddr_reg0, :ck]
  port :snc1_rowaddr_reg0_d => [:snc1_rowaddr_reg0, :d]
  port :snc1_rowaddr_reg0_se => [:snc1_rowaddr_reg0, :se]
  port :snc1_rowaddr_reg0_sd => [:snc1_rowaddr_reg0, :sd]

  instance :inhbpwrdn_snc1_reg, BwU1Syncff4x
  port [:inhbpwrdn_snc1_reg, :q] => :inhibit_power_down_snc_l
  port :clk => [:inhbpwrdn_snc1_reg, :ck]
  port :inhbpwrdn_snc1_reg_d => [:inhbpwrdn_snc1_reg, :d]
  port :inhbpwrdn_snc1_reg_se => [:inhbpwrdn_snc1_reg, :se]
  port :inhbpwrdn_snc1_reg_sd => [:inhbpwrdn_snc1_reg, :sd]

  instance :inhbpwrdn_snc2_reg, DffNs, SIZE: 1
  port :inhibit_power_down_snc_l => [:inhbpwrdn_snc2_reg, :din]
  port :clk => [:inhbpwrdn_snc2_reg, :clk]
  port [:inhbpwrdn_snc2_reg, :q] => :inhibit_power_down_l

  instance :enable_efa_por_reg, DffrlAsyncNs, SIZE: 1
  port :enable_efa_por_nxt_l => [:enable_efa_por_reg, :din]
  port :clk => [:enable_efa_por_reg, :clk]
  port :jbus_arst_l => [:enable_efa_por_reg, :rst_l]
  port [:enable_efa_por_reg, :q] => :enable_efa_por_ff_l

  instance :efa_array_power_down_reg, DffNs, SIZE: 1
  port :efa_array_power_down_nxt => [:efa_array_power_down_reg, :din]
  port :clk => [:efa_array_power_down_reg, :clk]
  port [:efa_array_power_down_reg, :q] => :efa_array_power_down_ff

  instance :seq_state_reg, DffrlNs, SIZE: 4
  port :seq_state_nxt => [:seq_state_reg, :din]
  port :clk => [:seq_state_reg, :clk]
  port :efc_rst_l => [:seq_state_reg, :rst_l]
  port [:seq_state_reg, :q] => :seq_state_ff

  instance :addr_cnt_reg, DffeNs, SIZE: 7
  port :addr_cnt_nxt => [:addr_cnt_reg, :din]
  port :addr_cnt_en => [:addr_cnt_reg, :en]
  port :clk => [:addr_cnt_reg, :clk]
  port [:addr_cnt_reg, :q] => :addr_cnt_ff

  instance :mrd_state_reg, DffrlNs9, SIZE: 3
  port :mrd_state_nxt => [:mrd_state_reg, :din]
  port :clk => [:mrd_state_reg, :clk]
  port :efc_rst_l => [:mrd_state_reg, :rst_l]
  port [:mrd_state_reg, :q] => :mrd_state_ff

  instance :mrd_cnt_reg, DffNs10, SIZE: 9
  port :mrd_cnt_nxt => [:mrd_cnt_reg, :din]
  port :clk => [:mrd_cnt_reg, :clk]
  port [:mrd_cnt_reg, :q] => :mrd_cnt_ff

  instance :read_data_reg, DffeNs11, SIZE: 32
  port :read_data_nxt => [:read_data_reg, :din]
  port :read_data_en => [:read_data_reg, :en]
  port :clk => [:read_data_reg, :clk]
  port [:read_data_reg, :q] => :read_data_ff

  instance :l2rd_id_reg, DffeNs12, SIZE: 2
  port :l2rd_id_reg_din => [:l2rd_id_reg, :din]
  port :l2rd_id_en => [:l2rd_id_reg, :en]
  port :clk => [:l2rd_id_reg, :clk]
  port [:l2rd_id_reg, :q] => :l2rd_id_ff

  instance :rslt_status_reg, DffNs13, SIZE: 64
  port :rslt_status_nxt => [:rslt_status_reg, :din]
  port :clk => [:rslt_status_reg, :clk]
  port [:rslt_status_reg, :q] => :rslt_status_ff

  instance :local_fuse_clk1_reg, DffrlAsyncNs, SIZE: 1
  port :local_fuse_clk1_nxt => [:local_fuse_clk1_reg, :din]
  port :clk => [:local_fuse_clk1_reg, :clk]
  port :jbus_arst_l => [:local_fuse_clk1_reg, :rst_l]
  port [:local_fuse_clk1_reg, :q] => :local_fuse_clk1_ff

  instance :local_fuse_clk1_dly_reg, DffrlAsyncNs, SIZE: 1
  port :local_fuse_clk1_ff => [:local_fuse_clk1_dly_reg, :din]
  port :clk => [:local_fuse_clk1_dly_reg, :clk]
  port :jbus_arst_l => [:local_fuse_clk1_dly_reg, :rst_l]
  port [:local_fuse_clk1_dly_reg, :q] => :local_fuse_clk1_dly_ff

  instance :local_fuse_clk2_reg, DffrlAsyncNs, SIZE: 1
  port :local_fuse_clk1_dly_ff => [:local_fuse_clk2_reg, :din]
  port :clk => [:local_fuse_clk2_reg, :clk]
  port :jbus_arst_l => [:local_fuse_clk2_reg, :rst_l]
  port [:local_fuse_clk2_reg, :q] => :local_fuse_clk2_ff

  instance :local_fuse_data_reg, DffNs, SIZE: 1
  port :local_fuse_data_nxt => [:local_fuse_data_reg, :din]
  port :clk => [:local_fuse_data_reg, :clk]
  port [:local_fuse_data_reg, :q] => :local_fuse_data_ff

  instance :spc0_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc0_ifuse_ashift_reg_din => [:spc0_ifuse_ashift_reg, :din]
  port :clk => [:spc0_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc0_ifuse_ashift_reg, :rst_l]
  port [:spc0_ifuse_ashift_reg, :q] => :efc_spc0_ifuse_ashift

  instance :spc0_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc0_ifuse_dshift_reg_din => [:spc0_ifuse_dshift_reg, :din]
  port :clk => [:spc0_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc0_ifuse_dshift_reg, :rst_l]
  port [:spc0_ifuse_dshift_reg, :q] => :efc_spc0_ifuse_dshift

  instance :spc0_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc0_dfuse_ashift_reg_din => [:spc0_dfuse_ashift_reg, :din]
  port :clk => [:spc0_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc0_dfuse_ashift_reg, :rst_l]
  port [:spc0_dfuse_ashift_reg, :q] => :efc_spc0_dfuse_ashift

  instance :spc0_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc0_dfuse_dshift_reg_din => [:spc0_dfuse_dshift_reg, :din]
  port :clk => [:spc0_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc0_dfuse_dshift_reg, :rst_l]
  port [:spc0_dfuse_dshift_reg, :q] => :efc_spc0_dfuse_dshift

  instance :spc1_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc1_ifuse_ashift_reg_din => [:spc1_ifuse_ashift_reg, :din]
  port :clk => [:spc1_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc1_ifuse_ashift_reg, :rst_l]
  port [:spc1_ifuse_ashift_reg, :q] => :efc_spc1_ifuse_ashift

  instance :spc1_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc1_ifuse_dshift_reg_din => [:spc1_ifuse_dshift_reg, :din]
  port :clk => [:spc1_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc1_ifuse_dshift_reg, :rst_l]
  port [:spc1_ifuse_dshift_reg, :q] => :efc_spc1_ifuse_dshift

  instance :spc1_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc1_dfuse_ashift_reg_din => [:spc1_dfuse_ashift_reg, :din]
  port :clk => [:spc1_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc1_dfuse_ashift_reg, :rst_l]
  port [:spc1_dfuse_ashift_reg, :q] => :efc_spc1_dfuse_ashift

  instance :spc1_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc1_dfuse_dshift_reg_din => [:spc1_dfuse_dshift_reg, :din]
  port :clk => [:spc1_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc1_dfuse_dshift_reg, :rst_l]
  port [:spc1_dfuse_dshift_reg, :q] => :efc_spc1_dfuse_dshift

  instance :spc2_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc2_ifuse_ashift_reg_din => [:spc2_ifuse_ashift_reg, :din]
  port :clk => [:spc2_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc2_ifuse_ashift_reg, :rst_l]
  port [:spc2_ifuse_ashift_reg, :q] => :efc_spc2_ifuse_ashift

  instance :spc2_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc2_ifuse_dshift_reg_din => [:spc2_ifuse_dshift_reg, :din]
  port :clk => [:spc2_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc2_ifuse_dshift_reg, :rst_l]
  port [:spc2_ifuse_dshift_reg, :q] => :efc_spc2_ifuse_dshift

  instance :spc2_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc2_dfuse_ashift_reg_din => [:spc2_dfuse_ashift_reg, :din]
  port :clk => [:spc2_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc2_dfuse_ashift_reg, :rst_l]
  port [:spc2_dfuse_ashift_reg, :q] => :efc_spc2_dfuse_ashift

  instance :spc2_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc2_dfuse_dshift_reg_din => [:spc2_dfuse_dshift_reg, :din]
  port :clk => [:spc2_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc2_dfuse_dshift_reg, :rst_l]
  port [:spc2_dfuse_dshift_reg, :q] => :efc_spc2_dfuse_dshift

  instance :spc3_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc3_ifuse_ashift_reg_din => [:spc3_ifuse_ashift_reg, :din]
  port :clk => [:spc3_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc3_ifuse_ashift_reg, :rst_l]
  port [:spc3_ifuse_ashift_reg, :q] => :efc_spc3_ifuse_ashift

  instance :spc3_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc3_ifuse_dshift_reg_din => [:spc3_ifuse_dshift_reg, :din]
  port :clk => [:spc3_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc3_ifuse_dshift_reg, :rst_l]
  port [:spc3_ifuse_dshift_reg, :q] => :efc_spc3_ifuse_dshift

  instance :spc3_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc3_dfuse_ashift_reg_din => [:spc3_dfuse_ashift_reg, :din]
  port :clk => [:spc3_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc3_dfuse_ashift_reg, :rst_l]
  port [:spc3_dfuse_ashift_reg, :q] => :efc_spc3_dfuse_ashift

  instance :spc3_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc3_dfuse_dshift_reg_din => [:spc3_dfuse_dshift_reg, :din]
  port :clk => [:spc3_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc3_dfuse_dshift_reg, :rst_l]
  port [:spc3_dfuse_dshift_reg, :q] => :efc_spc3_dfuse_dshift

  instance :spc4_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc4_ifuse_ashift_reg_din => [:spc4_ifuse_ashift_reg, :din]
  port :clk => [:spc4_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc4_ifuse_ashift_reg, :rst_l]
  port [:spc4_ifuse_ashift_reg, :q] => :efc_spc4_ifuse_ashift

  instance :spc4_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc4_ifuse_dshift_reg_din => [:spc4_ifuse_dshift_reg, :din]
  port :clk => [:spc4_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc4_ifuse_dshift_reg, :rst_l]
  port [:spc4_ifuse_dshift_reg, :q] => :efc_spc4_ifuse_dshift

  instance :spc4_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc4_dfuse_ashift_reg_din => [:spc4_dfuse_ashift_reg, :din]
  port :clk => [:spc4_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc4_dfuse_ashift_reg, :rst_l]
  port [:spc4_dfuse_ashift_reg, :q] => :efc_spc4_dfuse_ashift

  instance :spc4_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc4_dfuse_dshift_reg_din => [:spc4_dfuse_dshift_reg, :din]
  port :clk => [:spc4_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc4_dfuse_dshift_reg, :rst_l]
  port [:spc4_dfuse_dshift_reg, :q] => :efc_spc4_dfuse_dshift

  instance :spc5_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc5_ifuse_ashift_reg_din => [:spc5_ifuse_ashift_reg, :din]
  port :clk => [:spc5_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc5_ifuse_ashift_reg, :rst_l]
  port [:spc5_ifuse_ashift_reg, :q] => :efc_spc5_ifuse_ashift

  instance :spc5_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc5_ifuse_dshift_reg_din => [:spc5_ifuse_dshift_reg, :din]
  port :clk => [:spc5_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc5_ifuse_dshift_reg, :rst_l]
  port [:spc5_ifuse_dshift_reg, :q] => :efc_spc5_ifuse_dshift

  instance :spc5_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc5_dfuse_ashift_reg_din => [:spc5_dfuse_ashift_reg, :din]
  port :clk => [:spc5_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc5_dfuse_ashift_reg, :rst_l]
  port [:spc5_dfuse_ashift_reg, :q] => :efc_spc5_dfuse_ashift

  instance :spc5_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc5_dfuse_dshift_reg_din => [:spc5_dfuse_dshift_reg, :din]
  port :clk => [:spc5_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc5_dfuse_dshift_reg, :rst_l]
  port [:spc5_dfuse_dshift_reg, :q] => :efc_spc5_dfuse_dshift

  instance :spc6_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc6_ifuse_ashift_reg_din => [:spc6_ifuse_ashift_reg, :din]
  port :clk => [:spc6_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc6_ifuse_ashift_reg, :rst_l]
  port [:spc6_ifuse_ashift_reg, :q] => :efc_spc6_ifuse_ashift

  instance :spc6_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc6_ifuse_dshift_reg_din => [:spc6_ifuse_dshift_reg, :din]
  port :clk => [:spc6_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc6_ifuse_dshift_reg, :rst_l]
  port [:spc6_ifuse_dshift_reg, :q] => :efc_spc6_ifuse_dshift

  instance :spc6_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc6_dfuse_ashift_reg_din => [:spc6_dfuse_ashift_reg, :din]
  port :clk => [:spc6_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc6_dfuse_ashift_reg, :rst_l]
  port [:spc6_dfuse_ashift_reg, :q] => :efc_spc6_dfuse_ashift

  instance :spc6_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc6_dfuse_dshift_reg_din => [:spc6_dfuse_dshift_reg, :din]
  port :clk => [:spc6_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc6_dfuse_dshift_reg, :rst_l]
  port [:spc6_dfuse_dshift_reg, :q] => :efc_spc6_dfuse_dshift

  instance :spc7_ifuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc7_ifuse_ashift_reg_din => [:spc7_ifuse_ashift_reg, :din]
  port :clk => [:spc7_ifuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc7_ifuse_ashift_reg, :rst_l]
  port [:spc7_ifuse_ashift_reg, :q] => :efc_spc7_ifuse_ashift

  instance :spc7_ifuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc7_ifuse_dshift_reg_din => [:spc7_ifuse_dshift_reg, :din]
  port :clk => [:spc7_ifuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc7_ifuse_dshift_reg, :rst_l]
  port [:spc7_ifuse_dshift_reg, :q] => :efc_spc7_ifuse_dshift

  instance :spc7_dfuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :spc7_dfuse_ashift_reg_din => [:spc7_dfuse_ashift_reg, :din]
  port :clk => [:spc7_dfuse_ashift_reg, :clk]
  port :jbus_arst_l => [:spc7_dfuse_ashift_reg, :rst_l]
  port [:spc7_dfuse_ashift_reg, :q] => :efc_spc7_dfuse_ashift

  instance :spc7_dfuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :spc7_dfuse_dshift_reg_din => [:spc7_dfuse_dshift_reg, :din]
  port :clk => [:spc7_dfuse_dshift_reg, :clk]
  port :jbus_arst_l => [:spc7_dfuse_dshift_reg, :rst_l]
  port [:spc7_dfuse_dshift_reg, :q] => :efc_spc7_dfuse_dshift

  instance :sctag0_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag0_fuse_ashift_reg_din => [:sctag0_fuse_ashift_reg, :din]
  port :clk => [:sctag0_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:sctag0_fuse_ashift_reg, :rst_l]
  port [:sctag0_fuse_ashift_reg, :q] => :efc_sctag0_fuse_ashift

  instance :sctag0_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag0_fuse_dshift_reg_din => [:sctag0_fuse_dshift_reg, :din]
  port :clk => [:sctag0_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:sctag0_fuse_dshift_reg, :rst_l]
  port [:sctag0_fuse_dshift_reg, :q] => :efc_sctag0_fuse_dshift

  instance :sctag1_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag1_fuse_ashift_reg_din => [:sctag1_fuse_ashift_reg, :din]
  port :clk => [:sctag1_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:sctag1_fuse_ashift_reg, :rst_l]
  port [:sctag1_fuse_ashift_reg, :q] => :efc_sctag1_fuse_ashift

  instance :sctag1_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag1_fuse_dshift_reg_din => [:sctag1_fuse_dshift_reg, :din]
  port :clk => [:sctag1_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:sctag1_fuse_dshift_reg, :rst_l]
  port [:sctag1_fuse_dshift_reg, :q] => :efc_sctag1_fuse_dshift

  instance :sctag2_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag2_fuse_ashift_reg_din => [:sctag2_fuse_ashift_reg, :din]
  port :clk => [:sctag2_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:sctag2_fuse_ashift_reg, :rst_l]
  port [:sctag2_fuse_ashift_reg, :q] => :efc_sctag2_fuse_ashift

  instance :sctag2_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag2_fuse_dshift_reg_din => [:sctag2_fuse_dshift_reg, :din]
  port :clk => [:sctag2_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:sctag2_fuse_dshift_reg, :rst_l]
  port [:sctag2_fuse_dshift_reg, :q] => :efc_sctag2_fuse_dshift

  instance :sctag3_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag3_fuse_ashift_reg_din => [:sctag3_fuse_ashift_reg, :din]
  port :clk => [:sctag3_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:sctag3_fuse_ashift_reg, :rst_l]
  port [:sctag3_fuse_ashift_reg, :q] => :efc_sctag3_fuse_ashift

  instance :sctag3_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :sctag3_fuse_dshift_reg_din => [:sctag3_fuse_dshift_reg, :din]
  port :clk => [:sctag3_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:sctag3_fuse_dshift_reg, :rst_l]
  port [:sctag3_fuse_dshift_reg, :q] => :efc_sctag3_fuse_dshift

  instance :scdata0_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata0_fuse_ashift_reg_din => [:scdata0_fuse_ashift_reg, :din]
  port :clk => [:scdata0_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:scdata0_fuse_ashift_reg, :rst_l]
  port [:scdata0_fuse_ashift_reg, :q] => :efc_scdata0_fuse_ashift

  instance :scdata0_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata0_fuse_dshift_reg_din => [:scdata0_fuse_dshift_reg, :din]
  port :clk => [:scdata0_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:scdata0_fuse_dshift_reg, :rst_l]
  port [:scdata0_fuse_dshift_reg, :q] => :efc_scdata0_fuse_dshift

  instance :scdata1_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata1_fuse_ashift_reg_din => [:scdata1_fuse_ashift_reg, :din]
  port :clk => [:scdata1_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:scdata1_fuse_ashift_reg, :rst_l]
  port [:scdata1_fuse_ashift_reg, :q] => :efc_scdata1_fuse_ashift

  instance :scdata1_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata1_fuse_dshift_reg_din => [:scdata1_fuse_dshift_reg, :din]
  port :clk => [:scdata1_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:scdata1_fuse_dshift_reg, :rst_l]
  port [:scdata1_fuse_dshift_reg, :q] => :efc_scdata1_fuse_dshift

  instance :scdata2_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata2_fuse_ashift_reg_din => [:scdata2_fuse_ashift_reg, :din]
  port :clk => [:scdata2_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:scdata2_fuse_ashift_reg, :rst_l]
  port [:scdata2_fuse_ashift_reg, :q] => :efc_scdata2_fuse_ashift

  instance :scdata2_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata2_fuse_dshift_reg_din => [:scdata2_fuse_dshift_reg, :din]
  port :clk => [:scdata2_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:scdata2_fuse_dshift_reg, :rst_l]
  port [:scdata2_fuse_dshift_reg, :q] => :efc_scdata2_fuse_dshift

  instance :scdata3_fuse_ashift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata3_fuse_ashift_reg_din => [:scdata3_fuse_ashift_reg, :din]
  port :clk => [:scdata3_fuse_ashift_reg, :clk]
  port :jbus_arst_l => [:scdata3_fuse_ashift_reg, :rst_l]
  port [:scdata3_fuse_ashift_reg, :q] => :efc_scdata3_fuse_ashift

  instance :scdata3_fuse_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :scdata3_fuse_dshift_reg_din => [:scdata3_fuse_dshift_reg, :din]
  port :clk => [:scdata3_fuse_dshift_reg, :clk]
  port :jbus_arst_l => [:scdata3_fuse_dshift_reg, :rst_l]
  port [:scdata3_fuse_dshift_reg, :q] => :efc_scdata3_fuse_dshift

  instance :iob_coreavail_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :iob_coreavail_dshift_reg_din => [:iob_coreavail_dshift_reg, :din]
  port :clk => [:iob_coreavail_dshift_reg, :clk]
  port :jbus_arst_l => [:iob_coreavail_dshift_reg, :rst_l]
  port [:iob_coreavail_dshift_reg, :q] => :efc_iob_coreavail_dshift

  instance :iob_sernum0_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :iob_sernum0_dshift_reg_din => [:iob_sernum0_dshift_reg, :din]
  port :clk => [:iob_sernum0_dshift_reg, :clk]
  port :jbus_arst_l => [:iob_sernum0_dshift_reg, :rst_l]
  port [:iob_sernum0_dshift_reg, :q] => :efc_iob_sernum0_dshift

  instance :iob_sernum1_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :iob_sernum1_dshift_reg_din => [:iob_sernum1_dshift_reg, :din]
  port :clk => [:iob_sernum1_dshift_reg, :clk]
  port :jbus_arst_l => [:iob_sernum1_dshift_reg, :rst_l]
  port [:iob_sernum1_dshift_reg, :q] => :efc_iob_sernum1_dshift

  instance :iob_sernum2_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :iob_sernum2_dshift_reg_din => [:iob_sernum2_dshift_reg, :din]
  port :clk => [:iob_sernum2_dshift_reg, :clk]
  port :jbus_arst_l => [:iob_sernum2_dshift_reg, :rst_l]
  port [:iob_sernum2_dshift_reg, :q] => :efc_iob_sernum2_dshift

  instance :iob_fusestat_dshift_reg, DffrlAsyncNs, SIZE: 1
  port :iob_fusestat_dshift_reg_din => [:iob_fusestat_dshift_reg, :din]
  port :clk => [:iob_fusestat_dshift_reg, :clk]
  port :jbus_arst_l => [:iob_fusestat_dshift_reg, :rst_l]
  port [:iob_fusestat_dshift_reg, :q] => :efc_iob_fusestat_dshift

  instance :rdenlt, BwEfcLatch
  port :mrd_state_rd_array => [:rdenlt, :d]
  port :clk => [:rdenlt, :c]
  port [:rdenlt, :q] => :efa_read_en_lt

  instance :wdadlt, BwEfcLatch14
  port :wdadlt_d => [:wdadlt, :d]
  port :clk => [:wdadlt, :c]
  port [:wdadlt, :q] => :wdadlt_q

  instance :cladlt, BwEfcLatch15
  port :ctu_efc_coladdr => [:cladlt, :d]
  port :clk => [:cladlt, :c]
  port [:cladlt, :q] => :cladlt_q

  instance :marglt, BwEfcLatch16
  port :marglt_d => [:marglt, :d]
  port :clk => [:marglt, :c]
  port [:marglt, :q] => :marglt_q

  instance :supllt, BwEfcLatch
  port :supllt_d => [:supllt, :d]
  port :clk => [:supllt, :c]
  port [:supllt, :q] => :sbc_efa_sup_det_rd

  instance :pwdnlt, BwEfcLatch
  port :efa_array_power_down_ff => [:pwdnlt, :d]
  port :clk => [:pwdnlt, :c]
  port [:pwdnlt, :q] => :sbc_efa_power_down

  instance :rddtlt, BwEfcLatch17
  port :efa_sbc_data => [:rddtlt, :d]
  port :clk => [:rddtlt, :c]
  port [:rddtlt, :q] => :efa_out_data

  behavior do
    pwr_ok <= jbus_arst_l
    por_n <= jbus_arst_l
    enable_efa_por_nxt_l <= (seq_state_rsltshft | enable_efa_por_ff_l)
    _efa_array_power_down_nxt_1 = (seq_state_idle & (~(((local_efc_read_start | local_fuse_bypass) | local_read_en) | local_dest_sample)))
    efa_array_power_down_nxt <= ((_efa_array_power_down_nxt_1 & enable_efa_por_ff_l) & inhibit_power_down_l)
    enter_rsltshft <= case_expr(seq_state_ff, {
      0 => lit(0, width: 1),
      9 => (addr_cnt_max & shift_done)
    }, default: lit(0, width: 1), width: 1)
    _seq_state_nxt_2 = mux((local_dest_sample & scdata_fuse_dec), lit(14, width: 4), mux(local_dest_sample, lit(13, width: 4), lit(0, width: 4)))
    _seq_state_nxt_3 = mux(local_fuse_bypass, lit(15, width: 4), mux(local_read_en, lit(10, width: 4), _seq_state_nxt_2))
    seq_state_nxt <= case_expr(seq_state_ff, {
      0 => mux(local_efc_read_start, lit(9, width: 4), _seq_state_nxt_3),
      9 => mux((addr_cnt_max & shift_done), lit(11, width: 4), lit(9, width: 4)),
      11 => mux(mrd_cnt_done, lit(0, width: 4), lit(11, width: 4)),
      10 => mux(recover_done, lit(0, width: 4), lit(10, width: 4)),
      15 => mux(shift_done, lit(0, width: 4), lit(15, width: 4)),
      13 => mux(shift_done, lit(0, width: 4), lit(13, width: 4)),
      14 => mux(shift_done, lit(0, width: 4), lit(14, width: 4)),
      12 => mux(shift_done, lit(0, width: 4), lit(12, width: 4))
    }, default: lit(0, width: 4), width: 4)
    seq_state_idle <= (~seq_state_ff[3])
    seq_state_dump <= (seq_state_ff == lit(9, width: 4))
    seq_state_sglrd <= (seq_state_ff == lit(10, width: 4))
    seq_state_rsltshft <= (seq_state_ff == lit(11, width: 4))
    seq_state_dest_smpl <= (seq_state_ff == lit(13, width: 4))
    seq_state_l2rr_smpl <= (seq_state_ff == lit(14, width: 4))
    addr_cnt_inc1 <= (addr_cnt_ff[5..0] + lit(1, width: 6)).resize(6)
    addr_cnt_nxt <= mux(local_efc_read_start, lit(0, width: 7), mux((~seq_state_dump), snc1_rowaddr, cat(lit(0, width: 1), addr_cnt_inc1)))
    addr_cnt_max <= reduce_and(addr_cnt_ff[5..0])
    addr_cnt_en <= ((local_efc_read_start | ((shift_done & (~addr_cnt_max)) & seq_state_dump)) | (~seq_state_dump))
    enter_rd_array <= mux((mrd_state_ff == lit(0, width: 3)), (seq_state_sglrd | seq_state_dump), lit(0, width: 1))
    _enter_ashift_4 = mux((seq_state_sglrd | seq_state_dump), lit(0, width: 1), (local_fuse_bypass | local_dest_sample))
    enter_ashift <= case_expr(mrd_state_ff, {
      0 => _enter_ashift_4,
      4 => (mrd_cnt_done & seq_state_dump)
    }, default: lit(0, width: 1), width: 1)
    enter_recover <= case_expr(mrd_state_ff, {
      0 => lit(0, width: 1),
      4 => mux((mrd_cnt_done & seq_state_dump), lit(0, width: 1), mrd_cnt_done)
    }, default: lit(0, width: 1), width: 1)
    enter_dshift <= case_expr(mrd_state_ff, {
      0 => lit(0, width: 1),
      4 => lit(0, width: 1),
      1 => mrd_cnt_done
    }, default: lit(0, width: 1), width: 1)
    _mrd_state_nxt_5 = mux((seq_state_sglrd | seq_state_dump), lit(4, width: 3), mux((local_fuse_bypass | local_dest_sample), lit(1, width: 3), lit(0, width: 3)))
    _mrd_state_nxt_6 = mux((mrd_cnt_done & seq_state_dump), lit(1, width: 3), mux(mrd_cnt_done, lit(2, width: 3), lit(4, width: 3)))
    mrd_state_nxt <= case_expr(mrd_state_ff, {
      0 => _mrd_state_nxt_5,
      4 => _mrd_state_nxt_6,
      1 => mux(mrd_cnt_done, lit(3, width: 3), lit(1, width: 3)),
      3 => mux(mrd_cnt_done, lit(0, width: 3), lit(3, width: 3)),
      2 => mux(mrd_cnt_done, lit(0, width: 3), lit(2, width: 3))
    }, default: lit(0, width: 3), width: 3)
    mrd_state_rd_array <= mrd_state_ff[2]
    mrd_state_ashift <= (mrd_state_ff == lit(1, width: 3))
    mrd_state_dshift <= (mrd_state_ff == lit(3, width: 3))
    mrd_state_shift <= (mrd_state_ashift | mrd_state_dshift)
    mrd_state_recover <= (mrd_state_ff == lit(2, width: 3))
    shift_done <= (mrd_state_dshift & mrd_cnt_done)
    rd_array_done <= (mrd_state_rd_array & mrd_cnt_done)
    recover_done <= (mrd_state_recover & mrd_cnt_done)
    l2rr_read_cnt <= read_data_ff[17..12]
    mrd_cnt_dec1 <= (mrd_cnt_ff - lit(1, width: 9))
    _mrd_cnt_nxt_7 = mux(enter_rsltshft, lit(255, width: 9), mux(enter_recover, lit(10, width: 9), (mrd_cnt_dec1 & (~mrd_cnt_done).replicate(9))))
    _mrd_cnt_nxt_8 = mux((enter_dshift & seq_state_l2rr_smpl), cat(lit(0, width: 1), l2rr_read_cnt, lit(3, width: 2)), mux(enter_dshift, lit(51, width: 9), _mrd_cnt_nxt_7))
    mrd_cnt_nxt <= mux(enter_rd_array, lit(20, width: 9), mux(enter_ashift, lit(39, width: 9), _mrd_cnt_nxt_8))
    mrd_cnt_done <= (~reduce_or(mrd_cnt_ff))
    _shift_in_9 = (((spc7_ifuse_dec & spc7_efc_ifuse_data) | (spc7_dfuse_dec & spc7_efc_dfuse_data)) | (spc6_ifuse_dec & spc6_efc_ifuse_data))
    _shift_in_10 = ((_shift_in_9 | (spc6_dfuse_dec & spc6_efc_dfuse_data)) | (spc5_ifuse_dec & spc5_efc_ifuse_data))
    _shift_in_11 = ((_shift_in_10 | (spc5_dfuse_dec & spc5_efc_dfuse_data)) | (spc4_ifuse_dec & spc4_efc_ifuse_data))
    _shift_in_12 = ((_shift_in_11 | (spc4_dfuse_dec & spc4_efc_dfuse_data)) | (spc3_ifuse_dec & spc3_efc_ifuse_data))
    _shift_in_13 = ((_shift_in_12 | (spc3_dfuse_dec & spc3_efc_dfuse_data)) | (spc2_ifuse_dec & spc2_efc_ifuse_data))
    _shift_in_14 = ((_shift_in_13 | (spc2_dfuse_dec & spc2_efc_dfuse_data)) | (spc1_ifuse_dec & spc1_efc_ifuse_data))
    _shift_in_15 = ((_shift_in_14 | (spc1_dfuse_dec & spc1_efc_dfuse_data)) | (spc0_ifuse_dec & spc0_efc_ifuse_data))
    _shift_in_16 = ((_shift_in_15 | (spc0_dfuse_dec & spc0_efc_dfuse_data)) | (sctag3_fuse_dec & sctag3_efc_fuse_data))
    _shift_in_17 = ((_shift_in_16 | (sctag2_fuse_dec & sctag2_efc_fuse_data)) | (sctag1_fuse_dec & sctag1_efc_fuse_data))
    _shift_in_18 = ((_shift_in_17 | (sctag0_fuse_dec & sctag0_efc_fuse_data)) | (scdata3_read_dec & scdata3_efc_fuse_data))
    _shift_in_19 = ((_shift_in_18 | (scdata2_read_dec & scdata2_efc_fuse_data)) | (scdata1_read_dec & scdata1_efc_fuse_data))
    shift_in <= (_shift_in_19 | (scdata0_read_dec & scdata0_efc_fuse_data))
    read_data_shift_en <= ((seq_state_dest_smpl | (seq_state_l2rr_smpl & mrd_state_dshift)) & (mrd_cnt_ff[1..0] == lit(0, width: 2)))
    read_data_en <= ((rd_array_done | update_dr_jbus) | read_data_shift_en)
    read_data_shift <= cat(read_data_ff[31..12], read_data_ff[10..0], shift_in)
    read_data_l2shift <= cat(read_data_ff[30..0], shift_in)
    _read_data_nxt_20 = mux(seq_state_dest_smpl, read_data_shift, mux(seq_state_l2rr_smpl, read_data_l2shift, efa_out_data))
    read_data_nxt <= mux(update_dr_jbus, tck_shft_data_ff, _read_data_nxt_20)
    l2rd_id_en <= enter_ashift
    valid_bits <= read_data_ff[31..29]
    block_id <= read_data_ff[27..22]
    computed_parity <= reduce_xor(read_data_ff[28..0])
    good_parity <= (~computed_parity)
    val_err <= case_expr(valid_bits, {
      0 => lit(0, width: 1),
      1 => lit(1, width: 1),
      2 => lit(1, width: 1)
    }, default: (valid_bits == lit(4, width: 3)), width: 1)
    valid <= case_expr(valid_bits, {
      0 => lit(0, width: 1),
      1 => lit(0, width: 1),
      2 => lit(0, width: 1)
    }, default: (~(valid_bits == lit(4, width: 3))), width: 1)
    valid_row <= (good_parity & valid)
    row_error <= (val_err | (valid & (~good_parity)))
    rslt_status_en <= (seq_state_dump & shift_done)
    rslt_status_vect <= (cat(lit(0, width: 1).replicate(63), rslt_status_en) << addr_cnt_ff[5..0])
    rslt_status_set <= (rslt_status_vect & row_error.replicate(64))
    rslt_status_clr <= (rslt_status_vect & (~row_error).replicate(64))
    rslt_status_nxt <= (rslt_status_set | ((~rslt_status_clr) & rslt_status_ff))
    dest_iob <= (((iob_coreavail_dec | iob_sernum0_dec) | iob_sernum1_dec) | iob_sernum2_dec)
    rid_data <= mux(dest_iob, cat(lit(0, width: 1).replicate(6), read_data_ff[21..12]), cat(lit(0, width: 1).replicate(5), read_data_ff[21..12], write_en))
    write_en <= (~(seq_state_dest_smpl | seq_state_l2rr_smpl))
    write_dest_data <= cat(
      lit(0, width: 1).replicate(8), read_data_ff[21..12], write_en, read_data_ff[11..0],
      lit(0, width: 1)
    )
    local_fuse_clk1_nxt <= (((mrd_state_shift | seq_state_rsltshft) & (mrd_cnt_ff[1..0] == lit(2, width: 2))) & efc_rst_l)
    mrd_cnt_ge_12 <= mrd_cnt_ff[6..0].uge(lit(48, width: 7))
    mrd_cnt_ge_2 <= mrd_cnt_ff[6..0].uge(lit(8, width: 7))
    mrd_cnt_ge_1 <= mrd_cnt_ff.uge(lit(4, width: 9))
    local_fuse_ashift_nxt <= (mrd_state_ashift & efc_rst_l)
    _local_fuse_dshift_nxt_21 = mux(seq_state_dest_smpl, ((~mrd_cnt_ge_12) & mrd_cnt_ge_1), mux(seq_state_l2rr_smpl, mrd_cnt_ge_1, (mrd_cnt_ge_2 | (dest_iob & mrd_cnt_ge_1))))
    local_fuse_dshift_nxt <= (efc_rst_l & (seq_state_rsltshft | (mrd_state_dshift & _local_fuse_dshift_nxt_21)))
    fuse_data_bit_mux <= (write_dest_data >> mrd_cnt_ff[6..2])[0]
    fuse_rid_bit_mux <= (rid_data >> mrd_cnt_ff[5..2])[0]
    rslt_data_bit_mux <= (rslt_status_ff >> mrd_cnt_ff[7..2])[0]
    local_fuse_data_nxt <= (((mrd_state_ashift & fuse_rid_bit_mux) | (mrd_state_dshift & fuse_data_bit_mux)) | (seq_state_rsltshft & rslt_data_bit_mux))
    decode_enable <= (mrd_state_shift & (valid_row | seq_state_dest_smpl))
    decode_enable_l2rr <= (mrd_state_shift & seq_state_l2rr_smpl)
    spc0_ifuse_dec <= ((block_id == lit(0, width: 6)) & decode_enable)
    spc0_dfuse_dec <= ((block_id == lit(1, width: 6)) & decode_enable)
    spc1_ifuse_dec <= ((block_id == lit(2, width: 6)) & decode_enable)
    spc1_dfuse_dec <= ((block_id == lit(3, width: 6)) & decode_enable)
    spc2_ifuse_dec <= ((block_id == lit(4, width: 6)) & decode_enable)
    spc2_dfuse_dec <= ((block_id == lit(5, width: 6)) & decode_enable)
    spc3_ifuse_dec <= ((block_id == lit(6, width: 6)) & decode_enable)
    spc3_dfuse_dec <= ((block_id == lit(7, width: 6)) & decode_enable)
    spc4_ifuse_dec <= ((block_id == lit(8, width: 6)) & decode_enable)
    spc4_dfuse_dec <= ((block_id == lit(9, width: 6)) & decode_enable)
    spc5_ifuse_dec <= ((block_id == lit(10, width: 6)) & decode_enable)
    spc5_dfuse_dec <= ((block_id == lit(11, width: 6)) & decode_enable)
    spc6_ifuse_dec <= ((block_id == lit(12, width: 6)) & decode_enable)
    spc6_dfuse_dec <= ((block_id == lit(13, width: 6)) & decode_enable)
    spc7_ifuse_dec <= ((block_id == lit(14, width: 6)) & decode_enable)
    spc7_dfuse_dec <= ((block_id == lit(15, width: 6)) & decode_enable)
    sctag0_fuse_dec <= ((block_id == lit(16, width: 6)) & decode_enable)
    sctag1_fuse_dec <= ((block_id == lit(17, width: 6)) & decode_enable)
    sctag2_fuse_dec <= ((block_id == lit(18, width: 6)) & decode_enable)
    sctag3_fuse_dec <= ((block_id == lit(19, width: 6)) & decode_enable)
    scdata0_fuse_dec <= ((block_id == lit(20, width: 6)) & decode_enable)
    scdata1_fuse_dec <= ((block_id == lit(21, width: 6)) & decode_enable)
    scdata2_fuse_dec <= ((block_id == lit(22, width: 6)) & decode_enable)
    scdata3_fuse_dec <= ((block_id == lit(23, width: 6)) & decode_enable)
    iob_coreavail_dec <= ((block_id == lit(24, width: 6)) & decode_enable)
    iob_sernum0_dec <= ((block_id == lit(32, width: 6)) & decode_enable)
    iob_sernum1_dec <= ((block_id == lit(33, width: 6)) & decode_enable)
    iob_sernum2_dec <= ((block_id == lit(34, width: 6)) & decode_enable)
    iob_fusestat_dec <= seq_state_rsltshft
    scdata_fuse_dec <= (block_id[5..2] == lit(5, width: 4))
    scdata0_read_dec <= ((l2rd_id_ff == lit(0, width: 2)) & decode_enable_l2rr)
    scdata1_read_dec <= ((l2rd_id_ff == lit(1, width: 2)) & decode_enable_l2rr)
    scdata2_read_dec <= ((l2rd_id_ff == lit(2, width: 2)) & decode_enable_l2rr)
    scdata3_read_dec <= ((l2rd_id_ff == lit(3, width: 2)) & decode_enable_l2rr)
    fuse_clk1 <= (local_fuse_clk1_ff & testmode_l)
    fuse_clk2 <= (local_fuse_clk2_ff & testmode_l)
    efc_spc1357_fuse_clk1 <= fuse_clk1
    efc_spc1357_fuse_clk2 <= fuse_clk2
    efc_spc0246_fuse_clk1 <= fuse_clk1
    efc_spc0246_fuse_clk2 <= fuse_clk2
    efc_sctag02_fuse_clk1 <= fuse_clk1
    efc_sctag02_fuse_clk2 <= fuse_clk2
    efc_sctag13_fuse_clk1 <= fuse_clk1
    efc_sctag13_fuse_clk2 <= fuse_clk2
    efc_scdata02_fuse_clk1 <= fuse_clk1
    efc_scdata02_fuse_clk2 <= fuse_clk2
    efc_scdata13_fuse_clk1 <= fuse_clk1
    efc_scdata13_fuse_clk2 <= fuse_clk2
    efc_spc0246_fuse_data <= local_fuse_data_ff
    efc_spc1357_fuse_data <= local_fuse_data_ff
    efc_sctag02_fuse_data <= local_fuse_data_ff
    efc_sctag13_fuse_data <= local_fuse_data_ff
    efc_scdata02_fuse_data <= local_fuse_data_ff
    efc_scdata13_fuse_data <= local_fuse_data_ff
    efc_iob_fuse_clk1 <= fuse_clk1
    efc_iob_fuse_data <= local_fuse_data_ff
    sbc_efa_read_en <= (efa_read_en_lt & testmode_l)
    tck_shft_data_ff <= efctck_tck_shft_data_ff
    snc1_rowaddr_reg6_d <= ctu_efc_rowaddr[6]
    snc1_rowaddr_reg6_se <= lit(0, width: 1)
    snc1_rowaddr_reg6_sd <= lit(0, width: 1)
    snc1_rowaddr_reg5_d <= ctu_efc_rowaddr[5]
    snc1_rowaddr_reg5_se <= lit(0, width: 1)
    snc1_rowaddr_reg5_sd <= lit(0, width: 1)
    snc1_rowaddr_reg4_d <= ctu_efc_rowaddr[4]
    snc1_rowaddr_reg4_se <= lit(0, width: 1)
    snc1_rowaddr_reg4_sd <= lit(0, width: 1)
    snc1_rowaddr_reg3_d <= ctu_efc_rowaddr[3]
    snc1_rowaddr_reg3_se <= lit(0, width: 1)
    snc1_rowaddr_reg3_sd <= lit(0, width: 1)
    snc1_rowaddr_reg2_d <= ctu_efc_rowaddr[2]
    snc1_rowaddr_reg2_se <= lit(0, width: 1)
    snc1_rowaddr_reg2_sd <= lit(0, width: 1)
    snc1_rowaddr_reg1_d <= ctu_efc_rowaddr[1]
    snc1_rowaddr_reg1_se <= lit(0, width: 1)
    snc1_rowaddr_reg1_sd <= lit(0, width: 1)
    snc1_rowaddr_reg0_d <= ctu_efc_rowaddr[0]
    snc1_rowaddr_reg0_se <= lit(0, width: 1)
    snc1_rowaddr_reg0_sd <= lit(0, width: 1)
    inhbpwrdn_snc1_reg_d <= (~ctu_efc_read_mode[2])
    inhbpwrdn_snc1_reg_se <= lit(0, width: 1)
    inhbpwrdn_snc1_reg_sd <= lit(0, width: 1)
    l2rd_id_reg_din <= block_id[1..0]
    spc0_ifuse_ashift_reg_din <= (spc0_ifuse_dec & local_fuse_ashift_nxt)
    spc0_ifuse_dshift_reg_din <= (spc0_ifuse_dec & local_fuse_dshift_nxt)
    spc0_dfuse_ashift_reg_din <= (spc0_dfuse_dec & local_fuse_ashift_nxt)
    spc0_dfuse_dshift_reg_din <= (spc0_dfuse_dec & local_fuse_dshift_nxt)
    spc1_ifuse_ashift_reg_din <= (spc1_ifuse_dec & local_fuse_ashift_nxt)
    spc1_ifuse_dshift_reg_din <= (spc1_ifuse_dec & local_fuse_dshift_nxt)
    spc1_dfuse_ashift_reg_din <= (spc1_dfuse_dec & local_fuse_ashift_nxt)
    spc1_dfuse_dshift_reg_din <= (spc1_dfuse_dec & local_fuse_dshift_nxt)
    spc2_ifuse_ashift_reg_din <= (spc2_ifuse_dec & local_fuse_ashift_nxt)
    spc2_ifuse_dshift_reg_din <= (spc2_ifuse_dec & local_fuse_dshift_nxt)
    spc2_dfuse_ashift_reg_din <= (spc2_dfuse_dec & local_fuse_ashift_nxt)
    spc2_dfuse_dshift_reg_din <= (spc2_dfuse_dec & local_fuse_dshift_nxt)
    spc3_ifuse_ashift_reg_din <= (spc3_ifuse_dec & local_fuse_ashift_nxt)
    spc3_ifuse_dshift_reg_din <= (spc3_ifuse_dec & local_fuse_dshift_nxt)
    spc3_dfuse_ashift_reg_din <= (spc3_dfuse_dec & local_fuse_ashift_nxt)
    spc3_dfuse_dshift_reg_din <= (spc3_dfuse_dec & local_fuse_dshift_nxt)
    spc4_ifuse_ashift_reg_din <= (spc4_ifuse_dec & local_fuse_ashift_nxt)
    spc4_ifuse_dshift_reg_din <= (spc4_ifuse_dec & local_fuse_dshift_nxt)
    spc4_dfuse_ashift_reg_din <= (spc4_dfuse_dec & local_fuse_ashift_nxt)
    spc4_dfuse_dshift_reg_din <= (spc4_dfuse_dec & local_fuse_dshift_nxt)
    spc5_ifuse_ashift_reg_din <= (spc5_ifuse_dec & local_fuse_ashift_nxt)
    spc5_ifuse_dshift_reg_din <= (spc5_ifuse_dec & local_fuse_dshift_nxt)
    spc5_dfuse_ashift_reg_din <= (spc5_dfuse_dec & local_fuse_ashift_nxt)
    spc5_dfuse_dshift_reg_din <= (spc5_dfuse_dec & local_fuse_dshift_nxt)
    spc6_ifuse_ashift_reg_din <= (spc6_ifuse_dec & local_fuse_ashift_nxt)
    spc6_ifuse_dshift_reg_din <= (spc6_ifuse_dec & local_fuse_dshift_nxt)
    spc6_dfuse_ashift_reg_din <= (spc6_dfuse_dec & local_fuse_ashift_nxt)
    spc6_dfuse_dshift_reg_din <= (spc6_dfuse_dec & local_fuse_dshift_nxt)
    spc7_ifuse_ashift_reg_din <= (spc7_ifuse_dec & local_fuse_ashift_nxt)
    spc7_ifuse_dshift_reg_din <= (spc7_ifuse_dec & local_fuse_dshift_nxt)
    spc7_dfuse_ashift_reg_din <= (spc7_dfuse_dec & local_fuse_ashift_nxt)
    spc7_dfuse_dshift_reg_din <= (spc7_dfuse_dec & local_fuse_dshift_nxt)
    sctag0_fuse_ashift_reg_din <= (sctag0_fuse_dec & local_fuse_ashift_nxt)
    sctag0_fuse_dshift_reg_din <= (sctag0_fuse_dec & local_fuse_dshift_nxt)
    sctag1_fuse_ashift_reg_din <= (sctag1_fuse_dec & local_fuse_ashift_nxt)
    sctag1_fuse_dshift_reg_din <= (sctag1_fuse_dec & local_fuse_dshift_nxt)
    sctag2_fuse_ashift_reg_din <= (sctag2_fuse_dec & local_fuse_ashift_nxt)
    sctag2_fuse_dshift_reg_din <= (sctag2_fuse_dec & local_fuse_dshift_nxt)
    sctag3_fuse_ashift_reg_din <= (sctag3_fuse_dec & local_fuse_ashift_nxt)
    sctag3_fuse_dshift_reg_din <= (sctag3_fuse_dec & local_fuse_dshift_nxt)
    scdata0_fuse_ashift_reg_din <= ((scdata0_fuse_dec | scdata0_read_dec) & local_fuse_ashift_nxt)
    scdata0_fuse_dshift_reg_din <= ((scdata0_fuse_dec | scdata0_read_dec) & local_fuse_dshift_nxt)
    scdata1_fuse_ashift_reg_din <= ((scdata1_fuse_dec | scdata1_read_dec) & local_fuse_ashift_nxt)
    scdata1_fuse_dshift_reg_din <= ((scdata1_fuse_dec | scdata1_read_dec) & local_fuse_dshift_nxt)
    scdata2_fuse_ashift_reg_din <= ((scdata2_fuse_dec | scdata2_read_dec) & local_fuse_ashift_nxt)
    scdata2_fuse_dshift_reg_din <= ((scdata2_fuse_dec | scdata2_read_dec) & local_fuse_dshift_nxt)
    scdata3_fuse_ashift_reg_din <= ((scdata3_fuse_dec | scdata3_read_dec) & local_fuse_ashift_nxt)
    scdata3_fuse_dshift_reg_din <= ((scdata3_fuse_dec | scdata3_read_dec) & local_fuse_dshift_nxt)
    iob_coreavail_dshift_reg_din <= (iob_coreavail_dec & (local_fuse_ashift_nxt | local_fuse_dshift_nxt))
    iob_sernum0_dshift_reg_din <= (iob_sernum0_dec & (local_fuse_ashift_nxt | local_fuse_dshift_nxt))
    iob_sernum1_dshift_reg_din <= (iob_sernum1_dec & (local_fuse_ashift_nxt | local_fuse_dshift_nxt))
    iob_sernum2_dshift_reg_din <= (iob_sernum2_dec & (local_fuse_ashift_nxt | local_fuse_dshift_nxt))
    iob_fusestat_dshift_reg_din <= (iob_fusestat_dec & (local_fuse_ashift_nxt | local_fuse_dshift_nxt))
    wdadlt_d <= addr_cnt_ff[5..0]
    sbc_efa_word_addr <= wdadlt_q
    sbc_efa_bit_addr <= cladlt_q
    marglt_d <= ctu_efc_read_mode[1..0]
    sbc_efa_margin0_rd <= marglt_q[0]
    sbc_efa_margin1_rd <= marglt_q[1]
    supllt_d <= addr_cnt_ff[6]
    snc1_rowaddr <= cat(
      snc1_rowaddr_reg6_q, snc1_rowaddr_reg5_q, snc1_rowaddr_reg4_q, snc1_rowaddr_reg3_q,
      snc1_rowaddr_reg2_q, snc1_rowaddr_reg1_q, snc1_rowaddr_reg0_q
    )
  end
end
