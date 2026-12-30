# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: spu_maaddr.v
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

# design/sys/iop/sparc/spu/rtl/spu_maaddr.v:30 (fixed configuration)
class SpuMaaddr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "spu_maaddr"
  end

  output :spu_maaddr_len_neqz
  output :spu_maaddr_mpa1maddr0
  output :spu_maaddr_memindx, width: 7
  output :spu_maaddr_mamem_eveodd_sel_l, width: 4
  output :spu_maaddr_iequtwolenplus2
  output :spu_maaddr_iequtwolenplus1
  output :spu_maaddr_jequiminus1
  output :spu_maaddr_jequlen
  output :spu_maaddr_halfpnt_set
  output :spu_maaddr_len_eqmax
  output :spu_maaddr_esmax
  output :spu_maaddr_esmod64
  output :spu_maaddr_nooddwr_on_leneq1
  output :spu_maaddr_mpa_addrinc
  output :spu_maaddr_mpa_wen
  output :spu_maaddr_mpa_incr_val, width: 5
  output :spu_maaddr_len_cntr, width: 6
  output :spu_maaddr_wrindx_0
  output :spu_maaddr_jptr_eqz_mared
  input :spu_mald_force_mpa_add16
  input :spu_mactl_iss_pulse_pre
  input :spu_mactl_iss_pulse
  input :spu_mactl_ldop
  input :spu_madp_maaddr_reg_in, width: 48
  input :spu_madp_mactl_reg, width: 6
  input :spu_mald_maaddr_addrinc
  input :spu_mald_mpa_addrinc
  input :spu_mast_maaddr_addrinc
  input :spu_mast_mpa_addrinc
  input :spu_mamul_memwen
  input :spu_mamul_rst_iptr
  input :spu_mamul_rst_jptr
  input :spu_mamul_incr_iptr
  input :spu_mamul_incr_jptr
  input :spu_mamul_a_rd_oprnd_sel
  input :spu_mamul_ax_rd_oprnd_sel
  input :spu_mamul_b_rd_oprnd_sel
  input :spu_mamul_ba_rd_oprnd_sel
  input :spu_mamul_m_rd_oprnd_sel
  input :spu_mamul_n_rd_oprnd_sel
  input :spu_mamul_m_wr_oprnd_sel
  input :spu_mared_me_rd_oprnd_sel
  input :spu_mared_xe_wr_oprnd_sel
  input :spu_mamul_me_rd_oprnd_sel
  input :spu_mamul_me_wr_oprnd_sel
  input :spu_mamul_i_ptr_sel
  input :spu_mamul_iminus1_ptr_sel
  input :spu_mamul_j_ptr_sel
  input :spu_mamul_iminusj_ptr_sel
  input :spu_mamul_iminuslenminus1_sel
  input :spu_mamul_jjptr_wen
  input :spu_mared_m_rd_oprnd_sel
  input :spu_mared_nm_rd_oprnd_sel
  input :spu_mared_x_wr_oprnd_sel
  input :spu_mared_a_rd_oprnd_sel
  input :spu_mared_nr_rd_oprnd_sel
  input :spu_mared_r_wr_oprnd_sel
  input :spu_mared_memwen
  input :spu_mared_j_ptr_sel
  input :spu_mared_update_jptr
  input :spu_mared_rst_jptr
  input :spu_mared_maxlen_wen
  input :spu_mared_cin_set_4sub
  input :spu_mast_memren
  input :spu_mared_start_wen
  input :spu_mared_start_sel
  input :spu_maexp_incr_es_ptr
  input :spu_maexp_e_rd_oprnd_sel
  input :spu_maexp_es_max_init
  input :spu_maexp_es_e_ptr_rst
  input :spu_madp_mpa_addr_3
  output :spu_maaddr_jequiminus1rshft
  output :spu_maaddr_iequtwolen
  output :spu_maaddr_ieven
  output :spu_maaddr_ieq0
  output :spu_maaddr_aequb
  input :spu_maaeqb_memwen
  input :spu_maaeqb_irshft_sel
  input :spu_mared_update_redwr_jptr
  input :spu_mared_jjptr_wen
  input :spu_mamul_jjptr_sel
  input :mem_bypass
  input :sehold
  input :spu_mamul_rst
  input :se
  input :reset
  input :rclk

  wire :reset_local
  wire :spu_madp_maaddr_reg, width: 48
  wire :len_decr_val, width: 7
  wire :len_ptr_sub_q, width: 7
  wire :len_ptr_mx, width: 7
  wire :len_ptr_sub, width: 7
  wire :incr_2wd
  wire :len_1or2_dec, width: 2
  wire :maaddr_mx, width: 8
  wire :maaddr_incr_val, width: 8
  wire :spu_maaddr_maaddr_add, width: 8
  wire :spu_maaddr_maaddr_q, width: 8
  wire :maaddr_wen
  wire :j_ptr_data, width: 7
  wire :spu_maaddr_maaddr_addrinc
  wire :len_wen
  wire :allow_incr_2wd
  wire :spu_maaddr_len_cntr_l, width: 6
  wire :mpa_incr_2wd
  wire :memld_wroffset, width: 8
  wire :x_mul_wroffset, width: 8
  wire :m_mul_wroffset, width: 8
  wire :r_red_wroffset, width: 8
  wire :x_exp_wroffset, width: 8
  wire :memst_rdoffset, width: 8
  wire :mmx_mulredexp_rdoffset, width: 8
  wire :nrn_mulredexp_rdoffset, width: 8
  wire :bnm_mulredexp_rdoffset, width: 8
  wire :aaa_mulredexp_rdoffset, width: 8
  wire :e_exp_rdoffset, width: 8
  wire :wroffset_a, width: 8
  wire :wroffset_b, width: 8
  wire :wr_offset, width: 8
  wire :rdoffset_a, width: 8
  wire :rdoffset_b, width: 8
  wire :rd_offset, width: 8
  wire :wr_a_sel
  wire :rd_a_sel, width: 3
  wire :rd_b_sel, width: 3
  wire :rd_a_select
  wire :mem_wr_op
  wire :memoffset, width: 8
  wire :j_ptr, width: 7
  wire :j_ptr_add, width: 7
  wire :len, width: 6
  wire :twolen, width: 7
  wire :lenplus1, width: 7
  wire :twolenplus2, width: 7
  wire :iminus1_rshft, width: 7
  wire :i_rshft, width: 7
  wire :twolenplus1, width: 7
  wire :iminus1_ptr, width: 7
  wire :iminus_len, width: 7
  wire :i_ptr_add, width: 7
  wire :i_ptr, width: 7
  wire :i_equ_lenplus1
  wire :j_equ_iminus1rshft
  wire :j_equ_iminus1
  wire :i_ptr_rst
  wire :jj_ptr, width: 7
  wire :e_ptr, width: 7
  wire :j_ptr_redwr_val, width: 7
  wire :add_val, width: 7
  wire :addval_a, width: 7
  wire :addval_b, width: 7
  wire :iminusj_ptr, width: 7
  wire :iminus1_lenminus1, width: 7
  wire :add_a_sel
  wire :mulred_j_ptr_sel
  wire :add_b_sel
  wire :spu_maaddr_memindx_0
  wire :spu_maaddr_memindx_outofrange_q
  wire :spu_maaddr_memindx_outofrange
  wire :spu_maaddr_memindx_outofrange_sehold
  wire :spu_maaddr_memindx_0_q
  wire :spu_maaddr_memindx_0_sehold
  wire :spu_maaddr_mamem_eveodd_sel, width: 4
  wire :i_equ_twolenplus2_pre
  wire :i_equ_twolenplus1_pre
  wire :i_equ_twolen_pre
  wire :i_equ_zero_pre
  wire :j_equ_len_pre
  wire :rst_halfpnt
  wire :halfpnt_set
  wire :halfpnt_set_pulse
  wire :halfpnt_set_q
  wire :jj_ptr_val, width: 7
  wire :jptr_rst_sel, width: 3
  wire :j_ptr_wen
  wire :carryin
  wire :incr_decr_val, width: 7
  wire :jptr_eqz_pre
  wire :jptr_eqz_q
  wire :spu_maaddr_jequlen_q
  wire :jj_ptr_update
  wire :jptr_oldnew_sel
  wire :maxlen, width: 7
  wire :spu_maaddr_len_eqmax_pre
  wire :spu_maaddr_jequiminus1_q
  wire :spu_maaddr_jequiminus1rshft_q
  wire :iminusj_ptr_pre, width: 7
  wire :es_add, width: 11
  wire :es_ptr, width: 11
  wire :es_max_minus1_q, width: 11
  wire :es_max_minus1, width: 11
  wire :es_max_plus1, width: 8
  wire :max_mod64_reached
  wire :max_mod64_reached_q
  wire :max_mod64_reached_pulse
  wire :e_add, width: 7
  wire :maaddr_reg_ff_q, width: 48
  wire :maaddr_reg_ff_si, width: 48
  wire :len_issorex_mx_dout, width: 7
  wire :len_issorex_mx_in1, width: 7
  wire :len_issorex_mx_sel1
  wire :len_1or2_mx_dout, width: 2
  wire :len_1or2_mx_in0, width: 2
  wire :len_1or2_mx_in1, width: 2
  wire :len_1or2_mx_sel1
  wire :len_ptr_iss_mx_dout, width: 7
  wire :len_ptr_iss_mx_in0, width: 7
  wire :len_ptr_iss_mx_in1, width: 7
  wire :len_ptr_iss_mx_sel1
  wire :len_ptr_ff_q, width: 7
  wire :len_ptr_ff_si, width: 7
  wire :mpa_iss_mx_dout, width: 5
  wire :mpa_iss_mx_in0, width: 5
  wire :mpa_iss_mx_in1, width: 5
  wire :mpa_iss_mx_sel1
  wire :maaddr_issorex_mx_dout, width: 8
  wire :maaddr_issorex_mx_in1, width: 8
  wire :maaddr_issorex_mx_sel1
  wire :maaddr_iss_mx_dout, width: 8
  wire :maaddr_iss_mx_in0, width: 8
  wire :maaddr_iss_mx_in1, width: 8
  wire :maaddr_iss_mx_sel1
  wire :maaadr_pa_mx_q, width: 8
  wire :maaadr_pa_mx_si, width: 8
  wire :wroffset_mx_dout, width: 8
  wire :wroffset_mx_sel1
  wire :rdoffset_mx_dout, width: 8
  wire :rdoffset_mx_sel1
  wire :memoffset_rd_wr_dout, width: 8
  wire :memoffset_rd_wr_sel1
  wire :spu_maaddr_memindx_outofrange_ff_se
  wire :spu_maaddr_memindx_outofrange_ff_si
  wire :mem_indx_0_ff_se
  wire :mem_indx_0_ff_si
  wire :halfpnt_ff_din
  wire :halfpnt_ff_si
  wire :halfpnt_set_pulse_ff_si
  wire :incr_decr_val_mx2_dout, width: 7
  wire :incr_decr_val_mx2_in0, width: 7
  wire :incr_decr_val_mx2_in1, width: 7
  wire :incr_decr_val_mx2_sel1
  wire :j_ptr_ff_q, width: 7
  wire :j_ptr_ff_si, width: 7
  wire :j_ptr_b_ff_din, width: 2
  wire :j_ptr_b_ff_q, width: 2
  wire :j_ptr_b_ff_si, width: 2
  wire :jj_ptr_ff_q, width: 7
  wire :jj_ptr_ff_si, width: 7
  wire :jptr_oldnew_mx2_dout, width: 7
  wire :jptr_oldnew_mx2_sel1
  wire :j_ptr_redwr_ff_q, width: 7
  wire :j_ptr_redwr_ff_si, width: 7
  wire :maxlen_ff_q, width: 7
  wire :maxlen_ff_si, width: 7
  wire :len_eqmax_ff_si
  wire :i_ptr_ff_q, width: 7
  wire :i_ptr_ff_si, width: 7
  wire :iminus1_ptr_ff_q, width: 7
  wire :iminus1_ptr_ff_si, width: 7
  wire :j_equ_iminus1_ff_din, width: 2
  wire :j_equ_iminus1_ff_en
  wire :j_equ_iminus1_ff_q, width: 2
  wire :j_equ_iminus1_ff_si, width: 2
  wire :i_equ_stuff_pre_ff_din, width: 3
  wire :i_equ_stuff_pre_ff_q, width: 3
  wire :i_equ_stuff_pre_ff_si, width: 3
  wire :iminusj_ff_q, width: 7
  wire :iminusj_ff_si, width: 7
  wire :es_ptr_ff_q, width: 11
  wire :es_ptr_ff_si, width: 11
  wire :esmax_minus1_ptr_ff_q, width: 11
  wire :esmax_minus1_ptr_ff_si, width: 11
  wire :mod64_pulse_ff_si
  wire :e_ptr_ff_q, width: 7
  wire :e_ptr_ff_si, width: 7
  wire :rd_a_sel_1_1
  wire :rd_a_sel_2_2
  wire :rd_b_sel_0_0
  wire :rd_b_sel_1_1
  wire :spu_maaddr_mamem_eveodd_sel_0_0
  wire :spu_maaddr_mamem_eveodd_sel_1_1
  wire :spu_maaddr_mamem_eveodd_sel_2_2
  wire :jptr_rst_sel_0_0
  wire :jptr_rst_sel_1_1

  instance :maaddr_reg_ff, DffeS449, SIZE: 48
  port :spu_madp_maaddr_reg_in => [:maaddr_reg_ff, :din]
  port :spu_mactl_iss_pulse_pre => [:maaddr_reg_ff, :en]
  port :rclk => [:maaddr_reg_ff, :clk]
  port [:maaddr_reg_ff, :q] => :maaddr_reg_ff_q
  port :se => [:maaddr_reg_ff, :se]
  port :maaddr_reg_ff_si => [:maaddr_reg_ff, :si]

  instance :len_issorex_mx, Mux2ds119, SIZE: 7
  port [:len_issorex_mx, :dout] => :len_issorex_mx_dout
  port :len_ptr_sub_q => [:len_issorex_mx, :in0]
  port :len_issorex_mx_in1 => [:len_issorex_mx, :in1]
  port :spu_maaddr_maaddr_addrinc => [:len_issorex_mx, :sel0]
  port :len_issorex_mx_sel1 => [:len_issorex_mx, :sel1]

  instance :len_1or2_mx, Mux2ds104, SIZE: 2
  port [:len_1or2_mx, :dout] => :len_1or2_mx_dout
  port :len_1or2_mx_in0 => [:len_1or2_mx, :in0]
  port :len_1or2_mx_in1 => [:len_1or2_mx, :in1]
  port :incr_2wd => [:len_1or2_mx, :sel0]
  port :len_1or2_mx_sel1 => [:len_1or2_mx, :sel1]

  instance :len_ptr_iss_mx, Mux2ds119, SIZE: 7
  port [:len_ptr_iss_mx, :dout] => :len_ptr_iss_mx_dout
  port :len_ptr_iss_mx_in0 => [:len_ptr_iss_mx, :in0]
  port :len_ptr_iss_mx_in1 => [:len_ptr_iss_mx, :in1]
  port :spu_mactl_iss_pulse => [:len_ptr_iss_mx, :sel0]
  port :len_ptr_iss_mx_sel1 => [:len_ptr_iss_mx, :sel1]

  instance :len_ptr_ff, DffreS106, SIZE: 7
  port :len_ptr_sub => [:len_ptr_ff, :din]
  port :reset_local => [:len_ptr_ff, :rst]
  port :len_wen => [:len_ptr_ff, :en]
  port :rclk => [:len_ptr_ff, :clk]
  port [:len_ptr_ff, :q] => :len_ptr_ff_q
  port :se => [:len_ptr_ff, :se]
  port :len_ptr_ff_si => [:len_ptr_ff, :si]

  instance :mpa_iss_mx, Mux2ds109, SIZE: 5
  port [:mpa_iss_mx, :dout] => :mpa_iss_mx_dout
  port :mpa_iss_mx_in0 => [:mpa_iss_mx, :in0]
  port :mpa_iss_mx_in1 => [:mpa_iss_mx, :in1]
  port :mpa_incr_2wd => [:mpa_iss_mx, :sel0]
  port :mpa_iss_mx_sel1 => [:mpa_iss_mx, :sel1]

  instance :maaddr_issorex_mx, Mux2ds121, SIZE: 8
  port [:maaddr_issorex_mx, :dout] => :maaddr_issorex_mx_dout
  port :spu_maaddr_maaddr_add => [:maaddr_issorex_mx, :in0]
  port :maaddr_issorex_mx_in1 => [:maaddr_issorex_mx, :in1]
  port :spu_maaddr_maaddr_addrinc => [:maaddr_issorex_mx, :sel0]
  port :maaddr_issorex_mx_sel1 => [:maaddr_issorex_mx, :sel1]

  instance :maaddr_iss_mx, Mux2ds121, SIZE: 8
  port [:maaddr_iss_mx, :dout] => :maaddr_iss_mx_dout
  port :maaddr_iss_mx_in0 => [:maaddr_iss_mx, :in0]
  port :maaddr_iss_mx_in1 => [:maaddr_iss_mx, :in1]
  port :incr_2wd => [:maaddr_iss_mx, :sel0]
  port :maaddr_iss_mx_sel1 => [:maaddr_iss_mx, :sel1]

  instance :maaadr_pa_mx, DffreS318, SIZE: 8
  port :maaddr_mx => [:maaadr_pa_mx, :din]
  port :reset_local => [:maaadr_pa_mx, :rst]
  port :maaddr_wen => [:maaadr_pa_mx, :en]
  port :rclk => [:maaadr_pa_mx, :clk]
  port [:maaadr_pa_mx, :q] => :maaadr_pa_mx_q
  port :se => [:maaadr_pa_mx, :se]
  port :maaadr_pa_mx_si => [:maaadr_pa_mx, :si]

  instance :wroffset_mx, Mux2ds121, SIZE: 8
  port [:wroffset_mx, :dout] => :wroffset_mx_dout
  port :wroffset_a => [:wroffset_mx, :in0]
  port :wroffset_b => [:wroffset_mx, :in1]
  port :wr_a_sel => [:wroffset_mx, :sel0]
  port :wroffset_mx_sel1 => [:wroffset_mx, :sel1]

  instance :rdoffset_mx, Mux2ds121, SIZE: 8
  port [:rdoffset_mx, :dout] => :rdoffset_mx_dout
  port :rdoffset_a => [:rdoffset_mx, :in0]
  port :rdoffset_b => [:rdoffset_mx, :in1]
  port :rd_a_select => [:rdoffset_mx, :sel0]
  port :rdoffset_mx_sel1 => [:rdoffset_mx, :sel1]

  instance :memoffset_rd_wr, Mux2ds121, SIZE: 8
  port [:memoffset_rd_wr, :dout] => :memoffset_rd_wr_dout
  port :wr_offset => [:memoffset_rd_wr, :in0]
  port :rd_offset => [:memoffset_rd_wr, :in1]
  port :mem_wr_op => [:memoffset_rd_wr, :sel0]
  port :memoffset_rd_wr_sel1 => [:memoffset_rd_wr, :sel1]

  instance :spu_maaddr_memindx_outofrange_ff, DffS0, SIZE: 1
  port :spu_maaddr_memindx_outofrange_sehold => [:spu_maaddr_memindx_outofrange_ff, :din]
  port :rclk => [:spu_maaddr_memindx_outofrange_ff, :clk]
  port [:spu_maaddr_memindx_outofrange_ff, :q] => :spu_maaddr_memindx_outofrange_q
  port :spu_maaddr_memindx_outofrange_ff_se => [:spu_maaddr_memindx_outofrange_ff, :se]
  port :spu_maaddr_memindx_outofrange_ff_si => [:spu_maaddr_memindx_outofrange_ff, :si]

  instance :mem_indx_0_ff, DffS0, SIZE: 1
  port :spu_maaddr_memindx_0_sehold => [:mem_indx_0_ff, :din]
  port :rclk => [:mem_indx_0_ff, :clk]
  port [:mem_indx_0_ff, :q] => :spu_maaddr_memindx_0_q
  port :mem_indx_0_ff_se => [:mem_indx_0_ff, :se]
  port :mem_indx_0_ff_si => [:mem_indx_0_ff, :si]

  instance :halfpnt_ff, DffreS107, SIZE: 1
  port :halfpnt_ff_din => [:halfpnt_ff, :din]
  port :rst_halfpnt => [:halfpnt_ff, :rst]
  port :i_equ_lenplus1 => [:halfpnt_ff, :en]
  port :rclk => [:halfpnt_ff, :clk]
  port [:halfpnt_ff, :q] => :halfpnt_set
  port :se => [:halfpnt_ff, :se]
  port :halfpnt_ff_si => [:halfpnt_ff, :si]

  instance :halfpnt_set_pulse_ff, DffS0, SIZE: 1
  port :halfpnt_set => [:halfpnt_set_pulse_ff, :din]
  port :rclk => [:halfpnt_set_pulse_ff, :clk]
  port [:halfpnt_set_pulse_ff, :q] => :halfpnt_set_q
  port :se => [:halfpnt_set_pulse_ff, :se]
  port :halfpnt_set_pulse_ff_si => [:halfpnt_set_pulse_ff, :si]

  instance :incr_decr_val_mx2, Mux2ds119, SIZE: 7
  port [:incr_decr_val_mx2, :dout] => :incr_decr_val_mx2_dout
  port :incr_decr_val_mx2_in0 => [:incr_decr_val_mx2, :in0]
  port :incr_decr_val_mx2_in1 => [:incr_decr_val_mx2, :in1]
  port :carryin => [:incr_decr_val_mx2, :sel0]
  port :incr_decr_val_mx2_sel1 => [:incr_decr_val_mx2, :sel1]

  instance :j_ptr_ff, DffreS106, SIZE: 7
  port :j_ptr_data => [:j_ptr_ff, :din]
  port :reset_local => [:j_ptr_ff, :rst]
  port :j_ptr_wen => [:j_ptr_ff, :en]
  port :rclk => [:j_ptr_ff, :clk]
  port [:j_ptr_ff, :q] => :j_ptr_ff_q
  port :se => [:j_ptr_ff, :se]
  port :j_ptr_ff_si => [:j_ptr_ff, :si]

  instance :j_ptr_b_ff, DffreS117, SIZE: 2
  port :j_ptr_b_ff_din => [:j_ptr_b_ff, :din]
  port :reset_local => [:j_ptr_b_ff, :rst]
  port :j_ptr_wen => [:j_ptr_b_ff, :en]
  port :rclk => [:j_ptr_b_ff, :clk]
  port [:j_ptr_b_ff, :q] => :j_ptr_b_ff_q
  port :se => [:j_ptr_b_ff, :se]
  port :j_ptr_b_ff_si => [:j_ptr_b_ff, :si]

  instance :jj_ptr_ff, DffreS106, SIZE: 7
  port :j_ptr_add => [:jj_ptr_ff, :din]
  port :reset_local => [:jj_ptr_ff, :rst]
  port :jj_ptr_update => [:jj_ptr_ff, :en]
  port :rclk => [:jj_ptr_ff, :clk]
  port [:jj_ptr_ff, :q] => :jj_ptr_ff_q
  port :se => [:jj_ptr_ff, :se]
  port :jj_ptr_ff_si => [:jj_ptr_ff, :si]

  instance :jptr_oldnew_mx2, Mux2ds119, SIZE: 7
  port [:jptr_oldnew_mx2, :dout] => :jptr_oldnew_mx2_dout
  port :jj_ptr_val => [:jptr_oldnew_mx2, :in0]
  port :j_ptr => [:jptr_oldnew_mx2, :in1]
  port :jptr_oldnew_sel => [:jptr_oldnew_mx2, :sel0]
  port :jptr_oldnew_mx2_sel1 => [:jptr_oldnew_mx2, :sel1]

  instance :j_ptr_redwr_ff, DffreS106, SIZE: 7
  port :j_ptr => [:j_ptr_redwr_ff, :din]
  port :reset_local => [:j_ptr_redwr_ff, :rst]
  port :spu_mared_update_redwr_jptr => [:j_ptr_redwr_ff, :en]
  port :rclk => [:j_ptr_redwr_ff, :clk]
  port [:j_ptr_redwr_ff, :q] => :j_ptr_redwr_ff_q
  port :se => [:j_ptr_redwr_ff, :se]
  port :j_ptr_redwr_ff_si => [:j_ptr_redwr_ff, :si]

  instance :maxlen_ff, DffreS106, SIZE: 7
  port :j_ptr => [:maxlen_ff, :din]
  port :reset_local => [:maxlen_ff, :rst]
  port :spu_mared_maxlen_wen => [:maxlen_ff, :en]
  port :rclk => [:maxlen_ff, :clk]
  port [:maxlen_ff, :q] => :maxlen_ff_q
  port :se => [:maxlen_ff, :se]
  port :maxlen_ff_si => [:maxlen_ff, :si]

  instance :len_eqmax_ff, DffreS107, SIZE: 1
  port :spu_maaddr_len_eqmax_pre => [:len_eqmax_ff, :din]
  port :reset_local => [:len_eqmax_ff, :rst]
  port :j_ptr_wen => [:len_eqmax_ff, :en]
  port :rclk => [:len_eqmax_ff, :clk]
  port [:len_eqmax_ff, :q] => :spu_maaddr_len_eqmax
  port :se => [:len_eqmax_ff, :se]
  port :len_eqmax_ff_si => [:len_eqmax_ff, :si]

  instance :i_ptr_ff, DffreS106, SIZE: 7
  port :i_ptr_add => [:i_ptr_ff, :din]
  port :i_ptr_rst => [:i_ptr_ff, :rst]
  port :spu_mamul_incr_iptr => [:i_ptr_ff, :en]
  port :rclk => [:i_ptr_ff, :clk]
  port [:i_ptr_ff, :q] => :i_ptr_ff_q
  port :se => [:i_ptr_ff, :se]
  port :i_ptr_ff_si => [:i_ptr_ff, :si]

  instance :iminus1_ptr_ff, DffreS106, SIZE: 7
  port :i_ptr => [:iminus1_ptr_ff, :din]
  port :reset_local => [:iminus1_ptr_ff, :rst]
  port :spu_mamul_incr_iptr => [:iminus1_ptr_ff, :en]
  port :rclk => [:iminus1_ptr_ff, :clk]
  port [:iminus1_ptr_ff, :q] => :iminus1_ptr_ff_q
  port :se => [:iminus1_ptr_ff, :se]
  port :iminus1_ptr_ff_si => [:iminus1_ptr_ff, :si]

  instance :j_equ_iminus1_ff, DffreS117, SIZE: 2
  port :j_equ_iminus1_ff_din => [:j_equ_iminus1_ff, :din]
  port :reset_local => [:j_equ_iminus1_ff, :rst]
  port :j_equ_iminus1_ff_en => [:j_equ_iminus1_ff, :en]
  port :rclk => [:j_equ_iminus1_ff, :clk]
  port [:j_equ_iminus1_ff, :q] => :j_equ_iminus1_ff_q
  port :se => [:j_equ_iminus1_ff, :se]
  port :j_equ_iminus1_ff_si => [:j_equ_iminus1_ff, :si]

  instance :i_equ_stuff_pre_ff, DffreS153, SIZE: 3
  port :i_equ_stuff_pre_ff_din => [:i_equ_stuff_pre_ff, :din]
  port :i_ptr_rst => [:i_equ_stuff_pre_ff, :rst]
  port :spu_mamul_incr_iptr => [:i_equ_stuff_pre_ff, :en]
  port :rclk => [:i_equ_stuff_pre_ff, :clk]
  port [:i_equ_stuff_pre_ff, :q] => :i_equ_stuff_pre_ff_q
  port :se => [:i_equ_stuff_pre_ff, :se]
  port :i_equ_stuff_pre_ff_si => [:i_equ_stuff_pre_ff, :si]

  instance :iminusj_ff, DffS120, SIZE: 7
  port :iminusj_ptr_pre => [:iminusj_ff, :din]
  port :rclk => [:iminusj_ff, :clk]
  port [:iminusj_ff, :q] => :iminusj_ff_q
  port :se => [:iminusj_ff, :se]
  port :iminusj_ff_si => [:iminusj_ff, :si]

  instance :es_ptr_ff, DffreS128, SIZE: 11
  port :es_add => [:es_ptr_ff, :din]
  port :spu_maexp_es_e_ptr_rst => [:es_ptr_ff, :rst]
  port :spu_maexp_incr_es_ptr => [:es_ptr_ff, :en]
  port :rclk => [:es_ptr_ff, :clk]
  port [:es_ptr_ff, :q] => :es_ptr_ff_q
  port :se => [:es_ptr_ff, :se]
  port :es_ptr_ff_si => [:es_ptr_ff, :si]

  instance :esmax_minus1_ptr_ff, DffreS128, SIZE: 11
  port :es_max_minus1 => [:esmax_minus1_ptr_ff, :din]
  port :spu_maexp_es_e_ptr_rst => [:esmax_minus1_ptr_ff, :rst]
  port :spu_maexp_es_max_init => [:esmax_minus1_ptr_ff, :en]
  port :rclk => [:esmax_minus1_ptr_ff, :clk]
  port [:esmax_minus1_ptr_ff, :q] => :esmax_minus1_ptr_ff_q
  port :se => [:esmax_minus1_ptr_ff, :se]
  port :esmax_minus1_ptr_ff_si => [:esmax_minus1_ptr_ff, :si]

  instance :mod64_pulse_ff, DffS0, SIZE: 1
  port :max_mod64_reached => [:mod64_pulse_ff, :din]
  port :rclk => [:mod64_pulse_ff, :clk]
  port [:mod64_pulse_ff, :q] => :max_mod64_reached_q
  port :se => [:mod64_pulse_ff, :se]
  port :mod64_pulse_ff_si => [:mod64_pulse_ff, :si]

  instance :e_ptr_ff, DffreS106, SIZE: 7
  port :e_add => [:e_ptr_ff, :din]
  port :spu_maexp_es_e_ptr_rst => [:e_ptr_ff, :rst]
  port :max_mod64_reached_pulse => [:e_ptr_ff, :en]
  port :rclk => [:e_ptr_ff, :clk]
  port [:e_ptr_ff, :q] => :e_ptr_ff_q
  port :se => [:e_ptr_ff, :se]
  port :e_ptr_ff_si => [:e_ptr_ff, :si]

  behavior do
    reset_local <= (reset | spu_mactl_iss_pulse_pre)
    spu_maaddr_maaddr_addrinc <= (spu_mald_maaddr_addrinc | spu_mast_maaddr_addrinc)
    spu_maaddr_mpa_addrinc <= (spu_mald_mpa_addrinc | spu_mast_mpa_addrinc)
    len_wen <= (spu_maaddr_maaddr_addrinc | spu_mactl_iss_pulse)
    len_ptr_sub <= ((len_ptr_mx + len_decr_val).resize(7) + lit(1, width: 7)).resize(7)
    spu_maaddr_len_neqz <= reduce_or(len_ptr_sub_q)
    allow_incr_2wd <= (reduce_or(len_ptr_sub_q[6..1]) & spu_mactl_ldop)
    spu_maaddr_nooddwr_on_leneq1 <= (~((~allow_incr_2wd) & len_ptr_sub_q[0]))
    spu_maaddr_len_cntr_l <= (~len_ptr_sub_q[5..0])
    spu_maaddr_len_cntr <= (~spu_maaddr_len_cntr_l)
    mpa_incr_2wd <= (incr_2wd | spu_mald_force_mpa_add16)
    spu_maaddr_mpa_wen <= (spu_maaddr_mpa_addrinc | spu_mactl_iss_pulse)
    spu_maaddr_maaddr_add <= (spu_maaddr_maaddr_q + maaddr_incr_val).resize(8)
    maaddr_wen <= (spu_maaddr_maaddr_addrinc | spu_mactl_iss_pulse)
    incr_2wd <= ((((~spu_madp_mpa_addr_3) & (~spu_maaddr_maaddr_q[0])) & spu_mactl_ldop) & allow_incr_2wd)
    spu_maaddr_mpa1maddr0 <= ((spu_madp_mpa_addr_3 & (~spu_maaddr_maaddr_q[0])) & spu_mactl_ldop)
    spu_maaddr_aequb <= (spu_madp_maaddr_reg[7..0] == spu_madp_maaddr_reg[15..8])
    memld_wroffset <= spu_maaddr_maaddr_q
    x_mul_wroffset <= spu_madp_maaddr_reg[39..32]
    m_mul_wroffset <= spu_madp_maaddr_reg[31..24]
    r_red_wroffset <= spu_madp_maaddr_reg[23..16]
    x_exp_wroffset <= spu_madp_maaddr_reg[31..24]
    memst_rdoffset <= spu_maaddr_maaddr_q
    mmx_mulredexp_rdoffset <= spu_madp_maaddr_reg[31..24]
    nrn_mulredexp_rdoffset <= spu_madp_maaddr_reg[23..16]
    bnm_mulredexp_rdoffset <= spu_madp_maaddr_reg[15..8]
    aaa_mulredexp_rdoffset <= spu_madp_maaddr_reg[7..0]
    e_exp_rdoffset <= spu_madp_maaddr_reg[39..32]
    wr_a_sel <= ((spu_mactl_ldop | spu_mamul_m_wr_oprnd_sel) | spu_mared_x_wr_oprnd_sel)
    _wroffset_a_1 = ((memld_wroffset & spu_mactl_ldop.replicate(8)) | (x_mul_wroffset & spu_mared_x_wr_oprnd_sel.replicate(8)))
    wroffset_a <= (_wroffset_a_1 | (m_mul_wroffset & spu_mamul_m_wr_oprnd_sel.replicate(8)))
    _wroffset_b_2 = ((r_red_wroffset & spu_mared_r_wr_oprnd_sel.replicate(8)) | (x_exp_wroffset & spu_mared_xe_wr_oprnd_sel.replicate(8)))
    wroffset_b <= (_wroffset_b_2 | (spu_madp_maaddr_reg[15..8] & spu_mamul_me_wr_oprnd_sel.replicate(8)))
    _rd_a_select_3 = (((spu_mamul_m_rd_oprnd_sel | spu_mamul_n_rd_oprnd_sel) | spu_mared_m_rd_oprnd_sel) | spu_mared_nm_rd_oprnd_sel)
    rd_a_select <= ((_rd_a_select_3 | spu_mamul_ax_rd_oprnd_sel) | spu_mast_memren)
    _rdoffset_a_4 = ((memst_rdoffset & spu_mast_memren.replicate(8)) | (mmx_mulredexp_rdoffset & rd_a_sel_1_1.replicate(8)))
    rdoffset_a <= (_rdoffset_a_4 | (nrn_mulredexp_rdoffset & rd_a_sel_2_2.replicate(8)))
    _rdoffset_b_5 = ((bnm_mulredexp_rdoffset & rd_b_sel_0_0.replicate(8)) | (aaa_mulredexp_rdoffset & rd_b_sel_1_1.replicate(8)))
    rdoffset_b <= (_rdoffset_b_5 | (e_exp_rdoffset & spu_maexp_e_rd_oprnd_sel.replicate(8)))
    mem_wr_op <= (((spu_mactl_ldop | spu_mamul_memwen) | spu_mared_memwen) | spu_maaeqb_memwen)
    add_a_sel <= (((spu_mamul_iminuslenminus1_sel | spu_mamul_iminus1_ptr_sel) | spu_mamul_i_ptr_sel) | spu_maaeqb_irshft_sel)
    mulred_j_ptr_sel <= (spu_mamul_j_ptr_sel | spu_mared_j_ptr_sel)
    add_b_sel <= (((mulred_j_ptr_sel | spu_mamul_iminusj_ptr_sel) | spu_maexp_e_rd_oprnd_sel) | spu_mared_memwen)
    _addval_a_6 = ((iminus1_lenminus1 & spu_mamul_iminuslenminus1_sel.replicate(7)) | (iminus1_ptr & spu_mamul_iminus1_ptr_sel.replicate(7)))
    addval_a <= ((_addval_a_6 | (i_rshft & spu_maaeqb_irshft_sel.replicate(7))) | (i_ptr & spu_mamul_i_ptr_sel.replicate(7)))
    _addval_b_7 = ((jj_ptr & mulred_j_ptr_sel.replicate(7)) | (iminusj_ptr & spu_mamul_iminusj_ptr_sel.replicate(7)))
    addval_b <= ((_addval_b_7 | (e_ptr & spu_maexp_e_rd_oprnd_sel.replicate(7))) | (j_ptr_redwr_val & spu_mared_memwen.replicate(7)))
    add_val <= ((addval_a & add_a_sel.replicate(7)) | (addval_b & add_b_sel.replicate(7)))
    spu_maaddr_memindx_0 <= (cat(lit(0, width: 1), add_val) + memoffset).resize(8)[0]
    spu_maaddr_memindx <= (cat(lit(0, width: 1), add_val) + memoffset).resize(8)[7..1]
    spu_maaddr_wrindx_0 <= (wr_offset[0] + add_val[0]).resize(1)
    spu_maaddr_memindx_outofrange <= ((spu_maaddr_memindx[6] & spu_maaddr_memindx[5]) | (spu_maaddr_memindx[6] & spu_maaddr_memindx[4]))
    spu_maaddr_memindx_outofrange_sehold <= mux(sehold, spu_maaddr_memindx_outofrange_q, spu_maaddr_memindx_outofrange)
    spu_maaddr_memindx_0_sehold <= mux(sehold, spu_maaddr_memindx_0_q, spu_maaddr_memindx_0)
    spu_maaddr_mamem_eveodd_sel_l <= (~spu_maaddr_mamem_eveodd_sel)
    len <= spu_madp_mactl_reg
    twolen <= cat(
      spu_madp_mactl_reg[5], spu_madp_mactl_reg[4], spu_madp_mactl_reg[3], spu_madp_mactl_reg[2],
      spu_madp_mactl_reg[1], spu_madp_mactl_reg[0], lit(0, width: 1)
    )
    lenplus1 <= (cat(lit(0, width: 1), spu_madp_mactl_reg) + lit(1, width: 7)).resize(7)
    twolenplus1 <= (twolen + lit(1, width: 7)).resize(7)
    twolenplus2 <= (twolen + lit(2, width: 7)).resize(7)
    iminus1_rshft <= cat(
      lit(0, width: 1), iminus1_ptr[6], iminus1_ptr[5], iminus1_ptr[4], iminus1_ptr[3],
      iminus1_ptr[2], iminus1_ptr[1]
    )
    i_rshft <= cat(lit(0, width: 1), i_ptr[6], i_ptr[5], i_ptr[4], i_ptr[3], i_ptr[2], i_ptr[1])
    i_equ_lenplus1 <= (i_ptr == lenplus1)
    i_equ_twolenplus2_pre <= (i_ptr_add == twolenplus2)
    i_equ_twolenplus1_pre <= (i_ptr_add == twolenplus1)
    i_equ_twolen_pre <= (i_ptr_add == twolen)
    i_equ_zero_pre <= (i_ptr == lit(0, width: 7))
    j_equ_iminus1rshft <= (j_ptr == iminus1_rshft)
    j_equ_iminus1 <= (j_ptr == iminus1_ptr)
    j_equ_len_pre <= (j_ptr_data == cat(lit(0, width: 1), len))
    spu_maaddr_ieq0 <= i_equ_zero_pre
    spu_maaddr_ieven <= (~i_ptr[0])
    rst_halfpnt <= ((reset_local | spu_mamul_rst_iptr) | spu_mamul_rst)
    spu_maaddr_halfpnt_set <= halfpnt_set
    halfpnt_set_pulse <= ((~halfpnt_set_q) & halfpnt_set)
    _j_ptr_wen_8 = (((spu_mamul_incr_jptr | spu_mamul_rst_jptr) | halfpnt_set_pulse) | (spu_mared_update_jptr | spu_mared_rst_jptr))
    j_ptr_wen <= (_j_ptr_wen_8 | spu_mared_start_wen)
    carryin <= spu_mared_cin_set_4sub
    j_ptr_add <= ((j_ptr + incr_decr_val).resize(7) + cat(lit(0, width: 6), carryin)).resize(7)
    jptr_eqz_pre <= (~reduce_or(j_ptr_data))
    spu_maaddr_jequlen <= spu_maaddr_jequlen_q
    spu_maaddr_jptr_eqz_mared <= jptr_eqz_q
    j_ptr_data <= (((iminus_len & jptr_rst_sel_0_0.replicate(7)) | (j_ptr_add & jptr_rst_sel_1_1.replicate(7))) | (cat(lit(0, width: 1), spu_madp_mactl_reg) & spu_mared_start_sel.replicate(7)))
    jj_ptr_update <= (spu_mamul_jjptr_wen | spu_mared_jjptr_wen)
    jptr_oldnew_sel <= (spu_mamul_jjptr_sel | spu_mared_update_jptr)
    spu_maaddr_len_eqmax_pre <= (j_ptr_data == maxlen)
    i_ptr_rst <= (reset_local | spu_mamul_rst_iptr)
    i_ptr_add <= (i_ptr + lit(1, width: 7)).resize(7)
    spu_maaddr_jequiminus1 <= spu_maaddr_jequiminus1_q
    spu_maaddr_jequiminus1rshft <= spu_maaddr_jequiminus1rshft_q
    iminusj_ptr_pre <= ((i_ptr + (~jj_ptr)).resize(7) + lit(1, width: 7)).resize(7)
    iminus1_lenminus1 <= (((iminus1_ptr + cat(lit(1, width: 1), (~len))).resize(7) + lit(1, width: 7)).resize(7) - lit(1, width: 7))
    iminus_len <= ((i_ptr + cat(lit(1, width: 1), (~len))).resize(7) + lit(1, width: 7)).resize(7)
    es_add <= (es_ptr + lit(1, width: 11)).resize(11)
    es_max_plus1 <= (spu_madp_maaddr_reg[47..40] + lit(1, width: 8)).resize(8)
    es_max_minus1 <= (cat(es_max_plus1, lit(0, width: 3)) - lit(1, width: 11))
    spu_maaddr_esmax <= (es_max_minus1_q == es_ptr)
    max_mod64_reached <= reduce_and(es_ptr[5..0])
    spu_maaddr_esmod64 <= max_mod64_reached
    max_mod64_reached_pulse <= ((~max_mod64_reached_q) & max_mod64_reached)
    e_add <= (e_ptr + lit(1, width: 7)).resize(7)
    spu_madp_maaddr_reg <= maaddr_reg_ff_q
    maaddr_reg_ff_si <= lit(0, width: 48)
    len_ptr_mx <= len_issorex_mx_dout
    len_issorex_mx_in1 <= cat(lit(0, width: 1), spu_madp_mactl_reg)
    len_issorex_mx_sel1 <= (~spu_maaddr_maaddr_addrinc)
    len_1or2_dec <= len_1or2_mx_dout
    len_1or2_mx_in0 <= lit(1, width: 2)
    len_1or2_mx_in1 <= lit(2, width: 2)
    len_1or2_mx_sel1 <= (~incr_2wd)
    len_decr_val <= len_ptr_iss_mx_dout
    len_ptr_iss_mx_in0 <= lit(0, width: 7)
    len_ptr_iss_mx_in1 <= cat(lit(31, width: 5), len_1or2_dec)
    len_ptr_iss_mx_sel1 <= (~spu_mactl_iss_pulse)
    len_ptr_sub_q <= len_ptr_ff_q
    len_ptr_ff_si <= lit(0, width: 7)
    spu_maaddr_mpa_incr_val <= mpa_iss_mx_dout
    mpa_iss_mx_in0 <= lit(16, width: 5)
    mpa_iss_mx_in1 <= lit(8, width: 5)
    mpa_iss_mx_sel1 <= (~mpa_incr_2wd)
    maaddr_mx <= maaddr_issorex_mx_dout
    maaddr_issorex_mx_in1 <= spu_madp_maaddr_reg[7..0]
    maaddr_issorex_mx_sel1 <= (~spu_maaddr_maaddr_addrinc)
    maaddr_incr_val <= maaddr_iss_mx_dout
    maaddr_iss_mx_in0 <= lit(2, width: 8)
    maaddr_iss_mx_in1 <= lit(1, width: 8)
    maaddr_iss_mx_sel1 <= (~incr_2wd)
    spu_maaddr_maaddr_q <= maaadr_pa_mx_q
    maaadr_pa_mx_si <= lit(0, width: 8)
    wr_offset <= wroffset_mx_dout
    wroffset_mx_sel1 <= (~wr_a_sel)
    rd_offset <= rdoffset_mx_dout
    rdoffset_mx_sel1 <= (~rd_a_select)
    memoffset <= memoffset_rd_wr_dout
    memoffset_rd_wr_sel1 <= (~mem_wr_op)
    spu_maaddr_memindx_outofrange_ff_se <= lit(0, width: 1)
    spu_maaddr_memindx_outofrange_ff_si <= lit(0, width: 1)
    mem_indx_0_ff_se <= lit(0, width: 1)
    mem_indx_0_ff_si <= lit(0, width: 1)
    halfpnt_ff_din <= lit(1, width: 1)
    halfpnt_ff_si <= lit(0, width: 1)
    halfpnt_set_pulse_ff_si <= lit(0, width: 1)
    incr_decr_val <= incr_decr_val_mx2_dout
    incr_decr_val_mx2_in0 <= lit(126, width: 7)
    incr_decr_val_mx2_in1 <= lit(1, width: 7)
    incr_decr_val_mx2_sel1 <= (~carryin)
    j_ptr <= j_ptr_ff_q
    j_ptr_ff_si <= lit(0, width: 7)
    j_ptr_b_ff_din <= cat(jptr_eqz_pre, j_equ_len_pre)
    spu_maaddr_jequlen_q <= j_ptr_b_ff_q[0]
    jptr_eqz_q <= j_ptr_b_ff_q[1]
    j_ptr_b_ff_si <= lit(0, width: 2)
    jj_ptr_val <= jj_ptr_ff_q
    jj_ptr_ff_si <= lit(0, width: 7)
    jj_ptr <= jptr_oldnew_mx2_dout
    jptr_oldnew_mx2_sel1 <= (~jptr_oldnew_sel)
    j_ptr_redwr_val <= j_ptr_redwr_ff_q
    j_ptr_redwr_ff_si <= lit(0, width: 7)
    maxlen <= maxlen_ff_q
    maxlen_ff_si <= lit(0, width: 7)
    len_eqmax_ff_si <= lit(0, width: 1)
    i_ptr <= i_ptr_ff_q
    i_ptr_ff_si <= lit(0, width: 7)
    iminus1_ptr <= iminus1_ptr_ff_q
    iminus1_ptr_ff_si <= lit(0, width: 7)
    j_equ_iminus1_ff_din <= cat(j_equ_iminus1, j_equ_iminus1rshft)
    j_equ_iminus1_ff_en <= lit(1, width: 1)
    spu_maaddr_jequiminus1rshft_q <= j_equ_iminus1_ff_q[0]
    spu_maaddr_jequiminus1_q <= j_equ_iminus1_ff_q[1]
    j_equ_iminus1_ff_si <= lit(0, width: 2)
    i_equ_stuff_pre_ff_din <= cat(i_equ_twolenplus2_pre, i_equ_twolenplus1_pre, i_equ_twolen_pre)
    spu_maaddr_iequtwolen <= i_equ_stuff_pre_ff_q[0]
    spu_maaddr_iequtwolenplus1 <= i_equ_stuff_pre_ff_q[1]
    spu_maaddr_iequtwolenplus2 <= i_equ_stuff_pre_ff_q[2]
    i_equ_stuff_pre_ff_si <= lit(0, width: 3)
    iminusj_ptr <= iminusj_ff_q
    iminusj_ff_si <= lit(0, width: 7)
    es_ptr <= es_ptr_ff_q
    es_ptr_ff_si <= lit(0, width: 11)
    es_max_minus1_q <= esmax_minus1_ptr_ff_q
    esmax_minus1_ptr_ff_si <= lit(0, width: 11)
    mod64_pulse_ff_si <= lit(0, width: 1)
    e_ptr <= e_ptr_ff_q
    e_ptr_ff_si <= lit(0, width: 7)
    rd_a_sel_1_1 <= ((spu_mamul_m_rd_oprnd_sel | spu_mared_m_rd_oprnd_sel) | spu_mamul_ax_rd_oprnd_sel)
    rd_a_sel_2_2 <= (spu_mamul_n_rd_oprnd_sel | spu_mared_nm_rd_oprnd_sel)
    rd_a_sel <= cat(rd_a_sel_2_2, rd_a_sel_1_1, spu_mast_memren)
    rd_b_sel_0_0 <= (((spu_mamul_b_rd_oprnd_sel | spu_mared_nr_rd_oprnd_sel) | spu_mared_me_rd_oprnd_sel) | spu_mamul_me_rd_oprnd_sel)
    rd_b_sel_1_1 <= ((spu_mamul_a_rd_oprnd_sel | spu_mared_a_rd_oprnd_sel) | spu_mamul_ba_rd_oprnd_sel)
    rd_b_sel <= cat(spu_maexp_e_rd_oprnd_sel, rd_b_sel_1_1, rd_b_sel_0_0)
    spu_maaddr_mamem_eveodd_sel_0_0 <= ((~(mem_bypass | spu_maaddr_memindx_outofrange_q)) & (~spu_maaddr_memindx_0_q))
    spu_maaddr_mamem_eveodd_sel_1_1 <= ((~(mem_bypass | spu_maaddr_memindx_outofrange_q)) & spu_maaddr_memindx_0_q)
    spu_maaddr_mamem_eveodd_sel_2_2 <= ((~mem_bypass) & spu_maaddr_memindx_outofrange_q)
    spu_maaddr_mamem_eveodd_sel <= cat(
      mem_bypass, spu_maaddr_mamem_eveodd_sel_2_2, spu_maaddr_mamem_eveodd_sel_1_1,
      spu_maaddr_mamem_eveodd_sel_0_0
    )
    jptr_rst_sel_0_0 <= ((spu_mamul_rst_jptr & spu_maaddr_halfpnt_set) | halfpnt_set_pulse)
    jptr_rst_sel_1_1 <= (~(((halfpnt_set_pulse | spu_mamul_rst_jptr) | spu_mared_rst_jptr) | spu_mared_start_sel))
    jptr_rst_sel <= cat(spu_mared_start_sel, jptr_rst_sel_1_1, jptr_rst_sel_0_0)
  end
end
