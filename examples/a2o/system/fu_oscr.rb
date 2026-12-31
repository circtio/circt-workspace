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
#
# ////## some inputs and their latches can be droped (fr/fi always enabled together)
# ////##                                             (ox/ux always enabled together)
# ////## spec always sets fr=fi=ox=ux=0
# ////##############################################################################
#
# // cyc ex5 NORM  :  fpscr_rd
# // cyc ex6 RND   :
# // cyc ex7 FPSCR :  fpscr_wr
# //
# //
# // FPSCR BIT DEFINITIONS
# // ---------------- status 3:12,21:23 resetable
# // [ 0] fx    exception transition 0->1  (except mtfs,mtfsi)
# // [ 1] fex   "or" of enabled exceptions
# // [ 2] vex   "or" of invalid exceptions
# // [ 3] ox
# // [ 4] ux
# // [ 5] zx
# // [ 6] xx
# // [ 7] vxsnan
# // [ 8] vxisi (inf-sub-inf)
# // [ 9] vxidi
# // [10] vxzdz
# // [11] vximz
# // [12] vxvc
# // [13] fr
# // [14] fi
# // [15] FPRF C
# // [16] FPRF fpcc(lt)
# // [17] FPRF fpcc(gt)
# // [18] FPRF fpcc(eq)
# // [19] FPRF fpcc(nan)
# // [20] RESERVED
# // [21] vx-soft
# // [22] vx-sqrt
# // [23] vx-vci
# // -------------- control
# // [24] ve
# // [25] oe
# // [26] ue
# // [27] ze
# // [28] xe
# // [29] non-ieee
# // [30:31] rnd_mode 00:nr 01:zr 02:pi 03:ni
# //---------------
# // FPRF
# // 10001  QNAN     [0]  qnan | den | (sign*zero)
# // 01001 -INF      [1]  sign * !zero
# // 01000 -norm     [2] !sign * !zero * !qnan
# // 11000 -den      [3]  zero
# // 10010 -zero     [4]  inf   | qnan
# // 00010 +zero
# // 10100 +den
# // 00100 +norm
# // 00101 +inf
#
# // tvc -F -B -T -O joboutput -c "tri=head" -src fu_divsqrt.vhdl

# dev/verilog/work/fu_oscr.v:92 (fixed configuration)
class FuOscr < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "fu_oscr"
  end

  input :vdd
  input :gnd
  input :clk
  input :rst
  input :clkoff_b
  input :act_dis
  input :flush
  input :delay_lclkr, width: 4
  input :mpw1_b, width: 4
  input :mpw2_b, width: 2
  input :sg_1
  input :thold_1
  input :fpu_enable
  input :f_scr_si
  output :f_scr_so
  input :ex3_act_b
  input :f_cr2_ex4_thread_b, width: 4
  input :f_pic_ex6_scr_upd_move_b
  input :f_pic_ex6_scr_upd_pipe_b
  input :f_dcd_ex7_cancel
  input :f_pic_ex6_fprf_spec_b, width: 5
  input :f_pic_ex6_compare_b
  input :f_pic_ex6_fprf_pipe_v_b
  input :f_pic_ex6_fprf_hold_b
  input :f_pic_ex6_fi_spec_b
  input :f_pic_ex6_fi_pipe_v_b
  input :f_pic_ex6_fr_spec_b
  input :f_pic_ex6_fr_pipe_v_b
  input :f_pic_ex6_ox_spec_b
  input :f_pic_ex6_ox_pipe_v_b
  input :f_pic_ex6_ux_spec_b
  input :f_pic_ex6_ux_pipe_v_b
  input :f_pic_ex6_flag_vxsnan_b
  input :f_pic_ex6_flag_vxisi_b
  input :f_pic_ex6_flag_vxidi_b
  input :f_pic_ex6_flag_vxzdz_b
  input :f_pic_ex6_flag_vximz_b
  input :f_pic_ex6_flag_vxvc_b
  input :f_pic_ex6_flag_vxsqrt_b
  input :f_pic_ex6_flag_vxcvi_b
  input :f_pic_ex6_flag_zx_b
  input :f_cr2_ex4_fpscr_bit_data_b, width: 4
  input :f_cr2_ex4_fpscr_bit_mask_b, width: 4
  input :f_cr2_ex4_fpscr_nib_mask_b, width: 9
  input :f_cr2_ex4_mcrfs_b
  input :f_cr2_ex4_mtfsf_b
  input :f_cr2_ex4_mtfsfi_b
  input :f_cr2_ex4_mtfsbx_b
  input :f_nrm_ex6_fpscr_wr_dat_dfp, width: 4
  output :f_scr_ex6_fpscr_rd_dat_dfp, width: 4
  input :f_nrm_ex6_fpscr_wr_dat, width: 32
  input :f_cr2_ex7_fpscr_rd_dat, width: 8
  input :f_cr2_ex6_fpscr_rd_dat, width: 8
  output :f_scr_ex6_fpscr_rd_dat, width: 32
  output :f_scr_fpscr_ctrl_thr0, width: 8
  output :f_scr_fpscr_ctrl_thr1, width: 8
  output :f_scr_ex6_fpscr_rm_thr0, width: 2
  output :f_scr_ex6_fpscr_ee_thr0, width: 5
  output :f_scr_ex6_fpscr_ni_thr0
  output :f_scr_ex6_fpscr_rm_thr1, width: 2
  output :f_scr_ex6_fpscr_ee_thr1, width: 5
  output :f_scr_ex6_fpscr_ni_thr1
  input :f_dsq_ex6_divsqrt_v, width: 2
  input :f_dsq_ex6_divsqrt_v_suppress
  input :f_dsq_ex6_divsqrt_flag_fpscr_zx
  input :f_dsq_ex6_divsqrt_flag_fpscr_idi
  input :f_dsq_ex6_divsqrt_flag_fpscr_zdz
  input :f_dsq_ex6_divsqrt_flag_fpscr_sqrt
  input :f_dsq_ex6_divsqrt_flag_fpscr_nan
  input :f_dsq_ex6_divsqrt_flag_fpscr_snan
  input :f_rnd_ex7_flag_up
  input :f_rnd_ex7_flag_fi
  input :f_rnd_ex7_flag_ox
  input :f_rnd_ex7_flag_den
  input :f_rnd_ex7_flag_sgn
  input :f_rnd_ex7_flag_inf
  input :f_rnd_ex7_flag_zer
  input :f_rnd_ex7_flag_ux
  input :f_dcd_ex7_fpscr_wr
  input :f_dcd_ex7_fpscr_addr, width: 6
  input :cp_axu_i0_t1_v
  input :cp_axu_i0_t0_t1_t, width: 3
  input :cp_axu_i0_t1_t1_t, width: 3
  input :cp_axu_i0_t0_t1_p, width: 6
  input :cp_axu_i0_t1_t1_p, width: 6
  input :cp_axu_i1_t1_v
  input :cp_axu_i1_t0_t1_t, width: 3
  input :cp_axu_i1_t1_t1_t, width: 3
  input :cp_axu_i1_t0_t1_p, width: 6
  input :cp_axu_i1_t1_t1_p, width: 6
  output :f_scr_ex8_cr_fld, width: 4
  output :f_scr_ex8_fx_thread0, width: 4
  output :f_scr_ex8_fx_thread1, width: 4
  output :f_scr_cpl_fx_thread0, width: 4
  output :f_scr_cpl_fx_thread1, width: 4

  wire :sg_0
  wire :thold_0_b
  wire :thold_0
  wire :force_t
  wire :ex4_act
  wire :ex3_act
  wire :ex5_act
  wire :ex6_act
  wire :ex6_act_din
  wire :ex6_act_q
  wire :ex7_act
  wire :ex7_th0_act
  wire :ex7_th1_act
  wire :ex7_th2_act
  wire :ex7_th3_act
  wire :ex7_th0_act_wocan
  wire :ex7_th1_act_wocan
  wire :ex7_th2_act_wocan
  wire :ex7_th3_act_wocan
  wire :act_spare_unused, width: 4
  wire :spare_unused, width: 68
  wire :act_so, width: 14
  wire :act_si, width: 14
  wire :ex5_ctl_so, width: 25
  wire :ex5_ctl_si, width: 25
  wire :ex6_ctl_so, width: 25
  wire :ex6_ctl_si, width: 25
  wire :ex7_ctl_so, width: 25
  wire :ex7_ctl_si, width: 25
  wire :ex8_ctl_so, width: 4
  wire :ex8_ctl_si, width: 4
  wire :ex7_flag_so, width: 27
  wire :ex7_flag_si, width: 27
  wire :ex7_mvdat_so, width: 36
  wire :ex7_mvdat_si, width: 36
  wire :fpscr_th0_so, width: 28
  wire :fpscr_th0_si, width: 28
  wire :fpscr_th1_so, width: 28
  wire :fpscr_th1_si, width: 28
  wire :fpscr_th2_so, width: 28
  wire :fpscr_th2_si, width: 28
  wire :fpscr_th3_so, width: 28
  wire :fpscr_th3_si, width: 28
  wire :ex8_crf_so, width: 4
  wire :ex8_crf_si, width: 4
  wire :ex7_mrg, width: 24
  wire :ex7_mrg_dfp, width: 4
  wire :ex7_fpscr_dfp_din, width: 4
  wire :ex7_fpscr_din, width: 24
  wire :ex7_fpscr_din1_thr0
  wire :ex7_fpscr_din1_thr1
  wire :ex7_cr_fld, width: 4
  wire :ex7_cr_fld_x, width: 4
  wire :ex7_fpscr_move, width: 32
  wire :ex7_fpscr_pipe, width: 24
  wire :ex7_fpscr_move_dfp, width: 4
  wire :ex7_fpscr_pipe_dfp, width: 4
  wire :fpscr_dfp_th0, width: 4
  wire :fpscr_dfp_th1, width: 4
  wire :fpscr_dfp_th2, width: 4
  wire :fpscr_dfp_th3, width: 4
  wire :fpscr_th0, width: 24
  wire :fpscr_th1, width: 24
  wire :fpscr_th2, width: 24
  wire :fpscr_th3, width: 24
  wire :fpscr_rd_dat, width: 32
  wire :fpscr_rd_dat_dfp, width: 4
  wire :ex8_cr_fld, width: 4
  wire :ex7_fprf_pipe, width: 5
  wire :ex5_thread, width: 4
  wire :ex6_thread, width: 4
  wire :ex6_thread_q, width: 4
  wire :ex7_thread, width: 4
  wire :ex8_thread, width: 4
  wire :ex6_th0_act
  wire :ex6_th1_act
  wire :ex6_th2_act
  wire :ex6_th3_act
  wire :ex7_upd_move
  wire :ex7_scr_upd_move
  wire :ex7_upd_pipe
  wire :ex7_fprf_spec, width: 5
  wire :ex7_compare
  wire :ex7_fprf_pipe_v
  wire :ex7_fprf_hold
  wire :ex7_fi_spec
  wire :ex7_fi_pipe_v
  wire :ex7_fr_spec
  wire :ex7_fr_pipe_v
  wire :ex7_ox_spec
  wire :ex7_ox_pipe_v
  wire :ex7_ux_spec
  wire :ex7_ux_pipe_v
  wire :ex7_mv_data, width: 32
  wire :ex7_mv_data_dfp, width: 4
  wire :ex7_mv_sel, width: 32
  wire :ex7_mv_sel_dfp, width: 4
  wire :ex7_flag_vxsnan
  wire :ex7_flag_vxisi
  wire :ex7_flag_vxidi
  wire :ex7_flag_vxzdz
  wire :ex7_flag_vximz
  wire :ex7_flag_vxvc
  wire :ex7_flag_vxsqrt
  wire :ex7_flag_vxcvi
  wire :ex7_flag_zx
  wire :ex7_fpscr_wr_dat, width: 32
  wire :ex7_fpscr_wr_dat_dfp, width: 4
  wire :ex7_new_excp
  wire :ex5_bit_data, width: 4
  wire :ex5_bit_mask, width: 4
  wire :ex5_nib_mask, width: 9
  wire :ex5_mcrfs
  wire :ex5_mtfsf
  wire :ex5_mtfsfi
  wire :ex5_mtfsbx
  wire :ex6_bit_data, width: 4
  wire :ex6_bit_mask, width: 4
  wire :ex6_nib_mask, width: 9
  wire :ex6_mcrfs
  wire :ex6_mtfsf
  wire :ex6_mtfsfi
  wire :ex6_mtfsbx
  wire :ex7_bit_data, width: 4
  wire :ex7_bit_mask, width: 4
  wire :ex7_nib_mask, width: 9
  wire :ex7_mcrfs
  wire :ex7_mtfsf
  wire :ex7_mtfsfi
  wire :ex7_mtfsbx
  wire :unused_stuff
  wire :ex6_scr_upd_move
  wire :ex6_scr_upd_pipe
  wire :ex4_thread, width: 4
  wire :ex4_fpscr_bit_data, width: 4
  wire :ex4_fpscr_bit_mask, width: 4
  wire :ex4_fpscr_nib_mask, width: 9
  wire :ex4_mcrfs
  wire :ex4_mtfsf
  wire :ex4_mtfsfi
  wire :ex4_mtfsbx
  wire :ex6_flag_vxsnan
  wire :ex6_flag_vxisi
  wire :ex6_flag_vxidi
  wire :ex6_flag_vxzdz
  wire :ex6_flag_vximz
  wire :ex6_flag_vxvc
  wire :ex6_flag_vxsqrt
  wire :ex6_flag_vxcvi
  wire :ex6_flag_zx
  wire :ex6_fprf_spec, width: 5
  wire :ex6_compare
  wire :ex6_fprf_pipe_v
  wire :ex6_fprf_hold
  wire :ex6_fi_spec
  wire :ex6_fi_pipe_v
  wire :ex6_fr_spec
  wire :ex6_fr_pipe_v
  wire :ex6_ox_spec
  wire :ex6_ox_pipe_v
  wire :ex6_ux_spec
  wire :ex6_ux_pipe_v
  wire :ex7_upd_move_nmcrfs
  wire :ex7_upd_move_thr0
  wire :ex7_upd_move_thr1
  wire :ex6_divsqrt_v
  wire :ex7_divsqrt_v
  wire :ex6_divsqrt_v_s
  wire :ex6_divsqrt_v_suppress
  wire :ex6_divsqrt_v_tid, width: 2
  wire :zeros, width: 64
  wire :re0_thr0
  wire :do0_thr0, width: 24
  wire :do0_thr1, width: 24
  wire :re1_thr0
  wire :ra0_thr0, width: 6
  wire :ra0_thr1, width: 6
  wire :ra1_thr0, width: 6
  wire :ra1_thr1, width: 6
  wire :do1_thr0, width: 24
  wire :do1_thr1, width: 24
  wire :we0_thr0
  wire :we0_thr1
  wire :wa0, width: 6
  wire :di0, width: 24
  wire :we1
  wire :wa1, width: 6
  wire :di1, width: 24
  wire :re0_2_thr0
  wire :re1_2_thr0
  wire :re0_thr1
  wire :re1_thr1
  wire :re0_2_thr1
  wire :re1_2_thr1
  wire :cfpscr_thr0_din, width: 36
  wire :cfpscr_thr1_din, width: 36
  wire :cfpscr_thr0_din_i0, width: 36
  wire :cfpscr_thr1_din_i0, width: 36
  wire :cfpscr_thr0_l2, width: 36
  wire :cfpscr_thr1_l2, width: 36
  wire :cfpscr_pipe_thr1_i0, width: 32
  wire :cfpscr_new_excp_thr1_i0
  wire :cfpscr_pipe_thr0_i0, width: 32
  wire :cfpscr_new_excp_thr0_i0
  wire :cfpscr_i0_wr_thr0
  wire :cfpscr_i1_wr_thr0
  wire :cfpscr_i0i1_wr_thr0
  wire :cfpscr_i0_wr_thr1
  wire :cfpscr_i1_wr_thr1
  wire :cfpscr_i0i1_wr_thr1
  wire :cfpscr_thrx_cr, width: 36
  wire :ex6_cfpscr_thrx_cr, width: 36
  wire :cfpscr_thr0_si, width: 36
  wire :cfpscr_thr0_so, width: 36
  wire :cfpscr_thr1_si, width: 36
  wire :cfpscr_thr1_so, width: 36
  wire :cadd_si, width: 4
  wire :cadd_so, width: 4
  wire :cadd_thr1_si, width: 4
  wire :cadd_thr1_so, width: 4
  wire :ex7_hfpscr_pipe, width: 24
  wire :cfpscr_pipe_thr0, width: 36
  wire :cfpscr_pipe_thr1, width: 36
  wire :cfpscr_move, width: 36
  wire :upd_i0_fpscr_thr0, width: 21
  wire :upd_i1_fpscr_thr0, width: 21
  wire :upd_i0_fpscr_thr1, width: 21
  wire :upd_i1_fpscr_thr1, width: 21
  wire :cfpscr_upd_i0_thr0
  wire :cfpscr_upd_i1_thr0
  wire :cfpscr_upd_i0_thr1
  wire :cfpscr_upd_i1_thr1
  wire :ex6_divsqrt_flag_fpscr_nan
  wire :ex7_divsqrt_flag_fpscr_nan
  wire :cfpscr_mtfsf
  wire :cfpscr_mtfsfi
  wire :cfpscr_new_excp_thr0
  wire :cfpscr_new_excp_thr1
  wire :cfpscr_upd_move
  wire :cfpscr_upd_pipe_thr0
  wire :cfpscr_upd_pipe_thr1
  wire :upd_i0_thr0
  wire :upd_i0_thr1
  wire :upd_i0_fprf_hold_thr0
  wire :upd_i0_fprf_hold_thr1
  wire :upd_i0_compare_thr0
  wire :upd_i0_compare_thr1
  wire :upd_i1_thr0
  wire :upd_i1_thr1
  wire :upd_i1_fprf_hold_thr0
  wire :upd_i1_fprf_hold_thr1
  wire :upd_i1_compare_thr0
  wire :upd_i1_compare_thr1
  wire :ex7_inv_fpscr_bit
  wire :upd_i0_fprf_hold_47_thr0
  wire :upd_i1_fprf_hold_47_thr0
  wire :upd_i0_fprf_hold_47_thr1
  wire :upd_i1_fprf_hold_47_thr1
  wire :fwrite_thr0, width: 32
  wire :fwrite_thr1, width: 32
  wire :fwrite_thr0_b, width: 32
  wire :fwrite_thr1_b, width: 32
  wire :fread0_thr0, width: 32
  wire :fread0_thr1, width: 32
  wire :fread1_thr0, width: 32
  wire :fread1_thr1, width: 32
  wire :hfpscr_thr0_q, width: 768
  wire :hfpscr_thr0_din, width: 768
  wire :hfpscr_thr1_q, width: 576
  wire :hfpscr_thr1_din, width: 576
  wire :fread0_thr0_q, width: 32
  wire :fread1_thr0_q, width: 32
  wire :fread0_thr1_q, width: 32
  wire :fread1_thr1_q, width: 32
  wire :hfpscr_thr0_so, width: 832
  wire :hfpscr_thr0_si, width: 832
  wire :hfpscr_thr1_so, width: 640
  wire :hfpscr_thr1_si, width: 640
  wire :act_lat_act
  wire :act_lat_d_mode
  wire :act_lat_delay_lclkr
  wire :act_lat_mpw1_b
  wire :act_lat_mpw2_b
  wire :act_lat_din, width: 14
  wire :act_lat_dout, width: 14
  wire :ex5_ctl_lat_act
  wire :ex5_ctl_lat_d_mode
  wire :ex5_ctl_lat_delay_lclkr
  wire :ex5_ctl_lat_mpw1_b
  wire :ex5_ctl_lat_mpw2_b
  wire :ex5_ctl_lat_din, width: 25
  wire :ex5_ctl_lat_dout, width: 25
  wire :ex6_ctl_lat_act
  wire :ex6_ctl_lat_d_mode
  wire :ex6_ctl_lat_delay_lclkr
  wire :ex6_ctl_lat_mpw1_b
  wire :ex6_ctl_lat_mpw2_b
  wire :ex6_ctl_lat_din, width: 25
  wire :ex6_ctl_lat_dout, width: 25
  wire :ex7_ctl_lat_act
  wire :ex7_ctl_lat_d_mode
  wire :ex7_ctl_lat_delay_lclkr
  wire :ex7_ctl_lat_mpw1_b
  wire :ex7_ctl_lat_mpw2_b
  wire :ex7_ctl_lat_din, width: 25
  wire :ex7_ctl_lat_dout, width: 25
  wire :ex8_ctl_lat_act
  wire :ex8_ctl_lat_d_mode
  wire :ex8_ctl_lat_delay_lclkr
  wire :ex8_ctl_lat_mpw1_b
  wire :ex8_ctl_lat_mpw2_b
  wire :ex8_ctl_lat_dout, width: 4
  wire :ex7_flag_lat_act
  wire :ex7_flag_lat_d_mode
  wire :ex7_flag_lat_delay_lclkr
  wire :ex7_flag_lat_mpw1_b
  wire :ex7_flag_lat_mpw2_b
  wire :ex7_flag_lat_din, width: 27
  wire :ex7_flag_lat_dout, width: 27
  wire :ex7_mvdat_lat_d_mode
  wire :ex7_mvdat_lat_delay_lclkr
  wire :ex7_mvdat_lat_mpw1_b
  wire :ex7_mvdat_lat_mpw2_b
  wire :ex7_mvdat_lat_din, width: 36
  wire :ex7_mvdat_lat_dout, width: 36
  wire :fpscr_th0_lat_d_mode
  wire :fpscr_th0_lat_delay_lclkr
  wire :fpscr_th0_lat_mpw1_b
  wire :fpscr_th0_lat_mpw2_b
  wire :fpscr_th0_lat_din, width: 28
  wire :fpscr_th0_lat_dout, width: 28
  wire :fpscr_th1_lat_d_mode
  wire :fpscr_th1_lat_delay_lclkr
  wire :fpscr_th1_lat_mpw1_b
  wire :fpscr_th1_lat_mpw2_b
  wire :fpscr_th1_lat_din, width: 28
  wire :fpscr_th1_lat_dout, width: 28
  wire :ex8_crf_lat_d_mode
  wire :ex8_crf_lat_delay_lclkr
  wire :ex8_crf_lat_mpw1_b
  wire :ex8_crf_lat_mpw2_b
  wire :ex8_crf_lat_dout, width: 4
  wire :oscr_hscr_arr_thr1_hfpscr_thr0_lat_act
  wire :oscr_hscr_arr_thr1_hfpscr_thr0_lat_d_mode
  wire :oscr_hscr_arr_thr1_hfpscr_thr0_lat_delay_lclkr
  wire :oscr_hscr_arr_thr1_hfpscr_thr0_lat_mpw1_b
  wire :oscr_hscr_arr_thr1_hfpscr_thr0_lat_mpw2_b
  wire :oscr_hscr_arr_thr1_hfpscr_thr0_lat_din, width: 832
  wire :oscr_hscr_arr_thr1_hfpscr_thr0_lat_dout, width: 832
  wire :cfpscr_thr0_lat_act
  wire :cfpscr_thr0_lat_d_mode
  wire :cfpscr_thr0_lat_delay_lclkr
  wire :cfpscr_thr0_lat_mpw1_b
  wire :cfpscr_thr0_lat_mpw2_b
  wire :cfpscr_thr0_lat_dout, width: 36
  wire :cadd_lat_thr0_act
  wire :cadd_lat_thr0_d_mode
  wire :cadd_lat_thr0_delay_lclkr
  wire :cadd_lat_thr0_mpw1_b
  wire :cadd_lat_thr0_mpw2_b
  wire :cadd_lat_thr0_din, width: 4
  wire :cadd_lat_thr0_dout, width: 4
  wire :ex6_thread_0_0
  wire :ex6_thread_1_1
  wire :ex6_thread_2_2
  wire :ex6_thread_3_3
  wire :ex6_fprf_spec_0_0
  wire :ex6_fprf_spec_1_1
  wire :ex6_fprf_spec_2_2
  wire :ex6_fprf_spec_3_3
  wire :ex6_fprf_spec_4_4
  wire :ex7_mv_data_3_0, width: 4
  wire :ex7_mv_data_7_4, width: 4
  wire :ex7_mv_data_11_8, width: 4
  wire :ex7_mv_data_15_12, width: 4
  wire :ex7_mv_data_19_16, width: 4
  wire :ex7_mv_data_23_20, width: 4
  wire :ex7_mv_data_27_24, width: 4
  wire :ex7_mv_data_31_28, width: 4
  wire :ex7_mv_sel_dfp_0_0
  wire :ex7_mv_sel_dfp_1_1
  wire :ex7_mv_sel_dfp_2_2
  wire :ex7_mv_sel_dfp_3_3
  wire :ex7_mv_sel_0_0
  wire :ex7_mv_sel_1_1
  wire :ex7_mv_sel_2_2
  wire :ex7_mv_sel_3_3
  wire :ex7_mv_sel_4_4
  wire :ex7_mv_sel_5_5
  wire :ex7_mv_sel_6_6
  wire :ex7_mv_sel_7_7
  wire :ex7_mv_sel_8_8
  wire :ex7_mv_sel_9_9
  wire :ex7_mv_sel_10_10
  wire :ex7_mv_sel_11_11
  wire :ex7_mv_sel_12_12
  wire :ex7_mv_sel_13_13
  wire :ex7_mv_sel_14_14
  wire :ex7_mv_sel_15_15
  wire :ex7_mv_sel_16_16
  wire :ex7_mv_sel_17_17
  wire :ex7_mv_sel_18_18
  wire :ex7_mv_sel_19_19
  wire :ex7_mv_sel_20_20
  wire :ex7_mv_sel_21_21
  wire :ex7_mv_sel_22_22
  wire :ex7_mv_sel_23_23
  wire :ex7_mv_sel_24_24
  wire :ex7_mv_sel_25_25
  wire :ex7_mv_sel_26_26
  wire :ex7_mv_sel_27_27
  wire :ex7_mv_sel_28_28
  wire :ex7_mv_sel_31_31
  wire :ex7_fpscr_move_7_0, width: 8
  wire :ex7_fpscr_move_28_8, width: 21
  wire :ex7_fpscr_move_31_31
  wire :ex7_fprf_pipe_0_0
  wire :ex7_fprf_pipe_1_1
  wire :ex7_fprf_pipe_2_2
  wire :ex7_fprf_pipe_3_3
  wire :ex7_fprf_pipe_4_4
  wire :ex7_fpscr_pipe_0_0
  wire :ex7_fpscr_pipe_1_1
  wire :ex7_fpscr_pipe_2_2
  wire :ex7_fpscr_pipe_4_4
  wire :ex7_fpscr_pipe_5_5
  wire :ex7_fpscr_pipe_6_6
  wire :ex7_fpscr_pipe_7_7
  wire :ex7_fpscr_pipe_8_8
  wire :ex7_fpscr_pipe_9_9
  wire :ex7_fpscr_pipe_10_10
  wire :ex7_fpscr_pipe_11_11
  wire :ex7_fpscr_pipe_12_12
  wire :ex7_fpscr_pipe_13_13
  wire :ex7_fpscr_pipe_14_14
  wire :ex7_fpscr_pipe_15_15
  wire :ex7_fpscr_pipe_16_16
  wire :ex7_fpscr_pipe_17_17
  wire :ex7_fpscr_pipe_18_18
  wire :ex7_fpscr_pipe_19_19
  wire :ex7_fpscr_pipe_20_20
  wire :ex7_fpscr_pipe_23_23
  wire :ex7_fpscr_dfp_din_0_0
  wire :ex7_fpscr_dfp_din_1_1
  wire :ex7_fpscr_dfp_din_2_2
  wire :ex7_fpscr_dfp_din_3_3
  wire :ex7_fpscr_din_0_0
  wire :ex7_fpscr_din_1_1
  wire :ex7_fpscr_din_2_2
  wire :ex7_fpscr_din_4_4
  wire :ex7_fpscr_din_5_5
  wire :ex7_fpscr_din_6_6
  wire :ex7_fpscr_din_7_7
  wire :ex7_fpscr_din_8_8
  wire :ex7_fpscr_din_9_9
  wire :ex7_fpscr_din_10_10
  wire :ex7_fpscr_din_11_11
  wire :ex7_fpscr_din_12_12
  wire :ex7_fpscr_din_13_13
  wire :ex7_fpscr_din_14_14
  wire :ex7_fpscr_din_15_15
  wire :ex7_fpscr_din_16_16
  wire :ex7_fpscr_din_17_17
  wire :ex7_fpscr_din_18_18
  wire :ex7_fpscr_din_19_19
  wire :ex7_fpscr_din_20_20
  wire :ex7_fpscr_din_21_21
  wire :ex7_fpscr_din_22_22
  wire :ex7_fpscr_din_23_23
  wire :fpscr_rd_dat_7_0, width: 8
  wire :fpscr_rd_dat_31_8, width: 24
  wire :ex7_hfpscr_pipe_4_4
  wire :ex7_hfpscr_pipe_5_5
  wire :ex7_hfpscr_pipe_6_6
  wire :ex7_hfpscr_pipe_7_7
  wire :ex7_hfpscr_pipe_8_8
  wire :ex7_hfpscr_pipe_9_9
  wire :ex7_hfpscr_pipe_10_10
  wire :ex7_hfpscr_pipe_17_17
  wire :ex7_hfpscr_pipe_19_19
  wire :ex7_hfpscr_pipe_20_20
  wire :fwrite_thr0_0_0
  wire :fwrite_thr0_1_1
  wire :fwrite_thr0_2_2
  wire :fwrite_thr0_3_3
  wire :fwrite_thr0_4_4
  wire :fwrite_thr0_5_5
  wire :fwrite_thr0_6_6
  wire :fwrite_thr0_7_7
  wire :fwrite_thr0_8_8
  wire :fwrite_thr0_9_9
  wire :fwrite_thr0_10_10
  wire :fwrite_thr0_11_11
  wire :fwrite_thr0_12_12
  wire :fwrite_thr0_13_13
  wire :fwrite_thr0_14_14
  wire :fwrite_thr0_15_15
  wire :fwrite_thr0_16_16
  wire :fwrite_thr0_17_17
  wire :fwrite_thr0_18_18
  wire :fwrite_thr0_19_19
  wire :fwrite_thr0_20_20
  wire :fwrite_thr0_21_21
  wire :fwrite_thr0_22_22
  wire :fwrite_thr0_23_23
  wire :fwrite_thr0_24_24
  wire :fwrite_thr0_25_25
  wire :fwrite_thr0_26_26
  wire :fwrite_thr0_27_27
  wire :fwrite_thr0_28_28
  wire :fwrite_thr0_29_29
  wire :fwrite_thr0_30_30
  wire :fwrite_thr0_31_31
  wire :fread0_thr0_0_0
  wire :fread0_thr0_1_1
  wire :fread0_thr0_2_2
  wire :fread0_thr0_3_3
  wire :fread0_thr0_4_4
  wire :fread0_thr0_5_5
  wire :fread0_thr0_6_6
  wire :fread0_thr0_7_7
  wire :fread0_thr0_8_8
  wire :fread0_thr0_9_9
  wire :fread0_thr0_10_10
  wire :fread0_thr0_11_11
  wire :fread0_thr0_12_12
  wire :fread0_thr0_13_13
  wire :fread0_thr0_14_14
  wire :fread0_thr0_15_15
  wire :fread0_thr0_16_16
  wire :fread0_thr0_17_17
  wire :fread0_thr0_18_18
  wire :fread0_thr0_19_19
  wire :fread0_thr0_20_20
  wire :fread0_thr0_21_21
  wire :fread0_thr0_22_22
  wire :fread0_thr0_23_23
  wire :fread0_thr0_24_24
  wire :fread0_thr0_25_25
  wire :fread0_thr0_26_26
  wire :fread0_thr0_27_27
  wire :fread0_thr0_28_28
  wire :fread0_thr0_29_29
  wire :fread0_thr0_30_30
  wire :fread0_thr0_31_31
  wire :fread1_thr0_0_0
  wire :fread1_thr0_1_1
  wire :fread1_thr0_2_2
  wire :fread1_thr0_3_3
  wire :fread1_thr0_4_4
  wire :fread1_thr0_5_5
  wire :fread1_thr0_6_6
  wire :fread1_thr0_7_7
  wire :fread1_thr0_8_8
  wire :fread1_thr0_9_9
  wire :fread1_thr0_10_10
  wire :fread1_thr0_11_11
  wire :fread1_thr0_12_12
  wire :fread1_thr0_13_13
  wire :fread1_thr0_14_14
  wire :fread1_thr0_15_15
  wire :fread1_thr0_16_16
  wire :fread1_thr0_17_17
  wire :fread1_thr0_18_18
  wire :fread1_thr0_19_19
  wire :fread1_thr0_20_20
  wire :fread1_thr0_21_21
  wire :fread1_thr0_22_22
  wire :fread1_thr0_23_23
  wire :fread1_thr0_24_24
  wire :fread1_thr0_25_25
  wire :fread1_thr0_26_26
  wire :fread1_thr0_27_27
  wire :fread1_thr0_28_28
  wire :fread1_thr0_29_29
  wire :fread1_thr0_30_30
  wire :fread1_thr0_31_31
  wire :hfpscr_thr0_din_23_0, width: 24
  wire :hfpscr_thr0_din_47_24, width: 24
  wire :hfpscr_thr0_din_71_48, width: 24
  wire :hfpscr_thr0_din_95_72, width: 24
  wire :hfpscr_thr0_din_119_96, width: 24
  wire :hfpscr_thr0_din_143_120, width: 24
  wire :hfpscr_thr0_din_167_144, width: 24
  wire :hfpscr_thr0_din_191_168, width: 24
  wire :hfpscr_thr0_din_215_192, width: 24
  wire :hfpscr_thr0_din_239_216, width: 24
  wire :hfpscr_thr0_din_263_240, width: 24
  wire :hfpscr_thr0_din_287_264, width: 24
  wire :hfpscr_thr0_din_311_288, width: 24
  wire :hfpscr_thr0_din_335_312, width: 24
  wire :hfpscr_thr0_din_359_336, width: 24
  wire :hfpscr_thr0_din_383_360, width: 24
  wire :hfpscr_thr0_din_407_384, width: 24
  wire :hfpscr_thr0_din_431_408, width: 24
  wire :hfpscr_thr0_din_455_432, width: 24
  wire :hfpscr_thr0_din_479_456, width: 24
  wire :hfpscr_thr0_din_503_480, width: 24
  wire :hfpscr_thr0_din_527_504, width: 24
  wire :hfpscr_thr0_din_551_528, width: 24
  wire :hfpscr_thr0_din_575_552, width: 24
  wire :hfpscr_thr0_din_599_576, width: 24
  wire :hfpscr_thr0_din_623_600, width: 24
  wire :hfpscr_thr0_din_647_624, width: 24
  wire :hfpscr_thr0_din_671_648, width: 24
  wire :hfpscr_thr0_din_695_672, width: 24
  wire :hfpscr_thr0_din_719_696, width: 24
  wire :hfpscr_thr0_din_743_720, width: 24
  wire :hfpscr_thr0_din_767_744, width: 24
  wire :cfpscr_pipe_thr0_7_0, width: 8
  wire :cfpscr_pipe_thr0_8_8
  wire :cfpscr_pipe_thr0_9_9
  wire :cfpscr_pipe_thr0_10_10
  wire :cfpscr_pipe_thr0_12_12
  wire :cfpscr_pipe_thr0_13_13
  wire :cfpscr_pipe_thr0_14_14
  wire :cfpscr_pipe_thr0_15_15
  wire :cfpscr_pipe_thr0_16_16
  wire :cfpscr_pipe_thr0_17_17
  wire :cfpscr_pipe_thr0_18_18
  wire :cfpscr_pipe_thr0_19_19
  wire :cfpscr_pipe_thr0_20_20
  wire :cfpscr_pipe_thr0_21_21
  wire :cfpscr_pipe_thr0_22_22
  wire :cfpscr_pipe_thr0_23_23
  wire :cfpscr_pipe_thr0_24_24
  wire :cfpscr_pipe_thr0_25_25
  wire :cfpscr_pipe_thr0_26_26
  wire :cfpscr_pipe_thr0_27_27
  wire :cfpscr_pipe_thr0_28_28
  wire :cfpscr_pipe_thr0_31_31
  wire :cfpscr_thr0_din_0_0
  wire :cfpscr_thr0_din_1_1
  wire :cfpscr_thr0_din_2_2
  wire :cfpscr_thr0_din_3_3
  wire :cfpscr_thr0_din_4_4
  wire :cfpscr_thr0_din_5_5
  wire :cfpscr_thr0_din_6_6
  wire :cfpscr_thr0_din_7_7
  wire :cfpscr_thr0_din_8_8
  wire :cfpscr_thr0_din_9_9
  wire :cfpscr_thr0_din_10_10
  wire :cfpscr_thr0_din_12_12
  wire :cfpscr_thr0_din_13_13
  wire :cfpscr_thr0_din_14_14
  wire :cfpscr_thr0_din_15_15
  wire :cfpscr_thr0_din_16_16
  wire :cfpscr_thr0_din_17_17
  wire :cfpscr_thr0_din_18_18
  wire :cfpscr_thr0_din_19_19
  wire :cfpscr_thr0_din_20_20
  wire :cfpscr_thr0_din_21_21
  wire :cfpscr_thr0_din_22_22
  wire :cfpscr_thr0_din_23_23
  wire :cfpscr_thr0_din_24_24
  wire :cfpscr_thr0_din_25_25
  wire :cfpscr_thr0_din_26_26
  wire :cfpscr_thr0_din_27_27
  wire :cfpscr_thr0_din_28_28
  wire :cfpscr_thr0_din_29_29
  wire :cfpscr_thr0_din_30_30
  wire :cfpscr_thr0_din_31_31
  wire :cfpscr_thr0_din_32_32
  wire :cfpscr_thr0_din_33_33
  wire :cfpscr_thr0_din_34_34
  wire :cfpscr_thr0_din_35_35
  wire :cfpscr_pipe_thr0_i0_7_0, width: 8
  wire :cfpscr_pipe_thr0_i0_8_8
  wire :cfpscr_pipe_thr0_i0_9_9
  wire :cfpscr_pipe_thr0_i0_10_10
  wire :cfpscr_pipe_thr0_i0_12_12
  wire :cfpscr_pipe_thr0_i0_13_13
  wire :cfpscr_pipe_thr0_i0_14_14
  wire :cfpscr_pipe_thr0_i0_15_15
  wire :cfpscr_pipe_thr0_i0_16_16
  wire :cfpscr_pipe_thr0_i0_17_17
  wire :cfpscr_pipe_thr0_i0_18_18
  wire :cfpscr_pipe_thr0_i0_19_19
  wire :cfpscr_pipe_thr0_i0_20_20
  wire :cfpscr_pipe_thr0_i0_21_21
  wire :cfpscr_pipe_thr0_i0_22_22
  wire :cfpscr_pipe_thr0_i0_23_23
  wire :cfpscr_pipe_thr0_i0_24_24
  wire :cfpscr_pipe_thr0_i0_25_25
  wire :cfpscr_pipe_thr0_i0_26_26
  wire :cfpscr_pipe_thr0_i0_27_27
  wire :cfpscr_pipe_thr0_i0_28_28
  wire :cfpscr_pipe_thr0_i0_31_31
  wire :cfpscr_thr0_din_i0_0_0
  wire :cfpscr_thr0_din_i0_1_1
  wire :cfpscr_thr0_din_i0_2_2
  wire :cfpscr_thr0_din_i0_3_3
  wire :cfpscr_thr0_din_i0_4_4
  wire :cfpscr_thr0_din_i0_5_5
  wire :cfpscr_thr0_din_i0_6_6
  wire :cfpscr_thr0_din_i0_7_7
  wire :cfpscr_thr0_din_i0_8_8
  wire :cfpscr_thr0_din_i0_9_9
  wire :cfpscr_thr0_din_i0_10_10
  wire :cfpscr_thr0_din_i0_12_12
  wire :cfpscr_thr0_din_i0_13_13
  wire :cfpscr_thr0_din_i0_14_14
  wire :cfpscr_thr0_din_i0_15_15
  wire :cfpscr_thr0_din_i0_16_16
  wire :cfpscr_thr0_din_i0_17_17
  wire :cfpscr_thr0_din_i0_18_18
  wire :cfpscr_thr0_din_i0_19_19
  wire :cfpscr_thr0_din_i0_20_20
  wire :cfpscr_thr0_din_i0_21_21
  wire :cfpscr_thr0_din_i0_22_22
  wire :cfpscr_thr0_din_i0_23_23
  wire :cfpscr_thr0_din_i0_24_24
  wire :cfpscr_thr0_din_i0_25_25
  wire :cfpscr_thr0_din_i0_26_26
  wire :cfpscr_thr0_din_i0_27_27
  wire :cfpscr_thr0_din_i0_28_28
  wire :cfpscr_thr0_din_i0_29_29
  wire :cfpscr_thr0_din_i0_30_30
  wire :cfpscr_thr0_din_i0_31_31
  wire :cfpscr_thr0_din_i0_32_32
  wire :cfpscr_thr0_din_i0_33_33
  wire :cfpscr_thr0_din_i0_34_34
  wire :cfpscr_thr0_din_i0_35_35
  wire :spare_unused_31_0, width: 32
  wire :spare_unused_63_32, width: 32
  wire :spare_unused_66_66
  wire :spare_unused_67_67
  wire :cfpscr_pipe_thr1_7_0, width: 8
  wire :cfpscr_pipe_thr1_8_8
  wire :cfpscr_pipe_thr1_9_9
  wire :cfpscr_pipe_thr1_10_10
  wire :cfpscr_pipe_thr1_12_12
  wire :cfpscr_pipe_thr1_13_13
  wire :cfpscr_pipe_thr1_14_14
  wire :cfpscr_pipe_thr1_15_15
  wire :cfpscr_pipe_thr1_16_16
  wire :cfpscr_pipe_thr1_17_17
  wire :cfpscr_pipe_thr1_18_18
  wire :cfpscr_pipe_thr1_19_19
  wire :cfpscr_pipe_thr1_20_20
  wire :cfpscr_pipe_thr1_21_21
  wire :cfpscr_pipe_thr1_22_22
  wire :cfpscr_pipe_thr1_23_23
  wire :cfpscr_pipe_thr1_24_24
  wire :cfpscr_pipe_thr1_25_25
  wire :cfpscr_pipe_thr1_26_26
  wire :cfpscr_pipe_thr1_27_27
  wire :cfpscr_pipe_thr1_28_28
  wire :cfpscr_pipe_thr1_31_31
  wire :cfpscr_thr1_din_0_0
  wire :cfpscr_thr1_din_1_1
  wire :cfpscr_thr1_din_2_2
  wire :cfpscr_thr1_din_3_3
  wire :cfpscr_thr1_din_4_4
  wire :cfpscr_thr1_din_5_5
  wire :cfpscr_thr1_din_6_6
  wire :cfpscr_thr1_din_7_7
  wire :cfpscr_thr1_din_8_8
  wire :cfpscr_thr1_din_9_9
  wire :cfpscr_thr1_din_10_10
  wire :cfpscr_thr1_din_12_12
  wire :cfpscr_thr1_din_13_13
  wire :cfpscr_thr1_din_14_14
  wire :cfpscr_thr1_din_15_15
  wire :cfpscr_thr1_din_16_16
  wire :cfpscr_thr1_din_17_17
  wire :cfpscr_thr1_din_18_18
  wire :cfpscr_thr1_din_19_19
  wire :cfpscr_thr1_din_20_20
  wire :cfpscr_thr1_din_21_21
  wire :cfpscr_thr1_din_22_22
  wire :cfpscr_thr1_din_23_23
  wire :cfpscr_thr1_din_24_24
  wire :cfpscr_thr1_din_25_25
  wire :cfpscr_thr1_din_26_26
  wire :cfpscr_thr1_din_27_27
  wire :cfpscr_thr1_din_28_28
  wire :cfpscr_thr1_din_29_29
  wire :cfpscr_thr1_din_30_30
  wire :cfpscr_thr1_din_31_31
  wire :cfpscr_thr1_din_32_32
  wire :cfpscr_thr1_din_33_33
  wire :cfpscr_thr1_din_34_34
  wire :cfpscr_thr1_din_35_35
  wire :cfpscr_pipe_thr1_i0_7_0, width: 8
  wire :cfpscr_pipe_thr1_i0_8_8
  wire :cfpscr_pipe_thr1_i0_9_9
  wire :cfpscr_pipe_thr1_i0_10_10
  wire :cfpscr_pipe_thr1_i0_12_12
  wire :cfpscr_pipe_thr1_i0_13_13
  wire :cfpscr_pipe_thr1_i0_14_14
  wire :cfpscr_pipe_thr1_i0_15_15
  wire :cfpscr_pipe_thr1_i0_16_16
  wire :cfpscr_pipe_thr1_i0_17_17
  wire :cfpscr_pipe_thr1_i0_18_18
  wire :cfpscr_pipe_thr1_i0_19_19
  wire :cfpscr_pipe_thr1_i0_20_20
  wire :cfpscr_pipe_thr1_i0_21_21
  wire :cfpscr_pipe_thr1_i0_22_22
  wire :cfpscr_pipe_thr1_i0_23_23
  wire :cfpscr_pipe_thr1_i0_24_24
  wire :cfpscr_pipe_thr1_i0_25_25
  wire :cfpscr_pipe_thr1_i0_26_26
  wire :cfpscr_pipe_thr1_i0_27_27
  wire :cfpscr_pipe_thr1_i0_28_28
  wire :cfpscr_pipe_thr1_i0_31_31
  wire :cfpscr_thr1_din_i0_0_0
  wire :cfpscr_thr1_din_i0_1_1
  wire :cfpscr_thr1_din_i0_2_2
  wire :cfpscr_thr1_din_i0_3_3
  wire :cfpscr_thr1_din_i0_4_4
  wire :cfpscr_thr1_din_i0_5_5
  wire :cfpscr_thr1_din_i0_6_6
  wire :cfpscr_thr1_din_i0_7_7
  wire :cfpscr_thr1_din_i0_8_8
  wire :cfpscr_thr1_din_i0_9_9
  wire :cfpscr_thr1_din_i0_10_10
  wire :cfpscr_thr1_din_i0_12_12
  wire :cfpscr_thr1_din_i0_13_13
  wire :cfpscr_thr1_din_i0_14_14
  wire :cfpscr_thr1_din_i0_15_15
  wire :cfpscr_thr1_din_i0_16_16
  wire :cfpscr_thr1_din_i0_17_17
  wire :cfpscr_thr1_din_i0_18_18
  wire :cfpscr_thr1_din_i0_19_19
  wire :cfpscr_thr1_din_i0_20_20
  wire :cfpscr_thr1_din_i0_21_21
  wire :cfpscr_thr1_din_i0_22_22
  wire :cfpscr_thr1_din_i0_23_23
  wire :cfpscr_thr1_din_i0_24_24
  wire :cfpscr_thr1_din_i0_25_25
  wire :cfpscr_thr1_din_i0_26_26
  wire :cfpscr_thr1_din_i0_27_27
  wire :cfpscr_thr1_din_i0_28_28
  wire :cfpscr_thr1_din_i0_29_29
  wire :cfpscr_thr1_din_i0_30_30
  wire :cfpscr_thr1_din_i0_31_31
  wire :cfpscr_thr1_din_i0_32_32
  wire :cfpscr_thr1_din_i0_33_33
  wire :cfpscr_thr1_din_i0_34_34
  wire :cfpscr_thr1_din_i0_35_35
  wire :act_spare_unused_0_0
  wire :act_spare_unused_1_1
  wire :act_spare_unused_2_2
  wire :act_spare_unused_3_3

  instance :thold_reg_0, TriPlat28
  port :vdd => [:thold_reg_0, :vd]
  port :gnd => [:thold_reg_0, :gd]
  port :clk => [:thold_reg_0, :clk]
  port :rst => [:thold_reg_0, :rst]
  port :flush => [:thold_reg_0, :flush]
  port :thold_1 => [:thold_reg_0, :din]
  port [:thold_reg_0, :q] => :thold_0

  instance :sg_reg_0, TriPlat28
  port :vdd => [:sg_reg_0, :vd]
  port :gnd => [:sg_reg_0, :gd]
  port :clk => [:sg_reg_0, :clk]
  port :rst => [:sg_reg_0, :rst]
  port :flush => [:sg_reg_0, :flush]
  port :sg_1 => [:sg_reg_0, :din]
  port [:sg_reg_0, :q] => :sg_0

  instance :lcbor_0, TriLcbor
  port :clkoff_b => [:lcbor_0, :clkoff_b]
  port :thold_0 => [:lcbor_0, :thold]
  port :sg_0 => [:lcbor_0, :sg]
  port :act_dis => [:lcbor_0, :act_dis]
  port [:lcbor_0, :force_t] => :force_t
  port [:lcbor_0, :thold_b] => :thold_0_b

  instance :act_lat, TriRlmregP54
  port :vdd => [:act_lat, :vd]
  port :gnd => [:act_lat, :gd]
  port :clk => [:act_lat, :clk]
  port :rst => [:act_lat, :rst]
  port :act_lat_act => [:act_lat, :act]
  port :force_t => [:act_lat, :force_t]
  port :thold_0_b => [:act_lat, :thold_b]
  port :act_lat_d_mode => [:act_lat, :d_mode]
  port :sg_0 => [:act_lat, :sg]
  port :act_lat_delay_lclkr => [:act_lat, :delay_lclkr]
  port :act_lat_mpw1_b => [:act_lat, :mpw1_b]
  port :act_lat_mpw2_b => [:act_lat, :mpw2_b]
  port :act_si => [:act_lat, :scin]
  port :act_lat_din => [:act_lat, :din]
  port [:act_lat, :scout] => :act_so
  port [:act_lat, :dout] => :act_lat_dout

  instance :ex5_ctl_lat, TriRlmregP41
  port :vdd => [:ex5_ctl_lat, :vd]
  port :gnd => [:ex5_ctl_lat, :gd]
  port :clk => [:ex5_ctl_lat, :clk]
  port :rst => [:ex5_ctl_lat, :rst]
  port :ex5_ctl_lat_act => [:ex5_ctl_lat, :act]
  port :force_t => [:ex5_ctl_lat, :force_t]
  port :thold_0_b => [:ex5_ctl_lat, :thold_b]
  port :ex5_ctl_lat_d_mode => [:ex5_ctl_lat, :d_mode]
  port :sg_0 => [:ex5_ctl_lat, :sg]
  port :ex5_ctl_lat_delay_lclkr => [:ex5_ctl_lat, :delay_lclkr]
  port :ex5_ctl_lat_mpw1_b => [:ex5_ctl_lat, :mpw1_b]
  port :ex5_ctl_lat_mpw2_b => [:ex5_ctl_lat, :mpw2_b]
  port :ex5_ctl_si => [:ex5_ctl_lat, :scin]
  port :ex5_ctl_lat_din => [:ex5_ctl_lat, :din]
  port [:ex5_ctl_lat, :scout] => :ex5_ctl_so
  port [:ex5_ctl_lat, :dout] => :ex5_ctl_lat_dout

  instance :ex6_ctl_lat, TriRlmregP41
  port :vdd => [:ex6_ctl_lat, :vd]
  port :gnd => [:ex6_ctl_lat, :gd]
  port :clk => [:ex6_ctl_lat, :clk]
  port :rst => [:ex6_ctl_lat, :rst]
  port :ex6_ctl_lat_act => [:ex6_ctl_lat, :act]
  port :force_t => [:ex6_ctl_lat, :force_t]
  port :thold_0_b => [:ex6_ctl_lat, :thold_b]
  port :ex6_ctl_lat_d_mode => [:ex6_ctl_lat, :d_mode]
  port :sg_0 => [:ex6_ctl_lat, :sg]
  port :ex6_ctl_lat_delay_lclkr => [:ex6_ctl_lat, :delay_lclkr]
  port :ex6_ctl_lat_mpw1_b => [:ex6_ctl_lat, :mpw1_b]
  port :ex6_ctl_lat_mpw2_b => [:ex6_ctl_lat, :mpw2_b]
  port :ex6_ctl_si => [:ex6_ctl_lat, :scin]
  port :ex6_ctl_lat_din => [:ex6_ctl_lat, :din]
  port [:ex6_ctl_lat, :scout] => :ex6_ctl_so
  port [:ex6_ctl_lat, :dout] => :ex6_ctl_lat_dout

  instance :ex7_ctl_lat, TriRlmregP41
  port :vdd => [:ex7_ctl_lat, :vd]
  port :gnd => [:ex7_ctl_lat, :gd]
  port :clk => [:ex7_ctl_lat, :clk]
  port :rst => [:ex7_ctl_lat, :rst]
  port :ex7_ctl_lat_act => [:ex7_ctl_lat, :act]
  port :force_t => [:ex7_ctl_lat, :force_t]
  port :thold_0_b => [:ex7_ctl_lat, :thold_b]
  port :ex7_ctl_lat_d_mode => [:ex7_ctl_lat, :d_mode]
  port :sg_0 => [:ex7_ctl_lat, :sg]
  port :ex7_ctl_lat_delay_lclkr => [:ex7_ctl_lat, :delay_lclkr]
  port :ex7_ctl_lat_mpw1_b => [:ex7_ctl_lat, :mpw1_b]
  port :ex7_ctl_lat_mpw2_b => [:ex7_ctl_lat, :mpw2_b]
  port :ex7_ctl_si => [:ex7_ctl_lat, :scin]
  port :ex7_ctl_lat_din => [:ex7_ctl_lat, :din]
  port [:ex7_ctl_lat, :scout] => :ex7_ctl_so
  port [:ex7_ctl_lat, :dout] => :ex7_ctl_lat_dout

  instance :ex8_ctl_lat, TriRlmregP14
  port :vdd => [:ex8_ctl_lat, :vd]
  port :gnd => [:ex8_ctl_lat, :gd]
  port :clk => [:ex8_ctl_lat, :clk]
  port :rst => [:ex8_ctl_lat, :rst]
  port :ex8_ctl_lat_act => [:ex8_ctl_lat, :act]
  port :force_t => [:ex8_ctl_lat, :force_t]
  port :thold_0_b => [:ex8_ctl_lat, :thold_b]
  port :ex8_ctl_lat_d_mode => [:ex8_ctl_lat, :d_mode]
  port :sg_0 => [:ex8_ctl_lat, :sg]
  port :ex8_ctl_lat_delay_lclkr => [:ex8_ctl_lat, :delay_lclkr]
  port :ex8_ctl_lat_mpw1_b => [:ex8_ctl_lat, :mpw1_b]
  port :ex8_ctl_lat_mpw2_b => [:ex8_ctl_lat, :mpw2_b]
  port :ex8_ctl_si => [:ex8_ctl_lat, :scin]
  port :ex7_thread => [:ex8_ctl_lat, :din]
  port [:ex8_ctl_lat, :scout] => :ex8_ctl_so
  port [:ex8_ctl_lat, :dout] => :ex8_ctl_lat_dout

  instance :ex7_flag_lat, TriRlmregP251
  port :vdd => [:ex7_flag_lat, :vd]
  port :gnd => [:ex7_flag_lat, :gd]
  port :clk => [:ex7_flag_lat, :clk]
  port :rst => [:ex7_flag_lat, :rst]
  port :ex7_flag_lat_act => [:ex7_flag_lat, :act]
  port :force_t => [:ex7_flag_lat, :force_t]
  port :thold_0_b => [:ex7_flag_lat, :thold_b]
  port :ex7_flag_lat_d_mode => [:ex7_flag_lat, :d_mode]
  port :sg_0 => [:ex7_flag_lat, :sg]
  port :ex7_flag_lat_delay_lclkr => [:ex7_flag_lat, :delay_lclkr]
  port :ex7_flag_lat_mpw1_b => [:ex7_flag_lat, :mpw1_b]
  port :ex7_flag_lat_mpw2_b => [:ex7_flag_lat, :mpw2_b]
  port :ex7_flag_si => [:ex7_flag_lat, :scin]
  port :ex7_flag_lat_din => [:ex7_flag_lat, :din]
  port [:ex7_flag_lat, :scout] => :ex7_flag_so
  port [:ex7_flag_lat, :dout] => :ex7_flag_lat_dout

  instance :ex7_mvdat_lat, TriRlmregP48
  port :vdd => [:ex7_mvdat_lat, :vd]
  port :gnd => [:ex7_mvdat_lat, :gd]
  port :clk => [:ex7_mvdat_lat, :clk]
  port :rst => [:ex7_mvdat_lat, :rst]
  port :ex6_act => [:ex7_mvdat_lat, :act]
  port :force_t => [:ex7_mvdat_lat, :force_t]
  port :thold_0_b => [:ex7_mvdat_lat, :thold_b]
  port :ex7_mvdat_lat_d_mode => [:ex7_mvdat_lat, :d_mode]
  port :sg_0 => [:ex7_mvdat_lat, :sg]
  port :ex7_mvdat_lat_delay_lclkr => [:ex7_mvdat_lat, :delay_lclkr]
  port :ex7_mvdat_lat_mpw1_b => [:ex7_mvdat_lat, :mpw1_b]
  port :ex7_mvdat_lat_mpw2_b => [:ex7_mvdat_lat, :mpw2_b]
  port :ex7_mvdat_si => [:ex7_mvdat_lat, :scin]
  port :ex7_mvdat_lat_din => [:ex7_mvdat_lat, :din]
  port [:ex7_mvdat_lat, :scout] => :ex7_mvdat_so
  port [:ex7_mvdat_lat, :dout] => :ex7_mvdat_lat_dout

  instance :fpscr_th0_lat, TriRlmregP424
  port :vdd => [:fpscr_th0_lat, :vd]
  port :gnd => [:fpscr_th0_lat, :gd]
  port :clk => [:fpscr_th0_lat, :clk]
  port :rst => [:fpscr_th0_lat, :rst]
  port :ex7_act => [:fpscr_th0_lat, :act]
  port :force_t => [:fpscr_th0_lat, :force_t]
  port :thold_0_b => [:fpscr_th0_lat, :thold_b]
  port :fpscr_th0_lat_d_mode => [:fpscr_th0_lat, :d_mode]
  port :sg_0 => [:fpscr_th0_lat, :sg]
  port :fpscr_th0_lat_delay_lclkr => [:fpscr_th0_lat, :delay_lclkr]
  port :fpscr_th0_lat_mpw1_b => [:fpscr_th0_lat, :mpw1_b]
  port :fpscr_th0_lat_mpw2_b => [:fpscr_th0_lat, :mpw2_b]
  port :fpscr_th0_si => [:fpscr_th0_lat, :scin]
  port :fpscr_th0_lat_din => [:fpscr_th0_lat, :din]
  port [:fpscr_th0_lat, :scout] => :fpscr_th0_so
  port [:fpscr_th0_lat, :dout] => :fpscr_th0_lat_dout

  instance :fpscr_th1_lat, TriRlmregP424
  port :vdd => [:fpscr_th1_lat, :vd]
  port :gnd => [:fpscr_th1_lat, :gd]
  port :clk => [:fpscr_th1_lat, :clk]
  port :rst => [:fpscr_th1_lat, :rst]
  port :ex7_act => [:fpscr_th1_lat, :act]
  port :force_t => [:fpscr_th1_lat, :force_t]
  port :thold_0_b => [:fpscr_th1_lat, :thold_b]
  port :fpscr_th1_lat_d_mode => [:fpscr_th1_lat, :d_mode]
  port :sg_0 => [:fpscr_th1_lat, :sg]
  port :fpscr_th1_lat_delay_lclkr => [:fpscr_th1_lat, :delay_lclkr]
  port :fpscr_th1_lat_mpw1_b => [:fpscr_th1_lat, :mpw1_b]
  port :fpscr_th1_lat_mpw2_b => [:fpscr_th1_lat, :mpw2_b]
  port :fpscr_th1_si => [:fpscr_th1_lat, :scin]
  port :fpscr_th1_lat_din => [:fpscr_th1_lat, :din]
  port [:fpscr_th1_lat, :scout] => :fpscr_th1_so
  port [:fpscr_th1_lat, :dout] => :fpscr_th1_lat_dout

  instance :ex8_crf_lat, TriRlmregP14
  port :vdd => [:ex8_crf_lat, :vd]
  port :gnd => [:ex8_crf_lat, :gd]
  port :clk => [:ex8_crf_lat, :clk]
  port :rst => [:ex8_crf_lat, :rst]
  port :ex7_act => [:ex8_crf_lat, :act]
  port :force_t => [:ex8_crf_lat, :force_t]
  port :thold_0_b => [:ex8_crf_lat, :thold_b]
  port :ex8_crf_lat_d_mode => [:ex8_crf_lat, :d_mode]
  port :sg_0 => [:ex8_crf_lat, :sg]
  port :ex8_crf_lat_delay_lclkr => [:ex8_crf_lat, :delay_lclkr]
  port :ex8_crf_lat_mpw1_b => [:ex8_crf_lat, :mpw1_b]
  port :ex8_crf_lat_mpw2_b => [:ex8_crf_lat, :mpw2_b]
  port :ex8_crf_si => [:ex8_crf_lat, :scin]
  port :ex7_cr_fld => [:ex8_crf_lat, :din]
  port [:ex8_crf_lat, :scout] => :ex8_crf_so
  port [:ex8_crf_lat, :dout] => :ex8_crf_lat_dout

  instance :oscr_hscr_arr_thr1_hfpscr_thr0_lat, TriRlmregP436
  port :vdd => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :vd]
  port :gnd => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :gd]
  port :clk => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :clk]
  port :rst => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :rst]
  port :oscr_hscr_arr_thr1_hfpscr_thr0_lat_act => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :act]
  port :force_t => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :force_t]
  port :thold_0_b => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :thold_b]
  port :oscr_hscr_arr_thr1_hfpscr_thr0_lat_d_mode => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :d_mode]
  port :sg_0 => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :sg]
  port :oscr_hscr_arr_thr1_hfpscr_thr0_lat_delay_lclkr => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :delay_lclkr]
  port :oscr_hscr_arr_thr1_hfpscr_thr0_lat_mpw1_b => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :mpw1_b]
  port :oscr_hscr_arr_thr1_hfpscr_thr0_lat_mpw2_b => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :mpw2_b]
  port :hfpscr_thr0_si => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :scin]
  port :oscr_hscr_arr_thr1_hfpscr_thr0_lat_din => [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :din]
  port [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :scout] => :hfpscr_thr0_so
  port [:oscr_hscr_arr_thr1_hfpscr_thr0_lat, :dout] => :oscr_hscr_arr_thr1_hfpscr_thr0_lat_dout

  instance :cfpscr_thr0_lat, TriRlmregP48
  port :vdd => [:cfpscr_thr0_lat, :vd]
  port :gnd => [:cfpscr_thr0_lat, :gd]
  port :clk => [:cfpscr_thr0_lat, :clk]
  port :rst => [:cfpscr_thr0_lat, :rst]
  port :cfpscr_thr0_lat_act => [:cfpscr_thr0_lat, :act]
  port :force_t => [:cfpscr_thr0_lat, :force_t]
  port :thold_0_b => [:cfpscr_thr0_lat, :thold_b]
  port :cfpscr_thr0_lat_d_mode => [:cfpscr_thr0_lat, :d_mode]
  port :sg_0 => [:cfpscr_thr0_lat, :sg]
  port :cfpscr_thr0_lat_delay_lclkr => [:cfpscr_thr0_lat, :delay_lclkr]
  port :cfpscr_thr0_lat_mpw1_b => [:cfpscr_thr0_lat, :mpw1_b]
  port :cfpscr_thr0_lat_mpw2_b => [:cfpscr_thr0_lat, :mpw2_b]
  port :cfpscr_thr0_si => [:cfpscr_thr0_lat, :scin]
  port :cfpscr_thr0_din => [:cfpscr_thr0_lat, :din]
  port [:cfpscr_thr0_lat, :scout] => :cfpscr_thr0_so
  port [:cfpscr_thr0_lat, :dout] => :cfpscr_thr0_lat_dout

  instance :cadd_lat_thr0, TriRlmregP14
  port :vdd => [:cadd_lat_thr0, :vd]
  port :gnd => [:cadd_lat_thr0, :gd]
  port :clk => [:cadd_lat_thr0, :clk]
  port :rst => [:cadd_lat_thr0, :rst]
  port :cadd_lat_thr0_act => [:cadd_lat_thr0, :act]
  port :force_t => [:cadd_lat_thr0, :force_t]
  port :thold_0_b => [:cadd_lat_thr0, :thold_b]
  port :cadd_lat_thr0_d_mode => [:cadd_lat_thr0, :d_mode]
  port :sg_0 => [:cadd_lat_thr0, :sg]
  port :cadd_lat_thr0_delay_lclkr => [:cadd_lat_thr0, :delay_lclkr]
  port :cadd_lat_thr0_mpw1_b => [:cadd_lat_thr0, :mpw1_b]
  port :cadd_lat_thr0_mpw2_b => [:cadd_lat_thr0, :mpw2_b]
  port :cadd_si => [:cadd_lat_thr0, :scin]
  port :cadd_lat_thr0_din => [:cadd_lat_thr0, :din]
  port [:cadd_lat_thr0, :scout] => :cadd_so
  port [:cadd_lat_thr0, :dout] => :cadd_lat_thr0_dout

  behavior do
    ex3_act <= (~ex3_act_b)
    ex6_scr_upd_move <= (~f_pic_ex6_scr_upd_move_b)
    ex6_divsqrt_v <= reduce_or(f_dsq_ex6_divsqrt_v)
    ex6_divsqrt_v_tid <= f_dsq_ex6_divsqrt_v
    ex6_divsqrt_v_s <= (ex6_divsqrt_v & (~f_dsq_ex6_divsqrt_v_suppress))
    ex6_divsqrt_v_suppress <= f_dsq_ex6_divsqrt_v_suppress
    ex6_scr_upd_pipe <= ((~f_pic_ex6_scr_upd_pipe_b) | ex6_divsqrt_v)
    ex6_act_din <= (ex6_act | ex6_divsqrt_v)
    ex6_act <= (ex6_act_q | ex6_divsqrt_v)
    ex7_upd_move <= ((ex7_scr_upd_move & (~f_dcd_ex7_cancel)) & (~ex7_divsqrt_v))
    ex7_upd_move_thr0 <= (ex7_upd_move & ex7_thread[3])
    ex7_upd_move_thr1 <= (ex7_upd_move & ex7_thread[2])
    ex6_th0_act <= ((ex6_thread_3_3 & ex6_act) & (ex6_scr_upd_move | ex6_scr_upd_pipe))
    ex6_th1_act <= ((ex6_thread_2_2 & ex6_act) & (ex6_scr_upd_move | ex6_scr_upd_pipe))
    ex6_th2_act <= ((ex6_thread_1_1 & ex6_act) & (ex6_scr_upd_move | ex6_scr_upd_pipe))
    ex6_th3_act <= ((ex6_thread_0_0 & ex6_act) & (ex6_scr_upd_move | ex6_scr_upd_pipe))
    ex7_th0_act <= (ex7_th0_act_wocan & (~f_dcd_ex7_cancel))
    ex7_th1_act <= (ex7_th1_act_wocan & (~f_dcd_ex7_cancel))
    ex7_th2_act <= (ex7_th2_act_wocan & (~f_dcd_ex7_cancel))
    ex7_th3_act <= (ex7_th3_act_wocan & (~f_dcd_ex7_cancel))
    ex4_thread <= (~f_cr2_ex4_thread_b)
    ex4_fpscr_bit_data <= (~f_cr2_ex4_fpscr_bit_data_b)
    ex4_fpscr_bit_mask <= (~f_cr2_ex4_fpscr_bit_mask_b)
    ex4_fpscr_nib_mask <= (~f_cr2_ex4_fpscr_nib_mask_b)
    ex4_mcrfs <= (~f_cr2_ex4_mcrfs_b)
    ex4_mtfsf <= (~f_cr2_ex4_mtfsf_b)
    ex4_mtfsfi <= (~f_cr2_ex4_mtfsfi_b)
    ex4_mtfsbx <= (~f_cr2_ex4_mtfsbx_b)
    ex6_flag_vxsnan <= (((~f_pic_ex6_flag_vxsnan_b) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr_snan & ex6_divsqrt_v))
    ex6_flag_vxisi <= ((~f_pic_ex6_flag_vxisi_b) & (~ex6_divsqrt_v))
    ex6_flag_vxidi <= (((~f_pic_ex6_flag_vxidi_b) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr_idi & ex6_divsqrt_v))
    ex6_flag_vxzdz <= (((~f_pic_ex6_flag_vxzdz_b) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr_zdz & ex6_divsqrt_v))
    ex6_flag_vximz <= ((~f_pic_ex6_flag_vximz_b) & (~ex6_divsqrt_v))
    ex6_flag_vxvc <= ((~f_pic_ex6_flag_vxvc_b) & (~ex6_divsqrt_v))
    ex6_flag_vxsqrt <= (((~f_pic_ex6_flag_vxsqrt_b) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr_sqrt & ex6_divsqrt_v))
    ex6_flag_vxcvi <= ((~f_pic_ex6_flag_vxcvi_b) & (~ex6_divsqrt_v))
    ex6_flag_zx <= (((~f_pic_ex6_flag_zx_b) & (~ex6_divsqrt_v)) | (f_dsq_ex6_divsqrt_flag_fpscr_zx & ex6_divsqrt_v))
    ex6_compare <= ((~f_pic_ex6_compare_b) & (~ex6_divsqrt_v))
    ex6_fprf_pipe_v <= (((~f_pic_ex6_fprf_pipe_v_b) | ex6_divsqrt_v) & (~(f_dsq_ex6_divsqrt_v_suppress & ex6_divsqrt_v)))
    ex6_fprf_hold <= (((~f_pic_ex6_fprf_hold_b) | (ex6_divsqrt_v & ex6_divsqrt_v_suppress)) & (~ex6_divsqrt_v_s))
    ex6_fi_spec <= ((~f_pic_ex6_fi_spec_b) & (~ex6_divsqrt_v))
    ex6_fi_pipe_v <= ((~f_pic_ex6_fi_pipe_v_b) | ex6_divsqrt_v)
    ex6_fr_spec <= ((~f_pic_ex6_fr_spec_b) & (~ex6_divsqrt_v))
    ex6_fr_pipe_v <= ((~f_pic_ex6_fr_pipe_v_b) | ex6_divsqrt_v)
    ex6_ox_spec <= ((~f_pic_ex6_ox_spec_b) & (~ex6_divsqrt_v))
    ex6_ox_pipe_v <= ((~f_pic_ex6_ox_pipe_v_b) | ex6_divsqrt_v)
    ex6_ux_spec <= ((~f_pic_ex6_ux_spec_b) & (~ex6_divsqrt_v))
    ex6_ux_pipe_v <= ((~f_pic_ex6_ux_pipe_v_b) | ex6_divsqrt_v)
    ex6_divsqrt_flag_fpscr_nan <= (f_dsq_ex6_divsqrt_flag_fpscr_nan & ex6_divsqrt_v)
    cfpscr_thrx_cr <= ((cfpscr_thr0_l2 & ex7_thread[3].replicate(36)) | (cfpscr_thr1_l2 & ex7_thread[2].replicate(36)))
    ex6_cfpscr_thrx_cr <= ((cfpscr_thr0_l2 & ex6_thread_3_3.replicate(36)) | (cfpscr_thr1_l2 & ex6_thread_2_2.replicate(36)))
    _ex7_cr_fld_x_1 = ((ex7_mrg[23..20] & ex7_nib_mask[8].replicate(4)) | (ex7_mrg[19..16] & ex7_nib_mask[7].replicate(4)))
    _ex7_cr_fld_x_2 = ((_ex7_cr_fld_x_1 | (ex7_mrg[15..12] & ex7_nib_mask[6].replicate(4))) | (ex7_mrg[11..8] & ex7_nib_mask[5].replicate(4)))
    _ex7_cr_fld_x_3 = ((_ex7_cr_fld_x_2 | (ex7_mrg[7..4] & ex7_nib_mask[4].replicate(4))) | (cat(lit(0, width: 1), ex7_mrg[2..0]) & ex7_nib_mask[3].replicate(4)))
    ex7_cr_fld_x <= ((_ex7_cr_fld_x_3 | (cfpscr_thrx_cr[7..4] & ex7_nib_mask[2].replicate(4))) | (cfpscr_thrx_cr[3..0] & ex7_nib_mask[1].replicate(4)))
    ex7_upd_move_nmcrfs <= (ex7_upd_move & (~ex7_mcrfs))
    _ex7_cr_fld_4 = ((ex7_mrg[23..20] & ((~ex7_upd_move) & (~ex7_upd_pipe)).replicate(4)) | (ex7_cr_fld_x & ex7_mcrfs.replicate(4)))
    _ex7_cr_fld_5 = (cat(ex7_fpscr_din_23_23, ex7_fpscr_din_22_22, ex7_fpscr_din_21_21, ex7_fpscr_din_20_20) & ex7_upd_pipe.replicate(4))
    _ex7_cr_fld_6 = (cat(ex7_fpscr_din_23_23, ex7_fpscr_din_22_22, ex7_fpscr_din_21_21, ex7_fpscr_din_20_20) & ex7_upd_move_nmcrfs.replicate(4))
    ex7_cr_fld <= ((_ex7_cr_fld_4 | _ex7_cr_fld_5) | _ex7_cr_fld_6)
    ex7_mv_data_dfp <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat_dfp & ex7_mtfsf.replicate(4)))
    ex7_fpscr_move_dfp <= ((ex7_mrg_dfp & (~ex7_mv_sel_dfp)) | (ex7_mv_data_dfp & ex7_mv_sel_dfp))
    ex7_fpscr_pipe_dfp <= ex7_mrg_dfp
    _ex7_fpscr_din1_thr0_7 = (((ex7_fpscr_din_21_21 & cfpscr_thr0_din_7_7) | (ex7_fpscr_din_20_20 & cfpscr_thr0_din_6_6)) | (ex7_fpscr_din_19_19 & cfpscr_thr0_din_5_5))
    ex7_fpscr_din1_thr0 <= ((_ex7_fpscr_din1_thr0_7 | (ex7_fpscr_din_18_18 & cfpscr_thr0_din_4_4)) | (ex7_fpscr_din_17_17 & cfpscr_thr0_din_3_3))
    _ex7_fpscr_din1_thr1_8 = (((ex7_fpscr_din_21_21 & cfpscr_thr1_din_7_7) | (ex7_fpscr_din_20_20 & cfpscr_thr1_din_6_6)) | (ex7_fpscr_din_19_19 & cfpscr_thr1_din_5_5))
    ex7_fpscr_din1_thr1 <= ((_ex7_fpscr_din1_thr1_8 | (ex7_fpscr_din_18_18 & cfpscr_thr1_din_4_4)) | (ex7_fpscr_din_17_17 & cfpscr_thr1_din_3_3))
    _ex7_new_excp_9 = ((((~ex7_mrg[20]) & ex7_fpscr_din_20_20) | ((~ex7_mrg[19]) & ex7_fpscr_din_19_19)) | ((~ex7_mrg[18]) & ex7_fpscr_din_18_18))
    _ex7_new_excp_10 = ((_ex7_new_excp_9 | ((~ex7_mrg[17]) & ex7_fpscr_din_17_17)) | ((~ex7_mrg[16]) & ex7_fpscr_din_16_16))
    _ex7_new_excp_11 = ((_ex7_new_excp_10 | ((~ex7_mrg[15]) & ex7_fpscr_din_15_15)) | ((~ex7_mrg[14]) & ex7_fpscr_din_14_14))
    _ex7_new_excp_12 = ((_ex7_new_excp_11 | ((~ex7_mrg[13]) & ex7_fpscr_din_13_13)) | ((~ex7_mrg[12]) & ex7_fpscr_din_12_12))
    _ex7_new_excp_13 = ((_ex7_new_excp_12 | ((~ex7_mrg[11]) & ex7_fpscr_din_11_11)) | ((~ex7_mrg[2]) & ex7_fpscr_din_2_2))
    ex7_new_excp <= ((_ex7_new_excp_13 | ((~ex7_mrg[1]) & ex7_fpscr_din_1_1)) | ((~ex7_mrg[0]) & ex7_fpscr_din_0_0))
    f_scr_ex8_cr_fld <= ex8_cr_fld
    f_scr_ex8_fx_thread0 <= fpscr_th0[23..20]
    f_scr_cpl_fx_thread0 <= cfpscr_thr0_l2[31..28]
    f_scr_ex8_fx_thread1 <= fpscr_th1[23..20]
    f_scr_cpl_fx_thread1 <= cfpscr_thr1_l2[31..28]
    fpscr_rd_dat_dfp <= ex6_cfpscr_thrx_cr[35..32]
    ex7_mrg_dfp <= cfpscr_thrx_cr[35..32]
    ex7_mrg <= cfpscr_thrx_cr[31..8]
    f_scr_ex6_fpscr_rm_thr0 <= cfpscr_thr0_l2[1..0]
    f_scr_ex6_fpscr_ee_thr0 <= cfpscr_thr0_l2[7..3]
    f_scr_ex6_fpscr_ni_thr0 <= cfpscr_thr0_l2[2]
    f_scr_ex6_fpscr_rm_thr1 <= cfpscr_thr1_l2[1..0]
    f_scr_ex6_fpscr_ee_thr1 <= cfpscr_thr1_l2[7..3]
    f_scr_ex6_fpscr_ni_thr1 <= cfpscr_thr1_l2[2]
    f_scr_ex6_fpscr_rd_dat <= fpscr_rd_dat
    f_scr_ex6_fpscr_rd_dat_dfp <= fpscr_rd_dat_dfp
    f_scr_fpscr_ctrl_thr0 <= cfpscr_thr0_l2[7..0]
    f_scr_fpscr_ctrl_thr1 <= cfpscr_thr1_l2[7..0]
    zeros <= lit(0, width: 64)
    we0_thr0 <= (f_dcd_ex7_fpscr_wr & ex7_thread[3])
    we0_thr1 <= (f_dcd_ex7_fpscr_wr & ex7_thread[2])
    wa0 <= f_dcd_ex7_fpscr_addr
    _di0_14 = cat(
      ex7_hfpscr_pipe_20_20, ex7_hfpscr_pipe_19_19, ex7_flag_zx, ex7_hfpscr_pipe_17_17,
      ex7_flag_vxsnan, ex7_flag_vxisi, ex7_flag_vxidi, ex7_flag_vxzdz, ex7_flag_vximz, ex7_flag_vxvc,
      ex7_hfpscr_pipe_10_10, ex7_hfpscr_pipe_9_9, ex7_hfpscr_pipe_8_8, ex7_hfpscr_pipe_7_7,
      ex7_hfpscr_pipe_6_6, ex7_hfpscr_pipe_5_5, ex7_hfpscr_pipe_4_4, lit(0, width: 1),
      lit(0, width: 1), ex7_flag_vxsqrt, ex7_flag_vxcvi
    )
    di0 <= cat(ex7_compare, ex7_fprf_hold, ex7_upd_pipe, _di0_14)
    we1 <= lit(0, width: 1)
    wa1 <= lit(0, width: 6)
    di1 <= lit(0, width: 24)
    re0_thr0 <= (cp_axu_i0_t1_v & (cp_axu_i0_t0_t1_t == lit(7, width: 3)))
    re0_thr1 <= lit(0, width: 1)
    ra0_thr0 <= cp_axu_i0_t0_t1_p
    ra0_thr1 <= lit(0, width: 6)
    re1_thr0 <= (cp_axu_i1_t1_v & (cp_axu_i1_t0_t1_t == lit(7, width: 3)))
    re1_thr1 <= lit(0, width: 1)
    ra1_thr0 <= cp_axu_i1_t0_t1_p
    ra1_thr1 <= lit(0, width: 6)
    fwrite_thr0_b <= (~fwrite_thr0)
    hfpscr_thr0_si <= cat(hfpscr_thr0_so[830..0], hfpscr_thr0_so[831])
    _do0_thr0_15 = ((hfpscr_thr0_q[767..744] & fread0_thr0_q[31].replicate(24)) | (hfpscr_thr0_q[743..720] & fread0_thr0_q[30].replicate(24)))
    _do0_thr0_16 = ((_do0_thr0_15 | (hfpscr_thr0_q[719..696] & fread0_thr0_q[29].replicate(24))) | (hfpscr_thr0_q[695..672] & fread0_thr0_q[28].replicate(24)))
    _do0_thr0_17 = ((_do0_thr0_16 | (hfpscr_thr0_q[671..648] & fread0_thr0_q[27].replicate(24))) | (hfpscr_thr0_q[647..624] & fread0_thr0_q[26].replicate(24)))
    _do0_thr0_18 = ((_do0_thr0_17 | (hfpscr_thr0_q[623..600] & fread0_thr0_q[25].replicate(24))) | (hfpscr_thr0_q[599..576] & fread0_thr0_q[24].replicate(24)))
    _do0_thr0_19 = ((_do0_thr0_18 | (hfpscr_thr0_q[575..552] & fread0_thr0_q[23].replicate(24))) | (hfpscr_thr0_q[551..528] & fread0_thr0_q[22].replicate(24)))
    _do0_thr0_20 = ((_do0_thr0_19 | (hfpscr_thr0_q[527..504] & fread0_thr0_q[21].replicate(24))) | (hfpscr_thr0_q[503..480] & fread0_thr0_q[20].replicate(24)))
    _do0_thr0_21 = ((_do0_thr0_20 | (hfpscr_thr0_q[479..456] & fread0_thr0_q[19].replicate(24))) | (hfpscr_thr0_q[455..432] & fread0_thr0_q[18].replicate(24)))
    _do0_thr0_22 = ((_do0_thr0_21 | (hfpscr_thr0_q[431..408] & fread0_thr0_q[17].replicate(24))) | (hfpscr_thr0_q[407..384] & fread0_thr0_q[16].replicate(24)))
    _do0_thr0_23 = ((_do0_thr0_22 | (hfpscr_thr0_q[383..360] & fread0_thr0_q[15].replicate(24))) | (hfpscr_thr0_q[359..336] & fread0_thr0_q[14].replicate(24)))
    _do0_thr0_24 = ((_do0_thr0_23 | (hfpscr_thr0_q[335..312] & fread0_thr0_q[13].replicate(24))) | (hfpscr_thr0_q[311..288] & fread0_thr0_q[12].replicate(24)))
    _do0_thr0_25 = ((_do0_thr0_24 | (hfpscr_thr0_q[287..264] & fread0_thr0_q[11].replicate(24))) | (hfpscr_thr0_q[263..240] & fread0_thr0_q[10].replicate(24)))
    _do0_thr0_26 = ((_do0_thr0_25 | (hfpscr_thr0_q[239..216] & fread0_thr0_q[9].replicate(24))) | (hfpscr_thr0_q[215..192] & fread0_thr0_q[8].replicate(24)))
    _do0_thr0_27 = ((_do0_thr0_26 | (hfpscr_thr0_q[191..168] & fread0_thr0_q[7].replicate(24))) | (hfpscr_thr0_q[167..144] & fread0_thr0_q[6].replicate(24)))
    _do0_thr0_28 = ((_do0_thr0_27 | (hfpscr_thr0_q[143..120] & fread0_thr0_q[5].replicate(24))) | (hfpscr_thr0_q[119..96] & fread0_thr0_q[4].replicate(24)))
    _do0_thr0_29 = ((_do0_thr0_28 | (hfpscr_thr0_q[95..72] & fread0_thr0_q[3].replicate(24))) | (hfpscr_thr0_q[71..48] & fread0_thr0_q[2].replicate(24)))
    do0_thr0 <= ((_do0_thr0_29 | (hfpscr_thr0_q[47..24] & fread0_thr0_q[1].replicate(24))) | (hfpscr_thr0_q[23..0] & fread0_thr0_q[0].replicate(24)))
    _do1_thr0_30 = ((hfpscr_thr0_q[767..744] & fread1_thr0_q[31].replicate(24)) | (hfpscr_thr0_q[743..720] & fread1_thr0_q[30].replicate(24)))
    _do1_thr0_31 = ((_do1_thr0_30 | (hfpscr_thr0_q[719..696] & fread1_thr0_q[29].replicate(24))) | (hfpscr_thr0_q[695..672] & fread1_thr0_q[28].replicate(24)))
    _do1_thr0_32 = ((_do1_thr0_31 | (hfpscr_thr0_q[671..648] & fread1_thr0_q[27].replicate(24))) | (hfpscr_thr0_q[647..624] & fread1_thr0_q[26].replicate(24)))
    _do1_thr0_33 = ((_do1_thr0_32 | (hfpscr_thr0_q[623..600] & fread1_thr0_q[25].replicate(24))) | (hfpscr_thr0_q[599..576] & fread1_thr0_q[24].replicate(24)))
    _do1_thr0_34 = ((_do1_thr0_33 | (hfpscr_thr0_q[575..552] & fread1_thr0_q[23].replicate(24))) | (hfpscr_thr0_q[551..528] & fread1_thr0_q[22].replicate(24)))
    _do1_thr0_35 = ((_do1_thr0_34 | (hfpscr_thr0_q[527..504] & fread1_thr0_q[21].replicate(24))) | (hfpscr_thr0_q[503..480] & fread1_thr0_q[20].replicate(24)))
    _do1_thr0_36 = ((_do1_thr0_35 | (hfpscr_thr0_q[479..456] & fread1_thr0_q[19].replicate(24))) | (hfpscr_thr0_q[455..432] & fread1_thr0_q[18].replicate(24)))
    _do1_thr0_37 = ((_do1_thr0_36 | (hfpscr_thr0_q[431..408] & fread1_thr0_q[17].replicate(24))) | (hfpscr_thr0_q[407..384] & fread1_thr0_q[16].replicate(24)))
    _do1_thr0_38 = ((_do1_thr0_37 | (hfpscr_thr0_q[383..360] & fread1_thr0_q[15].replicate(24))) | (hfpscr_thr0_q[359..336] & fread1_thr0_q[14].replicate(24)))
    _do1_thr0_39 = ((_do1_thr0_38 | (hfpscr_thr0_q[335..312] & fread1_thr0_q[13].replicate(24))) | (hfpscr_thr0_q[311..288] & fread1_thr0_q[12].replicate(24)))
    _do1_thr0_40 = ((_do1_thr0_39 | (hfpscr_thr0_q[287..264] & fread1_thr0_q[11].replicate(24))) | (hfpscr_thr0_q[263..240] & fread1_thr0_q[10].replicate(24)))
    _do1_thr0_41 = ((_do1_thr0_40 | (hfpscr_thr0_q[239..216] & fread1_thr0_q[9].replicate(24))) | (hfpscr_thr0_q[215..192] & fread1_thr0_q[8].replicate(24)))
    _do1_thr0_42 = ((_do1_thr0_41 | (hfpscr_thr0_q[191..168] & fread1_thr0_q[7].replicate(24))) | (hfpscr_thr0_q[167..144] & fread1_thr0_q[6].replicate(24)))
    _do1_thr0_43 = ((_do1_thr0_42 | (hfpscr_thr0_q[143..120] & fread1_thr0_q[5].replicate(24))) | (hfpscr_thr0_q[119..96] & fread1_thr0_q[4].replicate(24)))
    _do1_thr0_44 = ((_do1_thr0_43 | (hfpscr_thr0_q[95..72] & fread1_thr0_q[3].replicate(24))) | (hfpscr_thr0_q[71..48] & fread1_thr0_q[2].replicate(24)))
    do1_thr0 <= ((_do1_thr0_44 | (hfpscr_thr0_q[47..24] & fread1_thr0_q[1].replicate(24))) | (hfpscr_thr0_q[23..0] & fread1_thr0_q[0].replicate(24)))
    fwrite_thr1 <= lit(0, width: 32)
    fwrite_thr1_b <= (~fwrite_thr1)
    fread0_thr1 <= lit(0, width: 32)
    fread1_thr1 <= lit(0, width: 32)
    hfpscr_thr1_din <= lit(0, width: 576)
    do0_thr1 <= lit(0, width: 24)
    do1_thr1 <= lit(0, width: 24)
    cfpscr_upd_i0_thr0 <= (do0_thr0[21] & upd_i0_thr0)
    upd_i0_fprf_hold_thr0 <= (do0_thr0[22] & upd_i0_thr0)
    upd_i0_compare_thr0 <= (do0_thr0[23] & upd_i0_thr0)
    cfpscr_upd_i1_thr0 <= (do1_thr0[21] & upd_i1_thr0)
    upd_i1_fprf_hold_thr0 <= (do1_thr0[22] & upd_i1_thr0)
    upd_i1_compare_thr0 <= (do1_thr0[23] & upd_i1_thr0)
    cfpscr_upd_i0_thr1 <= (do0_thr1[21] & upd_i0_thr1)
    upd_i0_fprf_hold_thr1 <= (do0_thr1[22] & upd_i0_thr1)
    upd_i0_compare_thr1 <= (do0_thr1[23] & upd_i0_thr1)
    cfpscr_upd_i1_thr1 <= (do1_thr1[21] & upd_i1_thr1)
    upd_i1_fprf_hold_thr1 <= (do1_thr1[22] & upd_i1_thr1)
    upd_i1_compare_thr1 <= (do1_thr1[23] & upd_i1_thr1)
    cfpscr_upd_pipe_thr0 <= (cfpscr_upd_i0_thr0 | cfpscr_upd_i1_thr0)
    cfpscr_upd_pipe_thr1 <= (cfpscr_upd_i0_thr1 | cfpscr_upd_i1_thr1)
    upd_i0_fpscr_thr0 <= (do0_thr0[20..0] & cfpscr_upd_i0_thr0.replicate(21))
    upd_i1_fpscr_thr0 <= (do1_thr0[20..0] & cfpscr_upd_i1_thr0.replicate(21))
    upd_i0_fpscr_thr1 <= (do0_thr1[20..0] & cfpscr_upd_i0_thr1.replicate(21))
    upd_i1_fpscr_thr1 <= (do1_thr1[20..0] & cfpscr_upd_i1_thr1.replicate(21))
    cfpscr_upd_move <= lit(0, width: 1)
    cfpscr_move <= lit(0, width: 36)
    cfpscr_mtfsf <= lit(0, width: 1)
    cfpscr_mtfsfi <= lit(0, width: 1)
    upd_i0_fprf_hold_47_thr0 <= (upd_i0_compare_thr0 | upd_i0_fprf_hold_thr0)
    upd_i1_fprf_hold_47_thr0 <= (upd_i1_compare_thr0 | upd_i1_fprf_hold_thr0)
    _cfpscr_new_excp_thr0_45 = (((~cfpscr_thr0_l2[28]) & cfpscr_thr0_din_28_28) | ((~cfpscr_thr0_l2[27]) & cfpscr_thr0_din_27_27))
    _cfpscr_new_excp_thr0_46 = ((_cfpscr_new_excp_thr0_45 | ((~cfpscr_thr0_l2[26]) & cfpscr_thr0_din_26_26)) | ((~cfpscr_thr0_l2[25]) & cfpscr_thr0_din_25_25))
    _cfpscr_new_excp_thr0_47 = ((_cfpscr_new_excp_thr0_46 | ((~cfpscr_thr0_l2[24]) & cfpscr_thr0_din_24_24)) | ((~cfpscr_thr0_l2[23]) & cfpscr_thr0_din_23_23))
    _cfpscr_new_excp_thr0_48 = ((_cfpscr_new_excp_thr0_47 | ((~cfpscr_thr0_l2[22]) & cfpscr_thr0_din_22_22)) | ((~cfpscr_thr0_l2[21]) & cfpscr_thr0_din_21_21))
    _cfpscr_new_excp_thr0_49 = ((_cfpscr_new_excp_thr0_48 | ((~cfpscr_thr0_l2[20]) & cfpscr_thr0_din_20_20)) | ((~cfpscr_thr0_l2[19]) & cfpscr_thr0_din_19_19))
    _cfpscr_new_excp_thr0_50 = ((_cfpscr_new_excp_thr0_49 | ((~cfpscr_thr0_l2[10]) & cfpscr_thr0_din_10_10)) | ((~cfpscr_thr0_l2[9]) & cfpscr_thr0_din_9_9))
    cfpscr_new_excp_thr0 <= (_cfpscr_new_excp_thr0_50 | ((~cfpscr_thr0_l2[8]) & cfpscr_thr0_din_8_8))
    _ex7_inv_fpscr_bit_51 = (((((~ex7_bit_mask[3]) & ex7_bit_mask[2]) & (~ex7_bit_mask[1])) & (~ex7_bit_mask[0])) | ((((~ex7_bit_mask[3]) & (~ex7_bit_mask[2])) & ex7_bit_mask[1]) & (~ex7_bit_mask[0])))
    ex7_inv_fpscr_bit <= ((ex7_nib_mask[8] & (~reduce_or(ex7_nib_mask[7..5]))) & _ex7_inv_fpscr_bit_51)
    cfpscr_i0_wr_thr0 <= (cfpscr_upd_i0_thr0 | (ex7_upd_move_thr0 & (~ex7_inv_fpscr_bit)))
    cfpscr_i1_wr_thr0 <= cfpscr_upd_i1_thr0
    cfpscr_i0i1_wr_thr0 <= (cfpscr_i0_wr_thr0 & cfpscr_i1_wr_thr0)
    cfpscr_i0_wr_thr1 <= (cfpscr_upd_i0_thr1 | (ex7_upd_move_thr1 & (~ex7_inv_fpscr_bit)))
    cfpscr_i1_wr_thr1 <= cfpscr_upd_i1_thr1
    cfpscr_i0i1_wr_thr1 <= (cfpscr_i0_wr_thr1 & cfpscr_i1_wr_thr1)
    _cfpscr_new_excp_thr0_i0_52 = (((~cfpscr_thr0_l2[28]) & cfpscr_thr0_din_i0_28_28) | ((~cfpscr_thr0_l2[27]) & cfpscr_thr0_din_i0_27_27))
    _cfpscr_new_excp_thr0_i0_53 = ((_cfpscr_new_excp_thr0_i0_52 | ((~cfpscr_thr0_l2[26]) & cfpscr_thr0_din_i0_26_26)) | ((~cfpscr_thr0_l2[25]) & cfpscr_thr0_din_i0_25_25))
    _cfpscr_new_excp_thr0_i0_54 = ((_cfpscr_new_excp_thr0_i0_53 | ((~cfpscr_thr0_l2[24]) & cfpscr_thr0_din_i0_24_24)) | ((~cfpscr_thr0_l2[23]) & cfpscr_thr0_din_i0_23_23))
    _cfpscr_new_excp_thr0_i0_55 = ((_cfpscr_new_excp_thr0_i0_54 | ((~cfpscr_thr0_l2[22]) & cfpscr_thr0_din_i0_22_22)) | ((~cfpscr_thr0_l2[21]) & cfpscr_thr0_din_i0_21_21))
    _cfpscr_new_excp_thr0_i0_56 = ((_cfpscr_new_excp_thr0_i0_55 | ((~cfpscr_thr0_l2[20]) & cfpscr_thr0_din_i0_20_20)) | ((~cfpscr_thr0_l2[19]) & cfpscr_thr0_din_i0_19_19))
    _cfpscr_new_excp_thr0_i0_57 = ((_cfpscr_new_excp_thr0_i0_56 | ((~cfpscr_thr0_l2[10]) & cfpscr_thr0_din_i0_10_10)) | ((~cfpscr_thr0_l2[9]) & cfpscr_thr0_din_i0_9_9))
    cfpscr_new_excp_thr0_i0 <= (_cfpscr_new_excp_thr0_i0_57 | ((~cfpscr_thr0_l2[8]) & cfpscr_thr0_din_i0_8_8))
    upd_i0_fprf_hold_47_thr1 <= (upd_i0_compare_thr1 | upd_i0_fprf_hold_thr1)
    upd_i1_fprf_hold_47_thr1 <= (upd_i1_compare_thr1 | upd_i1_fprf_hold_thr1)
    _cfpscr_new_excp_thr1_58 = (((~cfpscr_thr1_l2[28]) & cfpscr_thr1_din_28_28) | ((~cfpscr_thr1_l2[27]) & cfpscr_thr1_din_27_27))
    _cfpscr_new_excp_thr1_59 = ((_cfpscr_new_excp_thr1_58 | ((~cfpscr_thr1_l2[26]) & cfpscr_thr1_din_26_26)) | ((~cfpscr_thr1_l2[25]) & cfpscr_thr1_din_25_25))
    _cfpscr_new_excp_thr1_60 = ((_cfpscr_new_excp_thr1_59 | ((~cfpscr_thr1_l2[24]) & cfpscr_thr1_din_24_24)) | ((~cfpscr_thr1_l2[23]) & cfpscr_thr1_din_23_23))
    _cfpscr_new_excp_thr1_61 = ((_cfpscr_new_excp_thr1_60 | ((~cfpscr_thr1_l2[22]) & cfpscr_thr1_din_22_22)) | ((~cfpscr_thr1_l2[21]) & cfpscr_thr1_din_21_21))
    _cfpscr_new_excp_thr1_62 = ((_cfpscr_new_excp_thr1_61 | ((~cfpscr_thr1_l2[20]) & cfpscr_thr1_din_20_20)) | ((~cfpscr_thr1_l2[19]) & cfpscr_thr1_din_19_19))
    _cfpscr_new_excp_thr1_63 = ((_cfpscr_new_excp_thr1_62 | ((~cfpscr_thr1_l2[10]) & cfpscr_thr1_din_10_10)) | ((~cfpscr_thr1_l2[9]) & cfpscr_thr1_din_9_9))
    cfpscr_new_excp_thr1 <= (_cfpscr_new_excp_thr1_63 | ((~cfpscr_thr1_l2[8]) & cfpscr_thr1_din_8_8))
    _cfpscr_new_excp_thr1_i0_64 = (((~cfpscr_thr1_l2[28]) & cfpscr_thr1_din_i0_28_28) | ((~cfpscr_thr1_l2[27]) & cfpscr_thr1_din_i0_27_27))
    _cfpscr_new_excp_thr1_i0_65 = ((_cfpscr_new_excp_thr1_i0_64 | ((~cfpscr_thr1_l2[26]) & cfpscr_thr1_din_i0_26_26)) | ((~cfpscr_thr1_l2[25]) & cfpscr_thr1_din_i0_25_25))
    _cfpscr_new_excp_thr1_i0_66 = ((_cfpscr_new_excp_thr1_i0_65 | ((~cfpscr_thr1_l2[24]) & cfpscr_thr1_din_i0_24_24)) | ((~cfpscr_thr1_l2[23]) & cfpscr_thr1_din_i0_23_23))
    _cfpscr_new_excp_thr1_i0_67 = ((_cfpscr_new_excp_thr1_i0_66 | ((~cfpscr_thr1_l2[22]) & cfpscr_thr1_din_i0_22_22)) | ((~cfpscr_thr1_l2[21]) & cfpscr_thr1_din_i0_21_21))
    _cfpscr_new_excp_thr1_i0_68 = ((_cfpscr_new_excp_thr1_i0_67 | ((~cfpscr_thr1_l2[20]) & cfpscr_thr1_din_i0_20_20)) | ((~cfpscr_thr1_l2[19]) & cfpscr_thr1_din_i0_19_19))
    _cfpscr_new_excp_thr1_i0_69 = ((_cfpscr_new_excp_thr1_i0_68 | ((~cfpscr_thr1_l2[10]) & cfpscr_thr1_din_i0_10_10)) | ((~cfpscr_thr1_l2[9]) & cfpscr_thr1_din_i0_9_9))
    cfpscr_new_excp_thr1_i0 <= (_cfpscr_new_excp_thr1_i0_69 | ((~cfpscr_thr1_l2[8]) & cfpscr_thr1_din_i0_8_8))
    upd_i0_thr0 <= re0_2_thr0
    upd_i1_thr0 <= re1_2_thr0
    ex5_ctl_si <= cat(ex5_ctl_so[23..0], f_scr_si)
    ex6_ctl_si <= cat(ex6_ctl_so[23..0], ex5_ctl_so[24])
    ex7_ctl_si <= cat(ex7_ctl_so[23..0], ex6_ctl_so[24])
    ex8_ctl_si <= cat(ex8_ctl_so[2..0], ex7_ctl_so[24])
    ex7_flag_si <= cat(ex7_flag_so[25..0], ex8_ctl_so[3])
    ex7_mvdat_si <= cat(ex7_mvdat_so[34..0], ex7_flag_so[26])
    fpscr_th0_si <= cat(fpscr_th0_so[26..0], ex7_mvdat_so[35])
    fpscr_th1_si <= cat(fpscr_th1_so[26..0], fpscr_th0_so[27])
    fpscr_th2_si <= cat(fpscr_th2_so[26..0], fpscr_th1_so[27])
    fpscr_th3_si <= cat(fpscr_th3_so[26..0], fpscr_th2_so[27])
    ex8_crf_si <= cat(ex8_crf_so[2..0], fpscr_th3_so[27])
    act_si <= cat(act_so[12..0], ex8_crf_so[3])
    f_scr_so <= act_so[13]
    fpscr_th2_so <= lit(0, width: 28)
    fpscr_th3_so <= lit(0, width: 28)
    cfpscr_thr1_si <= lit(0, width: 36)
    cfpscr_thr0_si <= lit(0, width: 36)
    cadd_thr1_si <= lit(0, width: 4)
    cadd_si <= lit(0, width: 4)
    fpscr_dfp_th2 <= lit(0, width: 4)
    fpscr_dfp_th3 <= lit(0, width: 4)
    fpscr_th2 <= lit(0, width: 24)
    fpscr_th3 <= lit(0, width: 24)
    _unused_stuff_70 = (((reduce_or(f_nrm_ex6_fpscr_wr_dat[7..0]) | ex7_mtfsbx) | lit(0, width: 1)) | lit(0, width: 1))
    _unused_stuff_71 = (_unused_stuff_70 | ((ex7_mrg[3] & (~ex7_mv_sel_11_11)) | (ex7_mv_data_11_8[3] & ex7_mv_sel_11_11)))
    _unused_stuff_72 = ((((_unused_stuff_71 | lit(0, width: 1)) | lit(0, width: 1)) | lit(0, width: 1)) | ((ex7_bit_data[2] & (~ex7_mtfsf)) | (ex7_fpscr_wr_dat[30] & ex7_mtfsf)))
    _unused_stuff_73 = ((_unused_stuff_72 | ((ex7_bit_data[1] & (~ex7_mtfsf)) | (ex7_fpscr_wr_dat[29] & ex7_mtfsf))) | lit(0, width: 1))
    unused_stuff <= (_unused_stuff_73 | lit(0, width: 1))
    act_lat_act <= lit(1, width: 1)
    act_lat_d_mode <= lit(1, width: 1)
    act_lat_delay_lclkr <= delay_lclkr[1]
    act_lat_mpw1_b <= mpw1_b[1]
    act_lat_mpw2_b <= mpw2_b[0]
    act_lat_din <= cat(
      act_spare_unused_3_3, act_spare_unused_2_2, ex3_act, ex4_act, ex5_act, ex6_act_din, ex6_th0_act,
      ex6_th1_act, ex6_th2_act, ex6_th3_act, ex6_scr_upd_move, ex6_scr_upd_pipe, act_spare_unused_1_1,
      act_spare_unused_0_0
    )
    ex7_upd_pipe <= act_lat_dout[2]
    ex7_scr_upd_move <= act_lat_dout[3]
    ex7_th3_act_wocan <= act_lat_dout[4]
    ex7_th2_act_wocan <= act_lat_dout[5]
    ex7_th1_act_wocan <= act_lat_dout[6]
    ex7_th0_act_wocan <= act_lat_dout[7]
    ex7_act <= act_lat_dout[8]
    ex6_act_q <= act_lat_dout[9]
    ex5_act <= act_lat_dout[10]
    ex4_act <= act_lat_dout[11]
    ex5_ctl_lat_act <= lit(1, width: 1)
    ex5_ctl_lat_d_mode <= lit(1, width: 1)
    ex5_ctl_lat_delay_lclkr <= delay_lclkr[3]
    ex5_ctl_lat_mpw1_b <= mpw1_b[3]
    ex5_ctl_lat_mpw2_b <= mpw2_b[1]
    ex5_ctl_lat_din <= cat(
      ex4_thread, ex4_fpscr_bit_data, ex4_fpscr_bit_mask, ex4_fpscr_nib_mask, ex4_mcrfs, ex4_mtfsf,
      ex4_mtfsfi, ex4_mtfsbx
    )
    ex5_mtfsbx <= ex5_ctl_lat_dout[0]
    ex5_mtfsfi <= ex5_ctl_lat_dout[1]
    ex5_mtfsf <= ex5_ctl_lat_dout[2]
    ex5_mcrfs <= ex5_ctl_lat_dout[3]
    ex5_nib_mask <= ex5_ctl_lat_dout[12..4]
    ex5_bit_mask <= ex5_ctl_lat_dout[16..13]
    ex5_bit_data <= ex5_ctl_lat_dout[20..17]
    ex5_thread <= ex5_ctl_lat_dout[24..21]
    ex6_ctl_lat_act <= lit(1, width: 1)
    ex6_ctl_lat_d_mode <= lit(1, width: 1)
    ex6_ctl_lat_delay_lclkr <= delay_lclkr[2]
    ex6_ctl_lat_mpw1_b <= mpw1_b[2]
    ex6_ctl_lat_mpw2_b <= mpw2_b[0]
    ex6_ctl_lat_din <= cat(
      ex5_thread, ex5_bit_data, ex5_bit_mask, ex5_nib_mask, ex5_mcrfs, ex5_mtfsf, ex5_mtfsfi,
      ex5_mtfsbx
    )
    ex6_mtfsbx <= ex6_ctl_lat_dout[0]
    ex6_mtfsfi <= ex6_ctl_lat_dout[1]
    ex6_mtfsf <= ex6_ctl_lat_dout[2]
    ex6_mcrfs <= ex6_ctl_lat_dout[3]
    ex6_nib_mask <= ex6_ctl_lat_dout[12..4]
    ex6_bit_mask <= ex6_ctl_lat_dout[16..13]
    ex6_bit_data <= ex6_ctl_lat_dout[20..17]
    ex6_thread_q <= ex6_ctl_lat_dout[24..21]
    ex7_ctl_lat_act <= lit(1, width: 1)
    ex7_ctl_lat_d_mode <= lit(1, width: 1)
    ex7_ctl_lat_delay_lclkr <= delay_lclkr[1]
    ex7_ctl_lat_mpw1_b <= mpw1_b[1]
    ex7_ctl_lat_mpw2_b <= mpw2_b[0]
    ex7_ctl_lat_din <= cat(
      ex6_thread, ex6_bit_data, ex6_bit_mask, ex6_nib_mask, ex6_mcrfs, ex6_mtfsf, ex6_mtfsfi,
      ex6_mtfsbx
    )
    ex7_mtfsbx <= ex7_ctl_lat_dout[0]
    ex7_mtfsfi <= ex7_ctl_lat_dout[1]
    ex7_mtfsf <= ex7_ctl_lat_dout[2]
    ex7_mcrfs <= ex7_ctl_lat_dout[3]
    ex7_nib_mask <= ex7_ctl_lat_dout[12..4]
    ex7_bit_mask <= ex7_ctl_lat_dout[16..13]
    ex7_bit_data <= ex7_ctl_lat_dout[20..17]
    ex7_thread <= ex7_ctl_lat_dout[24..21]
    ex8_ctl_lat_act <= lit(1, width: 1)
    ex8_ctl_lat_d_mode <= lit(1, width: 1)
    ex8_ctl_lat_delay_lclkr <= delay_lclkr[0]
    ex8_ctl_lat_mpw1_b <= mpw1_b[0]
    ex8_ctl_lat_mpw2_b <= mpw2_b[0]
    ex8_thread <= ex8_ctl_lat_dout
    ex7_flag_lat_act <= lit(1, width: 1)
    ex7_flag_lat_d_mode <= lit(1, width: 1)
    ex7_flag_lat_delay_lclkr <= delay_lclkr[1]
    ex7_flag_lat_mpw1_b <= mpw1_b[1]
    ex7_flag_lat_mpw2_b <= mpw2_b[0]
    ex7_flag_lat_din <= cat(
      ex6_flag_vxsnan, ex6_flag_vxisi, ex6_flag_vxidi, ex6_flag_vxzdz, ex6_flag_vximz, ex6_flag_vxvc,
      ex6_flag_vxsqrt, ex6_flag_vxcvi, ex6_flag_zx, ex6_fprf_spec, ex6_compare, ex6_fprf_pipe_v,
      ex6_fprf_hold, ex6_fi_spec, ex6_fi_pipe_v, ex6_fr_spec, ex6_fr_pipe_v, ex6_ox_spec,
      ex6_ox_pipe_v, ex6_ux_spec, ex6_ux_pipe_v, ex6_divsqrt_flag_fpscr_nan, ex6_divsqrt_v
    )
    ex7_divsqrt_v <= ex7_flag_lat_dout[0]
    ex7_divsqrt_flag_fpscr_nan <= ex7_flag_lat_dout[1]
    ex7_ux_pipe_v <= ex7_flag_lat_dout[2]
    ex7_ux_spec <= ex7_flag_lat_dout[3]
    ex7_ox_pipe_v <= ex7_flag_lat_dout[4]
    ex7_ox_spec <= ex7_flag_lat_dout[5]
    ex7_fr_pipe_v <= ex7_flag_lat_dout[6]
    ex7_fr_spec <= ex7_flag_lat_dout[7]
    ex7_fi_pipe_v <= ex7_flag_lat_dout[8]
    ex7_fi_spec <= ex7_flag_lat_dout[9]
    ex7_fprf_hold <= ex7_flag_lat_dout[10]
    ex7_fprf_pipe_v <= ex7_flag_lat_dout[11]
    ex7_compare <= ex7_flag_lat_dout[12]
    ex7_fprf_spec <= ex7_flag_lat_dout[17..13]
    ex7_flag_zx <= ex7_flag_lat_dout[18]
    ex7_flag_vxcvi <= ex7_flag_lat_dout[19]
    ex7_flag_vxsqrt <= ex7_flag_lat_dout[20]
    ex7_flag_vxvc <= ex7_flag_lat_dout[21]
    ex7_flag_vximz <= ex7_flag_lat_dout[22]
    ex7_flag_vxzdz <= ex7_flag_lat_dout[23]
    ex7_flag_vxidi <= ex7_flag_lat_dout[24]
    ex7_flag_vxisi <= ex7_flag_lat_dout[25]
    ex7_flag_vxsnan <= ex7_flag_lat_dout[26]
    ex7_mvdat_lat_d_mode <= lit(1, width: 1)
    ex7_mvdat_lat_delay_lclkr <= delay_lclkr[1]
    ex7_mvdat_lat_mpw1_b <= mpw1_b[1]
    ex7_mvdat_lat_mpw2_b <= mpw2_b[0]
    ex7_mvdat_lat_din <= cat(f_nrm_ex6_fpscr_wr_dat_dfp, f_nrm_ex6_fpscr_wr_dat)
    ex7_fpscr_wr_dat <= ex7_mvdat_lat_dout[31..0]
    ex7_fpscr_wr_dat_dfp <= ex7_mvdat_lat_dout[35..32]
    fpscr_th0_lat_d_mode <= lit(1, width: 1)
    fpscr_th0_lat_delay_lclkr <= delay_lclkr[0]
    fpscr_th0_lat_mpw1_b <= mpw1_b[0]
    fpscr_th0_lat_mpw2_b <= mpw2_b[0]
    fpscr_th0_lat_din <= cat(ex7_fpscr_dfp_din, ex7_fpscr_din)
    fpscr_th0 <= fpscr_th0_lat_dout[23..0]
    fpscr_dfp_th0 <= fpscr_th0_lat_dout[27..24]
    fpscr_th1_lat_d_mode <= lit(1, width: 1)
    fpscr_th1_lat_delay_lclkr <= delay_lclkr[0]
    fpscr_th1_lat_mpw1_b <= mpw1_b[0]
    fpscr_th1_lat_mpw2_b <= mpw2_b[0]
    fpscr_th1_lat_din <= cat(ex7_fpscr_dfp_din, ex7_fpscr_din)
    fpscr_th1 <= fpscr_th1_lat_dout[23..0]
    fpscr_dfp_th1 <= fpscr_th1_lat_dout[27..24]
    ex8_crf_lat_d_mode <= lit(1, width: 1)
    ex8_crf_lat_delay_lclkr <= delay_lclkr[0]
    ex8_crf_lat_mpw1_b <= mpw1_b[0]
    ex8_crf_lat_mpw2_b <= mpw2_b[0]
    ex8_cr_fld <= ex8_crf_lat_dout
    oscr_hscr_arr_thr1_hfpscr_thr0_lat_act <= lit(1, width: 1)
    oscr_hscr_arr_thr1_hfpscr_thr0_lat_d_mode <= lit(1, width: 1)
    oscr_hscr_arr_thr1_hfpscr_thr0_lat_delay_lclkr <= delay_lclkr[0]
    oscr_hscr_arr_thr1_hfpscr_thr0_lat_mpw1_b <= mpw1_b[0]
    oscr_hscr_arr_thr1_hfpscr_thr0_lat_mpw2_b <= mpw2_b[0]
    oscr_hscr_arr_thr1_hfpscr_thr0_lat_din <= cat(hfpscr_thr0_din, fread0_thr0, fread1_thr0)
    fread1_thr0_q <= oscr_hscr_arr_thr1_hfpscr_thr0_lat_dout[31..0]
    fread0_thr0_q <= oscr_hscr_arr_thr1_hfpscr_thr0_lat_dout[63..32]
    hfpscr_thr0_q <= oscr_hscr_arr_thr1_hfpscr_thr0_lat_dout[831..64]
    cfpscr_thr0_lat_act <= lit(1, width: 1)
    cfpscr_thr0_lat_d_mode <= lit(1, width: 1)
    cfpscr_thr0_lat_delay_lclkr <= delay_lclkr[0]
    cfpscr_thr0_lat_mpw1_b <= mpw1_b[0]
    cfpscr_thr0_lat_mpw2_b <= mpw2_b[0]
    cfpscr_thr0_l2 <= cfpscr_thr0_lat_dout
    cadd_lat_thr0_act <= lit(1, width: 1)
    cadd_lat_thr0_d_mode <= lit(1, width: 1)
    cadd_lat_thr0_delay_lclkr <= delay_lclkr[0]
    cadd_lat_thr0_mpw1_b <= mpw1_b[0]
    cadd_lat_thr0_mpw2_b <= mpw2_b[0]
    cadd_lat_thr0_din <= cat(re0_thr0, re1_thr0, re0_2_thr0, re1_2_thr0)
    re1_2_thr0 <= cadd_lat_thr0_dout[2]
    re0_2_thr0 <= cadd_lat_thr0_dout[3]
    ex6_thread_0_0 <= (ex6_thread_q[0] & (~ex6_divsqrt_v))
    ex6_thread_1_1 <= (ex6_thread_q[1] & (~ex6_divsqrt_v))
    ex6_thread_2_2 <= ((ex6_thread_q[2] & (~ex6_divsqrt_v)) | ex6_divsqrt_v_tid[0])
    ex6_thread_3_3 <= ((ex6_thread_q[3] & (~ex6_divsqrt_v)) | ex6_divsqrt_v_tid[1])
    ex6_thread <= cat(ex6_thread_3_3, ex6_thread_2_2, ex6_thread_1_1, ex6_thread_0_0)
    ex6_fprf_spec_0_0 <= ((~f_pic_ex6_fprf_spec_b[0]) & (~ex6_divsqrt_v))
    ex6_fprf_spec_1_1 <= ((~f_pic_ex6_fprf_spec_b[1]) & (~ex6_divsqrt_v))
    ex6_fprf_spec_2_2 <= ((~f_pic_ex6_fprf_spec_b[2]) & (~ex6_divsqrt_v))
    ex6_fprf_spec_3_3 <= ((~f_pic_ex6_fprf_spec_b[3]) & (~ex6_divsqrt_v))
    ex6_fprf_spec_4_4 <= ((~f_pic_ex6_fprf_spec_b[4]) & (~ex6_divsqrt_v))
    ex6_fprf_spec <= cat(
      ex6_fprf_spec_4_4, ex6_fprf_spec_3_3, ex6_fprf_spec_2_2, ex6_fprf_spec_1_1, ex6_fprf_spec_0_0
    )
    ex7_mv_data_3_0 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[3..0] & ex7_mtfsf.replicate(4)))
    ex7_mv_data_7_4 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[7..4] & ex7_mtfsf.replicate(4)))
    ex7_mv_data_11_8 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[11..8] & ex7_mtfsf.replicate(4)))
    ex7_mv_data_15_12 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[15..12] & ex7_mtfsf.replicate(4)))
    ex7_mv_data_19_16 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[19..16] & ex7_mtfsf.replicate(4)))
    ex7_mv_data_23_20 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[23..20] & ex7_mtfsf.replicate(4)))
    ex7_mv_data_27_24 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[27..24] & ex7_mtfsf.replicate(4)))
    ex7_mv_data_31_28 <= ((ex7_bit_data & (~ex7_mtfsf).replicate(4)) | (ex7_fpscr_wr_dat[31..28] & ex7_mtfsf.replicate(4)))
    ex7_mv_data <= cat(
      ex7_mv_data_31_28, ex7_mv_data_27_24, ex7_mv_data_23_20, ex7_mv_data_19_16, ex7_mv_data_15_12,
      ex7_mv_data_11_8, ex7_mv_data_7_4, ex7_mv_data_3_0
    )
    ex7_mv_sel_dfp_0_0 <= (ex7_bit_mask[0] & ex7_nib_mask[0])
    ex7_mv_sel_dfp_1_1 <= (ex7_bit_mask[1] & ex7_nib_mask[0])
    ex7_mv_sel_dfp_2_2 <= (ex7_bit_mask[2] & ex7_nib_mask[0])
    ex7_mv_sel_dfp_3_3 <= (ex7_bit_mask[3] & ex7_nib_mask[0])
    ex7_mv_sel_dfp <= cat(ex7_mv_sel_dfp_3_3, ex7_mv_sel_dfp_2_2, ex7_mv_sel_dfp_1_1, ex7_mv_sel_dfp_0_0)
    ex7_mv_sel_0_0 <= ((ex7_bit_mask[0] & ex7_nib_mask[1]) & (~ex7_mcrfs))
    ex7_mv_sel_1_1 <= ((ex7_bit_mask[1] & ex7_nib_mask[1]) & (~ex7_mcrfs))
    ex7_mv_sel_2_2 <= ((ex7_bit_mask[2] & ex7_nib_mask[1]) & (~ex7_mcrfs))
    ex7_mv_sel_3_3 <= ((ex7_bit_mask[3] & ex7_nib_mask[1]) & (~ex7_mcrfs))
    ex7_mv_sel_4_4 <= ((ex7_bit_mask[0] & ex7_nib_mask[2]) & (~ex7_mcrfs))
    ex7_mv_sel_5_5 <= ((ex7_bit_mask[1] & ex7_nib_mask[2]) & (~ex7_mcrfs))
    ex7_mv_sel_6_6 <= ((ex7_bit_mask[2] & ex7_nib_mask[2]) & (~ex7_mcrfs))
    ex7_mv_sel_7_7 <= ((ex7_bit_mask[3] & ex7_nib_mask[2]) & (~ex7_mcrfs))
    ex7_mv_sel_8_8 <= (ex7_bit_mask[0] & ex7_nib_mask[3])
    ex7_mv_sel_9_9 <= (ex7_bit_mask[1] & ex7_nib_mask[3])
    ex7_mv_sel_10_10 <= (ex7_bit_mask[2] & ex7_nib_mask[3])
    ex7_mv_sel_11_11 <= ((ex7_bit_mask[3] & ex7_nib_mask[3]) & (~ex7_mcrfs))
    ex7_mv_sel_12_12 <= ((ex7_bit_mask[0] & ex7_nib_mask[4]) & (~ex7_mcrfs))
    ex7_mv_sel_13_13 <= ((ex7_bit_mask[1] & ex7_nib_mask[4]) & (~ex7_mcrfs))
    ex7_mv_sel_14_14 <= ((ex7_bit_mask[2] & ex7_nib_mask[4]) & (~ex7_mcrfs))
    ex7_mv_sel_15_15 <= ((ex7_bit_mask[3] & ex7_nib_mask[4]) & (~ex7_mcrfs))
    ex7_mv_sel_16_16 <= ((ex7_bit_mask[0] & ex7_nib_mask[5]) & (~ex7_mcrfs))
    ex7_mv_sel_17_17 <= ((ex7_bit_mask[1] & ex7_nib_mask[5]) & (~ex7_mcrfs))
    ex7_mv_sel_18_18 <= ((ex7_bit_mask[2] & ex7_nib_mask[5]) & (~ex7_mcrfs))
    ex7_mv_sel_19_19 <= (ex7_bit_mask[3] & ex7_nib_mask[5])
    ex7_mv_sel_20_20 <= (ex7_bit_mask[0] & ex7_nib_mask[6])
    ex7_mv_sel_21_21 <= (ex7_bit_mask[1] & ex7_nib_mask[6])
    ex7_mv_sel_22_22 <= (ex7_bit_mask[2] & ex7_nib_mask[6])
    ex7_mv_sel_23_23 <= (ex7_bit_mask[3] & ex7_nib_mask[6])
    ex7_mv_sel_24_24 <= (ex7_bit_mask[0] & ex7_nib_mask[7])
    ex7_mv_sel_25_25 <= (ex7_bit_mask[1] & ex7_nib_mask[7])
    ex7_mv_sel_26_26 <= (ex7_bit_mask[2] & ex7_nib_mask[7])
    ex7_mv_sel_27_27 <= (ex7_bit_mask[3] & ex7_nib_mask[7])
    ex7_mv_sel_28_28 <= (ex7_bit_mask[0] & ex7_nib_mask[8])
    ex7_mv_sel_31_31 <= (ex7_bit_mask[3] & ex7_nib_mask[8])
    ex7_mv_sel <= cat(
      ex7_mv_sel_31_31, lit(0, width: 1), lit(0, width: 1), ex7_mv_sel_28_28, ex7_mv_sel_27_27,
      ex7_mv_sel_26_26, ex7_mv_sel_25_25, ex7_mv_sel_24_24, ex7_mv_sel_23_23, ex7_mv_sel_22_22,
      ex7_mv_sel_21_21, ex7_mv_sel_20_20, ex7_mv_sel_19_19, ex7_mv_sel_18_18, ex7_mv_sel_17_17,
      ex7_mv_sel_16_16, ex7_mv_sel_15_15, ex7_mv_sel_14_14, ex7_mv_sel_13_13, ex7_mv_sel_12_12,
      ex7_mv_sel_11_11, ex7_mv_sel_10_10, ex7_mv_sel_9_9, ex7_mv_sel_8_8, ex7_mv_sel_7_7,
      ex7_mv_sel_6_6, ex7_mv_sel_5_5, ex7_mv_sel_4_4, ex7_mv_sel_3_3, ex7_mv_sel_2_2, ex7_mv_sel_1_1,
      ex7_mv_sel_0_0
    )
    _ex7_fpscr_move_7_0_74 = cat(
      ex7_mv_sel_7_7, ex7_mv_sel_6_6, ex7_mv_sel_5_5, ex7_mv_sel_4_4, ex7_mv_sel_3_3, ex7_mv_sel_2_2,
      ex7_mv_sel_1_1, ex7_mv_sel_0_0
    )
    ex7_fpscr_move_7_0 <= ((cfpscr_thrx_cr[7..0] & (~_ex7_fpscr_move_7_0_74)) | (cat(ex7_mv_data_7_4, ex7_mv_data_3_0) & _ex7_fpscr_move_7_0_74))
    _ex7_fpscr_move_28_8_75 = cat(
      ex7_mv_sel_28_28, ex7_mv_sel_27_27, ex7_mv_sel_26_26, ex7_mv_sel_25_25, ex7_mv_sel_24_24,
      ex7_mv_sel_23_23, ex7_mv_sel_22_22, ex7_mv_sel_21_21, ex7_mv_sel_20_20, ex7_mv_sel_19_19,
      ex7_mv_sel_18_18, ex7_mv_sel_17_17, ex7_mv_sel_16_16, ex7_mv_sel_15_15, ex7_mv_sel_14_14,
      ex7_mv_sel_13_13, ex7_mv_sel_12_12, ex7_mv_sel_11_11, ex7_mv_sel_10_10, ex7_mv_sel_9_9,
      ex7_mv_sel_8_8
    )
    _ex7_fpscr_move_28_8_76 = cat(
      ((ex7_bit_data[0] & (~ex7_mtfsf)) | (ex7_fpscr_wr_dat[28] & ex7_mtfsf)), ex7_mv_data_27_24,
      ex7_mv_data_23_20, ex7_mv_data_19_16, ex7_mv_data_15_12, ex7_mv_data_11_8
    )
    ex7_fpscr_move_28_8 <= ((ex7_mrg[20..0] & (~_ex7_fpscr_move_28_8_75)) | (_ex7_fpscr_move_28_8_76 & _ex7_fpscr_move_28_8_75))
    ex7_fpscr_move_31_31 <= ((ex7_mrg[23] & (~ex7_mv_sel_31_31)) | (((ex7_bit_data[3] & (~ex7_mtfsf)) | (ex7_fpscr_wr_dat[31] & ex7_mtfsf)) & ex7_mv_sel_31_31))
    ex7_fpscr_move <= cat(
      ex7_fpscr_move_31_31, lit(0, width: 1), lit(0, width: 1), ex7_fpscr_move_28_8,
      ex7_fpscr_move_7_0
    )
    ex7_fprf_pipe_0_0 <= (f_rnd_ex7_flag_inf | ex7_divsqrt_flag_fpscr_nan)
    ex7_fprf_pipe_1_1 <= (f_rnd_ex7_flag_zer & (~ex7_divsqrt_flag_fpscr_nan))
    ex7_fprf_pipe_2_2 <= (((~f_rnd_ex7_flag_sgn) & (~f_rnd_ex7_flag_zer)) & (~ex7_divsqrt_flag_fpscr_nan))
    ex7_fprf_pipe_3_3 <= ((f_rnd_ex7_flag_sgn & (~f_rnd_ex7_flag_zer)) & (~ex7_divsqrt_flag_fpscr_nan))
    ex7_fprf_pipe_4_4 <= (((f_rnd_ex7_flag_sgn & f_rnd_ex7_flag_zer) | (f_rnd_ex7_flag_den & (~f_rnd_ex7_flag_zer))) | ex7_divsqrt_flag_fpscr_nan)
    ex7_fprf_pipe <= cat(
      ex7_fprf_pipe_4_4, ex7_fprf_pipe_3_3, ex7_fprf_pipe_2_2, ex7_fprf_pipe_1_1, ex7_fprf_pipe_0_0
    )
    ex7_fpscr_pipe_0_0 <= (ex7_mrg[0] | ex7_flag_vxcvi)
    ex7_fpscr_pipe_1_1 <= (ex7_mrg[1] | ex7_flag_vxsqrt)
    ex7_fpscr_pipe_2_2 <= ex7_mrg[2]
    ex7_fpscr_pipe_4_4 <= (((ex7_mrg[4] & ex7_fprf_hold) | ex7_fprf_spec[0]) | (ex7_fprf_pipe_v & ex7_fprf_pipe_0_0))
    ex7_fpscr_pipe_5_5 <= (((ex7_mrg[5] & ex7_fprf_hold) | ex7_fprf_spec[1]) | (ex7_fprf_pipe_v & ex7_fprf_pipe_1_1))
    ex7_fpscr_pipe_6_6 <= (((ex7_mrg[6] & ex7_fprf_hold) | ex7_fprf_spec[2]) | (ex7_fprf_pipe_v & ex7_fprf_pipe_2_2))
    ex7_fpscr_pipe_7_7 <= (((ex7_mrg[7] & ex7_fprf_hold) | ex7_fprf_spec[3]) | (ex7_fprf_pipe_v & ex7_fprf_pipe_3_3))
    _ex7_fpscr_pipe_8_8_77 = (((ex7_mrg[8] & ex7_fprf_hold) | (ex7_mrg[8] & (ex7_compare & (~ex7_divsqrt_v)))) | ex7_fprf_spec[4])
    ex7_fpscr_pipe_8_8 <= (_ex7_fpscr_pipe_8_8_77 | (ex7_fprf_pipe_v & ex7_fprf_pipe_4_4))
    ex7_fpscr_pipe_9_9 <= (((ex7_mrg[9] & ex7_compare) | ex7_fi_spec) | (ex7_fi_pipe_v & f_rnd_ex7_flag_fi))
    ex7_fpscr_pipe_10_10 <= (((ex7_mrg[10] & ex7_compare) | ex7_fr_spec) | (ex7_fr_pipe_v & f_rnd_ex7_flag_up))
    ex7_fpscr_pipe_11_11 <= (ex7_mrg[11] | ex7_flag_vxvc)
    ex7_fpscr_pipe_12_12 <= (ex7_mrg[12] | ex7_flag_vximz)
    ex7_fpscr_pipe_13_13 <= (ex7_mrg[13] | ex7_flag_vxzdz)
    ex7_fpscr_pipe_14_14 <= (ex7_mrg[14] | ex7_flag_vxidi)
    ex7_fpscr_pipe_15_15 <= (ex7_mrg[15] | ex7_flag_vxisi)
    ex7_fpscr_pipe_16_16 <= (ex7_mrg[16] | ex7_flag_vxsnan)
    ex7_fpscr_pipe_17_17 <= ((ex7_mrg[17] | ex7_fi_spec) | (ex7_fi_pipe_v & f_rnd_ex7_flag_fi))
    ex7_fpscr_pipe_18_18 <= (ex7_mrg[18] | ex7_flag_zx)
    ex7_fpscr_pipe_19_19 <= ((ex7_mrg[19] | ex7_ux_spec) | (ex7_ux_pipe_v & f_rnd_ex7_flag_ux))
    ex7_fpscr_pipe_20_20 <= ((ex7_mrg[20] | ex7_ox_spec) | (ex7_ox_pipe_v & f_rnd_ex7_flag_ox))
    ex7_fpscr_pipe_23_23 <= ex7_mrg[23]
    ex7_fpscr_pipe <= cat(
      ex7_fpscr_pipe_23_23, lit(0, width: 1), lit(0, width: 1), ex7_fpscr_pipe_20_20,
      ex7_fpscr_pipe_19_19, ex7_fpscr_pipe_18_18, ex7_fpscr_pipe_17_17, ex7_fpscr_pipe_16_16,
      ex7_fpscr_pipe_15_15, ex7_fpscr_pipe_14_14, ex7_fpscr_pipe_13_13, ex7_fpscr_pipe_12_12,
      ex7_fpscr_pipe_11_11, ex7_fpscr_pipe_10_10, ex7_fpscr_pipe_9_9, ex7_fpscr_pipe_8_8,
      ex7_fpscr_pipe_7_7, ex7_fpscr_pipe_6_6, ex7_fpscr_pipe_5_5, ex7_fpscr_pipe_4_4,
      lit(0, width: 1), ex7_fpscr_pipe_2_2, ex7_fpscr_pipe_1_1, ex7_fpscr_pipe_0_0
    )
    ex7_fpscr_dfp_din_0_0 <= ((ex7_fpscr_move_dfp[0] & ex7_upd_move) | (ex7_fpscr_pipe_dfp[0] & ex7_upd_pipe))
    ex7_fpscr_dfp_din_1_1 <= ((ex7_fpscr_move_dfp[1] & ex7_upd_move) | (ex7_fpscr_pipe_dfp[1] & ex7_upd_pipe))
    ex7_fpscr_dfp_din_2_2 <= ((ex7_fpscr_move_dfp[2] & ex7_upd_move) | (ex7_fpscr_pipe_dfp[2] & ex7_upd_pipe))
    ex7_fpscr_dfp_din_3_3 <= ((ex7_fpscr_move_dfp[3] & ex7_upd_move) | (ex7_fpscr_pipe_dfp[3] & ex7_upd_pipe))
    ex7_fpscr_dfp_din <= cat(ex7_fpscr_dfp_din_3_3, ex7_fpscr_dfp_din_2_2, ex7_fpscr_dfp_din_1_1, ex7_fpscr_dfp_din_0_0)
    ex7_fpscr_din_0_0 <= ((((ex7_mrg[0] & (~ex7_mv_sel_8_8)) | (ex7_mv_data_11_8[0] & ex7_mv_sel_8_8)) & ex7_upd_move) | (ex7_fpscr_pipe_0_0 & ex7_upd_pipe))
    ex7_fpscr_din_1_1 <= ((((ex7_mrg[1] & (~ex7_mv_sel_9_9)) | (ex7_mv_data_11_8[1] & ex7_mv_sel_9_9)) & ex7_upd_move) | (ex7_fpscr_pipe_1_1 & ex7_upd_pipe))
    _ex7_fpscr_din_2_2_78 = (((ex7_mrg[2] & (~ex7_mv_sel_10_10)) | (ex7_mv_data_11_8[2] & ex7_mv_sel_10_10)) & ex7_upd_move)
    ex7_fpscr_din_2_2 <= (_ex7_fpscr_din_2_2_78 | (ex7_fpscr_pipe_2_2 & ex7_upd_pipe))
    _ex7_fpscr_din_4_4_79 = (((ex7_mrg[4] & (~ex7_mv_sel_12_12)) | (ex7_mv_data_15_12[0] & ex7_mv_sel_12_12)) & ex7_upd_move)
    ex7_fpscr_din_4_4 <= (_ex7_fpscr_din_4_4_79 | (ex7_fpscr_pipe_4_4 & ex7_upd_pipe))
    _ex7_fpscr_din_5_5_80 = (((ex7_mrg[5] & (~ex7_mv_sel_13_13)) | (ex7_mv_data_15_12[1] & ex7_mv_sel_13_13)) & ex7_upd_move)
    ex7_fpscr_din_5_5 <= (_ex7_fpscr_din_5_5_80 | (ex7_fpscr_pipe_5_5 & ex7_upd_pipe))
    _ex7_fpscr_din_6_6_81 = (((ex7_mrg[6] & (~ex7_mv_sel_14_14)) | (ex7_mv_data_15_12[2] & ex7_mv_sel_14_14)) & ex7_upd_move)
    ex7_fpscr_din_6_6 <= (_ex7_fpscr_din_6_6_81 | (ex7_fpscr_pipe_6_6 & ex7_upd_pipe))
    _ex7_fpscr_din_7_7_82 = (((ex7_mrg[7] & (~ex7_mv_sel_15_15)) | (ex7_mv_data_15_12[3] & ex7_mv_sel_15_15)) & ex7_upd_move)
    ex7_fpscr_din_7_7 <= (_ex7_fpscr_din_7_7_82 | (ex7_fpscr_pipe_7_7 & ex7_upd_pipe))
    _ex7_fpscr_din_8_8_83 = (((ex7_mrg[8] & (~ex7_mv_sel_16_16)) | (ex7_mv_data_19_16[0] & ex7_mv_sel_16_16)) & ex7_upd_move)
    ex7_fpscr_din_8_8 <= (_ex7_fpscr_din_8_8_83 | (ex7_fpscr_pipe_8_8 & ex7_upd_pipe))
    _ex7_fpscr_din_9_9_84 = (((ex7_mrg[9] & (~ex7_mv_sel_17_17)) | (ex7_mv_data_19_16[1] & ex7_mv_sel_17_17)) & ex7_upd_move)
    ex7_fpscr_din_9_9 <= (_ex7_fpscr_din_9_9_84 | (ex7_fpscr_pipe_9_9 & ex7_upd_pipe))
    _ex7_fpscr_din_10_10_85 = (((ex7_mrg[10] & (~ex7_mv_sel_18_18)) | (ex7_mv_data_19_16[2] & ex7_mv_sel_18_18)) & ex7_upd_move)
    ex7_fpscr_din_10_10 <= (_ex7_fpscr_din_10_10_85 | (ex7_fpscr_pipe_10_10 & ex7_upd_pipe))
    _ex7_fpscr_din_11_11_86 = (((ex7_mrg[11] & (~ex7_mv_sel_19_19)) | (ex7_mv_data_19_16[3] & ex7_mv_sel_19_19)) & ex7_upd_move)
    ex7_fpscr_din_11_11 <= (_ex7_fpscr_din_11_11_86 | (ex7_fpscr_pipe_11_11 & ex7_upd_pipe))
    _ex7_fpscr_din_12_12_87 = (((ex7_mrg[12] & (~ex7_mv_sel_20_20)) | (ex7_mv_data_23_20[0] & ex7_mv_sel_20_20)) & ex7_upd_move)
    ex7_fpscr_din_12_12 <= (_ex7_fpscr_din_12_12_87 | (ex7_fpscr_pipe_12_12 & ex7_upd_pipe))
    _ex7_fpscr_din_13_13_88 = (((ex7_mrg[13] & (~ex7_mv_sel_21_21)) | (ex7_mv_data_23_20[1] & ex7_mv_sel_21_21)) & ex7_upd_move)
    ex7_fpscr_din_13_13 <= (_ex7_fpscr_din_13_13_88 | (ex7_fpscr_pipe_13_13 & ex7_upd_pipe))
    _ex7_fpscr_din_14_14_89 = (((ex7_mrg[14] & (~ex7_mv_sel_22_22)) | (ex7_mv_data_23_20[2] & ex7_mv_sel_22_22)) & ex7_upd_move)
    ex7_fpscr_din_14_14 <= (_ex7_fpscr_din_14_14_89 | (ex7_fpscr_pipe_14_14 & ex7_upd_pipe))
    _ex7_fpscr_din_15_15_90 = (((ex7_mrg[15] & (~ex7_mv_sel_23_23)) | (ex7_mv_data_23_20[3] & ex7_mv_sel_23_23)) & ex7_upd_move)
    ex7_fpscr_din_15_15 <= (_ex7_fpscr_din_15_15_90 | (ex7_fpscr_pipe_15_15 & ex7_upd_pipe))
    _ex7_fpscr_din_16_16_91 = (((ex7_mrg[16] & (~ex7_mv_sel_24_24)) | (ex7_mv_data_27_24[0] & ex7_mv_sel_24_24)) & ex7_upd_move)
    ex7_fpscr_din_16_16 <= (_ex7_fpscr_din_16_16_91 | (ex7_fpscr_pipe_16_16 & ex7_upd_pipe))
    _ex7_fpscr_din_17_17_92 = (((ex7_mrg[17] & (~ex7_mv_sel_25_25)) | (ex7_mv_data_27_24[1] & ex7_mv_sel_25_25)) & ex7_upd_move)
    ex7_fpscr_din_17_17 <= (_ex7_fpscr_din_17_17_92 | (ex7_fpscr_pipe_17_17 & ex7_upd_pipe))
    _ex7_fpscr_din_18_18_93 = (((ex7_mrg[18] & (~ex7_mv_sel_26_26)) | (ex7_mv_data_27_24[2] & ex7_mv_sel_26_26)) & ex7_upd_move)
    ex7_fpscr_din_18_18 <= (_ex7_fpscr_din_18_18_93 | (ex7_fpscr_pipe_18_18 & ex7_upd_pipe))
    _ex7_fpscr_din_19_19_94 = (((ex7_mrg[19] & (~ex7_mv_sel_27_27)) | (ex7_mv_data_27_24[3] & ex7_mv_sel_27_27)) & ex7_upd_move)
    ex7_fpscr_din_19_19 <= (_ex7_fpscr_din_19_19_94 | (ex7_fpscr_pipe_19_19 & ex7_upd_pipe))
    _ex7_fpscr_din_20_20_95 = ((ex7_mrg[20] & (~ex7_mv_sel_28_28)) | (((ex7_bit_data[0] & (~ex7_mtfsf)) | (ex7_fpscr_wr_dat[28] & ex7_mtfsf)) & ex7_mv_sel_28_28))
    ex7_fpscr_din_20_20 <= ((_ex7_fpscr_din_20_20_95 & ex7_upd_move) | (ex7_fpscr_pipe_20_20 & ex7_upd_pipe))
    _ex7_fpscr_din_21_21_96 = ((((ex7_fpscr_din_16_16 | ex7_fpscr_din_15_15) | ex7_fpscr_din_14_14) | ex7_fpscr_din_13_13) | ex7_fpscr_din_12_12)
    ex7_fpscr_din_21_21 <= ((((_ex7_fpscr_din_21_21_96 | ex7_fpscr_din_11_11) | ex7_fpscr_din_2_2) | ex7_fpscr_din_1_1) | ex7_fpscr_din_0_0)
    ex7_fpscr_din_22_22 <= ((ex7_fpscr_din1_thr0 & ex7_thread[3]) | (ex7_fpscr_din1_thr1 & ex7_thread[2]))
    ex7_fpscr_din_23_23 <= (((ex7_fpscr_move_31_31 & ex7_upd_move) | (ex7_fpscr_pipe_23_23 & ex7_upd_pipe)) | ((ex7_new_excp & (~ex7_mtfsf)) & (~ex7_mtfsfi)))
    ex7_fpscr_din <= cat(
      ex7_fpscr_din_23_23, ex7_fpscr_din_22_22, ex7_fpscr_din_21_21, ex7_fpscr_din_20_20,
      ex7_fpscr_din_19_19, ex7_fpscr_din_18_18, ex7_fpscr_din_17_17, ex7_fpscr_din_16_16,
      ex7_fpscr_din_15_15, ex7_fpscr_din_14_14, ex7_fpscr_din_13_13, ex7_fpscr_din_12_12,
      ex7_fpscr_din_11_11, ex7_fpscr_din_10_10, ex7_fpscr_din_9_9, ex7_fpscr_din_8_8,
      ex7_fpscr_din_7_7, ex7_fpscr_din_6_6, ex7_fpscr_din_5_5, ex7_fpscr_din_4_4, lit(0, width: 1),
      ex7_fpscr_din_2_2, ex7_fpscr_din_1_1, ex7_fpscr_din_0_0
    )
    fpscr_rd_dat_7_0 <= ex6_cfpscr_thrx_cr[7..0]
    fpscr_rd_dat_31_8 <= ex6_cfpscr_thrx_cr[31..8]
    fpscr_rd_dat <= cat(fpscr_rd_dat_31_8, fpscr_rd_dat_7_0)
    ex7_hfpscr_pipe_4_4 <= (ex7_fprf_spec[0] | (ex7_fprf_pipe_v & ex7_fprf_pipe_0_0))
    ex7_hfpscr_pipe_5_5 <= (ex7_fprf_spec[1] | (ex7_fprf_pipe_v & ex7_fprf_pipe_1_1))
    ex7_hfpscr_pipe_6_6 <= (ex7_fprf_spec[2] | (ex7_fprf_pipe_v & ex7_fprf_pipe_2_2))
    ex7_hfpscr_pipe_7_7 <= (ex7_fprf_spec[3] | (ex7_fprf_pipe_v & ex7_fprf_pipe_3_3))
    ex7_hfpscr_pipe_8_8 <= (ex7_fprf_spec[4] | (ex7_fprf_pipe_v & ex7_fprf_pipe_4_4))
    ex7_hfpscr_pipe_9_9 <= (ex7_fi_spec | (ex7_fi_pipe_v & f_rnd_ex7_flag_fi))
    ex7_hfpscr_pipe_10_10 <= (ex7_fr_spec | (ex7_fr_pipe_v & f_rnd_ex7_flag_up))
    ex7_hfpscr_pipe_17_17 <= (ex7_fi_spec | (ex7_fi_pipe_v & f_rnd_ex7_flag_fi))
    ex7_hfpscr_pipe_19_19 <= (ex7_ux_spec | (ex7_ux_pipe_v & f_rnd_ex7_flag_ux))
    ex7_hfpscr_pipe_20_20 <= (ex7_ox_spec | (ex7_ox_pipe_v & f_rnd_ex7_flag_ox))
    ex7_hfpscr_pipe <= cat(
      lit(0, width: 3), ex7_hfpscr_pipe_20_20, ex7_hfpscr_pipe_19_19, ex7_flag_zx,
      ex7_hfpscr_pipe_17_17, ex7_flag_vxsnan, ex7_flag_vxisi, ex7_flag_vxidi, ex7_flag_vxzdz,
      ex7_flag_vximz, ex7_flag_vxvc, ex7_hfpscr_pipe_10_10, ex7_hfpscr_pipe_9_9, ex7_hfpscr_pipe_8_8,
      ex7_hfpscr_pipe_7_7, ex7_hfpscr_pipe_6_6, ex7_hfpscr_pipe_5_5, ex7_hfpscr_pipe_4_4,
      lit(0, width: 1), lit(0, width: 1), ex7_flag_vxsqrt, ex7_flag_vxcvi
    )
    fwrite_thr0_0_0 <= ((wa0[4..0] == lit(31, width: 5)) & we0_thr0)
    fwrite_thr0_1_1 <= ((wa0[4..0] == lit(30, width: 5)) & we0_thr0)
    fwrite_thr0_2_2 <= ((wa0[4..0] == lit(29, width: 5)) & we0_thr0)
    fwrite_thr0_3_3 <= ((wa0[4..0] == lit(28, width: 5)) & we0_thr0)
    fwrite_thr0_4_4 <= ((wa0[4..0] == lit(27, width: 5)) & we0_thr0)
    fwrite_thr0_5_5 <= ((wa0[4..0] == lit(26, width: 5)) & we0_thr0)
    fwrite_thr0_6_6 <= ((wa0[4..0] == lit(25, width: 5)) & we0_thr0)
    fwrite_thr0_7_7 <= ((wa0[4..0] == lit(24, width: 5)) & we0_thr0)
    fwrite_thr0_8_8 <= ((wa0[4..0] == lit(23, width: 5)) & we0_thr0)
    fwrite_thr0_9_9 <= ((wa0[4..0] == lit(22, width: 5)) & we0_thr0)
    fwrite_thr0_10_10 <= ((wa0[4..0] == lit(21, width: 5)) & we0_thr0)
    fwrite_thr0_11_11 <= ((wa0[4..0] == lit(20, width: 5)) & we0_thr0)
    fwrite_thr0_12_12 <= ((wa0[4..0] == lit(19, width: 5)) & we0_thr0)
    fwrite_thr0_13_13 <= ((wa0[4..0] == lit(18, width: 5)) & we0_thr0)
    fwrite_thr0_14_14 <= ((wa0[4..0] == lit(17, width: 5)) & we0_thr0)
    fwrite_thr0_15_15 <= ((wa0[4..0] == lit(16, width: 5)) & we0_thr0)
    fwrite_thr0_16_16 <= ((wa0[4..0] == lit(15, width: 5)) & we0_thr0)
    fwrite_thr0_17_17 <= ((wa0[4..0] == lit(14, width: 5)) & we0_thr0)
    fwrite_thr0_18_18 <= ((wa0[4..0] == lit(13, width: 5)) & we0_thr0)
    fwrite_thr0_19_19 <= ((wa0[4..0] == lit(12, width: 5)) & we0_thr0)
    fwrite_thr0_20_20 <= ((wa0[4..0] == lit(11, width: 5)) & we0_thr0)
    fwrite_thr0_21_21 <= ((wa0[4..0] == lit(10, width: 5)) & we0_thr0)
    fwrite_thr0_22_22 <= ((wa0[4..0] == lit(9, width: 5)) & we0_thr0)
    fwrite_thr0_23_23 <= ((wa0[4..0] == lit(8, width: 5)) & we0_thr0)
    fwrite_thr0_24_24 <= ((wa0[4..0] == lit(7, width: 5)) & we0_thr0)
    fwrite_thr0_25_25 <= ((wa0[4..0] == lit(6, width: 5)) & we0_thr0)
    fwrite_thr0_26_26 <= ((wa0[4..0] == lit(5, width: 5)) & we0_thr0)
    fwrite_thr0_27_27 <= ((wa0[4..0] == lit(4, width: 5)) & we0_thr0)
    fwrite_thr0_28_28 <= ((wa0[4..0] == lit(3, width: 5)) & we0_thr0)
    fwrite_thr0_29_29 <= ((wa0[4..0] == lit(2, width: 5)) & we0_thr0)
    fwrite_thr0_30_30 <= ((wa0[4..0] == lit(1, width: 5)) & we0_thr0)
    fwrite_thr0_31_31 <= ((wa0[4..0] == lit(0, width: 5)) & we0_thr0)
    fwrite_thr0 <= cat(
      fwrite_thr0_31_31, fwrite_thr0_30_30, fwrite_thr0_29_29, fwrite_thr0_28_28, fwrite_thr0_27_27,
      fwrite_thr0_26_26, fwrite_thr0_25_25, fwrite_thr0_24_24, fwrite_thr0_23_23, fwrite_thr0_22_22,
      fwrite_thr0_21_21, fwrite_thr0_20_20, fwrite_thr0_19_19, fwrite_thr0_18_18, fwrite_thr0_17_17,
      fwrite_thr0_16_16, fwrite_thr0_15_15, fwrite_thr0_14_14, fwrite_thr0_13_13, fwrite_thr0_12_12,
      fwrite_thr0_11_11, fwrite_thr0_10_10, fwrite_thr0_9_9, fwrite_thr0_8_8, fwrite_thr0_7_7,
      fwrite_thr0_6_6, fwrite_thr0_5_5, fwrite_thr0_4_4, fwrite_thr0_3_3, fwrite_thr0_2_2,
      fwrite_thr0_1_1, fwrite_thr0_0_0
    )
    fread0_thr0_0_0 <= ((ra0_thr0[4..0] == lit(31, width: 5)) & re0_thr0)
    fread0_thr0_1_1 <= ((ra0_thr0[4..0] == lit(30, width: 5)) & re0_thr0)
    fread0_thr0_2_2 <= ((ra0_thr0[4..0] == lit(29, width: 5)) & re0_thr0)
    fread0_thr0_3_3 <= ((ra0_thr0[4..0] == lit(28, width: 5)) & re0_thr0)
    fread0_thr0_4_4 <= ((ra0_thr0[4..0] == lit(27, width: 5)) & re0_thr0)
    fread0_thr0_5_5 <= ((ra0_thr0[4..0] == lit(26, width: 5)) & re0_thr0)
    fread0_thr0_6_6 <= ((ra0_thr0[4..0] == lit(25, width: 5)) & re0_thr0)
    fread0_thr0_7_7 <= ((ra0_thr0[4..0] == lit(24, width: 5)) & re0_thr0)
    fread0_thr0_8_8 <= ((ra0_thr0[4..0] == lit(23, width: 5)) & re0_thr0)
    fread0_thr0_9_9 <= ((ra0_thr0[4..0] == lit(22, width: 5)) & re0_thr0)
    fread0_thr0_10_10 <= ((ra0_thr0[4..0] == lit(21, width: 5)) & re0_thr0)
    fread0_thr0_11_11 <= ((ra0_thr0[4..0] == lit(20, width: 5)) & re0_thr0)
    fread0_thr0_12_12 <= ((ra0_thr0[4..0] == lit(19, width: 5)) & re0_thr0)
    fread0_thr0_13_13 <= ((ra0_thr0[4..0] == lit(18, width: 5)) & re0_thr0)
    fread0_thr0_14_14 <= ((ra0_thr0[4..0] == lit(17, width: 5)) & re0_thr0)
    fread0_thr0_15_15 <= ((ra0_thr0[4..0] == lit(16, width: 5)) & re0_thr0)
    fread0_thr0_16_16 <= ((ra0_thr0[4..0] == lit(15, width: 5)) & re0_thr0)
    fread0_thr0_17_17 <= ((ra0_thr0[4..0] == lit(14, width: 5)) & re0_thr0)
    fread0_thr0_18_18 <= ((ra0_thr0[4..0] == lit(13, width: 5)) & re0_thr0)
    fread0_thr0_19_19 <= ((ra0_thr0[4..0] == lit(12, width: 5)) & re0_thr0)
    fread0_thr0_20_20 <= ((ra0_thr0[4..0] == lit(11, width: 5)) & re0_thr0)
    fread0_thr0_21_21 <= ((ra0_thr0[4..0] == lit(10, width: 5)) & re0_thr0)
    fread0_thr0_22_22 <= ((ra0_thr0[4..0] == lit(9, width: 5)) & re0_thr0)
    fread0_thr0_23_23 <= ((ra0_thr0[4..0] == lit(8, width: 5)) & re0_thr0)
    fread0_thr0_24_24 <= ((ra0_thr0[4..0] == lit(7, width: 5)) & re0_thr0)
    fread0_thr0_25_25 <= ((ra0_thr0[4..0] == lit(6, width: 5)) & re0_thr0)
    fread0_thr0_26_26 <= ((ra0_thr0[4..0] == lit(5, width: 5)) & re0_thr0)
    fread0_thr0_27_27 <= ((ra0_thr0[4..0] == lit(4, width: 5)) & re0_thr0)
    fread0_thr0_28_28 <= ((ra0_thr0[4..0] == lit(3, width: 5)) & re0_thr0)
    fread0_thr0_29_29 <= ((ra0_thr0[4..0] == lit(2, width: 5)) & re0_thr0)
    fread0_thr0_30_30 <= ((ra0_thr0[4..0] == lit(1, width: 5)) & re0_thr0)
    fread0_thr0_31_31 <= ((ra0_thr0[4..0] == lit(0, width: 5)) & re0_thr0)
    fread0_thr0 <= cat(
      fread0_thr0_31_31, fread0_thr0_30_30, fread0_thr0_29_29, fread0_thr0_28_28, fread0_thr0_27_27,
      fread0_thr0_26_26, fread0_thr0_25_25, fread0_thr0_24_24, fread0_thr0_23_23, fread0_thr0_22_22,
      fread0_thr0_21_21, fread0_thr0_20_20, fread0_thr0_19_19, fread0_thr0_18_18, fread0_thr0_17_17,
      fread0_thr0_16_16, fread0_thr0_15_15, fread0_thr0_14_14, fread0_thr0_13_13, fread0_thr0_12_12,
      fread0_thr0_11_11, fread0_thr0_10_10, fread0_thr0_9_9, fread0_thr0_8_8, fread0_thr0_7_7,
      fread0_thr0_6_6, fread0_thr0_5_5, fread0_thr0_4_4, fread0_thr0_3_3, fread0_thr0_2_2,
      fread0_thr0_1_1, fread0_thr0_0_0
    )
    fread1_thr0_0_0 <= ((ra1_thr0[4..0] == lit(31, width: 5)) & re1_thr0)
    fread1_thr0_1_1 <= ((ra1_thr0[4..0] == lit(30, width: 5)) & re1_thr0)
    fread1_thr0_2_2 <= ((ra1_thr0[4..0] == lit(29, width: 5)) & re1_thr0)
    fread1_thr0_3_3 <= ((ra1_thr0[4..0] == lit(28, width: 5)) & re1_thr0)
    fread1_thr0_4_4 <= ((ra1_thr0[4..0] == lit(27, width: 5)) & re1_thr0)
    fread1_thr0_5_5 <= ((ra1_thr0[4..0] == lit(26, width: 5)) & re1_thr0)
    fread1_thr0_6_6 <= ((ra1_thr0[4..0] == lit(25, width: 5)) & re1_thr0)
    fread1_thr0_7_7 <= ((ra1_thr0[4..0] == lit(24, width: 5)) & re1_thr0)
    fread1_thr0_8_8 <= ((ra1_thr0[4..0] == lit(23, width: 5)) & re1_thr0)
    fread1_thr0_9_9 <= ((ra1_thr0[4..0] == lit(22, width: 5)) & re1_thr0)
    fread1_thr0_10_10 <= ((ra1_thr0[4..0] == lit(21, width: 5)) & re1_thr0)
    fread1_thr0_11_11 <= ((ra1_thr0[4..0] == lit(20, width: 5)) & re1_thr0)
    fread1_thr0_12_12 <= ((ra1_thr0[4..0] == lit(19, width: 5)) & re1_thr0)
    fread1_thr0_13_13 <= ((ra1_thr0[4..0] == lit(18, width: 5)) & re1_thr0)
    fread1_thr0_14_14 <= ((ra1_thr0[4..0] == lit(17, width: 5)) & re1_thr0)
    fread1_thr0_15_15 <= ((ra1_thr0[4..0] == lit(16, width: 5)) & re1_thr0)
    fread1_thr0_16_16 <= ((ra1_thr0[4..0] == lit(15, width: 5)) & re1_thr0)
    fread1_thr0_17_17 <= ((ra1_thr0[4..0] == lit(14, width: 5)) & re1_thr0)
    fread1_thr0_18_18 <= ((ra1_thr0[4..0] == lit(13, width: 5)) & re1_thr0)
    fread1_thr0_19_19 <= ((ra1_thr0[4..0] == lit(12, width: 5)) & re1_thr0)
    fread1_thr0_20_20 <= ((ra1_thr0[4..0] == lit(11, width: 5)) & re1_thr0)
    fread1_thr0_21_21 <= ((ra1_thr0[4..0] == lit(10, width: 5)) & re1_thr0)
    fread1_thr0_22_22 <= ((ra1_thr0[4..0] == lit(9, width: 5)) & re1_thr0)
    fread1_thr0_23_23 <= ((ra1_thr0[4..0] == lit(8, width: 5)) & re1_thr0)
    fread1_thr0_24_24 <= ((ra1_thr0[4..0] == lit(7, width: 5)) & re1_thr0)
    fread1_thr0_25_25 <= ((ra1_thr0[4..0] == lit(6, width: 5)) & re1_thr0)
    fread1_thr0_26_26 <= ((ra1_thr0[4..0] == lit(5, width: 5)) & re1_thr0)
    fread1_thr0_27_27 <= ((ra1_thr0[4..0] == lit(4, width: 5)) & re1_thr0)
    fread1_thr0_28_28 <= ((ra1_thr0[4..0] == lit(3, width: 5)) & re1_thr0)
    fread1_thr0_29_29 <= ((ra1_thr0[4..0] == lit(2, width: 5)) & re1_thr0)
    fread1_thr0_30_30 <= ((ra1_thr0[4..0] == lit(1, width: 5)) & re1_thr0)
    fread1_thr0_31_31 <= ((ra1_thr0[4..0] == lit(0, width: 5)) & re1_thr0)
    fread1_thr0 <= cat(
      fread1_thr0_31_31, fread1_thr0_30_30, fread1_thr0_29_29, fread1_thr0_28_28, fread1_thr0_27_27,
      fread1_thr0_26_26, fread1_thr0_25_25, fread1_thr0_24_24, fread1_thr0_23_23, fread1_thr0_22_22,
      fread1_thr0_21_21, fread1_thr0_20_20, fread1_thr0_19_19, fread1_thr0_18_18, fread1_thr0_17_17,
      fread1_thr0_16_16, fread1_thr0_15_15, fread1_thr0_14_14, fread1_thr0_13_13, fread1_thr0_12_12,
      fread1_thr0_11_11, fread1_thr0_10_10, fread1_thr0_9_9, fread1_thr0_8_8, fread1_thr0_7_7,
      fread1_thr0_6_6, fread1_thr0_5_5, fread1_thr0_4_4, fread1_thr0_3_3, fread1_thr0_2_2,
      fread1_thr0_1_1, fread1_thr0_0_0
    )
    hfpscr_thr0_din_23_0 <= ((hfpscr_thr0_q[23..0] & fwrite_thr0_b[0].replicate(24)) | (di0 & fwrite_thr0_0_0.replicate(24)))
    hfpscr_thr0_din_47_24 <= ((hfpscr_thr0_q[47..24] & fwrite_thr0_b[1].replicate(24)) | (di0 & fwrite_thr0_1_1.replicate(24)))
    hfpscr_thr0_din_71_48 <= ((hfpscr_thr0_q[71..48] & fwrite_thr0_b[2].replicate(24)) | (di0 & fwrite_thr0_2_2.replicate(24)))
    hfpscr_thr0_din_95_72 <= ((hfpscr_thr0_q[95..72] & fwrite_thr0_b[3].replicate(24)) | (di0 & fwrite_thr0_3_3.replicate(24)))
    hfpscr_thr0_din_119_96 <= ((hfpscr_thr0_q[119..96] & fwrite_thr0_b[4].replicate(24)) | (di0 & fwrite_thr0_4_4.replicate(24)))
    hfpscr_thr0_din_143_120 <= ((hfpscr_thr0_q[143..120] & fwrite_thr0_b[5].replicate(24)) | (di0 & fwrite_thr0_5_5.replicate(24)))
    hfpscr_thr0_din_167_144 <= ((hfpscr_thr0_q[167..144] & fwrite_thr0_b[6].replicate(24)) | (di0 & fwrite_thr0_6_6.replicate(24)))
    hfpscr_thr0_din_191_168 <= ((hfpscr_thr0_q[191..168] & fwrite_thr0_b[7].replicate(24)) | (di0 & fwrite_thr0_7_7.replicate(24)))
    hfpscr_thr0_din_215_192 <= ((hfpscr_thr0_q[215..192] & fwrite_thr0_b[8].replicate(24)) | (di0 & fwrite_thr0_8_8.replicate(24)))
    hfpscr_thr0_din_239_216 <= ((hfpscr_thr0_q[239..216] & fwrite_thr0_b[9].replicate(24)) | (di0 & fwrite_thr0_9_9.replicate(24)))
    hfpscr_thr0_din_263_240 <= ((hfpscr_thr0_q[263..240] & fwrite_thr0_b[10].replicate(24)) | (di0 & fwrite_thr0_10_10.replicate(24)))
    hfpscr_thr0_din_287_264 <= ((hfpscr_thr0_q[287..264] & fwrite_thr0_b[11].replicate(24)) | (di0 & fwrite_thr0_11_11.replicate(24)))
    hfpscr_thr0_din_311_288 <= ((hfpscr_thr0_q[311..288] & fwrite_thr0_b[12].replicate(24)) | (di0 & fwrite_thr0_12_12.replicate(24)))
    hfpscr_thr0_din_335_312 <= ((hfpscr_thr0_q[335..312] & fwrite_thr0_b[13].replicate(24)) | (di0 & fwrite_thr0_13_13.replicate(24)))
    hfpscr_thr0_din_359_336 <= ((hfpscr_thr0_q[359..336] & fwrite_thr0_b[14].replicate(24)) | (di0 & fwrite_thr0_14_14.replicate(24)))
    hfpscr_thr0_din_383_360 <= ((hfpscr_thr0_q[383..360] & fwrite_thr0_b[15].replicate(24)) | (di0 & fwrite_thr0_15_15.replicate(24)))
    hfpscr_thr0_din_407_384 <= ((hfpscr_thr0_q[407..384] & fwrite_thr0_b[16].replicate(24)) | (di0 & fwrite_thr0_16_16.replicate(24)))
    hfpscr_thr0_din_431_408 <= ((hfpscr_thr0_q[431..408] & fwrite_thr0_b[17].replicate(24)) | (di0 & fwrite_thr0_17_17.replicate(24)))
    hfpscr_thr0_din_455_432 <= ((hfpscr_thr0_q[455..432] & fwrite_thr0_b[18].replicate(24)) | (di0 & fwrite_thr0_18_18.replicate(24)))
    hfpscr_thr0_din_479_456 <= ((hfpscr_thr0_q[479..456] & fwrite_thr0_b[19].replicate(24)) | (di0 & fwrite_thr0_19_19.replicate(24)))
    hfpscr_thr0_din_503_480 <= ((hfpscr_thr0_q[503..480] & fwrite_thr0_b[20].replicate(24)) | (di0 & fwrite_thr0_20_20.replicate(24)))
    hfpscr_thr0_din_527_504 <= ((hfpscr_thr0_q[527..504] & fwrite_thr0_b[21].replicate(24)) | (di0 & fwrite_thr0_21_21.replicate(24)))
    hfpscr_thr0_din_551_528 <= ((hfpscr_thr0_q[551..528] & fwrite_thr0_b[22].replicate(24)) | (di0 & fwrite_thr0_22_22.replicate(24)))
    hfpscr_thr0_din_575_552 <= ((hfpscr_thr0_q[575..552] & fwrite_thr0_b[23].replicate(24)) | (di0 & fwrite_thr0_23_23.replicate(24)))
    hfpscr_thr0_din_599_576 <= ((hfpscr_thr0_q[599..576] & fwrite_thr0_b[24].replicate(24)) | (di0 & fwrite_thr0_24_24.replicate(24)))
    hfpscr_thr0_din_623_600 <= ((hfpscr_thr0_q[623..600] & fwrite_thr0_b[25].replicate(24)) | (di0 & fwrite_thr0_25_25.replicate(24)))
    hfpscr_thr0_din_647_624 <= ((hfpscr_thr0_q[647..624] & fwrite_thr0_b[26].replicate(24)) | (di0 & fwrite_thr0_26_26.replicate(24)))
    hfpscr_thr0_din_671_648 <= ((hfpscr_thr0_q[671..648] & fwrite_thr0_b[27].replicate(24)) | (di0 & fwrite_thr0_27_27.replicate(24)))
    hfpscr_thr0_din_695_672 <= ((hfpscr_thr0_q[695..672] & fwrite_thr0_b[28].replicate(24)) | (di0 & fwrite_thr0_28_28.replicate(24)))
    hfpscr_thr0_din_719_696 <= ((hfpscr_thr0_q[719..696] & fwrite_thr0_b[29].replicate(24)) | (di0 & fwrite_thr0_29_29.replicate(24)))
    hfpscr_thr0_din_743_720 <= ((hfpscr_thr0_q[743..720] & fwrite_thr0_b[30].replicate(24)) | (di0 & fwrite_thr0_30_30.replicate(24)))
    hfpscr_thr0_din_767_744 <= ((hfpscr_thr0_q[767..744] & fwrite_thr0_b[31].replicate(24)) | (di0 & fwrite_thr0_31_31.replicate(24)))
    hfpscr_thr0_din <= cat(
      hfpscr_thr0_din_767_744, hfpscr_thr0_din_743_720, hfpscr_thr0_din_719_696,
      hfpscr_thr0_din_695_672, hfpscr_thr0_din_671_648, hfpscr_thr0_din_647_624,
      hfpscr_thr0_din_623_600, hfpscr_thr0_din_599_576, hfpscr_thr0_din_575_552,
      hfpscr_thr0_din_551_528, hfpscr_thr0_din_527_504, hfpscr_thr0_din_503_480,
      hfpscr_thr0_din_479_456, hfpscr_thr0_din_455_432, hfpscr_thr0_din_431_408,
      hfpscr_thr0_din_407_384, hfpscr_thr0_din_383_360, hfpscr_thr0_din_359_336,
      hfpscr_thr0_din_335_312, hfpscr_thr0_din_311_288, hfpscr_thr0_din_287_264,
      hfpscr_thr0_din_263_240, hfpscr_thr0_din_239_216, hfpscr_thr0_din_215_192,
      hfpscr_thr0_din_191_168, hfpscr_thr0_din_167_144, hfpscr_thr0_din_143_120,
      hfpscr_thr0_din_119_96, hfpscr_thr0_din_95_72, hfpscr_thr0_din_71_48, hfpscr_thr0_din_47_24,
      hfpscr_thr0_din_23_0
    )
    cfpscr_pipe_thr0_7_0 <= cfpscr_thr0_l2[7..0]
    cfpscr_pipe_thr0_8_8 <= ((cfpscr_thr0_l2[8] | upd_i0_fpscr_thr0[0]) | upd_i1_fpscr_thr0[0])
    cfpscr_pipe_thr0_9_9 <= ((cfpscr_thr0_l2[9] | upd_i0_fpscr_thr0[1]) | upd_i1_fpscr_thr0[1])
    cfpscr_pipe_thr0_10_10 <= cfpscr_thr0_l2[10]
    _cfpscr_pipe_thr0_12_12_97 = (((upd_i0_fpscr_thr0[4] & (~cfpscr_upd_i1_thr0)) | upd_i1_fpscr_thr0[4]) | (cfpscr_thr0_l2[12] & (upd_i0_fprf_hold_thr0 & (~upd_i1_thr0))))
    _cfpscr_pipe_thr0_12_12_98 = ((_cfpscr_pipe_thr0_12_12_97 | (cfpscr_thr0_l2[12] & (upd_i1_fprf_hold_thr0 & (~upd_i0_thr0)))) | (cfpscr_thr0_l2[12] & (upd_i0_fprf_hold_thr0 & upd_i1_fprf_hold_thr0)))
    cfpscr_pipe_thr0_12_12 <= (_cfpscr_pipe_thr0_12_12_98 | (upd_i0_fpscr_thr0[4] & (((~upd_i0_fprf_hold_thr0) & upd_i0_thr0) & upd_i1_fprf_hold_thr0)))
    _cfpscr_pipe_thr0_13_13_99 = (((upd_i0_fpscr_thr0[5] & (~cfpscr_upd_i1_thr0)) | upd_i1_fpscr_thr0[5]) | (cfpscr_thr0_l2[13] & (upd_i0_fprf_hold_thr0 & (~upd_i1_thr0))))
    _cfpscr_pipe_thr0_13_13_100 = ((_cfpscr_pipe_thr0_13_13_99 | (cfpscr_thr0_l2[13] & (upd_i1_fprf_hold_thr0 & (~upd_i0_thr0)))) | (cfpscr_thr0_l2[13] & (upd_i0_fprf_hold_thr0 & upd_i1_fprf_hold_thr0)))
    cfpscr_pipe_thr0_13_13 <= (_cfpscr_pipe_thr0_13_13_100 | (upd_i0_fpscr_thr0[5] & (((~upd_i0_fprf_hold_thr0) & upd_i0_thr0) & upd_i1_fprf_hold_thr0)))
    _cfpscr_pipe_thr0_14_14_101 = (((upd_i0_fpscr_thr0[6] & (~cfpscr_upd_i1_thr0)) | upd_i1_fpscr_thr0[6]) | (cfpscr_thr0_l2[14] & (upd_i0_fprf_hold_thr0 & (~upd_i1_thr0))))
    _cfpscr_pipe_thr0_14_14_102 = ((_cfpscr_pipe_thr0_14_14_101 | (cfpscr_thr0_l2[14] & (upd_i1_fprf_hold_thr0 & (~upd_i0_thr0)))) | (cfpscr_thr0_l2[14] & (upd_i0_fprf_hold_thr0 & upd_i1_fprf_hold_thr0)))
    cfpscr_pipe_thr0_14_14 <= (_cfpscr_pipe_thr0_14_14_102 | (upd_i0_fpscr_thr0[6] & (((~upd_i0_fprf_hold_thr0) & upd_i0_thr0) & upd_i1_fprf_hold_thr0)))
    _cfpscr_pipe_thr0_15_15_103 = (((upd_i0_fpscr_thr0[7] & (~cfpscr_upd_i1_thr0)) | upd_i1_fpscr_thr0[7]) | (cfpscr_thr0_l2[15] & (upd_i0_fprf_hold_thr0 & (~upd_i1_thr0))))
    _cfpscr_pipe_thr0_15_15_104 = ((_cfpscr_pipe_thr0_15_15_103 | (cfpscr_thr0_l2[15] & (upd_i1_fprf_hold_thr0 & (~upd_i0_thr0)))) | (cfpscr_thr0_l2[15] & (upd_i0_fprf_hold_thr0 & upd_i1_fprf_hold_thr0)))
    cfpscr_pipe_thr0_15_15 <= (_cfpscr_pipe_thr0_15_15_104 | (upd_i0_fpscr_thr0[7] & (((~upd_i0_fprf_hold_thr0) & upd_i0_thr0) & upd_i1_fprf_hold_thr0)))
    _cfpscr_pipe_thr0_16_16_105 = (((upd_i0_fpscr_thr0[8] & (~cfpscr_upd_i1_thr0)) | upd_i1_fpscr_thr0[8]) | (cfpscr_thr0_l2[16] & (upd_i0_fprf_hold_47_thr0 & (~upd_i1_thr0))))
    _cfpscr_pipe_thr0_16_16_106 = (_cfpscr_pipe_thr0_16_16_105 | (cfpscr_thr0_l2[16] & (upd_i1_fprf_hold_47_thr0 & (~upd_i0_thr0))))
    _cfpscr_pipe_thr0_16_16_107 = (_cfpscr_pipe_thr0_16_16_106 | (cfpscr_thr0_l2[16] & (upd_i0_fprf_hold_47_thr0 & upd_i1_fprf_hold_47_thr0)))
    _cfpscr_pipe_thr0_16_16_108 = (upd_i0_fpscr_thr0[8] & (((~upd_i0_fprf_hold_47_thr0) & upd_i0_thr0) & upd_i1_fprf_hold_47_thr0))
    cfpscr_pipe_thr0_16_16 <= (_cfpscr_pipe_thr0_16_16_107 | _cfpscr_pipe_thr0_16_16_108)
    _cfpscr_pipe_thr0_17_17_109 = (((upd_i0_fpscr_thr0[9] & (~cfpscr_upd_i1_thr0)) | upd_i1_fpscr_thr0[9]) | (cfpscr_thr0_l2[17] & (upd_i0_compare_thr0 & (~upd_i1_thr0))))
    _cfpscr_pipe_thr0_17_17_110 = ((_cfpscr_pipe_thr0_17_17_109 | (cfpscr_thr0_l2[17] & (upd_i1_compare_thr0 & (~upd_i0_thr0)))) | (cfpscr_thr0_l2[17] & (upd_i0_compare_thr0 & upd_i1_compare_thr0)))
    cfpscr_pipe_thr0_17_17 <= (_cfpscr_pipe_thr0_17_17_110 | (upd_i0_fpscr_thr0[9] & (((~upd_i0_compare_thr0) & upd_i0_thr0) & upd_i1_compare_thr0)))
    _cfpscr_pipe_thr0_18_18_111 = (((upd_i0_fpscr_thr0[10] & (~cfpscr_upd_i1_thr0)) | upd_i1_fpscr_thr0[10]) | (cfpscr_thr0_l2[18] & (upd_i0_compare_thr0 & (~upd_i1_thr0))))
    _cfpscr_pipe_thr0_18_18_112 = ((_cfpscr_pipe_thr0_18_18_111 | (cfpscr_thr0_l2[18] & (upd_i1_compare_thr0 & (~upd_i0_thr0)))) | (cfpscr_thr0_l2[18] & (upd_i0_compare_thr0 & upd_i1_compare_thr0)))
    cfpscr_pipe_thr0_18_18 <= (_cfpscr_pipe_thr0_18_18_112 | (upd_i0_fpscr_thr0[10] & (((~upd_i0_compare_thr0) & upd_i0_thr0) & upd_i1_compare_thr0)))
    cfpscr_pipe_thr0_19_19 <= ((cfpscr_thr0_l2[19] | upd_i0_fpscr_thr0[11]) | upd_i1_fpscr_thr0[11])
    cfpscr_pipe_thr0_20_20 <= ((cfpscr_thr0_l2[20] | upd_i0_fpscr_thr0[12]) | upd_i1_fpscr_thr0[12])
    cfpscr_pipe_thr0_21_21 <= ((cfpscr_thr0_l2[21] | upd_i0_fpscr_thr0[13]) | upd_i1_fpscr_thr0[13])
    cfpscr_pipe_thr0_22_22 <= ((cfpscr_thr0_l2[22] | upd_i0_fpscr_thr0[14]) | upd_i1_fpscr_thr0[14])
    cfpscr_pipe_thr0_23_23 <= ((cfpscr_thr0_l2[23] | upd_i0_fpscr_thr0[15]) | upd_i1_fpscr_thr0[15])
    cfpscr_pipe_thr0_24_24 <= ((cfpscr_thr0_l2[24] | upd_i0_fpscr_thr0[16]) | upd_i1_fpscr_thr0[16])
    cfpscr_pipe_thr0_25_25 <= ((cfpscr_thr0_l2[25] | upd_i0_fpscr_thr0[17]) | upd_i1_fpscr_thr0[17])
    cfpscr_pipe_thr0_26_26 <= ((cfpscr_thr0_l2[26] | upd_i0_fpscr_thr0[18]) | upd_i1_fpscr_thr0[18])
    cfpscr_pipe_thr0_27_27 <= ((cfpscr_thr0_l2[27] | upd_i0_fpscr_thr0[19]) | upd_i1_fpscr_thr0[19])
    cfpscr_pipe_thr0_28_28 <= ((cfpscr_thr0_l2[28] | upd_i0_fpscr_thr0[20]) | upd_i1_fpscr_thr0[20])
    cfpscr_pipe_thr0_31_31 <= cfpscr_thr0_l2[31]
    cfpscr_pipe_thr0 <= cat(
      lit(0, width: 4), cfpscr_pipe_thr0_31_31, lit(0, width: 1), lit(0, width: 1),
      cfpscr_pipe_thr0_28_28, cfpscr_pipe_thr0_27_27, cfpscr_pipe_thr0_26_26, cfpscr_pipe_thr0_25_25,
      cfpscr_pipe_thr0_24_24, cfpscr_pipe_thr0_23_23, cfpscr_pipe_thr0_22_22, cfpscr_pipe_thr0_21_21,
      cfpscr_pipe_thr0_20_20, cfpscr_pipe_thr0_19_19, cfpscr_pipe_thr0_18_18, cfpscr_pipe_thr0_17_17,
      cfpscr_pipe_thr0_16_16, cfpscr_pipe_thr0_15_15, cfpscr_pipe_thr0_14_14, cfpscr_pipe_thr0_13_13,
      cfpscr_pipe_thr0_12_12, lit(0, width: 1), cfpscr_pipe_thr0_10_10, cfpscr_pipe_thr0_9_9,
      cfpscr_pipe_thr0_8_8, cfpscr_pipe_thr0_7_0
    )
    _cfpscr_thr0_din_0_0_113 = (((cfpscr_thrx_cr[0] & (~ex7_mv_sel_0_0)) | (ex7_mv_data_3_0[0] & ex7_mv_sel_0_0)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_0_0 <= (_cfpscr_thr0_din_0_0_113 | (cfpscr_thr0_l2[0] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_1_1_114 = (((cfpscr_thrx_cr[1] & (~ex7_mv_sel_1_1)) | (ex7_mv_data_3_0[1] & ex7_mv_sel_1_1)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_1_1 <= (_cfpscr_thr0_din_1_1_114 | (cfpscr_thr0_l2[1] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_2_2_115 = (((cfpscr_thrx_cr[2] & (~ex7_mv_sel_2_2)) | (ex7_mv_data_3_0[2] & ex7_mv_sel_2_2)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_2_2 <= (_cfpscr_thr0_din_2_2_115 | (cfpscr_thr0_l2[2] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_3_3_116 = (((cfpscr_thrx_cr[3] & (~ex7_mv_sel_3_3)) | (ex7_mv_data_3_0[3] & ex7_mv_sel_3_3)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_3_3 <= (_cfpscr_thr0_din_3_3_116 | (cfpscr_thr0_l2[3] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_4_4_117 = (((cfpscr_thrx_cr[4] & (~ex7_mv_sel_4_4)) | (ex7_mv_data_7_4[0] & ex7_mv_sel_4_4)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_4_4 <= (_cfpscr_thr0_din_4_4_117 | (cfpscr_thr0_l2[4] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_5_5_118 = (((cfpscr_thrx_cr[5] & (~ex7_mv_sel_5_5)) | (ex7_mv_data_7_4[1] & ex7_mv_sel_5_5)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_5_5 <= (_cfpscr_thr0_din_5_5_118 | (cfpscr_thr0_l2[5] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_6_6_119 = (((cfpscr_thrx_cr[6] & (~ex7_mv_sel_6_6)) | (ex7_mv_data_7_4[2] & ex7_mv_sel_6_6)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_6_6 <= (_cfpscr_thr0_din_6_6_119 | (cfpscr_thr0_l2[6] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_7_7_120 = (((cfpscr_thrx_cr[7] & (~ex7_mv_sel_7_7)) | (ex7_mv_data_7_4[3] & ex7_mv_sel_7_7)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_7_7 <= (_cfpscr_thr0_din_7_7_120 | (cfpscr_thr0_l2[7] & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_8_8_121 = (((ex7_mrg[0] & (~ex7_mv_sel_8_8)) | (ex7_mv_data_11_8[0] & ex7_mv_sel_8_8)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_8_8 <= ((_cfpscr_thr0_din_8_8_121 | (cfpscr_pipe_thr0_8_8 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[8] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_9_9_122 = (((ex7_mrg[1] & (~ex7_mv_sel_9_9)) | (ex7_mv_data_11_8[1] & ex7_mv_sel_9_9)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_9_9 <= ((_cfpscr_thr0_din_9_9_122 | (cfpscr_pipe_thr0_9_9 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[9] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_10_10_123 = (((ex7_mrg[2] & (~ex7_mv_sel_10_10)) | (ex7_mv_data_11_8[2] & ex7_mv_sel_10_10)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_10_10 <= ((_cfpscr_thr0_din_10_10_123 | (cfpscr_pipe_thr0_10_10 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[10] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_12_12_124 = (((ex7_mrg[4] & (~ex7_mv_sel_12_12)) | (ex7_mv_data_15_12[0] & ex7_mv_sel_12_12)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_12_12 <= ((_cfpscr_thr0_din_12_12_124 | (cfpscr_pipe_thr0_12_12 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[12] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_13_13_125 = (((ex7_mrg[5] & (~ex7_mv_sel_13_13)) | (ex7_mv_data_15_12[1] & ex7_mv_sel_13_13)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_13_13 <= ((_cfpscr_thr0_din_13_13_125 | (cfpscr_pipe_thr0_13_13 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[13] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_14_14_126 = (((ex7_mrg[6] & (~ex7_mv_sel_14_14)) | (ex7_mv_data_15_12[2] & ex7_mv_sel_14_14)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_14_14 <= ((_cfpscr_thr0_din_14_14_126 | (cfpscr_pipe_thr0_14_14 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[14] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_15_15_127 = (((ex7_mrg[7] & (~ex7_mv_sel_15_15)) | (ex7_mv_data_15_12[3] & ex7_mv_sel_15_15)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_15_15 <= ((_cfpscr_thr0_din_15_15_127 | (cfpscr_pipe_thr0_15_15 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[15] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_16_16_128 = (((ex7_mrg[8] & (~ex7_mv_sel_16_16)) | (ex7_mv_data_19_16[0] & ex7_mv_sel_16_16)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_16_16 <= ((_cfpscr_thr0_din_16_16_128 | (cfpscr_pipe_thr0_16_16 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[16] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_17_17_129 = (((ex7_mrg[9] & (~ex7_mv_sel_17_17)) | (ex7_mv_data_19_16[1] & ex7_mv_sel_17_17)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_17_17 <= ((_cfpscr_thr0_din_17_17_129 | (cfpscr_pipe_thr0_17_17 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[17] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_18_18_130 = (((ex7_mrg[10] & (~ex7_mv_sel_18_18)) | (ex7_mv_data_19_16[2] & ex7_mv_sel_18_18)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_18_18 <= ((_cfpscr_thr0_din_18_18_130 | (cfpscr_pipe_thr0_18_18 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[18] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_19_19_131 = (((ex7_mrg[11] & (~ex7_mv_sel_19_19)) | (ex7_mv_data_19_16[3] & ex7_mv_sel_19_19)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_19_19 <= ((_cfpscr_thr0_din_19_19_131 | (cfpscr_pipe_thr0_19_19 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[19] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_20_20_132 = (((ex7_mrg[12] & (~ex7_mv_sel_20_20)) | (ex7_mv_data_23_20[0] & ex7_mv_sel_20_20)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_20_20 <= ((_cfpscr_thr0_din_20_20_132 | (cfpscr_pipe_thr0_20_20 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[20] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_21_21_133 = (((ex7_mrg[13] & (~ex7_mv_sel_21_21)) | (ex7_mv_data_23_20[1] & ex7_mv_sel_21_21)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_21_21 <= ((_cfpscr_thr0_din_21_21_133 | (cfpscr_pipe_thr0_21_21 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[21] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_22_22_134 = (((ex7_mrg[14] & (~ex7_mv_sel_22_22)) | (ex7_mv_data_23_20[2] & ex7_mv_sel_22_22)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_22_22 <= ((_cfpscr_thr0_din_22_22_134 | (cfpscr_pipe_thr0_22_22 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[22] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_23_23_135 = (((ex7_mrg[15] & (~ex7_mv_sel_23_23)) | (ex7_mv_data_23_20[3] & ex7_mv_sel_23_23)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_23_23 <= ((_cfpscr_thr0_din_23_23_135 | (cfpscr_pipe_thr0_23_23 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[23] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_24_24_136 = (((ex7_mrg[16] & (~ex7_mv_sel_24_24)) | (ex7_mv_data_27_24[0] & ex7_mv_sel_24_24)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_24_24 <= ((_cfpscr_thr0_din_24_24_136 | (cfpscr_pipe_thr0_24_24 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[24] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_25_25_137 = (((ex7_mrg[17] & (~ex7_mv_sel_25_25)) | (ex7_mv_data_27_24[1] & ex7_mv_sel_25_25)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_25_25 <= ((_cfpscr_thr0_din_25_25_137 | (cfpscr_pipe_thr0_25_25 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[25] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_26_26_138 = (((ex7_mrg[18] & (~ex7_mv_sel_26_26)) | (ex7_mv_data_27_24[2] & ex7_mv_sel_26_26)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_26_26 <= ((_cfpscr_thr0_din_26_26_138 | (cfpscr_pipe_thr0_26_26 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[26] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_27_27_139 = (((ex7_mrg[19] & (~ex7_mv_sel_27_27)) | (ex7_mv_data_27_24[3] & ex7_mv_sel_27_27)) & ex7_upd_move_thr0)
    cfpscr_thr0_din_27_27 <= ((_cfpscr_thr0_din_27_27_139 | (cfpscr_pipe_thr0_27_27 & cfpscr_upd_pipe_thr0)) | (cfpscr_thr0_l2[27] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_28_28_140 = ((_ex7_fpscr_din_20_20_95 & ex7_upd_move_thr0) | (cfpscr_pipe_thr0_28_28 & cfpscr_upd_pipe_thr0))
    cfpscr_thr0_din_28_28 <= (_cfpscr_thr0_din_28_28_140 | (cfpscr_thr0_l2[28] & (~(ex7_upd_move_thr0 | cfpscr_upd_pipe_thr0))))
    _cfpscr_thr0_din_29_29_141 = (((cfpscr_thr0_din_24_24 | cfpscr_thr0_din_23_23) | cfpscr_thr0_din_22_22) | cfpscr_thr0_din_21_21)
    _cfpscr_thr0_din_29_29_142 = (((_cfpscr_thr0_din_29_29_141 | cfpscr_thr0_din_20_20) | cfpscr_thr0_din_19_19) | cfpscr_thr0_din_10_10)
    cfpscr_thr0_din_29_29 <= ((_cfpscr_thr0_din_29_29_142 | cfpscr_thr0_din_9_9) | cfpscr_thr0_din_8_8)
    _cfpscr_thr0_din_30_30_143 = (((cfpscr_thr0_din_29_29 & cfpscr_thr0_din_7_7) | (cfpscr_thr0_din_28_28 & cfpscr_thr0_din_6_6)) | (cfpscr_thr0_din_27_27 & cfpscr_thr0_din_5_5))
    cfpscr_thr0_din_30_30 <= ((_cfpscr_thr0_din_30_30_143 | (cfpscr_thr0_din_26_26 & cfpscr_thr0_din_4_4)) | (cfpscr_thr0_din_25_25 & cfpscr_thr0_din_3_3))
    cfpscr_thr0_din_31_31 <= (((ex7_fpscr_move_31_31 & ex7_upd_move_thr0) | (cfpscr_pipe_thr0_31_31 & (~ex7_upd_move_thr0))) | (cfpscr_new_excp_thr0 & (~(((ex7_mtfsf | ex7_mtfsfi) & ex7_thread[3]) & (~f_dcd_ex7_cancel)))))
    cfpscr_thr0_din_32_32 <= ((ex7_fpscr_move_dfp[0] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[32] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_33_33 <= ((ex7_fpscr_move_dfp[1] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[33] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_34_34 <= ((ex7_fpscr_move_dfp[2] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[34] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_35_35 <= ((ex7_fpscr_move_dfp[3] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[35] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din <= cat(
      cfpscr_thr0_din_35_35, cfpscr_thr0_din_34_34, cfpscr_thr0_din_33_33, cfpscr_thr0_din_32_32,
      cfpscr_thr0_din_31_31, cfpscr_thr0_din_30_30, cfpscr_thr0_din_29_29, cfpscr_thr0_din_28_28,
      cfpscr_thr0_din_27_27, cfpscr_thr0_din_26_26, cfpscr_thr0_din_25_25, cfpscr_thr0_din_24_24,
      cfpscr_thr0_din_23_23, cfpscr_thr0_din_22_22, cfpscr_thr0_din_21_21, cfpscr_thr0_din_20_20,
      cfpscr_thr0_din_19_19, cfpscr_thr0_din_18_18, cfpscr_thr0_din_17_17, cfpscr_thr0_din_16_16,
      cfpscr_thr0_din_15_15, cfpscr_thr0_din_14_14, cfpscr_thr0_din_13_13, cfpscr_thr0_din_12_12,
      lit(0, width: 1), cfpscr_thr0_din_10_10, cfpscr_thr0_din_9_9, cfpscr_thr0_din_8_8,
      cfpscr_thr0_din_7_7, cfpscr_thr0_din_6_6, cfpscr_thr0_din_5_5, cfpscr_thr0_din_4_4,
      cfpscr_thr0_din_3_3, cfpscr_thr0_din_2_2, cfpscr_thr0_din_1_1, cfpscr_thr0_din_0_0
    )
    cfpscr_pipe_thr0_i0_7_0 <= cfpscr_thr0_l2[7..0]
    cfpscr_pipe_thr0_i0_8_8 <= (cfpscr_thr0_l2[8] | upd_i0_fpscr_thr0[0])
    cfpscr_pipe_thr0_i0_9_9 <= (cfpscr_thr0_l2[9] | upd_i0_fpscr_thr0[1])
    cfpscr_pipe_thr0_i0_10_10 <= cfpscr_thr0_l2[10]
    cfpscr_pipe_thr0_i0_12_12 <= ((upd_i0_fpscr_thr0[4] | (cfpscr_thr0_l2[12] & upd_i0_fprf_hold_thr0)) | (upd_i0_fpscr_thr0[4] & ((~upd_i0_fprf_hold_thr0) & upd_i0_thr0)))
    cfpscr_pipe_thr0_i0_13_13 <= ((upd_i0_fpscr_thr0[5] | (cfpscr_thr0_l2[13] & upd_i0_fprf_hold_thr0)) | (upd_i0_fpscr_thr0[5] & ((~upd_i0_fprf_hold_thr0) & upd_i0_thr0)))
    cfpscr_pipe_thr0_i0_14_14 <= ((upd_i0_fpscr_thr0[6] | (cfpscr_thr0_l2[14] & upd_i0_fprf_hold_thr0)) | (upd_i0_fpscr_thr0[6] & ((~upd_i0_fprf_hold_thr0) & upd_i0_thr0)))
    cfpscr_pipe_thr0_i0_15_15 <= ((upd_i0_fpscr_thr0[7] | (cfpscr_thr0_l2[15] & upd_i0_fprf_hold_thr0)) | (upd_i0_fpscr_thr0[7] & ((~upd_i0_fprf_hold_thr0) & upd_i0_thr0)))
    cfpscr_pipe_thr0_i0_16_16 <= ((upd_i0_fpscr_thr0[8] | (cfpscr_thr0_l2[16] & upd_i0_fprf_hold_47_thr0)) | (upd_i0_fpscr_thr0[8] & ((~upd_i0_fprf_hold_47_thr0) & upd_i0_thr0)))
    cfpscr_pipe_thr0_i0_17_17 <= ((upd_i0_fpscr_thr0[9] | (cfpscr_thr0_l2[17] & upd_i0_compare_thr0)) | (upd_i0_fpscr_thr0[9] & ((~upd_i0_compare_thr0) & upd_i0_thr0)))
    cfpscr_pipe_thr0_i0_18_18 <= ((upd_i0_fpscr_thr0[10] | (cfpscr_thr0_l2[18] & upd_i0_compare_thr0)) | (upd_i0_fpscr_thr0[10] & ((~upd_i0_compare_thr0) & upd_i0_thr0)))
    cfpscr_pipe_thr0_i0_19_19 <= (cfpscr_thr0_l2[19] | upd_i0_fpscr_thr0[11])
    cfpscr_pipe_thr0_i0_20_20 <= (cfpscr_thr0_l2[20] | upd_i0_fpscr_thr0[12])
    cfpscr_pipe_thr0_i0_21_21 <= (cfpscr_thr0_l2[21] | upd_i0_fpscr_thr0[13])
    cfpscr_pipe_thr0_i0_22_22 <= (cfpscr_thr0_l2[22] | upd_i0_fpscr_thr0[14])
    cfpscr_pipe_thr0_i0_23_23 <= (cfpscr_thr0_l2[23] | upd_i0_fpscr_thr0[15])
    cfpscr_pipe_thr0_i0_24_24 <= (cfpscr_thr0_l2[24] | upd_i0_fpscr_thr0[16])
    cfpscr_pipe_thr0_i0_25_25 <= (cfpscr_thr0_l2[25] | upd_i0_fpscr_thr0[17])
    cfpscr_pipe_thr0_i0_26_26 <= (cfpscr_thr0_l2[26] | upd_i0_fpscr_thr0[18])
    cfpscr_pipe_thr0_i0_27_27 <= (cfpscr_thr0_l2[27] | upd_i0_fpscr_thr0[19])
    cfpscr_pipe_thr0_i0_28_28 <= (cfpscr_thr0_l2[28] | upd_i0_fpscr_thr0[20])
    cfpscr_pipe_thr0_i0_31_31 <= cfpscr_thr0_l2[31]
    cfpscr_pipe_thr0_i0 <= cat(
      cfpscr_pipe_thr0_i0_31_31, lit(0, width: 1), lit(0, width: 1), cfpscr_pipe_thr0_i0_28_28,
      cfpscr_pipe_thr0_i0_27_27, cfpscr_pipe_thr0_i0_26_26, cfpscr_pipe_thr0_i0_25_25,
      cfpscr_pipe_thr0_i0_24_24, cfpscr_pipe_thr0_i0_23_23, cfpscr_pipe_thr0_i0_22_22,
      cfpscr_pipe_thr0_i0_21_21, cfpscr_pipe_thr0_i0_20_20, cfpscr_pipe_thr0_i0_19_19,
      cfpscr_pipe_thr0_i0_18_18, cfpscr_pipe_thr0_i0_17_17, cfpscr_pipe_thr0_i0_16_16,
      cfpscr_pipe_thr0_i0_15_15, cfpscr_pipe_thr0_i0_14_14, cfpscr_pipe_thr0_i0_13_13,
      cfpscr_pipe_thr0_i0_12_12, lit(0, width: 1), cfpscr_pipe_thr0_i0_10_10, cfpscr_pipe_thr0_i0_9_9,
      cfpscr_pipe_thr0_i0_8_8, cfpscr_pipe_thr0_i0_7_0
    )
    cfpscr_thr0_din_i0_0_0 <= (_cfpscr_thr0_din_0_0_113 | (cfpscr_thr0_l2[0] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_1_1 <= (_cfpscr_thr0_din_1_1_114 | (cfpscr_thr0_l2[1] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_2_2 <= (_cfpscr_thr0_din_2_2_115 | (cfpscr_thr0_l2[2] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_3_3 <= (_cfpscr_thr0_din_3_3_116 | (cfpscr_thr0_l2[3] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_4_4 <= (_cfpscr_thr0_din_4_4_117 | (cfpscr_thr0_l2[4] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_5_5 <= (_cfpscr_thr0_din_5_5_118 | (cfpscr_thr0_l2[5] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_6_6 <= (_cfpscr_thr0_din_6_6_119 | (cfpscr_thr0_l2[6] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_7_7 <= (_cfpscr_thr0_din_7_7_120 | (cfpscr_thr0_l2[7] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_8_8 <= ((_cfpscr_thr0_din_8_8_121 | (cfpscr_pipe_thr0_i0_8_8 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[8] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_9_9 <= ((_cfpscr_thr0_din_9_9_122 | (cfpscr_pipe_thr0_i0_9_9 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[9] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_10_10 <= ((_cfpscr_thr0_din_10_10_123 | (cfpscr_pipe_thr0_i0_10_10 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[10] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_12_12 <= ((_cfpscr_thr0_din_12_12_124 | (cfpscr_pipe_thr0_i0_12_12 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[12] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_13_13 <= ((_cfpscr_thr0_din_13_13_125 | (cfpscr_pipe_thr0_i0_13_13 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[13] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_14_14 <= ((_cfpscr_thr0_din_14_14_126 | (cfpscr_pipe_thr0_i0_14_14 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[14] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_15_15 <= ((_cfpscr_thr0_din_15_15_127 | (cfpscr_pipe_thr0_i0_15_15 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[15] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_16_16 <= ((_cfpscr_thr0_din_16_16_128 | (cfpscr_pipe_thr0_i0_16_16 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[16] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_17_17 <= ((_cfpscr_thr0_din_17_17_129 | (cfpscr_pipe_thr0_i0_17_17 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[17] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_18_18 <= ((_cfpscr_thr0_din_18_18_130 | (cfpscr_pipe_thr0_i0_18_18 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[18] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_19_19 <= ((_cfpscr_thr0_din_19_19_131 | (cfpscr_pipe_thr0_i0_19_19 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[19] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_20_20 <= ((_cfpscr_thr0_din_20_20_132 | (cfpscr_pipe_thr0_i0_20_20 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[20] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_21_21 <= ((_cfpscr_thr0_din_21_21_133 | (cfpscr_pipe_thr0_i0_21_21 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[21] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_22_22 <= ((_cfpscr_thr0_din_22_22_134 | (cfpscr_pipe_thr0_i0_22_22 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[22] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_23_23 <= ((_cfpscr_thr0_din_23_23_135 | (cfpscr_pipe_thr0_i0_23_23 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[23] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_24_24 <= ((_cfpscr_thr0_din_24_24_136 | (cfpscr_pipe_thr0_i0_24_24 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[24] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_25_25 <= ((_cfpscr_thr0_din_25_25_137 | (cfpscr_pipe_thr0_i0_25_25 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[25] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_26_26 <= ((_cfpscr_thr0_din_26_26_138 | (cfpscr_pipe_thr0_i0_26_26 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[26] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    cfpscr_thr0_din_i0_27_27 <= ((_cfpscr_thr0_din_27_27_139 | (cfpscr_pipe_thr0_i0_27_27 & cfpscr_upd_i0_thr0)) | (cfpscr_thr0_l2[27] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    _cfpscr_thr0_din_i0_28_28_144 = ((_ex7_fpscr_din_20_20_95 & ex7_upd_move_thr0) | (cfpscr_pipe_thr0_i0_28_28 & cfpscr_upd_i0_thr0))
    cfpscr_thr0_din_i0_28_28 <= (_cfpscr_thr0_din_i0_28_28_144 | (cfpscr_thr0_l2[28] & (~(ex7_upd_move_thr0 | cfpscr_upd_i0_thr0))))
    _cfpscr_thr0_din_i0_29_29_145 = (((cfpscr_thr0_din_i0_24_24 | cfpscr_thr0_din_i0_23_23) | cfpscr_thr0_din_i0_22_22) | cfpscr_thr0_din_i0_21_21)
    _cfpscr_thr0_din_i0_29_29_146 = (((_cfpscr_thr0_din_i0_29_29_145 | cfpscr_thr0_din_i0_20_20) | cfpscr_thr0_din_i0_19_19) | cfpscr_thr0_din_i0_10_10)
    cfpscr_thr0_din_i0_29_29 <= ((_cfpscr_thr0_din_i0_29_29_146 | cfpscr_thr0_din_i0_9_9) | cfpscr_thr0_din_i0_8_8)
    _cfpscr_thr0_din_i0_30_30_147 = ((cfpscr_thr0_din_i0_29_29 & cfpscr_thr0_din_i0_7_7) | (cfpscr_thr0_din_i0_28_28 & cfpscr_thr0_din_i0_6_6))
    _cfpscr_thr0_din_i0_30_30_148 = ((_cfpscr_thr0_din_i0_30_30_147 | (cfpscr_thr0_din_i0_27_27 & cfpscr_thr0_din_i0_5_5)) | (cfpscr_thr0_din_i0_26_26 & cfpscr_thr0_din_i0_4_4))
    cfpscr_thr0_din_i0_30_30 <= (_cfpscr_thr0_din_i0_30_30_148 | (cfpscr_thr0_din_i0_25_25 & cfpscr_thr0_din_i0_3_3))
    _cfpscr_thr0_din_i0_31_31_149 = ((ex7_fpscr_move_31_31 & ex7_upd_move_thr0) | (cfpscr_pipe_thr0_i0_31_31 & (~ex7_upd_move_thr0)))
    _cfpscr_thr0_din_i0_31_31_150 = (cfpscr_new_excp_thr0_i0 & (~(((ex7_mtfsf | ex7_mtfsfi) & ex7_thread[3]) & (~f_dcd_ex7_cancel))))
    cfpscr_thr0_din_i0_31_31 <= (_cfpscr_thr0_din_i0_31_31_149 | _cfpscr_thr0_din_i0_31_31_150)
    cfpscr_thr0_din_i0_32_32 <= ((ex7_fpscr_move_dfp[0] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[32] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_33_33 <= ((ex7_fpscr_move_dfp[1] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[33] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_34_34 <= ((ex7_fpscr_move_dfp[2] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[34] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0_35_35 <= ((ex7_fpscr_move_dfp[3] & ex7_upd_move_thr0) | (cfpscr_thr0_l2[35] & (~ex7_upd_move_thr0)))
    cfpscr_thr0_din_i0 <= cat(
      cfpscr_thr0_din_i0_35_35, cfpscr_thr0_din_i0_34_34, cfpscr_thr0_din_i0_33_33,
      cfpscr_thr0_din_i0_32_32, cfpscr_thr0_din_i0_31_31, cfpscr_thr0_din_i0_30_30,
      cfpscr_thr0_din_i0_29_29, cfpscr_thr0_din_i0_28_28, cfpscr_thr0_din_i0_27_27,
      cfpscr_thr0_din_i0_26_26, cfpscr_thr0_din_i0_25_25, cfpscr_thr0_din_i0_24_24,
      cfpscr_thr0_din_i0_23_23, cfpscr_thr0_din_i0_22_22, cfpscr_thr0_din_i0_21_21,
      cfpscr_thr0_din_i0_20_20, cfpscr_thr0_din_i0_19_19, cfpscr_thr0_din_i0_18_18,
      cfpscr_thr0_din_i0_17_17, cfpscr_thr0_din_i0_16_16, cfpscr_thr0_din_i0_15_15,
      cfpscr_thr0_din_i0_14_14, cfpscr_thr0_din_i0_13_13, cfpscr_thr0_din_i0_12_12, lit(0, width: 1),
      cfpscr_thr0_din_i0_10_10, cfpscr_thr0_din_i0_9_9, cfpscr_thr0_din_i0_8_8,
      cfpscr_thr0_din_i0_7_7, cfpscr_thr0_din_i0_6_6, cfpscr_thr0_din_i0_5_5, cfpscr_thr0_din_i0_4_4,
      cfpscr_thr0_din_i0_3_3, cfpscr_thr0_din_i0_2_2, cfpscr_thr0_din_i0_1_1, cfpscr_thr0_din_i0_0_0
    )
    spare_unused_31_0 <= cat(
      cfpscr_thr0_din_i0_31_31, cfpscr_thr0_din_i0_30_30, cfpscr_thr0_din_i0_29_29,
      cfpscr_thr0_din_i0_28_28, cfpscr_thr0_din_i0_27_27, cfpscr_thr0_din_i0_26_26,
      cfpscr_thr0_din_i0_25_25, cfpscr_thr0_din_i0_24_24, cfpscr_thr0_din_i0_23_23,
      cfpscr_thr0_din_i0_22_22, cfpscr_thr0_din_i0_21_21, cfpscr_thr0_din_i0_20_20,
      cfpscr_thr0_din_i0_19_19, cfpscr_thr0_din_i0_18_18, cfpscr_thr0_din_i0_17_17,
      cfpscr_thr0_din_i0_16_16, cfpscr_thr0_din_i0_15_15, cfpscr_thr0_din_i0_14_14,
      cfpscr_thr0_din_i0_13_13, cfpscr_thr0_din_i0_12_12, lit(0, width: 1), cfpscr_thr0_din_i0_10_10,
      cfpscr_thr0_din_i0_9_9, cfpscr_thr0_din_i0_8_8, cfpscr_thr0_din_i0_7_7, cfpscr_thr0_din_i0_6_6,
      cfpscr_thr0_din_i0_5_5, cfpscr_thr0_din_i0_4_4, cfpscr_thr0_din_i0_3_3, cfpscr_thr0_din_i0_2_2,
      cfpscr_thr0_din_i0_1_1, cfpscr_thr0_din_i0_0_0
    )
    spare_unused_63_32 <= cat(
      cfpscr_thr1_din_i0_31_31, cfpscr_thr1_din_i0_30_30, cfpscr_thr1_din_i0_29_29,
      cfpscr_thr1_din_i0_28_28, cfpscr_thr1_din_i0_27_27, cfpscr_thr1_din_i0_26_26,
      cfpscr_thr1_din_i0_25_25, cfpscr_thr1_din_i0_24_24, cfpscr_thr1_din_i0_23_23,
      cfpscr_thr1_din_i0_22_22, cfpscr_thr1_din_i0_21_21, cfpscr_thr1_din_i0_20_20,
      cfpscr_thr1_din_i0_19_19, cfpscr_thr1_din_i0_18_18, cfpscr_thr1_din_i0_17_17,
      cfpscr_thr1_din_i0_16_16, cfpscr_thr1_din_i0_15_15, cfpscr_thr1_din_i0_14_14,
      cfpscr_thr1_din_i0_13_13, cfpscr_thr1_din_i0_12_12, lit(0, width: 1), cfpscr_thr1_din_i0_10_10,
      cfpscr_thr1_din_i0_9_9, cfpscr_thr1_din_i0_8_8, cfpscr_thr1_din_i0_7_7, cfpscr_thr1_din_i0_6_6,
      cfpscr_thr1_din_i0_5_5, cfpscr_thr1_din_i0_4_4, cfpscr_thr1_din_i0_3_3, cfpscr_thr1_din_i0_2_2,
      cfpscr_thr1_din_i0_1_1, cfpscr_thr1_din_i0_0_0
    )
    spare_unused_66_66 <= cadd_lat_thr0_dout[0]
    spare_unused_67_67 <= cadd_lat_thr0_dout[1]
    spare_unused <= cat(
      spare_unused_67_67, spare_unused_66_66, lit(0, width: 2), spare_unused_63_32, spare_unused_31_0
    )
    cfpscr_pipe_thr1_7_0 <= cfpscr_thr1_l2[7..0]
    cfpscr_pipe_thr1_8_8 <= ((cfpscr_thr1_l2[8] | upd_i0_fpscr_thr1[0]) | upd_i1_fpscr_thr1[0])
    cfpscr_pipe_thr1_9_9 <= ((cfpscr_thr1_l2[9] | upd_i0_fpscr_thr1[1]) | upd_i1_fpscr_thr1[1])
    cfpscr_pipe_thr1_10_10 <= cfpscr_thr1_l2[10]
    _cfpscr_pipe_thr1_12_12_151 = (((upd_i0_fpscr_thr1[4] & (~cfpscr_upd_i1_thr1)) | upd_i1_fpscr_thr1[4]) | (cfpscr_thr1_l2[12] & (upd_i0_fprf_hold_thr1 & (~upd_i1_thr1))))
    _cfpscr_pipe_thr1_12_12_152 = ((_cfpscr_pipe_thr1_12_12_151 | (cfpscr_thr1_l2[12] & (upd_i1_fprf_hold_thr1 & (~upd_i0_thr1)))) | (cfpscr_thr1_l2[12] & (upd_i0_fprf_hold_thr1 & upd_i1_fprf_hold_thr1)))
    cfpscr_pipe_thr1_12_12 <= (_cfpscr_pipe_thr1_12_12_152 | (upd_i0_fpscr_thr1[4] & (((~upd_i0_fprf_hold_thr1) & upd_i0_thr1) & upd_i1_fprf_hold_thr1)))
    _cfpscr_pipe_thr1_13_13_153 = (((upd_i0_fpscr_thr1[5] & (~cfpscr_upd_i1_thr1)) | upd_i1_fpscr_thr1[5]) | (cfpscr_thr1_l2[13] & (upd_i0_fprf_hold_thr1 & (~upd_i1_thr1))))
    _cfpscr_pipe_thr1_13_13_154 = ((_cfpscr_pipe_thr1_13_13_153 | (cfpscr_thr1_l2[13] & (upd_i1_fprf_hold_thr1 & (~upd_i0_thr1)))) | (cfpscr_thr1_l2[13] & (upd_i0_fprf_hold_thr1 & upd_i1_fprf_hold_thr1)))
    cfpscr_pipe_thr1_13_13 <= (_cfpscr_pipe_thr1_13_13_154 | (upd_i0_fpscr_thr1[5] & (((~upd_i0_fprf_hold_thr1) & upd_i0_thr1) & upd_i1_fprf_hold_thr1)))
    _cfpscr_pipe_thr1_14_14_155 = (((upd_i0_fpscr_thr1[6] & (~cfpscr_upd_i1_thr1)) | upd_i1_fpscr_thr1[6]) | (cfpscr_thr1_l2[14] & (upd_i0_fprf_hold_thr1 & (~upd_i1_thr1))))
    _cfpscr_pipe_thr1_14_14_156 = ((_cfpscr_pipe_thr1_14_14_155 | (cfpscr_thr1_l2[14] & (upd_i1_fprf_hold_thr1 & (~upd_i0_thr1)))) | (cfpscr_thr1_l2[14] & (upd_i0_fprf_hold_thr1 & upd_i1_fprf_hold_thr1)))
    cfpscr_pipe_thr1_14_14 <= (_cfpscr_pipe_thr1_14_14_156 | (upd_i0_fpscr_thr1[6] & (((~upd_i0_fprf_hold_thr1) & upd_i0_thr1) & upd_i1_fprf_hold_thr1)))
    _cfpscr_pipe_thr1_15_15_157 = (((upd_i0_fpscr_thr1[7] & (~cfpscr_upd_i1_thr1)) | upd_i1_fpscr_thr1[7]) | (cfpscr_thr1_l2[15] & (upd_i0_fprf_hold_thr1 & (~upd_i1_thr1))))
    _cfpscr_pipe_thr1_15_15_158 = ((_cfpscr_pipe_thr1_15_15_157 | (cfpscr_thr1_l2[15] & (upd_i1_fprf_hold_thr1 & (~upd_i0_thr1)))) | (cfpscr_thr1_l2[15] & (upd_i0_fprf_hold_thr1 & upd_i1_fprf_hold_thr1)))
    cfpscr_pipe_thr1_15_15 <= (_cfpscr_pipe_thr1_15_15_158 | (upd_i0_fpscr_thr1[7] & (((~upd_i0_fprf_hold_thr1) & upd_i0_thr1) & upd_i1_fprf_hold_thr1)))
    _cfpscr_pipe_thr1_16_16_159 = (((upd_i0_fpscr_thr1[8] & (~cfpscr_upd_i1_thr1)) | upd_i1_fpscr_thr1[8]) | (cfpscr_thr1_l2[16] & (upd_i0_fprf_hold_47_thr1 & (~upd_i1_thr1))))
    _cfpscr_pipe_thr1_16_16_160 = (_cfpscr_pipe_thr1_16_16_159 | (cfpscr_thr1_l2[16] & (upd_i1_fprf_hold_47_thr1 & (~upd_i0_thr1))))
    _cfpscr_pipe_thr1_16_16_161 = (_cfpscr_pipe_thr1_16_16_160 | (cfpscr_thr1_l2[16] & (upd_i0_fprf_hold_47_thr1 & upd_i1_fprf_hold_47_thr1)))
    _cfpscr_pipe_thr1_16_16_162 = (upd_i0_fpscr_thr1[8] & (((~upd_i0_fprf_hold_47_thr1) & upd_i0_thr1) & upd_i1_fprf_hold_47_thr1))
    cfpscr_pipe_thr1_16_16 <= (_cfpscr_pipe_thr1_16_16_161 | _cfpscr_pipe_thr1_16_16_162)
    _cfpscr_pipe_thr1_17_17_163 = (((upd_i0_fpscr_thr1[9] & (~cfpscr_upd_i1_thr1)) | upd_i1_fpscr_thr1[9]) | (cfpscr_thr1_l2[17] & (upd_i0_compare_thr1 & (~upd_i1_thr1))))
    _cfpscr_pipe_thr1_17_17_164 = ((_cfpscr_pipe_thr1_17_17_163 | (cfpscr_thr1_l2[17] & (upd_i1_compare_thr1 & (~upd_i0_thr1)))) | (cfpscr_thr1_l2[17] & (upd_i0_compare_thr1 & upd_i1_compare_thr1)))
    cfpscr_pipe_thr1_17_17 <= (_cfpscr_pipe_thr1_17_17_164 | (upd_i0_fpscr_thr1[9] & (((~upd_i0_compare_thr1) & upd_i0_thr1) & upd_i1_compare_thr1)))
    _cfpscr_pipe_thr1_18_18_165 = (((upd_i0_fpscr_thr1[10] & (~cfpscr_upd_i1_thr1)) | upd_i1_fpscr_thr1[10]) | (cfpscr_thr1_l2[18] & (upd_i0_compare_thr1 & (~upd_i1_thr1))))
    _cfpscr_pipe_thr1_18_18_166 = ((_cfpscr_pipe_thr1_18_18_165 | (cfpscr_thr1_l2[18] & (upd_i1_compare_thr1 & (~upd_i0_thr1)))) | (cfpscr_thr1_l2[18] & (upd_i0_compare_thr1 & upd_i1_compare_thr1)))
    cfpscr_pipe_thr1_18_18 <= (_cfpscr_pipe_thr1_18_18_166 | (upd_i0_fpscr_thr1[10] & (((~upd_i0_compare_thr1) & upd_i0_thr1) & upd_i1_compare_thr1)))
    cfpscr_pipe_thr1_19_19 <= ((cfpscr_thr1_l2[19] | upd_i0_fpscr_thr1[11]) | upd_i1_fpscr_thr1[11])
    cfpscr_pipe_thr1_20_20 <= ((cfpscr_thr1_l2[20] | upd_i0_fpscr_thr1[12]) | upd_i1_fpscr_thr1[12])
    cfpscr_pipe_thr1_21_21 <= ((cfpscr_thr1_l2[21] | upd_i0_fpscr_thr1[13]) | upd_i1_fpscr_thr1[13])
    cfpscr_pipe_thr1_22_22 <= ((cfpscr_thr1_l2[22] | upd_i0_fpscr_thr1[14]) | upd_i1_fpscr_thr1[14])
    cfpscr_pipe_thr1_23_23 <= ((cfpscr_thr1_l2[23] | upd_i0_fpscr_thr1[15]) | upd_i1_fpscr_thr1[15])
    cfpscr_pipe_thr1_24_24 <= ((cfpscr_thr1_l2[24] | upd_i0_fpscr_thr1[16]) | upd_i1_fpscr_thr1[16])
    cfpscr_pipe_thr1_25_25 <= ((cfpscr_thr1_l2[25] | upd_i0_fpscr_thr1[17]) | upd_i1_fpscr_thr1[17])
    cfpscr_pipe_thr1_26_26 <= ((cfpscr_thr1_l2[26] | upd_i0_fpscr_thr1[18]) | upd_i1_fpscr_thr1[18])
    cfpscr_pipe_thr1_27_27 <= ((cfpscr_thr1_l2[27] | upd_i0_fpscr_thr1[19]) | upd_i1_fpscr_thr1[19])
    cfpscr_pipe_thr1_28_28 <= ((cfpscr_thr1_l2[28] | upd_i0_fpscr_thr1[20]) | upd_i1_fpscr_thr1[20])
    cfpscr_pipe_thr1_31_31 <= cfpscr_thr1_l2[31]
    cfpscr_pipe_thr1 <= cat(
      lit(0, width: 4), cfpscr_pipe_thr1_31_31, lit(0, width: 1), lit(0, width: 1),
      cfpscr_pipe_thr1_28_28, cfpscr_pipe_thr1_27_27, cfpscr_pipe_thr1_26_26, cfpscr_pipe_thr1_25_25,
      cfpscr_pipe_thr1_24_24, cfpscr_pipe_thr1_23_23, cfpscr_pipe_thr1_22_22, cfpscr_pipe_thr1_21_21,
      cfpscr_pipe_thr1_20_20, cfpscr_pipe_thr1_19_19, cfpscr_pipe_thr1_18_18, cfpscr_pipe_thr1_17_17,
      cfpscr_pipe_thr1_16_16, cfpscr_pipe_thr1_15_15, cfpscr_pipe_thr1_14_14, cfpscr_pipe_thr1_13_13,
      cfpscr_pipe_thr1_12_12, lit(0, width: 1), cfpscr_pipe_thr1_10_10, cfpscr_pipe_thr1_9_9,
      cfpscr_pipe_thr1_8_8, cfpscr_pipe_thr1_7_0
    )
    _cfpscr_thr1_din_0_0_167 = (((cfpscr_thrx_cr[0] & (~ex7_mv_sel_0_0)) | (ex7_mv_data_3_0[0] & ex7_mv_sel_0_0)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_0_0 <= (_cfpscr_thr1_din_0_0_167 | (cfpscr_thr1_l2[0] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_1_1_168 = (((cfpscr_thrx_cr[1] & (~ex7_mv_sel_1_1)) | (ex7_mv_data_3_0[1] & ex7_mv_sel_1_1)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_1_1 <= (_cfpscr_thr1_din_1_1_168 | (cfpscr_thr1_l2[1] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_2_2_169 = (((cfpscr_thrx_cr[2] & (~ex7_mv_sel_2_2)) | (ex7_mv_data_3_0[2] & ex7_mv_sel_2_2)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_2_2 <= (_cfpscr_thr1_din_2_2_169 | (cfpscr_thr1_l2[2] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_3_3_170 = (((cfpscr_thrx_cr[3] & (~ex7_mv_sel_3_3)) | (ex7_mv_data_3_0[3] & ex7_mv_sel_3_3)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_3_3 <= (_cfpscr_thr1_din_3_3_170 | (cfpscr_thr1_l2[3] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_4_4_171 = (((cfpscr_thrx_cr[4] & (~ex7_mv_sel_4_4)) | (ex7_mv_data_7_4[0] & ex7_mv_sel_4_4)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_4_4 <= (_cfpscr_thr1_din_4_4_171 | (cfpscr_thr1_l2[4] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_5_5_172 = (((cfpscr_thrx_cr[5] & (~ex7_mv_sel_5_5)) | (ex7_mv_data_7_4[1] & ex7_mv_sel_5_5)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_5_5 <= (_cfpscr_thr1_din_5_5_172 | (cfpscr_thr1_l2[5] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_6_6_173 = (((cfpscr_thrx_cr[6] & (~ex7_mv_sel_6_6)) | (ex7_mv_data_7_4[2] & ex7_mv_sel_6_6)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_6_6 <= (_cfpscr_thr1_din_6_6_173 | (cfpscr_thr1_l2[6] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_7_7_174 = (((cfpscr_thrx_cr[7] & (~ex7_mv_sel_7_7)) | (ex7_mv_data_7_4[3] & ex7_mv_sel_7_7)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_7_7 <= (_cfpscr_thr1_din_7_7_174 | (cfpscr_thr1_l2[7] & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_8_8_175 = (((ex7_mrg[0] & (~ex7_mv_sel_8_8)) | (ex7_mv_data_11_8[0] & ex7_mv_sel_8_8)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_8_8 <= ((_cfpscr_thr1_din_8_8_175 | (cfpscr_pipe_thr1_8_8 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[8] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_9_9_176 = (((ex7_mrg[1] & (~ex7_mv_sel_9_9)) | (ex7_mv_data_11_8[1] & ex7_mv_sel_9_9)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_9_9 <= ((_cfpscr_thr1_din_9_9_176 | (cfpscr_pipe_thr1_9_9 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[9] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_10_10_177 = (((ex7_mrg[2] & (~ex7_mv_sel_10_10)) | (ex7_mv_data_11_8[2] & ex7_mv_sel_10_10)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_10_10 <= ((_cfpscr_thr1_din_10_10_177 | (cfpscr_pipe_thr1_10_10 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[10] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_12_12_178 = (((ex7_mrg[4] & (~ex7_mv_sel_12_12)) | (ex7_mv_data_15_12[0] & ex7_mv_sel_12_12)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_12_12 <= ((_cfpscr_thr1_din_12_12_178 | (cfpscr_pipe_thr1_12_12 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[12] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_13_13_179 = (((ex7_mrg[5] & (~ex7_mv_sel_13_13)) | (ex7_mv_data_15_12[1] & ex7_mv_sel_13_13)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_13_13 <= ((_cfpscr_thr1_din_13_13_179 | (cfpscr_pipe_thr1_13_13 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[13] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_14_14_180 = (((ex7_mrg[6] & (~ex7_mv_sel_14_14)) | (ex7_mv_data_15_12[2] & ex7_mv_sel_14_14)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_14_14 <= ((_cfpscr_thr1_din_14_14_180 | (cfpscr_pipe_thr1_14_14 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[14] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_15_15_181 = (((ex7_mrg[7] & (~ex7_mv_sel_15_15)) | (ex7_mv_data_15_12[3] & ex7_mv_sel_15_15)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_15_15 <= ((_cfpscr_thr1_din_15_15_181 | (cfpscr_pipe_thr1_15_15 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[15] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_16_16_182 = (((ex7_mrg[8] & (~ex7_mv_sel_16_16)) | (ex7_mv_data_19_16[0] & ex7_mv_sel_16_16)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_16_16 <= ((_cfpscr_thr1_din_16_16_182 | (cfpscr_pipe_thr1_16_16 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[16] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_17_17_183 = (((ex7_mrg[9] & (~ex7_mv_sel_17_17)) | (ex7_mv_data_19_16[1] & ex7_mv_sel_17_17)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_17_17 <= ((_cfpscr_thr1_din_17_17_183 | (cfpscr_pipe_thr1_17_17 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[17] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_18_18_184 = (((ex7_mrg[10] & (~ex7_mv_sel_18_18)) | (ex7_mv_data_19_16[2] & ex7_mv_sel_18_18)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_18_18 <= ((_cfpscr_thr1_din_18_18_184 | (cfpscr_pipe_thr1_18_18 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[18] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_19_19_185 = (((ex7_mrg[11] & (~ex7_mv_sel_19_19)) | (ex7_mv_data_19_16[3] & ex7_mv_sel_19_19)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_19_19 <= ((_cfpscr_thr1_din_19_19_185 | (cfpscr_pipe_thr1_19_19 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[19] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_20_20_186 = (((ex7_mrg[12] & (~ex7_mv_sel_20_20)) | (ex7_mv_data_23_20[0] & ex7_mv_sel_20_20)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_20_20 <= ((_cfpscr_thr1_din_20_20_186 | (cfpscr_pipe_thr1_20_20 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[20] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_21_21_187 = (((ex7_mrg[13] & (~ex7_mv_sel_21_21)) | (ex7_mv_data_23_20[1] & ex7_mv_sel_21_21)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_21_21 <= ((_cfpscr_thr1_din_21_21_187 | (cfpscr_pipe_thr1_21_21 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[21] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_22_22_188 = (((ex7_mrg[14] & (~ex7_mv_sel_22_22)) | (ex7_mv_data_23_20[2] & ex7_mv_sel_22_22)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_22_22 <= ((_cfpscr_thr1_din_22_22_188 | (cfpscr_pipe_thr1_22_22 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[22] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_23_23_189 = (((ex7_mrg[15] & (~ex7_mv_sel_23_23)) | (ex7_mv_data_23_20[3] & ex7_mv_sel_23_23)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_23_23 <= ((_cfpscr_thr1_din_23_23_189 | (cfpscr_pipe_thr1_23_23 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[23] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_24_24_190 = (((ex7_mrg[16] & (~ex7_mv_sel_24_24)) | (ex7_mv_data_27_24[0] & ex7_mv_sel_24_24)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_24_24 <= ((_cfpscr_thr1_din_24_24_190 | (cfpscr_pipe_thr1_24_24 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[24] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_25_25_191 = (((ex7_mrg[17] & (~ex7_mv_sel_25_25)) | (ex7_mv_data_27_24[1] & ex7_mv_sel_25_25)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_25_25 <= ((_cfpscr_thr1_din_25_25_191 | (cfpscr_pipe_thr1_25_25 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[25] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_26_26_192 = (((ex7_mrg[18] & (~ex7_mv_sel_26_26)) | (ex7_mv_data_27_24[2] & ex7_mv_sel_26_26)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_26_26 <= ((_cfpscr_thr1_din_26_26_192 | (cfpscr_pipe_thr1_26_26 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[26] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_27_27_193 = (((ex7_mrg[19] & (~ex7_mv_sel_27_27)) | (ex7_mv_data_27_24[3] & ex7_mv_sel_27_27)) & ex7_upd_move_thr1)
    cfpscr_thr1_din_27_27 <= ((_cfpscr_thr1_din_27_27_193 | (cfpscr_pipe_thr1_27_27 & cfpscr_upd_pipe_thr1)) | (cfpscr_thr1_l2[27] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_28_28_194 = ((_ex7_fpscr_din_20_20_95 & ex7_upd_move_thr1) | (cfpscr_pipe_thr1_28_28 & cfpscr_upd_pipe_thr1))
    cfpscr_thr1_din_28_28 <= (_cfpscr_thr1_din_28_28_194 | (cfpscr_thr1_l2[28] & (~(ex7_upd_move_thr1 | cfpscr_upd_pipe_thr1))))
    _cfpscr_thr1_din_29_29_195 = (((cfpscr_thr1_din_24_24 | cfpscr_thr1_din_23_23) | cfpscr_thr1_din_22_22) | cfpscr_thr1_din_21_21)
    _cfpscr_thr1_din_29_29_196 = (((_cfpscr_thr1_din_29_29_195 | cfpscr_thr1_din_20_20) | cfpscr_thr1_din_19_19) | cfpscr_thr1_din_10_10)
    cfpscr_thr1_din_29_29 <= ((_cfpscr_thr1_din_29_29_196 | cfpscr_thr1_din_9_9) | cfpscr_thr1_din_8_8)
    _cfpscr_thr1_din_30_30_197 = (((cfpscr_thr1_din_29_29 & cfpscr_thr1_din_7_7) | (cfpscr_thr1_din_28_28 & cfpscr_thr1_din_6_6)) | (cfpscr_thr1_din_27_27 & cfpscr_thr1_din_5_5))
    cfpscr_thr1_din_30_30 <= ((_cfpscr_thr1_din_30_30_197 | (cfpscr_thr1_din_26_26 & cfpscr_thr1_din_4_4)) | (cfpscr_thr1_din_25_25 & cfpscr_thr1_din_3_3))
    cfpscr_thr1_din_31_31 <= (((ex7_fpscr_move_31_31 & ex7_upd_move_thr1) | (cfpscr_pipe_thr1_31_31 & (~ex7_upd_move_thr1))) | (cfpscr_new_excp_thr1 & (~(((ex7_mtfsf | ex7_mtfsfi) & ex7_thread[2]) & (~f_dcd_ex7_cancel)))))
    cfpscr_thr1_din_32_32 <= ((ex7_fpscr_move_dfp[0] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[32] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_33_33 <= ((ex7_fpscr_move_dfp[1] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[33] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_34_34 <= ((ex7_fpscr_move_dfp[2] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[34] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_35_35 <= ((ex7_fpscr_move_dfp[3] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[35] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din <= cat(
      cfpscr_thr1_din_35_35, cfpscr_thr1_din_34_34, cfpscr_thr1_din_33_33, cfpscr_thr1_din_32_32,
      cfpscr_thr1_din_31_31, cfpscr_thr1_din_30_30, cfpscr_thr1_din_29_29, cfpscr_thr1_din_28_28,
      cfpscr_thr1_din_27_27, cfpscr_thr1_din_26_26, cfpscr_thr1_din_25_25, cfpscr_thr1_din_24_24,
      cfpscr_thr1_din_23_23, cfpscr_thr1_din_22_22, cfpscr_thr1_din_21_21, cfpscr_thr1_din_20_20,
      cfpscr_thr1_din_19_19, cfpscr_thr1_din_18_18, cfpscr_thr1_din_17_17, cfpscr_thr1_din_16_16,
      cfpscr_thr1_din_15_15, cfpscr_thr1_din_14_14, cfpscr_thr1_din_13_13, cfpscr_thr1_din_12_12,
      lit(0, width: 1), cfpscr_thr1_din_10_10, cfpscr_thr1_din_9_9, cfpscr_thr1_din_8_8,
      cfpscr_thr1_din_7_7, cfpscr_thr1_din_6_6, cfpscr_thr1_din_5_5, cfpscr_thr1_din_4_4,
      cfpscr_thr1_din_3_3, cfpscr_thr1_din_2_2, cfpscr_thr1_din_1_1, cfpscr_thr1_din_0_0
    )
    cfpscr_pipe_thr1_i0_7_0 <= cfpscr_thr1_l2[7..0]
    cfpscr_pipe_thr1_i0_8_8 <= (cfpscr_thr1_l2[8] | upd_i0_fpscr_thr1[0])
    cfpscr_pipe_thr1_i0_9_9 <= (cfpscr_thr1_l2[9] | upd_i0_fpscr_thr1[1])
    cfpscr_pipe_thr1_i0_10_10 <= cfpscr_thr1_l2[10]
    cfpscr_pipe_thr1_i0_12_12 <= ((upd_i0_fpscr_thr1[4] | (cfpscr_thr1_l2[12] & upd_i0_fprf_hold_thr1)) | (upd_i0_fpscr_thr1[4] & ((~upd_i0_fprf_hold_thr1) & upd_i0_thr1)))
    cfpscr_pipe_thr1_i0_13_13 <= ((upd_i0_fpscr_thr1[5] | (cfpscr_thr1_l2[13] & upd_i0_fprf_hold_thr1)) | (upd_i0_fpscr_thr1[5] & ((~upd_i0_fprf_hold_thr1) & upd_i0_thr1)))
    cfpscr_pipe_thr1_i0_14_14 <= ((upd_i0_fpscr_thr1[6] | (cfpscr_thr1_l2[14] & upd_i0_fprf_hold_thr1)) | (upd_i0_fpscr_thr1[6] & ((~upd_i0_fprf_hold_thr1) & upd_i0_thr1)))
    cfpscr_pipe_thr1_i0_15_15 <= ((upd_i0_fpscr_thr1[7] | (cfpscr_thr1_l2[15] & upd_i0_fprf_hold_thr1)) | (upd_i0_fpscr_thr1[7] & ((~upd_i0_fprf_hold_thr1) & upd_i0_thr1)))
    cfpscr_pipe_thr1_i0_16_16 <= ((upd_i0_fpscr_thr1[8] | (cfpscr_thr1_l2[16] & upd_i0_fprf_hold_47_thr1)) | (upd_i0_fpscr_thr1[8] & ((~upd_i0_fprf_hold_47_thr1) & upd_i0_thr1)))
    cfpscr_pipe_thr1_i0_17_17 <= ((upd_i0_fpscr_thr1[9] | (cfpscr_thr1_l2[17] & upd_i0_compare_thr1)) | (upd_i0_fpscr_thr1[9] & ((~upd_i0_compare_thr1) & upd_i0_thr1)))
    cfpscr_pipe_thr1_i0_18_18 <= ((upd_i0_fpscr_thr1[10] | (cfpscr_thr1_l2[18] & upd_i0_compare_thr1)) | (upd_i0_fpscr_thr1[10] & ((~upd_i0_compare_thr1) & upd_i0_thr1)))
    cfpscr_pipe_thr1_i0_19_19 <= (cfpscr_thr1_l2[19] | upd_i0_fpscr_thr1[11])
    cfpscr_pipe_thr1_i0_20_20 <= (cfpscr_thr1_l2[20] | upd_i0_fpscr_thr1[12])
    cfpscr_pipe_thr1_i0_21_21 <= (cfpscr_thr1_l2[21] | upd_i0_fpscr_thr1[13])
    cfpscr_pipe_thr1_i0_22_22 <= (cfpscr_thr1_l2[22] | upd_i0_fpscr_thr1[14])
    cfpscr_pipe_thr1_i0_23_23 <= (cfpscr_thr1_l2[23] | upd_i0_fpscr_thr1[15])
    cfpscr_pipe_thr1_i0_24_24 <= (cfpscr_thr1_l2[24] | upd_i0_fpscr_thr1[16])
    cfpscr_pipe_thr1_i0_25_25 <= (cfpscr_thr1_l2[25] | upd_i0_fpscr_thr1[17])
    cfpscr_pipe_thr1_i0_26_26 <= (cfpscr_thr1_l2[26] | upd_i0_fpscr_thr1[18])
    cfpscr_pipe_thr1_i0_27_27 <= (cfpscr_thr1_l2[27] | upd_i0_fpscr_thr1[19])
    cfpscr_pipe_thr1_i0_28_28 <= (cfpscr_thr1_l2[28] | upd_i0_fpscr_thr1[20])
    cfpscr_pipe_thr1_i0_31_31 <= cfpscr_thr1_l2[31]
    cfpscr_pipe_thr1_i0 <= cat(
      cfpscr_pipe_thr1_i0_31_31, lit(0, width: 1), lit(0, width: 1), cfpscr_pipe_thr1_i0_28_28,
      cfpscr_pipe_thr1_i0_27_27, cfpscr_pipe_thr1_i0_26_26, cfpscr_pipe_thr1_i0_25_25,
      cfpscr_pipe_thr1_i0_24_24, cfpscr_pipe_thr1_i0_23_23, cfpscr_pipe_thr1_i0_22_22,
      cfpscr_pipe_thr1_i0_21_21, cfpscr_pipe_thr1_i0_20_20, cfpscr_pipe_thr1_i0_19_19,
      cfpscr_pipe_thr1_i0_18_18, cfpscr_pipe_thr1_i0_17_17, cfpscr_pipe_thr1_i0_16_16,
      cfpscr_pipe_thr1_i0_15_15, cfpscr_pipe_thr1_i0_14_14, cfpscr_pipe_thr1_i0_13_13,
      cfpscr_pipe_thr1_i0_12_12, lit(0, width: 1), cfpscr_pipe_thr1_i0_10_10, cfpscr_pipe_thr1_i0_9_9,
      cfpscr_pipe_thr1_i0_8_8, cfpscr_pipe_thr1_i0_7_0
    )
    cfpscr_thr1_din_i0_0_0 <= (_cfpscr_thr1_din_0_0_167 | (cfpscr_thr1_l2[0] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_1_1 <= (_cfpscr_thr1_din_1_1_168 | (cfpscr_thr1_l2[1] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_2_2 <= (_cfpscr_thr1_din_2_2_169 | (cfpscr_thr1_l2[2] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_3_3 <= (_cfpscr_thr1_din_3_3_170 | (cfpscr_thr1_l2[3] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_4_4 <= (_cfpscr_thr1_din_4_4_171 | (cfpscr_thr1_l2[4] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_5_5 <= (_cfpscr_thr1_din_5_5_172 | (cfpscr_thr1_l2[5] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_6_6 <= (_cfpscr_thr1_din_6_6_173 | (cfpscr_thr1_l2[6] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_7_7 <= (_cfpscr_thr1_din_7_7_174 | (cfpscr_thr1_l2[7] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_8_8 <= ((_cfpscr_thr1_din_8_8_175 | (cfpscr_pipe_thr1_i0_8_8 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[8] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_9_9 <= ((_cfpscr_thr1_din_9_9_176 | (cfpscr_pipe_thr1_i0_9_9 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[9] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_10_10 <= ((_cfpscr_thr1_din_10_10_177 | (cfpscr_pipe_thr1_i0_10_10 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[10] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_12_12 <= ((_cfpscr_thr1_din_12_12_178 | (cfpscr_pipe_thr1_i0_12_12 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[12] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_13_13 <= ((_cfpscr_thr1_din_13_13_179 | (cfpscr_pipe_thr1_i0_13_13 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[13] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_14_14 <= ((_cfpscr_thr1_din_14_14_180 | (cfpscr_pipe_thr1_i0_14_14 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[14] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_15_15 <= ((_cfpscr_thr1_din_15_15_181 | (cfpscr_pipe_thr1_i0_15_15 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[15] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_16_16 <= ((_cfpscr_thr1_din_16_16_182 | (cfpscr_pipe_thr1_i0_16_16 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[16] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_17_17 <= ((_cfpscr_thr1_din_17_17_183 | (cfpscr_pipe_thr1_i0_17_17 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[17] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_18_18 <= ((_cfpscr_thr1_din_18_18_184 | (cfpscr_pipe_thr1_i0_18_18 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[18] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_19_19 <= ((_cfpscr_thr1_din_19_19_185 | (cfpscr_pipe_thr1_i0_19_19 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[19] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_20_20 <= ((_cfpscr_thr1_din_20_20_186 | (cfpscr_pipe_thr1_i0_20_20 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[20] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_21_21 <= ((_cfpscr_thr1_din_21_21_187 | (cfpscr_pipe_thr1_i0_21_21 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[21] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_22_22 <= ((_cfpscr_thr1_din_22_22_188 | (cfpscr_pipe_thr1_i0_22_22 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[22] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_23_23 <= ((_cfpscr_thr1_din_23_23_189 | (cfpscr_pipe_thr1_i0_23_23 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[23] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_24_24 <= ((_cfpscr_thr1_din_24_24_190 | (cfpscr_pipe_thr1_i0_24_24 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[24] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_25_25 <= ((_cfpscr_thr1_din_25_25_191 | (cfpscr_pipe_thr1_i0_25_25 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[25] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_26_26 <= ((_cfpscr_thr1_din_26_26_192 | (cfpscr_pipe_thr1_i0_26_26 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[26] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    cfpscr_thr1_din_i0_27_27 <= ((_cfpscr_thr1_din_27_27_193 | (cfpscr_pipe_thr1_i0_27_27 & cfpscr_upd_i0_thr1)) | (cfpscr_thr1_l2[27] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    _cfpscr_thr1_din_i0_28_28_198 = ((_ex7_fpscr_din_20_20_95 & ex7_upd_move_thr1) | (cfpscr_pipe_thr1_i0_28_28 & cfpscr_upd_i0_thr1))
    cfpscr_thr1_din_i0_28_28 <= (_cfpscr_thr1_din_i0_28_28_198 | (cfpscr_thr1_l2[28] & (~(ex7_upd_move_thr1 | cfpscr_upd_i0_thr1))))
    _cfpscr_thr1_din_i0_29_29_199 = (((cfpscr_thr1_din_i0_24_24 | cfpscr_thr1_din_i0_23_23) | cfpscr_thr1_din_i0_22_22) | cfpscr_thr1_din_i0_21_21)
    _cfpscr_thr1_din_i0_29_29_200 = (((_cfpscr_thr1_din_i0_29_29_199 | cfpscr_thr1_din_i0_20_20) | cfpscr_thr1_din_i0_19_19) | cfpscr_thr1_din_i0_10_10)
    cfpscr_thr1_din_i0_29_29 <= ((_cfpscr_thr1_din_i0_29_29_200 | cfpscr_thr1_din_i0_9_9) | cfpscr_thr1_din_i0_8_8)
    _cfpscr_thr1_din_i0_30_30_201 = ((cfpscr_thr1_din_i0_29_29 & cfpscr_thr1_din_i0_7_7) | (cfpscr_thr1_din_i0_28_28 & cfpscr_thr1_din_i0_6_6))
    _cfpscr_thr1_din_i0_30_30_202 = ((_cfpscr_thr1_din_i0_30_30_201 | (cfpscr_thr1_din_i0_27_27 & cfpscr_thr1_din_i0_5_5)) | (cfpscr_thr1_din_i0_26_26 & cfpscr_thr1_din_i0_4_4))
    cfpscr_thr1_din_i0_30_30 <= (_cfpscr_thr1_din_i0_30_30_202 | (cfpscr_thr1_din_i0_25_25 & cfpscr_thr1_din_i0_3_3))
    _cfpscr_thr1_din_i0_31_31_203 = ((ex7_fpscr_move_31_31 & ex7_upd_move_thr1) | (cfpscr_pipe_thr1_i0_31_31 & (~ex7_upd_move_thr1)))
    _cfpscr_thr1_din_i0_31_31_204 = (cfpscr_new_excp_thr1_i0 & (~(((ex7_mtfsf | ex7_mtfsfi) & ex7_thread[2]) & (~f_dcd_ex7_cancel))))
    cfpscr_thr1_din_i0_31_31 <= (_cfpscr_thr1_din_i0_31_31_203 | _cfpscr_thr1_din_i0_31_31_204)
    cfpscr_thr1_din_i0_32_32 <= ((ex7_fpscr_move_dfp[0] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[32] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_33_33 <= ((ex7_fpscr_move_dfp[1] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[33] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_34_34 <= ((ex7_fpscr_move_dfp[2] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[34] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0_35_35 <= ((ex7_fpscr_move_dfp[3] & ex7_upd_move_thr1) | (cfpscr_thr1_l2[35] & (~ex7_upd_move_thr1)))
    cfpscr_thr1_din_i0 <= cat(
      cfpscr_thr1_din_i0_35_35, cfpscr_thr1_din_i0_34_34, cfpscr_thr1_din_i0_33_33,
      cfpscr_thr1_din_i0_32_32, cfpscr_thr1_din_i0_31_31, cfpscr_thr1_din_i0_30_30,
      cfpscr_thr1_din_i0_29_29, cfpscr_thr1_din_i0_28_28, cfpscr_thr1_din_i0_27_27,
      cfpscr_thr1_din_i0_26_26, cfpscr_thr1_din_i0_25_25, cfpscr_thr1_din_i0_24_24,
      cfpscr_thr1_din_i0_23_23, cfpscr_thr1_din_i0_22_22, cfpscr_thr1_din_i0_21_21,
      cfpscr_thr1_din_i0_20_20, cfpscr_thr1_din_i0_19_19, cfpscr_thr1_din_i0_18_18,
      cfpscr_thr1_din_i0_17_17, cfpscr_thr1_din_i0_16_16, cfpscr_thr1_din_i0_15_15,
      cfpscr_thr1_din_i0_14_14, cfpscr_thr1_din_i0_13_13, cfpscr_thr1_din_i0_12_12, lit(0, width: 1),
      cfpscr_thr1_din_i0_10_10, cfpscr_thr1_din_i0_9_9, cfpscr_thr1_din_i0_8_8,
      cfpscr_thr1_din_i0_7_7, cfpscr_thr1_din_i0_6_6, cfpscr_thr1_din_i0_5_5, cfpscr_thr1_din_i0_4_4,
      cfpscr_thr1_din_i0_3_3, cfpscr_thr1_din_i0_2_2, cfpscr_thr1_din_i0_1_1, cfpscr_thr1_din_i0_0_0
    )
    act_spare_unused_0_0 <= act_lat_dout[0]
    act_spare_unused_1_1 <= act_lat_dout[1]
    act_spare_unused_2_2 <= act_lat_dout[12]
    act_spare_unused_3_3 <= act_lat_dout[13]
    act_spare_unused <= cat(act_spare_unused_3_3, act_spare_unused_2_2, act_spare_unused_1_1, act_spare_unused_0_0)
    cfpscr_thr1_l2 <= lit(0, width: 36)
    upd_i0_thr1 <= lit(0, width: 1)
    upd_i1_thr1 <= lit(0, width: 1)
  end
end
