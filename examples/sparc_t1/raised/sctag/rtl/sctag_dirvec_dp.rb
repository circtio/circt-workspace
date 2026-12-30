# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: sctag_dirvec_dp.v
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

# design/sys/iop/sctag/rtl/sctag_dirvec_dp.v:27 (fixed configuration)
class SctagDirvecDp < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "sctag_dirvec_dp"
  end

  output :dirdp_req_vec_c6, width: 8
  output :dirdp_way_info_c7, width: 3
  output :dirdp_inval_pckt_c7, width: 112
  output :so
  input :se
  input :si
  input :ic_cam_hit, width: 128
  input :dc_cam_hit, width: 128
  input :tagdp_lkup_addr11_c5
  input :sel_mux1_c6, width: 4
  input :sel_mux2_c6, width: 4
  input :sel_mux3_c6
  input :mux_vec_sel_c6, width: 4
  input :rclk

  wire :dc_cam_hit_c6, width: 128
  wire :ic_cam_hit_c6, width: 128
  wire :dc_cam_hit_c5, width: 128
  wire :ic_cam_hit_c5, width: 64
  wire :dirdp_inval_pckt_c6, width: 112
  wire :dirvecdp_way_info_c6, width: 3
  wire :dirvecdp_way_info_c7, width: 3
  wire :dc_dir_vec0_c6
  wire :ic_dir_vec0_c6
  wire :dir_hit_vec0_c6
  wire :enc_dc_vec0_way_c6, width: 2
  wire :enc_ic_vec0_way_c6, width: 2
  wire :enc_c_vec0_way_c6, width: 2
  wire :way_way_vld0_c6, width: 3
  wire :dc_dir_vec4_c6
  wire :ic_dir_vec4_c6
  wire :dir_hit_vec4_c6
  wire :enc_dc_vec4_way_c6, width: 2
  wire :enc_ic_vec4_way_c6, width: 2
  wire :enc_c_vec4_way_c6, width: 2
  wire :way_way_vld4_c6, width: 3
  wire :dc_dir_vec8_c6
  wire :ic_dir_vec8_c6
  wire :dir_hit_vec8_c6
  wire :enc_dc_vec8_way_c6, width: 2
  wire :enc_ic_vec8_way_c6, width: 2
  wire :enc_c_vec8_way_c6, width: 2
  wire :way_way_vld8_c6, width: 3
  wire :dc_dir_vec12_c6
  wire :ic_dir_vec12_c6
  wire :dir_hit_vec12_c6
  wire :enc_dc_vec12_way_c6, width: 2
  wire :enc_ic_vec12_way_c6, width: 2
  wire :enc_c_vec12_way_c6, width: 2
  wire :way_way_vld12_c6, width: 3
  wire :dc_dir_vec16_c6
  wire :ic_dir_vec16_c6
  wire :dir_hit_vec16_c6
  wire :enc_dc_vec16_way_c6, width: 2
  wire :enc_ic_vec16_way_c6, width: 2
  wire :enc_c_vec16_way_c6, width: 2
  wire :way_way_vld16_c6, width: 3
  wire :dc_dir_vec20_c6
  wire :ic_dir_vec20_c6
  wire :dir_hit_vec20_c6
  wire :enc_dc_vec20_way_c6, width: 2
  wire :enc_ic_vec20_way_c6, width: 2
  wire :enc_c_vec20_way_c6, width: 2
  wire :way_way_vld20_c6, width: 3
  wire :dc_dir_vec24_c6
  wire :ic_dir_vec24_c6
  wire :dir_hit_vec24_c6
  wire :enc_dc_vec24_way_c6, width: 2
  wire :enc_ic_vec24_way_c6, width: 2
  wire :enc_c_vec24_way_c6, width: 2
  wire :way_way_vld24_c6, width: 3
  wire :dc_dir_vec28_c6
  wire :ic_dir_vec28_c6
  wire :dir_hit_vec28_c6
  wire :enc_dc_vec28_way_c6, width: 2
  wire :enc_ic_vec28_way_c6, width: 2
  wire :enc_c_vec28_way_c6, width: 2
  wire :way_way_vld28_c6, width: 3
  wire :way_wayvld00_mux1_c6, width: 3
  wire :way_wayvld00_mux2_c6, width: 3
  wire :way_wayvld00_mux3_c6, width: 3
  wire :dc_dir_vec32_c6
  wire :dir_hit_vec32_c6
  wire :enc_dc_vec32_way_c6, width: 2
  wire :enc_c_vec32_way_c6, width: 2
  wire :way_way_vld32_c6, width: 3
  wire :dc_dir_vec36_c6
  wire :dir_hit_vec36_c6
  wire :enc_dc_vec36_way_c6, width: 2
  wire :enc_c_vec36_way_c6, width: 2
  wire :way_way_vld36_c6, width: 3
  wire :dc_dir_vec40_c6
  wire :dir_hit_vec40_c6
  wire :enc_dc_vec40_way_c6, width: 2
  wire :enc_c_vec40_way_c6, width: 2
  wire :way_way_vld40_c6, width: 3
  wire :dc_dir_vec44_c6
  wire :dir_hit_vec44_c6
  wire :enc_dc_vec44_way_c6, width: 2
  wire :enc_c_vec44_way_c6, width: 2
  wire :way_way_vld44_c6, width: 3
  wire :dc_dir_vec48_c6
  wire :dir_hit_vec48_c6
  wire :enc_dc_vec48_way_c6, width: 2
  wire :enc_c_vec48_way_c6, width: 2
  wire :way_way_vld48_c6, width: 3
  wire :dc_dir_vec52_c6
  wire :dir_hit_vec52_c6
  wire :enc_dc_vec52_way_c6, width: 2
  wire :enc_c_vec52_way_c6, width: 2
  wire :way_way_vld52_c6, width: 3
  wire :dc_dir_vec56_c6
  wire :dir_hit_vec56_c6
  wire :enc_dc_vec56_way_c6, width: 2
  wire :enc_c_vec56_way_c6, width: 2
  wire :way_way_vld56_c6, width: 3
  wire :dc_dir_vec60_c6
  wire :dir_hit_vec60_c6
  wire :enc_dc_vec60_way_c6, width: 2
  wire :enc_c_vec60_way_c6, width: 2
  wire :way_way_vld60_c6, width: 3
  wire :way_wayvld01_mux1_c6, width: 3
  wire :way_wayvld01_mux2_c6, width: 3
  wire :way_wayvld01_mux3_c6, width: 3
  wire :dc_dir_vec64_c6
  wire :ic_dir_vec64_c6
  wire :dir_hit_vec64_c6
  wire :enc_dc_vec64_way_c6, width: 2
  wire :enc_ic_vec64_way_c6, width: 2
  wire :enc_c_vec64_way_c6, width: 2
  wire :way_way_vld64_c6, width: 3
  wire :dc_dir_vec68_c6
  wire :ic_dir_vec68_c6
  wire :dir_hit_vec68_c6
  wire :enc_dc_vec68_way_c6, width: 2
  wire :enc_ic_vec68_way_c6, width: 2
  wire :enc_c_vec68_way_c6, width: 2
  wire :way_way_vld68_c6, width: 3
  wire :dc_dir_vec72_c6
  wire :ic_dir_vec72_c6
  wire :dir_hit_vec72_c6
  wire :enc_dc_vec72_way_c6, width: 2
  wire :enc_ic_vec72_way_c6, width: 2
  wire :enc_c_vec72_way_c6, width: 2
  wire :way_way_vld72_c6, width: 3
  wire :dc_dir_vec76_c6
  wire :ic_dir_vec76_c6
  wire :dir_hit_vec76_c6
  wire :enc_dc_vec76_way_c6, width: 2
  wire :enc_ic_vec76_way_c6, width: 2
  wire :enc_c_vec76_way_c6, width: 2
  wire :way_way_vld76_c6, width: 3
  wire :dc_dir_vec80_c6
  wire :ic_dir_vec80_c6
  wire :dir_hit_vec80_c6
  wire :enc_dc_vec80_way_c6, width: 2
  wire :enc_ic_vec80_way_c6, width: 2
  wire :enc_c_vec80_way_c6, width: 2
  wire :way_way_vld80_c6, width: 3
  wire :dc_dir_vec84_c6
  wire :ic_dir_vec84_c6
  wire :dir_hit_vec84_c6
  wire :enc_dc_vec84_way_c6, width: 2
  wire :enc_ic_vec84_way_c6, width: 2
  wire :enc_c_vec84_way_c6, width: 2
  wire :way_way_vld84_c6, width: 3
  wire :dc_dir_vec88_c6
  wire :ic_dir_vec88_c6
  wire :dir_hit_vec88_c6
  wire :enc_dc_vec88_way_c6, width: 2
  wire :enc_ic_vec88_way_c6, width: 2
  wire :enc_c_vec88_way_c6, width: 2
  wire :way_way_vld88_c6, width: 3
  wire :dc_dir_vec92_c6
  wire :ic_dir_vec92_c6
  wire :dir_hit_vec92_c6
  wire :enc_dc_vec92_way_c6, width: 2
  wire :enc_ic_vec92_way_c6, width: 2
  wire :enc_c_vec92_way_c6, width: 2
  wire :way_way_vld92_c6, width: 3
  wire :way_wayvld10_mux1_c6, width: 3
  wire :way_wayvld10_mux2_c6, width: 3
  wire :way_wayvld10_mux3_c6, width: 3
  wire :dc_dir_vec96_c6
  wire :dir_hit_vec96_c6
  wire :enc_dc_vec96_way_c6, width: 2
  wire :enc_c_vec96_way_c6, width: 2
  wire :way_way_vld96_c6, width: 3
  wire :dc_dir_vec100_c6
  wire :dir_hit_vec100_c6
  wire :enc_dc_vec100_way_c6, width: 2
  wire :enc_c_vec100_way_c6, width: 2
  wire :way_way_vld100_c6, width: 3
  wire :dc_dir_vec104_c6
  wire :dir_hit_vec104_c6
  wire :enc_dc_vec104_way_c6, width: 2
  wire :enc_c_vec104_way_c6, width: 2
  wire :way_way_vld104_c6, width: 3
  wire :dc_dir_vec108_c6
  wire :dir_hit_vec108_c6
  wire :enc_dc_vec108_way_c6, width: 2
  wire :enc_c_vec108_way_c6, width: 2
  wire :way_way_vld108_c6, width: 3
  wire :dc_dir_vec112_c6
  wire :dir_hit_vec112_c6
  wire :enc_dc_vec112_way_c6, width: 2
  wire :enc_c_vec112_way_c6, width: 2
  wire :way_way_vld112_c6, width: 3
  wire :dc_dir_vec116_c6
  wire :dir_hit_vec116_c6
  wire :enc_dc_vec116_way_c6, width: 2
  wire :enc_c_vec116_way_c6, width: 2
  wire :way_way_vld116_c6, width: 3
  wire :dc_dir_vec120_c6
  wire :dir_hit_vec120_c6
  wire :enc_dc_vec120_way_c6, width: 2
  wire :enc_c_vec120_way_c6, width: 2
  wire :way_way_vld120_c6, width: 3
  wire :dc_dir_vec124_c6
  wire :dir_hit_vec124_c6
  wire :enc_dc_vec124_way_c6, width: 2
  wire :enc_c_vec124_way_c6, width: 2
  wire :way_way_vld124_c6, width: 3
  wire :way_wayvld11_mux1_c6, width: 3
  wire :way_wayvld11_mux2_c6, width: 3
  wire :way_wayvld11_mux3_c6, width: 3
  wire :ff_dirdp_inval_pckt_c7_q, width: 112
  wire :ff_dirdp_inval_pckt_c7_si, width: 112
  wire :ff_dirvecdp_way_info_c7_q, width: 3
  wire :ff_dirvecdp_way_info_c7_si, width: 3
  wire :ff_dc_cam_hit_c6_q, width: 128
  wire :ff_dc_cam_hit_c6_si, width: 128
  wire :mux1_cam_hit_c5_dout, width: 32
  wire :mux1_cam_hit_c5_in0, width: 32
  wire :mux1_cam_hit_c5_in1, width: 32
  wire :mux1_cam_hit_c5_sel0
  wire :mux2_cam_hit_c5_dout, width: 32
  wire :mux2_cam_hit_c5_in0, width: 32
  wire :mux2_cam_hit_c5_in1, width: 32
  wire :mux2_cam_hit_c5_sel0
  wire :ff_dc1_cam_hit_c6_din, width: 32
  wire :ff_dc1_cam_hit_c6_q, width: 32
  wire :ff_dc1_cam_hit_c6_si, width: 32
  wire :ff_dc2_cam_hit_c6_din, width: 32
  wire :ff_dc2_cam_hit_c6_q, width: 32
  wire :ff_dc2_cam_hit_c6_si, width: 32
  wire :mux2_c_vec0_way_dout, width: 2
  wire :mux2_c_vec0_way_sel0
  wire :mux2_c_vec4_way_dout, width: 2
  wire :mux2_c_vec4_way_sel0
  wire :mux2_c_vec8_way_dout, width: 2
  wire :mux2_c_vec8_way_sel0
  wire :mux2_c_vec12_way_dout, width: 2
  wire :mux2_c_vec12_way_sel0
  wire :mux2_c_vec16_way_dout, width: 2
  wire :mux2_c_vec16_way_sel0
  wire :mux2_c_vec20_way_dout, width: 2
  wire :mux2_c_vec20_way_sel0
  wire :mux2_c_vec24_way_dout, width: 2
  wire :mux2_c_vec24_way_sel0
  wire :mux2_c_vec28_way_dout, width: 2
  wire :mux2_c_vec28_way_sel0
  wire :mux1_way_way_wayvld00_c6_dout, width: 3
  wire :mux1_way_way_wayvld00_c6_sel0
  wire :mux1_way_way_wayvld00_c6_sel1
  wire :mux1_way_way_wayvld00_c6_sel2
  wire :mux1_way_way_wayvld00_c6_sel3
  wire :mux2_way_way_wayvld00_c6_dout, width: 3
  wire :mux2_way_way_wayvld00_c6_sel0
  wire :mux2_way_way_wayvld00_c6_sel1
  wire :mux2_way_way_wayvld00_c6_sel2
  wire :mux2_way_way_wayvld00_c6_sel3
  wire :mux3_way_way_wayvld00_c6_dout, width: 3
  wire :mux3_way_way_wayvld00_c6_sel1
  wire :mux1_way_way_wayvld01_c6_dout, width: 3
  wire :mux1_way_way_wayvld01_c6_sel0
  wire :mux1_way_way_wayvld01_c6_sel1
  wire :mux1_way_way_wayvld01_c6_sel2
  wire :mux1_way_way_wayvld01_c6_sel3
  wire :mux2_way_way_wayvld01_c6_dout, width: 3
  wire :mux2_way_way_wayvld01_c6_sel0
  wire :mux2_way_way_wayvld01_c6_sel1
  wire :mux2_way_way_wayvld01_c6_sel2
  wire :mux2_way_way_wayvld01_c6_sel3
  wire :mux3_way_way_wayvld01_c6_dout, width: 3
  wire :mux3_way_way_wayvld01_c6_sel1
  wire :mux2_c_vec64_way_dout, width: 2
  wire :mux2_c_vec64_way_sel0
  wire :mux2_c_vec68_way_dout, width: 2
  wire :mux2_c_vec68_way_sel0
  wire :mux2_c_vec72_way_dout, width: 2
  wire :mux2_c_vec72_way_sel0
  wire :mux2_c_vec76_way_dout, width: 2
  wire :mux2_c_vec76_way_sel0
  wire :mux2_c_vec80_way_dout, width: 2
  wire :mux2_c_vec80_way_sel0
  wire :mux2_c_vec84_way_dout, width: 2
  wire :mux2_c_vec84_way_sel0
  wire :mux2_c_vec88_way_dout, width: 2
  wire :mux2_c_vec88_way_sel0
  wire :mux2_c_vec92_way_dout, width: 2
  wire :mux2_c_vec92_way_sel0
  wire :mux1_way_way_wayvld10_c6_dout, width: 3
  wire :mux1_way_way_wayvld10_c6_sel0
  wire :mux1_way_way_wayvld10_c6_sel1
  wire :mux1_way_way_wayvld10_c6_sel2
  wire :mux1_way_way_wayvld10_c6_sel3
  wire :mux2_way_way_wayvld10_c6_dout, width: 3
  wire :mux2_way_way_wayvld10_c6_sel0
  wire :mux2_way_way_wayvld10_c6_sel1
  wire :mux2_way_way_wayvld10_c6_sel2
  wire :mux2_way_way_wayvld10_c6_sel3
  wire :mux3_way_way_wayvld10_c6_dout, width: 3
  wire :mux3_way_way_wayvld10_c6_sel1
  wire :mux1_way_way_wayvld11_c6_dout, width: 3
  wire :mux1_way_way_wayvld11_c6_sel0
  wire :mux1_way_way_wayvld11_c6_sel1
  wire :mux1_way_way_wayvld11_c6_sel2
  wire :mux1_way_way_wayvld11_c6_sel3
  wire :mux2_way_way_wayvld11_c6_dout, width: 3
  wire :mux2_way_way_wayvld11_c6_sel0
  wire :mux2_way_way_wayvld11_c6_sel1
  wire :mux2_way_way_wayvld11_c6_sel2
  wire :mux2_way_way_wayvld11_c6_sel3
  wire :mux3_way_way_wayvld11_c6_dout, width: 3
  wire :mux3_way_way_wayvld11_c6_sel1
  wire :mux_way_waywayvld_c6_dout, width: 3
  wire :mux_way_waywayvld_c6_sel0
  wire :mux_way_waywayvld_c6_sel1
  wire :mux_way_waywayvld_c6_sel2
  wire :mux_way_waywayvld_c6_sel3
  wire :enc_dc_vec0_way_c6_0_0
  wire :enc_dc_vec0_way_c6_1_1
  wire :enc_ic_vec0_way_c6_0_0
  wire :enc_ic_vec0_way_c6_1_1
  wire :way_way_vld0_c6_0_0
  wire :way_way_vld0_c6_1_1
  wire :enc_dc_vec4_way_c6_0_0
  wire :enc_dc_vec4_way_c6_1_1
  wire :enc_ic_vec4_way_c6_0_0
  wire :enc_ic_vec4_way_c6_1_1
  wire :way_way_vld4_c6_0_0
  wire :way_way_vld4_c6_1_1
  wire :enc_dc_vec8_way_c6_0_0
  wire :enc_dc_vec8_way_c6_1_1
  wire :enc_ic_vec8_way_c6_0_0
  wire :enc_ic_vec8_way_c6_1_1
  wire :way_way_vld8_c6_0_0
  wire :way_way_vld8_c6_1_1
  wire :enc_dc_vec12_way_c6_0_0
  wire :enc_dc_vec12_way_c6_1_1
  wire :enc_ic_vec12_way_c6_0_0
  wire :enc_ic_vec12_way_c6_1_1
  wire :way_way_vld12_c6_0_0
  wire :way_way_vld12_c6_1_1
  wire :enc_dc_vec16_way_c6_0_0
  wire :enc_dc_vec16_way_c6_1_1
  wire :enc_ic_vec16_way_c6_0_0
  wire :enc_ic_vec16_way_c6_1_1
  wire :way_way_vld16_c6_0_0
  wire :way_way_vld16_c6_1_1
  wire :enc_dc_vec20_way_c6_0_0
  wire :enc_dc_vec20_way_c6_1_1
  wire :enc_ic_vec20_way_c6_0_0
  wire :enc_ic_vec20_way_c6_1_1
  wire :way_way_vld20_c6_0_0
  wire :way_way_vld20_c6_1_1
  wire :enc_dc_vec24_way_c6_0_0
  wire :enc_dc_vec24_way_c6_1_1
  wire :enc_ic_vec24_way_c6_0_0
  wire :enc_ic_vec24_way_c6_1_1
  wire :way_way_vld24_c6_0_0
  wire :way_way_vld24_c6_1_1
  wire :enc_dc_vec28_way_c6_0_0
  wire :enc_dc_vec28_way_c6_1_1
  wire :enc_ic_vec28_way_c6_0_0
  wire :enc_ic_vec28_way_c6_1_1
  wire :way_way_vld28_c6_0_0
  wire :way_way_vld28_c6_1_1
  wire :enc_dc_vec32_way_c6_0_0
  wire :enc_dc_vec32_way_c6_1_1
  wire :way_way_vld32_c6_0_0
  wire :way_way_vld32_c6_1_1
  wire :enc_dc_vec36_way_c6_0_0
  wire :enc_dc_vec36_way_c6_1_1
  wire :way_way_vld36_c6_0_0
  wire :way_way_vld36_c6_1_1
  wire :enc_dc_vec40_way_c6_0_0
  wire :enc_dc_vec40_way_c6_1_1
  wire :way_way_vld40_c6_0_0
  wire :way_way_vld40_c6_1_1
  wire :enc_dc_vec44_way_c6_0_0
  wire :enc_dc_vec44_way_c6_1_1
  wire :way_way_vld44_c6_0_0
  wire :way_way_vld44_c6_1_1
  wire :enc_dc_vec48_way_c6_0_0
  wire :enc_dc_vec48_way_c6_1_1
  wire :way_way_vld48_c6_0_0
  wire :way_way_vld48_c6_1_1
  wire :enc_dc_vec52_way_c6_0_0
  wire :enc_dc_vec52_way_c6_1_1
  wire :way_way_vld52_c6_0_0
  wire :way_way_vld52_c6_1_1
  wire :enc_dc_vec56_way_c6_0_0
  wire :enc_dc_vec56_way_c6_1_1
  wire :way_way_vld56_c6_0_0
  wire :way_way_vld56_c6_1_1
  wire :enc_dc_vec60_way_c6_0_0
  wire :enc_dc_vec60_way_c6_1_1
  wire :way_way_vld60_c6_0_0
  wire :way_way_vld60_c6_1_1
  wire :enc_dc_vec64_way_c6_0_0
  wire :enc_dc_vec64_way_c6_1_1
  wire :enc_ic_vec64_way_c6_0_0
  wire :enc_ic_vec64_way_c6_1_1
  wire :way_way_vld64_c6_0_0
  wire :way_way_vld64_c6_1_1
  wire :enc_dc_vec68_way_c6_0_0
  wire :enc_dc_vec68_way_c6_1_1
  wire :enc_ic_vec68_way_c6_0_0
  wire :enc_ic_vec68_way_c6_1_1
  wire :way_way_vld68_c6_0_0
  wire :way_way_vld68_c6_1_1
  wire :enc_dc_vec72_way_c6_0_0
  wire :enc_dc_vec72_way_c6_1_1
  wire :enc_ic_vec72_way_c6_0_0
  wire :enc_ic_vec72_way_c6_1_1
  wire :way_way_vld72_c6_0_0
  wire :way_way_vld72_c6_1_1
  wire :enc_dc_vec76_way_c6_0_0
  wire :enc_dc_vec76_way_c6_1_1
  wire :enc_ic_vec76_way_c6_0_0
  wire :enc_ic_vec76_way_c6_1_1
  wire :way_way_vld76_c6_0_0
  wire :way_way_vld76_c6_1_1
  wire :enc_dc_vec80_way_c6_0_0
  wire :enc_dc_vec80_way_c6_1_1
  wire :enc_ic_vec80_way_c6_0_0
  wire :enc_ic_vec80_way_c6_1_1
  wire :way_way_vld80_c6_0_0
  wire :way_way_vld80_c6_1_1
  wire :enc_dc_vec84_way_c6_0_0
  wire :enc_dc_vec84_way_c6_1_1
  wire :enc_ic_vec84_way_c6_0_0
  wire :enc_ic_vec84_way_c6_1_1
  wire :way_way_vld84_c6_0_0
  wire :way_way_vld84_c6_1_1
  wire :enc_dc_vec88_way_c6_0_0
  wire :enc_dc_vec88_way_c6_1_1
  wire :enc_ic_vec88_way_c6_0_0
  wire :enc_ic_vec88_way_c6_1_1
  wire :way_way_vld88_c6_0_0
  wire :way_way_vld88_c6_1_1
  wire :enc_dc_vec92_way_c6_0_0
  wire :enc_dc_vec92_way_c6_1_1
  wire :enc_ic_vec92_way_c6_0_0
  wire :enc_ic_vec92_way_c6_1_1
  wire :way_way_vld92_c6_0_0
  wire :way_way_vld92_c6_1_1
  wire :enc_dc_vec96_way_c6_0_0
  wire :enc_dc_vec96_way_c6_1_1
  wire :way_way_vld96_c6_0_0
  wire :way_way_vld96_c6_1_1
  wire :enc_dc_vec100_way_c6_0_0
  wire :enc_dc_vec100_way_c6_1_1
  wire :way_way_vld100_c6_0_0
  wire :way_way_vld100_c6_1_1
  wire :enc_dc_vec104_way_c6_0_0
  wire :enc_dc_vec104_way_c6_1_1
  wire :way_way_vld104_c6_0_0
  wire :way_way_vld104_c6_1_1
  wire :enc_dc_vec108_way_c6_0_0
  wire :enc_dc_vec108_way_c6_1_1
  wire :way_way_vld108_c6_0_0
  wire :way_way_vld108_c6_1_1
  wire :enc_dc_vec112_way_c6_0_0
  wire :enc_dc_vec112_way_c6_1_1
  wire :way_way_vld112_c6_0_0
  wire :way_way_vld112_c6_1_1
  wire :enc_dc_vec116_way_c6_0_0
  wire :enc_dc_vec116_way_c6_1_1
  wire :way_way_vld116_c6_0_0
  wire :way_way_vld116_c6_1_1
  wire :enc_dc_vec120_way_c6_0_0
  wire :enc_dc_vec120_way_c6_1_1
  wire :way_way_vld120_c6_0_0
  wire :way_way_vld120_c6_1_1
  wire :enc_dc_vec124_way_c6_0_0
  wire :enc_dc_vec124_way_c6_1_1
  wire :way_way_vld124_c6_0_0
  wire :way_way_vld124_c6_1_1
  wire :dirdp_req_vec_c6_0_0
  wire :dirdp_req_vec_c6_1_1
  wire :dirdp_req_vec_c6_2_2
  wire :dirdp_req_vec_c6_3_3
  wire :dirdp_req_vec_c6_4_4
  wire :dirdp_req_vec_c6_5_5
  wire :dirdp_req_vec_c6_6_6
  wire :dirdp_req_vec_c6_7_7
  wire :dirdp_inval_pckt_c6_31_0, width: 32
  wire :dirdp_inval_pckt_c6_55_32, width: 24
  wire :dirdp_inval_pckt_c6_87_56, width: 32
  wire :dirdp_inval_pckt_c6_111_88, width: 24

  instance :ff_dirdp_inval_pckt_c7, DffS149, SIZE: 112
  port :dirdp_inval_pckt_c6 => [:ff_dirdp_inval_pckt_c7, :din]
  port :rclk => [:ff_dirdp_inval_pckt_c7, :clk]
  port [:ff_dirdp_inval_pckt_c7, :q] => :ff_dirdp_inval_pckt_c7_q
  port :se => [:ff_dirdp_inval_pckt_c7, :se]
  port :ff_dirdp_inval_pckt_c7_si => [:ff_dirdp_inval_pckt_c7, :si]

  instance :ff_dirvecdp_way_info_c7, DffS67, SIZE: 3
  port :dirvecdp_way_info_c6 => [:ff_dirvecdp_way_info_c7, :din]
  port :rclk => [:ff_dirvecdp_way_info_c7, :clk]
  port [:ff_dirvecdp_way_info_c7, :q] => :ff_dirvecdp_way_info_c7_q
  port :se => [:ff_dirvecdp_way_info_c7, :se]
  port :ff_dirvecdp_way_info_c7_si => [:ff_dirvecdp_way_info_c7, :si]

  instance :ff_dc_cam_hit_c6, DffS150, SIZE: 128
  port :dc_cam_hit_c5 => [:ff_dc_cam_hit_c6, :din]
  port :rclk => [:ff_dc_cam_hit_c6, :clk]
  port [:ff_dc_cam_hit_c6, :q] => :ff_dc_cam_hit_c6_q
  port :se => [:ff_dc_cam_hit_c6, :se]
  port :ff_dc_cam_hit_c6_si => [:ff_dc_cam_hit_c6, :si]

  instance :mux1_cam_hit_c5, Mux2ds75, SIZE: 32
  port [:mux1_cam_hit_c5, :dout] => :mux1_cam_hit_c5_dout
  port :mux1_cam_hit_c5_in0 => [:mux1_cam_hit_c5, :in0]
  port :mux1_cam_hit_c5_in1 => [:mux1_cam_hit_c5, :in1]
  port :mux1_cam_hit_c5_sel0 => [:mux1_cam_hit_c5, :sel0]
  port :tagdp_lkup_addr11_c5 => [:mux1_cam_hit_c5, :sel1]

  instance :mux2_cam_hit_c5, Mux2ds75, SIZE: 32
  port [:mux2_cam_hit_c5, :dout] => :mux2_cam_hit_c5_dout
  port :mux2_cam_hit_c5_in0 => [:mux2_cam_hit_c5, :in0]
  port :mux2_cam_hit_c5_in1 => [:mux2_cam_hit_c5, :in1]
  port :mux2_cam_hit_c5_sel0 => [:mux2_cam_hit_c5, :sel0]
  port :tagdp_lkup_addr11_c5 => [:mux2_cam_hit_c5, :sel1]

  instance :ff_dc1_cam_hit_c6, DffS3, SIZE: 32
  port :ff_dc1_cam_hit_c6_din => [:ff_dc1_cam_hit_c6, :din]
  port :rclk => [:ff_dc1_cam_hit_c6, :clk]
  port [:ff_dc1_cam_hit_c6, :q] => :ff_dc1_cam_hit_c6_q
  port :se => [:ff_dc1_cam_hit_c6, :se]
  port :ff_dc1_cam_hit_c6_si => [:ff_dc1_cam_hit_c6, :si]

  instance :ff_dc2_cam_hit_c6, DffS3, SIZE: 32
  port :ff_dc2_cam_hit_c6_din => [:ff_dc2_cam_hit_c6, :din]
  port :rclk => [:ff_dc2_cam_hit_c6, :clk]
  port [:ff_dc2_cam_hit_c6, :q] => :ff_dc2_cam_hit_c6_q
  port :se => [:ff_dc2_cam_hit_c6, :se]
  port :ff_dc2_cam_hit_c6_si => [:ff_dc2_cam_hit_c6, :si]

  instance :mux2_c_vec0_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec0_way, :dout] => :mux2_c_vec0_way_dout
  port :enc_dc_vec0_way_c6 => [:mux2_c_vec0_way, :in0]
  port :enc_ic_vec0_way_c6 => [:mux2_c_vec0_way, :in1]
  port :mux2_c_vec0_way_sel0 => [:mux2_c_vec0_way, :sel0]
  port :ic_dir_vec0_c6 => [:mux2_c_vec0_way, :sel1]

  instance :mux2_c_vec4_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec4_way, :dout] => :mux2_c_vec4_way_dout
  port :enc_dc_vec4_way_c6 => [:mux2_c_vec4_way, :in0]
  port :enc_ic_vec4_way_c6 => [:mux2_c_vec4_way, :in1]
  port :mux2_c_vec4_way_sel0 => [:mux2_c_vec4_way, :sel0]
  port :ic_dir_vec4_c6 => [:mux2_c_vec4_way, :sel1]

  instance :mux2_c_vec8_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec8_way, :dout] => :mux2_c_vec8_way_dout
  port :enc_dc_vec8_way_c6 => [:mux2_c_vec8_way, :in0]
  port :enc_ic_vec8_way_c6 => [:mux2_c_vec8_way, :in1]
  port :mux2_c_vec8_way_sel0 => [:mux2_c_vec8_way, :sel0]
  port :ic_dir_vec8_c6 => [:mux2_c_vec8_way, :sel1]

  instance :mux2_c_vec12_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec12_way, :dout] => :mux2_c_vec12_way_dout
  port :enc_dc_vec12_way_c6 => [:mux2_c_vec12_way, :in0]
  port :enc_ic_vec12_way_c6 => [:mux2_c_vec12_way, :in1]
  port :mux2_c_vec12_way_sel0 => [:mux2_c_vec12_way, :sel0]
  port :ic_dir_vec12_c6 => [:mux2_c_vec12_way, :sel1]

  instance :mux2_c_vec16_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec16_way, :dout] => :mux2_c_vec16_way_dout
  port :enc_dc_vec16_way_c6 => [:mux2_c_vec16_way, :in0]
  port :enc_ic_vec16_way_c6 => [:mux2_c_vec16_way, :in1]
  port :mux2_c_vec16_way_sel0 => [:mux2_c_vec16_way, :sel0]
  port :ic_dir_vec16_c6 => [:mux2_c_vec16_way, :sel1]

  instance :mux2_c_vec20_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec20_way, :dout] => :mux2_c_vec20_way_dout
  port :enc_dc_vec20_way_c6 => [:mux2_c_vec20_way, :in0]
  port :enc_ic_vec20_way_c6 => [:mux2_c_vec20_way, :in1]
  port :mux2_c_vec20_way_sel0 => [:mux2_c_vec20_way, :sel0]
  port :ic_dir_vec20_c6 => [:mux2_c_vec20_way, :sel1]

  instance :mux2_c_vec24_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec24_way, :dout] => :mux2_c_vec24_way_dout
  port :enc_dc_vec24_way_c6 => [:mux2_c_vec24_way, :in0]
  port :enc_ic_vec24_way_c6 => [:mux2_c_vec24_way, :in1]
  port :mux2_c_vec24_way_sel0 => [:mux2_c_vec24_way, :sel0]
  port :ic_dir_vec24_c6 => [:mux2_c_vec24_way, :sel1]

  instance :mux2_c_vec28_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec28_way, :dout] => :mux2_c_vec28_way_dout
  port :enc_dc_vec28_way_c6 => [:mux2_c_vec28_way, :in0]
  port :enc_ic_vec28_way_c6 => [:mux2_c_vec28_way, :in1]
  port :mux2_c_vec28_way_sel0 => [:mux2_c_vec28_way, :sel0]
  port :ic_dir_vec28_c6 => [:mux2_c_vec28_way, :sel1]

  instance :mux1_way_way_wayvld00_c6, Mux4ds115, SIZE: 3
  port [:mux1_way_way_wayvld00_c6, :dout] => :mux1_way_way_wayvld00_c6_dout
  port :way_way_vld0_c6 => [:mux1_way_way_wayvld00_c6, :in0]
  port :way_way_vld4_c6 => [:mux1_way_way_wayvld00_c6, :in1]
  port :way_way_vld8_c6 => [:mux1_way_way_wayvld00_c6, :in2]
  port :way_way_vld12_c6 => [:mux1_way_way_wayvld00_c6, :in3]
  port :mux1_way_way_wayvld00_c6_sel0 => [:mux1_way_way_wayvld00_c6, :sel0]
  port :mux1_way_way_wayvld00_c6_sel1 => [:mux1_way_way_wayvld00_c6, :sel1]
  port :mux1_way_way_wayvld00_c6_sel2 => [:mux1_way_way_wayvld00_c6, :sel2]
  port :mux1_way_way_wayvld00_c6_sel3 => [:mux1_way_way_wayvld00_c6, :sel3]

  instance :mux2_way_way_wayvld00_c6, Mux4ds115, SIZE: 3
  port [:mux2_way_way_wayvld00_c6, :dout] => :mux2_way_way_wayvld00_c6_dout
  port :way_way_vld16_c6 => [:mux2_way_way_wayvld00_c6, :in0]
  port :way_way_vld20_c6 => [:mux2_way_way_wayvld00_c6, :in1]
  port :way_way_vld24_c6 => [:mux2_way_way_wayvld00_c6, :in2]
  port :way_way_vld28_c6 => [:mux2_way_way_wayvld00_c6, :in3]
  port :mux2_way_way_wayvld00_c6_sel0 => [:mux2_way_way_wayvld00_c6, :sel0]
  port :mux2_way_way_wayvld00_c6_sel1 => [:mux2_way_way_wayvld00_c6, :sel1]
  port :mux2_way_way_wayvld00_c6_sel2 => [:mux2_way_way_wayvld00_c6, :sel2]
  port :mux2_way_way_wayvld00_c6_sel3 => [:mux2_way_way_wayvld00_c6, :sel3]

  instance :mux3_way_way_wayvld00_c6, Mux2ds91, SIZE: 3
  port [:mux3_way_way_wayvld00_c6, :dout] => :mux3_way_way_wayvld00_c6_dout
  port :way_wayvld00_mux1_c6 => [:mux3_way_way_wayvld00_c6, :in0]
  port :way_wayvld00_mux2_c6 => [:mux3_way_way_wayvld00_c6, :in1]
  port :sel_mux3_c6 => [:mux3_way_way_wayvld00_c6, :sel0]
  port :mux3_way_way_wayvld00_c6_sel1 => [:mux3_way_way_wayvld00_c6, :sel1]

  instance :mux1_way_way_wayvld01_c6, Mux4ds115, SIZE: 3
  port [:mux1_way_way_wayvld01_c6, :dout] => :mux1_way_way_wayvld01_c6_dout
  port :way_way_vld32_c6 => [:mux1_way_way_wayvld01_c6, :in0]
  port :way_way_vld36_c6 => [:mux1_way_way_wayvld01_c6, :in1]
  port :way_way_vld40_c6 => [:mux1_way_way_wayvld01_c6, :in2]
  port :way_way_vld44_c6 => [:mux1_way_way_wayvld01_c6, :in3]
  port :mux1_way_way_wayvld01_c6_sel0 => [:mux1_way_way_wayvld01_c6, :sel0]
  port :mux1_way_way_wayvld01_c6_sel1 => [:mux1_way_way_wayvld01_c6, :sel1]
  port :mux1_way_way_wayvld01_c6_sel2 => [:mux1_way_way_wayvld01_c6, :sel2]
  port :mux1_way_way_wayvld01_c6_sel3 => [:mux1_way_way_wayvld01_c6, :sel3]

  instance :mux2_way_way_wayvld01_c6, Mux4ds115, SIZE: 3
  port [:mux2_way_way_wayvld01_c6, :dout] => :mux2_way_way_wayvld01_c6_dout
  port :way_way_vld48_c6 => [:mux2_way_way_wayvld01_c6, :in0]
  port :way_way_vld52_c6 => [:mux2_way_way_wayvld01_c6, :in1]
  port :way_way_vld56_c6 => [:mux2_way_way_wayvld01_c6, :in2]
  port :way_way_vld60_c6 => [:mux2_way_way_wayvld01_c6, :in3]
  port :mux2_way_way_wayvld01_c6_sel0 => [:mux2_way_way_wayvld01_c6, :sel0]
  port :mux2_way_way_wayvld01_c6_sel1 => [:mux2_way_way_wayvld01_c6, :sel1]
  port :mux2_way_way_wayvld01_c6_sel2 => [:mux2_way_way_wayvld01_c6, :sel2]
  port :mux2_way_way_wayvld01_c6_sel3 => [:mux2_way_way_wayvld01_c6, :sel3]

  instance :mux3_way_way_wayvld01_c6, Mux2ds91, SIZE: 3
  port [:mux3_way_way_wayvld01_c6, :dout] => :mux3_way_way_wayvld01_c6_dout
  port :way_wayvld01_mux1_c6 => [:mux3_way_way_wayvld01_c6, :in0]
  port :way_wayvld01_mux2_c6 => [:mux3_way_way_wayvld01_c6, :in1]
  port :sel_mux3_c6 => [:mux3_way_way_wayvld01_c6, :sel0]
  port :mux3_way_way_wayvld01_c6_sel1 => [:mux3_way_way_wayvld01_c6, :sel1]

  instance :mux2_c_vec64_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec64_way, :dout] => :mux2_c_vec64_way_dout
  port :enc_dc_vec64_way_c6 => [:mux2_c_vec64_way, :in0]
  port :enc_ic_vec64_way_c6 => [:mux2_c_vec64_way, :in1]
  port :mux2_c_vec64_way_sel0 => [:mux2_c_vec64_way, :sel0]
  port :ic_dir_vec64_c6 => [:mux2_c_vec64_way, :sel1]

  instance :mux2_c_vec68_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec68_way, :dout] => :mux2_c_vec68_way_dout
  port :enc_dc_vec68_way_c6 => [:mux2_c_vec68_way, :in0]
  port :enc_ic_vec68_way_c6 => [:mux2_c_vec68_way, :in1]
  port :mux2_c_vec68_way_sel0 => [:mux2_c_vec68_way, :sel0]
  port :ic_dir_vec68_c6 => [:mux2_c_vec68_way, :sel1]

  instance :mux2_c_vec72_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec72_way, :dout] => :mux2_c_vec72_way_dout
  port :enc_dc_vec72_way_c6 => [:mux2_c_vec72_way, :in0]
  port :enc_ic_vec72_way_c6 => [:mux2_c_vec72_way, :in1]
  port :mux2_c_vec72_way_sel0 => [:mux2_c_vec72_way, :sel0]
  port :ic_dir_vec72_c6 => [:mux2_c_vec72_way, :sel1]

  instance :mux2_c_vec76_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec76_way, :dout] => :mux2_c_vec76_way_dout
  port :enc_dc_vec76_way_c6 => [:mux2_c_vec76_way, :in0]
  port :enc_ic_vec76_way_c6 => [:mux2_c_vec76_way, :in1]
  port :mux2_c_vec76_way_sel0 => [:mux2_c_vec76_way, :sel0]
  port :ic_dir_vec76_c6 => [:mux2_c_vec76_way, :sel1]

  instance :mux2_c_vec80_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec80_way, :dout] => :mux2_c_vec80_way_dout
  port :enc_dc_vec80_way_c6 => [:mux2_c_vec80_way, :in0]
  port :enc_ic_vec80_way_c6 => [:mux2_c_vec80_way, :in1]
  port :mux2_c_vec80_way_sel0 => [:mux2_c_vec80_way, :sel0]
  port :ic_dir_vec80_c6 => [:mux2_c_vec80_way, :sel1]

  instance :mux2_c_vec84_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec84_way, :dout] => :mux2_c_vec84_way_dout
  port :enc_dc_vec84_way_c6 => [:mux2_c_vec84_way, :in0]
  port :enc_ic_vec84_way_c6 => [:mux2_c_vec84_way, :in1]
  port :mux2_c_vec84_way_sel0 => [:mux2_c_vec84_way, :sel0]
  port :ic_dir_vec84_c6 => [:mux2_c_vec84_way, :sel1]

  instance :mux2_c_vec88_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec88_way, :dout] => :mux2_c_vec88_way_dout
  port :enc_dc_vec88_way_c6 => [:mux2_c_vec88_way, :in0]
  port :enc_ic_vec88_way_c6 => [:mux2_c_vec88_way, :in1]
  port :mux2_c_vec88_way_sel0 => [:mux2_c_vec88_way, :sel0]
  port :ic_dir_vec88_c6 => [:mux2_c_vec88_way, :sel1]

  instance :mux2_c_vec92_way, Mux2ds104, SIZE: 2
  port [:mux2_c_vec92_way, :dout] => :mux2_c_vec92_way_dout
  port :enc_dc_vec92_way_c6 => [:mux2_c_vec92_way, :in0]
  port :enc_ic_vec92_way_c6 => [:mux2_c_vec92_way, :in1]
  port :mux2_c_vec92_way_sel0 => [:mux2_c_vec92_way, :sel0]
  port :ic_dir_vec92_c6 => [:mux2_c_vec92_way, :sel1]

  instance :mux1_way_way_wayvld10_c6, Mux4ds115, SIZE: 3
  port [:mux1_way_way_wayvld10_c6, :dout] => :mux1_way_way_wayvld10_c6_dout
  port :way_way_vld64_c6 => [:mux1_way_way_wayvld10_c6, :in0]
  port :way_way_vld68_c6 => [:mux1_way_way_wayvld10_c6, :in1]
  port :way_way_vld72_c6 => [:mux1_way_way_wayvld10_c6, :in2]
  port :way_way_vld76_c6 => [:mux1_way_way_wayvld10_c6, :in3]
  port :mux1_way_way_wayvld10_c6_sel0 => [:mux1_way_way_wayvld10_c6, :sel0]
  port :mux1_way_way_wayvld10_c6_sel1 => [:mux1_way_way_wayvld10_c6, :sel1]
  port :mux1_way_way_wayvld10_c6_sel2 => [:mux1_way_way_wayvld10_c6, :sel2]
  port :mux1_way_way_wayvld10_c6_sel3 => [:mux1_way_way_wayvld10_c6, :sel3]

  instance :mux2_way_way_wayvld10_c6, Mux4ds115, SIZE: 3
  port [:mux2_way_way_wayvld10_c6, :dout] => :mux2_way_way_wayvld10_c6_dout
  port :way_way_vld80_c6 => [:mux2_way_way_wayvld10_c6, :in0]
  port :way_way_vld84_c6 => [:mux2_way_way_wayvld10_c6, :in1]
  port :way_way_vld88_c6 => [:mux2_way_way_wayvld10_c6, :in2]
  port :way_way_vld92_c6 => [:mux2_way_way_wayvld10_c6, :in3]
  port :mux2_way_way_wayvld10_c6_sel0 => [:mux2_way_way_wayvld10_c6, :sel0]
  port :mux2_way_way_wayvld10_c6_sel1 => [:mux2_way_way_wayvld10_c6, :sel1]
  port :mux2_way_way_wayvld10_c6_sel2 => [:mux2_way_way_wayvld10_c6, :sel2]
  port :mux2_way_way_wayvld10_c6_sel3 => [:mux2_way_way_wayvld10_c6, :sel3]

  instance :mux3_way_way_wayvld10_c6, Mux2ds91, SIZE: 3
  port [:mux3_way_way_wayvld10_c6, :dout] => :mux3_way_way_wayvld10_c6_dout
  port :way_wayvld10_mux1_c6 => [:mux3_way_way_wayvld10_c6, :in0]
  port :way_wayvld10_mux2_c6 => [:mux3_way_way_wayvld10_c6, :in1]
  port :sel_mux3_c6 => [:mux3_way_way_wayvld10_c6, :sel0]
  port :mux3_way_way_wayvld10_c6_sel1 => [:mux3_way_way_wayvld10_c6, :sel1]

  instance :mux1_way_way_wayvld11_c6, Mux4ds115, SIZE: 3
  port [:mux1_way_way_wayvld11_c6, :dout] => :mux1_way_way_wayvld11_c6_dout
  port :way_way_vld96_c6 => [:mux1_way_way_wayvld11_c6, :in0]
  port :way_way_vld100_c6 => [:mux1_way_way_wayvld11_c6, :in1]
  port :way_way_vld104_c6 => [:mux1_way_way_wayvld11_c6, :in2]
  port :way_way_vld108_c6 => [:mux1_way_way_wayvld11_c6, :in3]
  port :mux1_way_way_wayvld11_c6_sel0 => [:mux1_way_way_wayvld11_c6, :sel0]
  port :mux1_way_way_wayvld11_c6_sel1 => [:mux1_way_way_wayvld11_c6, :sel1]
  port :mux1_way_way_wayvld11_c6_sel2 => [:mux1_way_way_wayvld11_c6, :sel2]
  port :mux1_way_way_wayvld11_c6_sel3 => [:mux1_way_way_wayvld11_c6, :sel3]

  instance :mux2_way_way_wayvld11_c6, Mux4ds115, SIZE: 3
  port [:mux2_way_way_wayvld11_c6, :dout] => :mux2_way_way_wayvld11_c6_dout
  port :way_way_vld112_c6 => [:mux2_way_way_wayvld11_c6, :in0]
  port :way_way_vld116_c6 => [:mux2_way_way_wayvld11_c6, :in1]
  port :way_way_vld120_c6 => [:mux2_way_way_wayvld11_c6, :in2]
  port :way_way_vld124_c6 => [:mux2_way_way_wayvld11_c6, :in3]
  port :mux2_way_way_wayvld11_c6_sel0 => [:mux2_way_way_wayvld11_c6, :sel0]
  port :mux2_way_way_wayvld11_c6_sel1 => [:mux2_way_way_wayvld11_c6, :sel1]
  port :mux2_way_way_wayvld11_c6_sel2 => [:mux2_way_way_wayvld11_c6, :sel2]
  port :mux2_way_way_wayvld11_c6_sel3 => [:mux2_way_way_wayvld11_c6, :sel3]

  instance :mux3_way_way_wayvld11_c6, Mux2ds91, SIZE: 3
  port [:mux3_way_way_wayvld11_c6, :dout] => :mux3_way_way_wayvld11_c6_dout
  port :way_wayvld11_mux1_c6 => [:mux3_way_way_wayvld11_c6, :in0]
  port :way_wayvld11_mux2_c6 => [:mux3_way_way_wayvld11_c6, :in1]
  port :sel_mux3_c6 => [:mux3_way_way_wayvld11_c6, :sel0]
  port :mux3_way_way_wayvld11_c6_sel1 => [:mux3_way_way_wayvld11_c6, :sel1]

  instance :mux_way_waywayvld_c6, Mux4ds115, SIZE: 3
  port [:mux_way_waywayvld_c6, :dout] => :mux_way_waywayvld_c6_dout
  port :way_wayvld00_mux3_c6 => [:mux_way_waywayvld_c6, :in0]
  port :way_wayvld01_mux3_c6 => [:mux_way_waywayvld_c6, :in1]
  port :way_wayvld10_mux3_c6 => [:mux_way_waywayvld_c6, :in2]
  port :way_wayvld11_mux3_c6 => [:mux_way_waywayvld_c6, :in3]
  port :mux_way_waywayvld_c6_sel0 => [:mux_way_waywayvld_c6, :sel0]
  port :mux_way_waywayvld_c6_sel1 => [:mux_way_waywayvld_c6, :sel1]
  port :mux_way_waywayvld_c6_sel2 => [:mux_way_waywayvld_c6, :sel2]
  port :mux_way_waywayvld_c6_sel3 => [:mux_way_waywayvld_c6, :sel3]

  behavior do
    dirdp_way_info_c7 <= dirvecdp_way_info_c7
    dc_cam_hit_c5 <= dc_cam_hit
    dc_dir_vec0_c6 <= (((dc_cam_hit_c6[0] | dc_cam_hit_c6[1]) | dc_cam_hit_c6[2]) | dc_cam_hit_c6[3])
    ic_dir_vec0_c6 <= (((ff_dc1_cam_hit_c6_q[0] | ff_dc1_cam_hit_c6_q[1]) | ff_dc1_cam_hit_c6_q[2]) | ff_dc1_cam_hit_c6_q[3])
    dir_hit_vec0_c6 <= (dc_dir_vec0_c6 | ic_dir_vec0_c6)
    dc_dir_vec4_c6 <= (((dc_cam_hit_c6[4] | dc_cam_hit_c6[5]) | dc_cam_hit_c6[6]) | dc_cam_hit_c6[7])
    ic_dir_vec4_c6 <= (((ff_dc1_cam_hit_c6_q[4] | ff_dc1_cam_hit_c6_q[5]) | ff_dc1_cam_hit_c6_q[6]) | ff_dc1_cam_hit_c6_q[7])
    dir_hit_vec4_c6 <= (dc_dir_vec4_c6 | ic_dir_vec4_c6)
    dc_dir_vec8_c6 <= (((dc_cam_hit_c6[8] | dc_cam_hit_c6[9]) | dc_cam_hit_c6[10]) | dc_cam_hit_c6[11])
    ic_dir_vec8_c6 <= (((ff_dc1_cam_hit_c6_q[8] | ff_dc1_cam_hit_c6_q[9]) | ff_dc1_cam_hit_c6_q[10]) | ff_dc1_cam_hit_c6_q[11])
    dir_hit_vec8_c6 <= (dc_dir_vec8_c6 | ic_dir_vec8_c6)
    dc_dir_vec12_c6 <= (((dc_cam_hit_c6[12] | dc_cam_hit_c6[13]) | dc_cam_hit_c6[14]) | dc_cam_hit_c6[15])
    ic_dir_vec12_c6 <= (((ff_dc1_cam_hit_c6_q[12] | ff_dc1_cam_hit_c6_q[13]) | ff_dc1_cam_hit_c6_q[14]) | ff_dc1_cam_hit_c6_q[15])
    dir_hit_vec12_c6 <= (dc_dir_vec12_c6 | ic_dir_vec12_c6)
    dc_dir_vec16_c6 <= (((dc_cam_hit_c6[16] | dc_cam_hit_c6[17]) | dc_cam_hit_c6[18]) | dc_cam_hit_c6[19])
    ic_dir_vec16_c6 <= (((ff_dc1_cam_hit_c6_q[16] | ff_dc1_cam_hit_c6_q[17]) | ff_dc1_cam_hit_c6_q[18]) | ff_dc1_cam_hit_c6_q[19])
    dir_hit_vec16_c6 <= (dc_dir_vec16_c6 | ic_dir_vec16_c6)
    dc_dir_vec20_c6 <= (((dc_cam_hit_c6[20] | dc_cam_hit_c6[21]) | dc_cam_hit_c6[22]) | dc_cam_hit_c6[23])
    ic_dir_vec20_c6 <= (((ff_dc1_cam_hit_c6_q[20] | ff_dc1_cam_hit_c6_q[21]) | ff_dc1_cam_hit_c6_q[22]) | ff_dc1_cam_hit_c6_q[23])
    dir_hit_vec20_c6 <= (dc_dir_vec20_c6 | ic_dir_vec20_c6)
    dc_dir_vec24_c6 <= (((dc_cam_hit_c6[24] | dc_cam_hit_c6[25]) | dc_cam_hit_c6[26]) | dc_cam_hit_c6[27])
    ic_dir_vec24_c6 <= (((ff_dc1_cam_hit_c6_q[24] | ff_dc1_cam_hit_c6_q[25]) | ff_dc1_cam_hit_c6_q[26]) | ff_dc1_cam_hit_c6_q[27])
    dir_hit_vec24_c6 <= (dc_dir_vec24_c6 | ic_dir_vec24_c6)
    dc_dir_vec28_c6 <= (((dc_cam_hit_c6[28] | dc_cam_hit_c6[29]) | dc_cam_hit_c6[30]) | dc_cam_hit_c6[31])
    ic_dir_vec28_c6 <= (((ff_dc1_cam_hit_c6_q[28] | ff_dc1_cam_hit_c6_q[29]) | ff_dc1_cam_hit_c6_q[30]) | ff_dc1_cam_hit_c6_q[31])
    dir_hit_vec28_c6 <= (dc_dir_vec28_c6 | ic_dir_vec28_c6)
    dc_dir_vec32_c6 <= (((dc_cam_hit_c6[32] | dc_cam_hit_c6[33]) | dc_cam_hit_c6[34]) | dc_cam_hit_c6[35])
    dir_hit_vec32_c6 <= dc_dir_vec32_c6
    enc_c_vec32_way_c6 <= enc_dc_vec32_way_c6
    dc_dir_vec36_c6 <= (((dc_cam_hit_c6[36] | dc_cam_hit_c6[37]) | dc_cam_hit_c6[38]) | dc_cam_hit_c6[39])
    dir_hit_vec36_c6 <= dc_dir_vec36_c6
    enc_c_vec36_way_c6 <= enc_dc_vec36_way_c6
    dc_dir_vec40_c6 <= (((dc_cam_hit_c6[40] | dc_cam_hit_c6[41]) | dc_cam_hit_c6[42]) | dc_cam_hit_c6[43])
    dir_hit_vec40_c6 <= dc_dir_vec40_c6
    enc_c_vec40_way_c6 <= enc_dc_vec40_way_c6
    dc_dir_vec44_c6 <= (((dc_cam_hit_c6[44] | dc_cam_hit_c6[45]) | dc_cam_hit_c6[46]) | dc_cam_hit_c6[47])
    dir_hit_vec44_c6 <= dc_dir_vec44_c6
    enc_c_vec44_way_c6 <= enc_dc_vec44_way_c6
    dc_dir_vec48_c6 <= (((dc_cam_hit_c6[48] | dc_cam_hit_c6[49]) | dc_cam_hit_c6[50]) | dc_cam_hit_c6[51])
    dir_hit_vec48_c6 <= dc_dir_vec48_c6
    enc_c_vec48_way_c6 <= enc_dc_vec48_way_c6
    dc_dir_vec52_c6 <= (((dc_cam_hit_c6[52] | dc_cam_hit_c6[53]) | dc_cam_hit_c6[54]) | dc_cam_hit_c6[55])
    dir_hit_vec52_c6 <= dc_dir_vec52_c6
    enc_c_vec52_way_c6 <= enc_dc_vec52_way_c6
    dc_dir_vec56_c6 <= (((dc_cam_hit_c6[56] | dc_cam_hit_c6[57]) | dc_cam_hit_c6[58]) | dc_cam_hit_c6[59])
    dir_hit_vec56_c6 <= dc_dir_vec56_c6
    enc_c_vec56_way_c6 <= enc_dc_vec56_way_c6
    dc_dir_vec60_c6 <= (((dc_cam_hit_c6[60] | dc_cam_hit_c6[61]) | dc_cam_hit_c6[62]) | dc_cam_hit_c6[63])
    dir_hit_vec60_c6 <= dc_dir_vec60_c6
    enc_c_vec60_way_c6 <= enc_dc_vec60_way_c6
    dc_dir_vec64_c6 <= (((dc_cam_hit_c6[64] | dc_cam_hit_c6[65]) | dc_cam_hit_c6[66]) | dc_cam_hit_c6[67])
    ic_dir_vec64_c6 <= (((ff_dc2_cam_hit_c6_q[0] | ff_dc2_cam_hit_c6_q[1]) | ff_dc2_cam_hit_c6_q[2]) | ff_dc2_cam_hit_c6_q[3])
    dir_hit_vec64_c6 <= (dc_dir_vec64_c6 | ic_dir_vec64_c6)
    dc_dir_vec68_c6 <= (((dc_cam_hit_c6[68] | dc_cam_hit_c6[69]) | dc_cam_hit_c6[70]) | dc_cam_hit_c6[71])
    ic_dir_vec68_c6 <= (((ff_dc2_cam_hit_c6_q[4] | ff_dc2_cam_hit_c6_q[5]) | ff_dc2_cam_hit_c6_q[6]) | ff_dc2_cam_hit_c6_q[7])
    dir_hit_vec68_c6 <= (dc_dir_vec68_c6 | ic_dir_vec68_c6)
    dc_dir_vec72_c6 <= (((dc_cam_hit_c6[72] | dc_cam_hit_c6[73]) | dc_cam_hit_c6[74]) | dc_cam_hit_c6[75])
    ic_dir_vec72_c6 <= (((ff_dc2_cam_hit_c6_q[8] | ff_dc2_cam_hit_c6_q[9]) | ff_dc2_cam_hit_c6_q[10]) | ff_dc2_cam_hit_c6_q[11])
    dir_hit_vec72_c6 <= (dc_dir_vec72_c6 | ic_dir_vec72_c6)
    dc_dir_vec76_c6 <= (((dc_cam_hit_c6[76] | dc_cam_hit_c6[77]) | dc_cam_hit_c6[78]) | dc_cam_hit_c6[79])
    ic_dir_vec76_c6 <= (((ff_dc2_cam_hit_c6_q[12] | ff_dc2_cam_hit_c6_q[13]) | ff_dc2_cam_hit_c6_q[14]) | ff_dc2_cam_hit_c6_q[15])
    dir_hit_vec76_c6 <= (dc_dir_vec76_c6 | ic_dir_vec76_c6)
    dc_dir_vec80_c6 <= (((dc_cam_hit_c6[80] | dc_cam_hit_c6[81]) | dc_cam_hit_c6[82]) | dc_cam_hit_c6[83])
    ic_dir_vec80_c6 <= (((ff_dc2_cam_hit_c6_q[16] | ff_dc2_cam_hit_c6_q[17]) | ff_dc2_cam_hit_c6_q[18]) | ff_dc2_cam_hit_c6_q[19])
    dir_hit_vec80_c6 <= (dc_dir_vec80_c6 | ic_dir_vec80_c6)
    dc_dir_vec84_c6 <= (((dc_cam_hit_c6[84] | dc_cam_hit_c6[85]) | dc_cam_hit_c6[86]) | dc_cam_hit_c6[87])
    ic_dir_vec84_c6 <= (((ff_dc2_cam_hit_c6_q[20] | ff_dc2_cam_hit_c6_q[21]) | ff_dc2_cam_hit_c6_q[22]) | ff_dc2_cam_hit_c6_q[23])
    dir_hit_vec84_c6 <= (dc_dir_vec84_c6 | ic_dir_vec84_c6)
    dc_dir_vec88_c6 <= (((dc_cam_hit_c6[88] | dc_cam_hit_c6[89]) | dc_cam_hit_c6[90]) | dc_cam_hit_c6[91])
    ic_dir_vec88_c6 <= (((ff_dc2_cam_hit_c6_q[24] | ff_dc2_cam_hit_c6_q[25]) | ff_dc2_cam_hit_c6_q[26]) | ff_dc2_cam_hit_c6_q[27])
    dir_hit_vec88_c6 <= (dc_dir_vec88_c6 | ic_dir_vec88_c6)
    dc_dir_vec92_c6 <= (((dc_cam_hit_c6[92] | dc_cam_hit_c6[93]) | dc_cam_hit_c6[94]) | dc_cam_hit_c6[95])
    ic_dir_vec92_c6 <= (((ff_dc2_cam_hit_c6_q[28] | ff_dc2_cam_hit_c6_q[29]) | ff_dc2_cam_hit_c6_q[30]) | ff_dc2_cam_hit_c6_q[31])
    dir_hit_vec92_c6 <= (dc_dir_vec92_c6 | ic_dir_vec92_c6)
    dc_dir_vec96_c6 <= (((dc_cam_hit_c6[96] | dc_cam_hit_c6[97]) | dc_cam_hit_c6[98]) | dc_cam_hit_c6[99])
    dir_hit_vec96_c6 <= dc_dir_vec96_c6
    enc_c_vec96_way_c6 <= enc_dc_vec96_way_c6
    dc_dir_vec100_c6 <= (((dc_cam_hit_c6[100] | dc_cam_hit_c6[101]) | dc_cam_hit_c6[102]) | dc_cam_hit_c6[103])
    dir_hit_vec100_c6 <= dc_dir_vec100_c6
    enc_c_vec100_way_c6 <= enc_dc_vec100_way_c6
    dc_dir_vec104_c6 <= (((dc_cam_hit_c6[104] | dc_cam_hit_c6[105]) | dc_cam_hit_c6[106]) | dc_cam_hit_c6[107])
    dir_hit_vec104_c6 <= dc_dir_vec104_c6
    enc_c_vec104_way_c6 <= enc_dc_vec104_way_c6
    dc_dir_vec108_c6 <= (((dc_cam_hit_c6[108] | dc_cam_hit_c6[109]) | dc_cam_hit_c6[110]) | dc_cam_hit_c6[111])
    dir_hit_vec108_c6 <= dc_dir_vec108_c6
    enc_c_vec108_way_c6 <= enc_dc_vec108_way_c6
    dc_dir_vec112_c6 <= (((dc_cam_hit_c6[112] | dc_cam_hit_c6[113]) | dc_cam_hit_c6[114]) | dc_cam_hit_c6[115])
    dir_hit_vec112_c6 <= dc_dir_vec112_c6
    enc_c_vec112_way_c6 <= enc_dc_vec112_way_c6
    dc_dir_vec116_c6 <= (((dc_cam_hit_c6[116] | dc_cam_hit_c6[117]) | dc_cam_hit_c6[118]) | dc_cam_hit_c6[119])
    dir_hit_vec116_c6 <= dc_dir_vec116_c6
    enc_c_vec116_way_c6 <= enc_dc_vec116_way_c6
    dc_dir_vec120_c6 <= (((dc_cam_hit_c6[120] | dc_cam_hit_c6[121]) | dc_cam_hit_c6[122]) | dc_cam_hit_c6[123])
    dir_hit_vec120_c6 <= dc_dir_vec120_c6
    enc_c_vec120_way_c6 <= enc_dc_vec120_way_c6
    dc_dir_vec124_c6 <= (((dc_cam_hit_c6[124] | dc_cam_hit_c6[125]) | dc_cam_hit_c6[126]) | dc_cam_hit_c6[127])
    dir_hit_vec124_c6 <= dc_dir_vec124_c6
    enc_c_vec124_way_c6 <= enc_dc_vec124_way_c6
    dirdp_inval_pckt_c7 <= ff_dirdp_inval_pckt_c7_q
    ff_dirdp_inval_pckt_c7_si <= lit(0, width: 112)
    dirvecdp_way_info_c7 <= ff_dirvecdp_way_info_c7_q
    ff_dirvecdp_way_info_c7_si <= lit(0, width: 3)
    dc_cam_hit_c6 <= ff_dc_cam_hit_c6_q
    ff_dc_cam_hit_c6_si <= lit(0, width: 128)
    mux1_cam_hit_c5_in0 <= ic_cam_hit[31..0]
    mux1_cam_hit_c5_in1 <= ic_cam_hit[63..32]
    mux1_cam_hit_c5_sel0 <= (~tagdp_lkup_addr11_c5)
    mux2_cam_hit_c5_in0 <= ic_cam_hit[95..64]
    mux2_cam_hit_c5_in1 <= ic_cam_hit[127..96]
    mux2_cam_hit_c5_sel0 <= (~tagdp_lkup_addr11_c5)
    ff_dc1_cam_hit_c6_din <= mux1_cam_hit_c5_dout
    ff_dc1_cam_hit_c6_si <= lit(0, width: 32)
    ff_dc2_cam_hit_c6_din <= mux2_cam_hit_c5_dout
    ff_dc2_cam_hit_c6_si <= lit(0, width: 32)
    enc_c_vec0_way_c6 <= mux2_c_vec0_way_dout
    mux2_c_vec0_way_sel0 <= (~ic_dir_vec0_c6)
    enc_c_vec4_way_c6 <= mux2_c_vec4_way_dout
    mux2_c_vec4_way_sel0 <= (~ic_dir_vec4_c6)
    enc_c_vec8_way_c6 <= mux2_c_vec8_way_dout
    mux2_c_vec8_way_sel0 <= (~ic_dir_vec8_c6)
    enc_c_vec12_way_c6 <= mux2_c_vec12_way_dout
    mux2_c_vec12_way_sel0 <= (~ic_dir_vec12_c6)
    enc_c_vec16_way_c6 <= mux2_c_vec16_way_dout
    mux2_c_vec16_way_sel0 <= (~ic_dir_vec16_c6)
    enc_c_vec20_way_c6 <= mux2_c_vec20_way_dout
    mux2_c_vec20_way_sel0 <= (~ic_dir_vec20_c6)
    enc_c_vec24_way_c6 <= mux2_c_vec24_way_dout
    mux2_c_vec24_way_sel0 <= (~ic_dir_vec24_c6)
    enc_c_vec28_way_c6 <= mux2_c_vec28_way_dout
    mux2_c_vec28_way_sel0 <= (~ic_dir_vec28_c6)
    way_wayvld00_mux1_c6 <= mux1_way_way_wayvld00_c6_dout
    mux1_way_way_wayvld00_c6_sel0 <= sel_mux1_c6[0]
    mux1_way_way_wayvld00_c6_sel1 <= sel_mux1_c6[1]
    mux1_way_way_wayvld00_c6_sel2 <= sel_mux1_c6[2]
    mux1_way_way_wayvld00_c6_sel3 <= sel_mux1_c6[3]
    way_wayvld00_mux2_c6 <= mux2_way_way_wayvld00_c6_dout
    mux2_way_way_wayvld00_c6_sel0 <= sel_mux2_c6[0]
    mux2_way_way_wayvld00_c6_sel1 <= sel_mux2_c6[1]
    mux2_way_way_wayvld00_c6_sel2 <= sel_mux2_c6[2]
    mux2_way_way_wayvld00_c6_sel3 <= sel_mux2_c6[3]
    way_wayvld00_mux3_c6 <= mux3_way_way_wayvld00_c6_dout
    mux3_way_way_wayvld00_c6_sel1 <= (~sel_mux3_c6)
    way_wayvld01_mux1_c6 <= mux1_way_way_wayvld01_c6_dout
    mux1_way_way_wayvld01_c6_sel0 <= sel_mux1_c6[0]
    mux1_way_way_wayvld01_c6_sel1 <= sel_mux1_c6[1]
    mux1_way_way_wayvld01_c6_sel2 <= sel_mux1_c6[2]
    mux1_way_way_wayvld01_c6_sel3 <= sel_mux1_c6[3]
    way_wayvld01_mux2_c6 <= mux2_way_way_wayvld01_c6_dout
    mux2_way_way_wayvld01_c6_sel0 <= sel_mux2_c6[0]
    mux2_way_way_wayvld01_c6_sel1 <= sel_mux2_c6[1]
    mux2_way_way_wayvld01_c6_sel2 <= sel_mux2_c6[2]
    mux2_way_way_wayvld01_c6_sel3 <= sel_mux2_c6[3]
    way_wayvld01_mux3_c6 <= mux3_way_way_wayvld01_c6_dout
    mux3_way_way_wayvld01_c6_sel1 <= (~sel_mux3_c6)
    enc_c_vec64_way_c6 <= mux2_c_vec64_way_dout
    mux2_c_vec64_way_sel0 <= (~ic_dir_vec64_c6)
    enc_c_vec68_way_c6 <= mux2_c_vec68_way_dout
    mux2_c_vec68_way_sel0 <= (~ic_dir_vec68_c6)
    enc_c_vec72_way_c6 <= mux2_c_vec72_way_dout
    mux2_c_vec72_way_sel0 <= (~ic_dir_vec72_c6)
    enc_c_vec76_way_c6 <= mux2_c_vec76_way_dout
    mux2_c_vec76_way_sel0 <= (~ic_dir_vec76_c6)
    enc_c_vec80_way_c6 <= mux2_c_vec80_way_dout
    mux2_c_vec80_way_sel0 <= (~ic_dir_vec80_c6)
    enc_c_vec84_way_c6 <= mux2_c_vec84_way_dout
    mux2_c_vec84_way_sel0 <= (~ic_dir_vec84_c6)
    enc_c_vec88_way_c6 <= mux2_c_vec88_way_dout
    mux2_c_vec88_way_sel0 <= (~ic_dir_vec88_c6)
    enc_c_vec92_way_c6 <= mux2_c_vec92_way_dout
    mux2_c_vec92_way_sel0 <= (~ic_dir_vec92_c6)
    way_wayvld10_mux1_c6 <= mux1_way_way_wayvld10_c6_dout
    mux1_way_way_wayvld10_c6_sel0 <= sel_mux1_c6[0]
    mux1_way_way_wayvld10_c6_sel1 <= sel_mux1_c6[1]
    mux1_way_way_wayvld10_c6_sel2 <= sel_mux1_c6[2]
    mux1_way_way_wayvld10_c6_sel3 <= sel_mux1_c6[3]
    way_wayvld10_mux2_c6 <= mux2_way_way_wayvld10_c6_dout
    mux2_way_way_wayvld10_c6_sel0 <= sel_mux2_c6[0]
    mux2_way_way_wayvld10_c6_sel1 <= sel_mux2_c6[1]
    mux2_way_way_wayvld10_c6_sel2 <= sel_mux2_c6[2]
    mux2_way_way_wayvld10_c6_sel3 <= sel_mux2_c6[3]
    way_wayvld10_mux3_c6 <= mux3_way_way_wayvld10_c6_dout
    mux3_way_way_wayvld10_c6_sel1 <= (~sel_mux3_c6)
    way_wayvld11_mux1_c6 <= mux1_way_way_wayvld11_c6_dout
    mux1_way_way_wayvld11_c6_sel0 <= sel_mux1_c6[0]
    mux1_way_way_wayvld11_c6_sel1 <= sel_mux1_c6[1]
    mux1_way_way_wayvld11_c6_sel2 <= sel_mux1_c6[2]
    mux1_way_way_wayvld11_c6_sel3 <= sel_mux1_c6[3]
    way_wayvld11_mux2_c6 <= mux2_way_way_wayvld11_c6_dout
    mux2_way_way_wayvld11_c6_sel0 <= sel_mux2_c6[0]
    mux2_way_way_wayvld11_c6_sel1 <= sel_mux2_c6[1]
    mux2_way_way_wayvld11_c6_sel2 <= sel_mux2_c6[2]
    mux2_way_way_wayvld11_c6_sel3 <= sel_mux2_c6[3]
    way_wayvld11_mux3_c6 <= mux3_way_way_wayvld11_c6_dout
    mux3_way_way_wayvld11_c6_sel1 <= (~sel_mux3_c6)
    dirvecdp_way_info_c6 <= mux_way_waywayvld_c6_dout
    mux_way_waywayvld_c6_sel0 <= mux_vec_sel_c6[0]
    mux_way_waywayvld_c6_sel1 <= mux_vec_sel_c6[1]
    mux_way_waywayvld_c6_sel2 <= mux_vec_sel_c6[2]
    mux_way_waywayvld_c6_sel3 <= mux_vec_sel_c6[3]
    enc_dc_vec0_way_c6_0_0 <= (dc_cam_hit_c6[1] | dc_cam_hit_c6[3])
    enc_dc_vec0_way_c6_1_1 <= (dc_cam_hit_c6[2] | dc_cam_hit_c6[3])
    enc_dc_vec0_way_c6 <= cat(enc_dc_vec0_way_c6_1_1, enc_dc_vec0_way_c6_0_0)
    enc_ic_vec0_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[1] | ff_dc1_cam_hit_c6_q[3])
    enc_ic_vec0_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[2] | ff_dc1_cam_hit_c6_q[3])
    enc_ic_vec0_way_c6 <= cat(enc_ic_vec0_way_c6_1_1, enc_ic_vec0_way_c6_0_0)
    way_way_vld0_c6_0_0 <= enc_c_vec0_way_c6[0]
    way_way_vld0_c6_1_1 <= enc_c_vec0_way_c6[1]
    way_way_vld0_c6 <= cat(dir_hit_vec0_c6, way_way_vld0_c6_1_1, way_way_vld0_c6_0_0)
    enc_dc_vec4_way_c6_0_0 <= (dc_cam_hit_c6[5] | dc_cam_hit_c6[7])
    enc_dc_vec4_way_c6_1_1 <= (dc_cam_hit_c6[6] | dc_cam_hit_c6[7])
    enc_dc_vec4_way_c6 <= cat(enc_dc_vec4_way_c6_1_1, enc_dc_vec4_way_c6_0_0)
    enc_ic_vec4_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[5] | ff_dc1_cam_hit_c6_q[7])
    enc_ic_vec4_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[6] | ff_dc1_cam_hit_c6_q[7])
    enc_ic_vec4_way_c6 <= cat(enc_ic_vec4_way_c6_1_1, enc_ic_vec4_way_c6_0_0)
    way_way_vld4_c6_0_0 <= enc_c_vec4_way_c6[0]
    way_way_vld4_c6_1_1 <= enc_c_vec4_way_c6[1]
    way_way_vld4_c6 <= cat(dir_hit_vec4_c6, way_way_vld4_c6_1_1, way_way_vld4_c6_0_0)
    enc_dc_vec8_way_c6_0_0 <= (dc_cam_hit_c6[9] | dc_cam_hit_c6[11])
    enc_dc_vec8_way_c6_1_1 <= (dc_cam_hit_c6[10] | dc_cam_hit_c6[11])
    enc_dc_vec8_way_c6 <= cat(enc_dc_vec8_way_c6_1_1, enc_dc_vec8_way_c6_0_0)
    enc_ic_vec8_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[9] | ff_dc1_cam_hit_c6_q[11])
    enc_ic_vec8_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[10] | ff_dc1_cam_hit_c6_q[11])
    enc_ic_vec8_way_c6 <= cat(enc_ic_vec8_way_c6_1_1, enc_ic_vec8_way_c6_0_0)
    way_way_vld8_c6_0_0 <= enc_c_vec8_way_c6[0]
    way_way_vld8_c6_1_1 <= enc_c_vec8_way_c6[1]
    way_way_vld8_c6 <= cat(dir_hit_vec8_c6, way_way_vld8_c6_1_1, way_way_vld8_c6_0_0)
    enc_dc_vec12_way_c6_0_0 <= (dc_cam_hit_c6[13] | dc_cam_hit_c6[15])
    enc_dc_vec12_way_c6_1_1 <= (dc_cam_hit_c6[14] | dc_cam_hit_c6[15])
    enc_dc_vec12_way_c6 <= cat(enc_dc_vec12_way_c6_1_1, enc_dc_vec12_way_c6_0_0)
    enc_ic_vec12_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[13] | ff_dc1_cam_hit_c6_q[15])
    enc_ic_vec12_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[14] | ff_dc1_cam_hit_c6_q[15])
    enc_ic_vec12_way_c6 <= cat(enc_ic_vec12_way_c6_1_1, enc_ic_vec12_way_c6_0_0)
    way_way_vld12_c6_0_0 <= enc_c_vec12_way_c6[0]
    way_way_vld12_c6_1_1 <= enc_c_vec12_way_c6[1]
    way_way_vld12_c6 <= cat(dir_hit_vec12_c6, way_way_vld12_c6_1_1, way_way_vld12_c6_0_0)
    enc_dc_vec16_way_c6_0_0 <= (dc_cam_hit_c6[17] | dc_cam_hit_c6[19])
    enc_dc_vec16_way_c6_1_1 <= (dc_cam_hit_c6[18] | dc_cam_hit_c6[19])
    enc_dc_vec16_way_c6 <= cat(enc_dc_vec16_way_c6_1_1, enc_dc_vec16_way_c6_0_0)
    enc_ic_vec16_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[17] | ff_dc1_cam_hit_c6_q[19])
    enc_ic_vec16_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[18] | ff_dc1_cam_hit_c6_q[19])
    enc_ic_vec16_way_c6 <= cat(enc_ic_vec16_way_c6_1_1, enc_ic_vec16_way_c6_0_0)
    way_way_vld16_c6_0_0 <= enc_c_vec16_way_c6[0]
    way_way_vld16_c6_1_1 <= enc_c_vec16_way_c6[1]
    way_way_vld16_c6 <= cat(dir_hit_vec16_c6, way_way_vld16_c6_1_1, way_way_vld16_c6_0_0)
    enc_dc_vec20_way_c6_0_0 <= (dc_cam_hit_c6[21] | dc_cam_hit_c6[23])
    enc_dc_vec20_way_c6_1_1 <= (dc_cam_hit_c6[22] | dc_cam_hit_c6[23])
    enc_dc_vec20_way_c6 <= cat(enc_dc_vec20_way_c6_1_1, enc_dc_vec20_way_c6_0_0)
    enc_ic_vec20_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[21] | ff_dc1_cam_hit_c6_q[23])
    enc_ic_vec20_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[22] | ff_dc1_cam_hit_c6_q[23])
    enc_ic_vec20_way_c6 <= cat(enc_ic_vec20_way_c6_1_1, enc_ic_vec20_way_c6_0_0)
    way_way_vld20_c6_0_0 <= enc_c_vec20_way_c6[0]
    way_way_vld20_c6_1_1 <= enc_c_vec20_way_c6[1]
    way_way_vld20_c6 <= cat(dir_hit_vec20_c6, way_way_vld20_c6_1_1, way_way_vld20_c6_0_0)
    enc_dc_vec24_way_c6_0_0 <= (dc_cam_hit_c6[25] | dc_cam_hit_c6[27])
    enc_dc_vec24_way_c6_1_1 <= (dc_cam_hit_c6[26] | dc_cam_hit_c6[27])
    enc_dc_vec24_way_c6 <= cat(enc_dc_vec24_way_c6_1_1, enc_dc_vec24_way_c6_0_0)
    enc_ic_vec24_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[25] | ff_dc1_cam_hit_c6_q[27])
    enc_ic_vec24_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[26] | ff_dc1_cam_hit_c6_q[27])
    enc_ic_vec24_way_c6 <= cat(enc_ic_vec24_way_c6_1_1, enc_ic_vec24_way_c6_0_0)
    way_way_vld24_c6_0_0 <= enc_c_vec24_way_c6[0]
    way_way_vld24_c6_1_1 <= enc_c_vec24_way_c6[1]
    way_way_vld24_c6 <= cat(dir_hit_vec24_c6, way_way_vld24_c6_1_1, way_way_vld24_c6_0_0)
    enc_dc_vec28_way_c6_0_0 <= (dc_cam_hit_c6[29] | dc_cam_hit_c6[31])
    enc_dc_vec28_way_c6_1_1 <= (dc_cam_hit_c6[30] | dc_cam_hit_c6[31])
    enc_dc_vec28_way_c6 <= cat(enc_dc_vec28_way_c6_1_1, enc_dc_vec28_way_c6_0_0)
    enc_ic_vec28_way_c6_0_0 <= (ff_dc1_cam_hit_c6_q[29] | ff_dc1_cam_hit_c6_q[31])
    enc_ic_vec28_way_c6_1_1 <= (ff_dc1_cam_hit_c6_q[30] | ff_dc1_cam_hit_c6_q[31])
    enc_ic_vec28_way_c6 <= cat(enc_ic_vec28_way_c6_1_1, enc_ic_vec28_way_c6_0_0)
    way_way_vld28_c6_0_0 <= enc_c_vec28_way_c6[0]
    way_way_vld28_c6_1_1 <= enc_c_vec28_way_c6[1]
    way_way_vld28_c6 <= cat(dir_hit_vec28_c6, way_way_vld28_c6_1_1, way_way_vld28_c6_0_0)
    enc_dc_vec32_way_c6_0_0 <= (dc_cam_hit_c6[33] | dc_cam_hit_c6[35])
    enc_dc_vec32_way_c6_1_1 <= (dc_cam_hit_c6[34] | dc_cam_hit_c6[35])
    enc_dc_vec32_way_c6 <= cat(enc_dc_vec32_way_c6_1_1, enc_dc_vec32_way_c6_0_0)
    way_way_vld32_c6_0_0 <= enc_c_vec32_way_c6[0]
    way_way_vld32_c6_1_1 <= enc_c_vec32_way_c6[1]
    way_way_vld32_c6 <= cat(dir_hit_vec32_c6, way_way_vld32_c6_1_1, way_way_vld32_c6_0_0)
    enc_dc_vec36_way_c6_0_0 <= (dc_cam_hit_c6[37] | dc_cam_hit_c6[39])
    enc_dc_vec36_way_c6_1_1 <= (dc_cam_hit_c6[38] | dc_cam_hit_c6[39])
    enc_dc_vec36_way_c6 <= cat(enc_dc_vec36_way_c6_1_1, enc_dc_vec36_way_c6_0_0)
    way_way_vld36_c6_0_0 <= enc_c_vec36_way_c6[0]
    way_way_vld36_c6_1_1 <= enc_c_vec36_way_c6[1]
    way_way_vld36_c6 <= cat(dir_hit_vec36_c6, way_way_vld36_c6_1_1, way_way_vld36_c6_0_0)
    enc_dc_vec40_way_c6_0_0 <= (dc_cam_hit_c6[41] | dc_cam_hit_c6[43])
    enc_dc_vec40_way_c6_1_1 <= (dc_cam_hit_c6[42] | dc_cam_hit_c6[43])
    enc_dc_vec40_way_c6 <= cat(enc_dc_vec40_way_c6_1_1, enc_dc_vec40_way_c6_0_0)
    way_way_vld40_c6_0_0 <= enc_c_vec40_way_c6[0]
    way_way_vld40_c6_1_1 <= enc_c_vec40_way_c6[1]
    way_way_vld40_c6 <= cat(dir_hit_vec40_c6, way_way_vld40_c6_1_1, way_way_vld40_c6_0_0)
    enc_dc_vec44_way_c6_0_0 <= (dc_cam_hit_c6[45] | dc_cam_hit_c6[47])
    enc_dc_vec44_way_c6_1_1 <= (dc_cam_hit_c6[46] | dc_cam_hit_c6[47])
    enc_dc_vec44_way_c6 <= cat(enc_dc_vec44_way_c6_1_1, enc_dc_vec44_way_c6_0_0)
    way_way_vld44_c6_0_0 <= enc_c_vec44_way_c6[0]
    way_way_vld44_c6_1_1 <= enc_c_vec44_way_c6[1]
    way_way_vld44_c6 <= cat(dir_hit_vec44_c6, way_way_vld44_c6_1_1, way_way_vld44_c6_0_0)
    enc_dc_vec48_way_c6_0_0 <= (dc_cam_hit_c6[49] | dc_cam_hit_c6[51])
    enc_dc_vec48_way_c6_1_1 <= (dc_cam_hit_c6[50] | dc_cam_hit_c6[51])
    enc_dc_vec48_way_c6 <= cat(enc_dc_vec48_way_c6_1_1, enc_dc_vec48_way_c6_0_0)
    way_way_vld48_c6_0_0 <= enc_c_vec48_way_c6[0]
    way_way_vld48_c6_1_1 <= enc_c_vec48_way_c6[1]
    way_way_vld48_c6 <= cat(dir_hit_vec48_c6, way_way_vld48_c6_1_1, way_way_vld48_c6_0_0)
    enc_dc_vec52_way_c6_0_0 <= (dc_cam_hit_c6[53] | dc_cam_hit_c6[55])
    enc_dc_vec52_way_c6_1_1 <= (dc_cam_hit_c6[54] | dc_cam_hit_c6[55])
    enc_dc_vec52_way_c6 <= cat(enc_dc_vec52_way_c6_1_1, enc_dc_vec52_way_c6_0_0)
    way_way_vld52_c6_0_0 <= enc_c_vec52_way_c6[0]
    way_way_vld52_c6_1_1 <= enc_c_vec52_way_c6[1]
    way_way_vld52_c6 <= cat(dir_hit_vec52_c6, way_way_vld52_c6_1_1, way_way_vld52_c6_0_0)
    enc_dc_vec56_way_c6_0_0 <= (dc_cam_hit_c6[57] | dc_cam_hit_c6[59])
    enc_dc_vec56_way_c6_1_1 <= (dc_cam_hit_c6[58] | dc_cam_hit_c6[59])
    enc_dc_vec56_way_c6 <= cat(enc_dc_vec56_way_c6_1_1, enc_dc_vec56_way_c6_0_0)
    way_way_vld56_c6_0_0 <= enc_c_vec56_way_c6[0]
    way_way_vld56_c6_1_1 <= enc_c_vec56_way_c6[1]
    way_way_vld56_c6 <= cat(dir_hit_vec56_c6, way_way_vld56_c6_1_1, way_way_vld56_c6_0_0)
    enc_dc_vec60_way_c6_0_0 <= (dc_cam_hit_c6[61] | dc_cam_hit_c6[63])
    enc_dc_vec60_way_c6_1_1 <= (dc_cam_hit_c6[62] | dc_cam_hit_c6[63])
    enc_dc_vec60_way_c6 <= cat(enc_dc_vec60_way_c6_1_1, enc_dc_vec60_way_c6_0_0)
    way_way_vld60_c6_0_0 <= enc_c_vec60_way_c6[0]
    way_way_vld60_c6_1_1 <= enc_c_vec60_way_c6[1]
    way_way_vld60_c6 <= cat(dir_hit_vec60_c6, way_way_vld60_c6_1_1, way_way_vld60_c6_0_0)
    enc_dc_vec64_way_c6_0_0 <= (dc_cam_hit_c6[65] | dc_cam_hit_c6[67])
    enc_dc_vec64_way_c6_1_1 <= (dc_cam_hit_c6[66] | dc_cam_hit_c6[67])
    enc_dc_vec64_way_c6 <= cat(enc_dc_vec64_way_c6_1_1, enc_dc_vec64_way_c6_0_0)
    enc_ic_vec64_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[1] | ff_dc2_cam_hit_c6_q[3])
    enc_ic_vec64_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[2] | ff_dc2_cam_hit_c6_q[3])
    enc_ic_vec64_way_c6 <= cat(enc_ic_vec64_way_c6_1_1, enc_ic_vec64_way_c6_0_0)
    way_way_vld64_c6_0_0 <= enc_c_vec64_way_c6[0]
    way_way_vld64_c6_1_1 <= enc_c_vec64_way_c6[1]
    way_way_vld64_c6 <= cat(dir_hit_vec64_c6, way_way_vld64_c6_1_1, way_way_vld64_c6_0_0)
    enc_dc_vec68_way_c6_0_0 <= (dc_cam_hit_c6[69] | dc_cam_hit_c6[71])
    enc_dc_vec68_way_c6_1_1 <= (dc_cam_hit_c6[70] | dc_cam_hit_c6[71])
    enc_dc_vec68_way_c6 <= cat(enc_dc_vec68_way_c6_1_1, enc_dc_vec68_way_c6_0_0)
    enc_ic_vec68_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[5] | ff_dc2_cam_hit_c6_q[7])
    enc_ic_vec68_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[6] | ff_dc2_cam_hit_c6_q[7])
    enc_ic_vec68_way_c6 <= cat(enc_ic_vec68_way_c6_1_1, enc_ic_vec68_way_c6_0_0)
    way_way_vld68_c6_0_0 <= enc_c_vec68_way_c6[0]
    way_way_vld68_c6_1_1 <= enc_c_vec68_way_c6[1]
    way_way_vld68_c6 <= cat(dir_hit_vec68_c6, way_way_vld68_c6_1_1, way_way_vld68_c6_0_0)
    enc_dc_vec72_way_c6_0_0 <= (dc_cam_hit_c6[73] | dc_cam_hit_c6[75])
    enc_dc_vec72_way_c6_1_1 <= (dc_cam_hit_c6[74] | dc_cam_hit_c6[75])
    enc_dc_vec72_way_c6 <= cat(enc_dc_vec72_way_c6_1_1, enc_dc_vec72_way_c6_0_0)
    enc_ic_vec72_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[9] | ff_dc2_cam_hit_c6_q[11])
    enc_ic_vec72_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[10] | ff_dc2_cam_hit_c6_q[11])
    enc_ic_vec72_way_c6 <= cat(enc_ic_vec72_way_c6_1_1, enc_ic_vec72_way_c6_0_0)
    way_way_vld72_c6_0_0 <= enc_c_vec72_way_c6[0]
    way_way_vld72_c6_1_1 <= enc_c_vec72_way_c6[1]
    way_way_vld72_c6 <= cat(dir_hit_vec72_c6, way_way_vld72_c6_1_1, way_way_vld72_c6_0_0)
    enc_dc_vec76_way_c6_0_0 <= (dc_cam_hit_c6[77] | dc_cam_hit_c6[79])
    enc_dc_vec76_way_c6_1_1 <= (dc_cam_hit_c6[78] | dc_cam_hit_c6[79])
    enc_dc_vec76_way_c6 <= cat(enc_dc_vec76_way_c6_1_1, enc_dc_vec76_way_c6_0_0)
    enc_ic_vec76_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[13] | ff_dc2_cam_hit_c6_q[15])
    enc_ic_vec76_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[14] | ff_dc2_cam_hit_c6_q[15])
    enc_ic_vec76_way_c6 <= cat(enc_ic_vec76_way_c6_1_1, enc_ic_vec76_way_c6_0_0)
    way_way_vld76_c6_0_0 <= enc_c_vec76_way_c6[0]
    way_way_vld76_c6_1_1 <= enc_c_vec76_way_c6[1]
    way_way_vld76_c6 <= cat(dir_hit_vec76_c6, way_way_vld76_c6_1_1, way_way_vld76_c6_0_0)
    enc_dc_vec80_way_c6_0_0 <= (dc_cam_hit_c6[81] | dc_cam_hit_c6[83])
    enc_dc_vec80_way_c6_1_1 <= (dc_cam_hit_c6[82] | dc_cam_hit_c6[83])
    enc_dc_vec80_way_c6 <= cat(enc_dc_vec80_way_c6_1_1, enc_dc_vec80_way_c6_0_0)
    enc_ic_vec80_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[17] | ff_dc2_cam_hit_c6_q[19])
    enc_ic_vec80_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[18] | ff_dc2_cam_hit_c6_q[19])
    enc_ic_vec80_way_c6 <= cat(enc_ic_vec80_way_c6_1_1, enc_ic_vec80_way_c6_0_0)
    way_way_vld80_c6_0_0 <= enc_c_vec80_way_c6[0]
    way_way_vld80_c6_1_1 <= enc_c_vec80_way_c6[1]
    way_way_vld80_c6 <= cat(dir_hit_vec80_c6, way_way_vld80_c6_1_1, way_way_vld80_c6_0_0)
    enc_dc_vec84_way_c6_0_0 <= (dc_cam_hit_c6[85] | dc_cam_hit_c6[87])
    enc_dc_vec84_way_c6_1_1 <= (dc_cam_hit_c6[86] | dc_cam_hit_c6[87])
    enc_dc_vec84_way_c6 <= cat(enc_dc_vec84_way_c6_1_1, enc_dc_vec84_way_c6_0_0)
    enc_ic_vec84_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[21] | ff_dc2_cam_hit_c6_q[23])
    enc_ic_vec84_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[22] | ff_dc2_cam_hit_c6_q[23])
    enc_ic_vec84_way_c6 <= cat(enc_ic_vec84_way_c6_1_1, enc_ic_vec84_way_c6_0_0)
    way_way_vld84_c6_0_0 <= enc_c_vec84_way_c6[0]
    way_way_vld84_c6_1_1 <= enc_c_vec84_way_c6[1]
    way_way_vld84_c6 <= cat(dir_hit_vec84_c6, way_way_vld84_c6_1_1, way_way_vld84_c6_0_0)
    enc_dc_vec88_way_c6_0_0 <= (dc_cam_hit_c6[89] | dc_cam_hit_c6[91])
    enc_dc_vec88_way_c6_1_1 <= (dc_cam_hit_c6[90] | dc_cam_hit_c6[91])
    enc_dc_vec88_way_c6 <= cat(enc_dc_vec88_way_c6_1_1, enc_dc_vec88_way_c6_0_0)
    enc_ic_vec88_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[25] | ff_dc2_cam_hit_c6_q[27])
    enc_ic_vec88_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[26] | ff_dc2_cam_hit_c6_q[27])
    enc_ic_vec88_way_c6 <= cat(enc_ic_vec88_way_c6_1_1, enc_ic_vec88_way_c6_0_0)
    way_way_vld88_c6_0_0 <= enc_c_vec88_way_c6[0]
    way_way_vld88_c6_1_1 <= enc_c_vec88_way_c6[1]
    way_way_vld88_c6 <= cat(dir_hit_vec88_c6, way_way_vld88_c6_1_1, way_way_vld88_c6_0_0)
    enc_dc_vec92_way_c6_0_0 <= (dc_cam_hit_c6[93] | dc_cam_hit_c6[95])
    enc_dc_vec92_way_c6_1_1 <= (dc_cam_hit_c6[94] | dc_cam_hit_c6[95])
    enc_dc_vec92_way_c6 <= cat(enc_dc_vec92_way_c6_1_1, enc_dc_vec92_way_c6_0_0)
    enc_ic_vec92_way_c6_0_0 <= (ff_dc2_cam_hit_c6_q[29] | ff_dc2_cam_hit_c6_q[31])
    enc_ic_vec92_way_c6_1_1 <= (ff_dc2_cam_hit_c6_q[30] | ff_dc2_cam_hit_c6_q[31])
    enc_ic_vec92_way_c6 <= cat(enc_ic_vec92_way_c6_1_1, enc_ic_vec92_way_c6_0_0)
    way_way_vld92_c6_0_0 <= enc_c_vec92_way_c6[0]
    way_way_vld92_c6_1_1 <= enc_c_vec92_way_c6[1]
    way_way_vld92_c6 <= cat(dir_hit_vec92_c6, way_way_vld92_c6_1_1, way_way_vld92_c6_0_0)
    enc_dc_vec96_way_c6_0_0 <= (dc_cam_hit_c6[97] | dc_cam_hit_c6[99])
    enc_dc_vec96_way_c6_1_1 <= (dc_cam_hit_c6[98] | dc_cam_hit_c6[99])
    enc_dc_vec96_way_c6 <= cat(enc_dc_vec96_way_c6_1_1, enc_dc_vec96_way_c6_0_0)
    way_way_vld96_c6_0_0 <= enc_c_vec96_way_c6[0]
    way_way_vld96_c6_1_1 <= enc_c_vec96_way_c6[1]
    way_way_vld96_c6 <= cat(dir_hit_vec96_c6, way_way_vld96_c6_1_1, way_way_vld96_c6_0_0)
    enc_dc_vec100_way_c6_0_0 <= (dc_cam_hit_c6[101] | dc_cam_hit_c6[103])
    enc_dc_vec100_way_c6_1_1 <= (dc_cam_hit_c6[102] | dc_cam_hit_c6[103])
    enc_dc_vec100_way_c6 <= cat(enc_dc_vec100_way_c6_1_1, enc_dc_vec100_way_c6_0_0)
    way_way_vld100_c6_0_0 <= enc_c_vec100_way_c6[0]
    way_way_vld100_c6_1_1 <= enc_c_vec100_way_c6[1]
    way_way_vld100_c6 <= cat(dir_hit_vec100_c6, way_way_vld100_c6_1_1, way_way_vld100_c6_0_0)
    enc_dc_vec104_way_c6_0_0 <= (dc_cam_hit_c6[105] | dc_cam_hit_c6[107])
    enc_dc_vec104_way_c6_1_1 <= (dc_cam_hit_c6[106] | dc_cam_hit_c6[107])
    enc_dc_vec104_way_c6 <= cat(enc_dc_vec104_way_c6_1_1, enc_dc_vec104_way_c6_0_0)
    way_way_vld104_c6_0_0 <= enc_c_vec104_way_c6[0]
    way_way_vld104_c6_1_1 <= enc_c_vec104_way_c6[1]
    way_way_vld104_c6 <= cat(dir_hit_vec104_c6, way_way_vld104_c6_1_1, way_way_vld104_c6_0_0)
    enc_dc_vec108_way_c6_0_0 <= (dc_cam_hit_c6[109] | dc_cam_hit_c6[111])
    enc_dc_vec108_way_c6_1_1 <= (dc_cam_hit_c6[110] | dc_cam_hit_c6[111])
    enc_dc_vec108_way_c6 <= cat(enc_dc_vec108_way_c6_1_1, enc_dc_vec108_way_c6_0_0)
    way_way_vld108_c6_0_0 <= enc_c_vec108_way_c6[0]
    way_way_vld108_c6_1_1 <= enc_c_vec108_way_c6[1]
    way_way_vld108_c6 <= cat(dir_hit_vec108_c6, way_way_vld108_c6_1_1, way_way_vld108_c6_0_0)
    enc_dc_vec112_way_c6_0_0 <= (dc_cam_hit_c6[113] | dc_cam_hit_c6[115])
    enc_dc_vec112_way_c6_1_1 <= (dc_cam_hit_c6[114] | dc_cam_hit_c6[115])
    enc_dc_vec112_way_c6 <= cat(enc_dc_vec112_way_c6_1_1, enc_dc_vec112_way_c6_0_0)
    way_way_vld112_c6_0_0 <= enc_c_vec112_way_c6[0]
    way_way_vld112_c6_1_1 <= enc_c_vec112_way_c6[1]
    way_way_vld112_c6 <= cat(dir_hit_vec112_c6, way_way_vld112_c6_1_1, way_way_vld112_c6_0_0)
    enc_dc_vec116_way_c6_0_0 <= (dc_cam_hit_c6[117] | dc_cam_hit_c6[119])
    enc_dc_vec116_way_c6_1_1 <= (dc_cam_hit_c6[118] | dc_cam_hit_c6[119])
    enc_dc_vec116_way_c6 <= cat(enc_dc_vec116_way_c6_1_1, enc_dc_vec116_way_c6_0_0)
    way_way_vld116_c6_0_0 <= enc_c_vec116_way_c6[0]
    way_way_vld116_c6_1_1 <= enc_c_vec116_way_c6[1]
    way_way_vld116_c6 <= cat(dir_hit_vec116_c6, way_way_vld116_c6_1_1, way_way_vld116_c6_0_0)
    enc_dc_vec120_way_c6_0_0 <= (dc_cam_hit_c6[121] | dc_cam_hit_c6[123])
    enc_dc_vec120_way_c6_1_1 <= (dc_cam_hit_c6[122] | dc_cam_hit_c6[123])
    enc_dc_vec120_way_c6 <= cat(enc_dc_vec120_way_c6_1_1, enc_dc_vec120_way_c6_0_0)
    way_way_vld120_c6_0_0 <= enc_c_vec120_way_c6[0]
    way_way_vld120_c6_1_1 <= enc_c_vec120_way_c6[1]
    way_way_vld120_c6 <= cat(dir_hit_vec120_c6, way_way_vld120_c6_1_1, way_way_vld120_c6_0_0)
    enc_dc_vec124_way_c6_0_0 <= (dc_cam_hit_c6[125] | dc_cam_hit_c6[127])
    enc_dc_vec124_way_c6_1_1 <= (dc_cam_hit_c6[126] | dc_cam_hit_c6[127])
    enc_dc_vec124_way_c6 <= cat(enc_dc_vec124_way_c6_1_1, enc_dc_vec124_way_c6_0_0)
    way_way_vld124_c6_0_0 <= enc_c_vec124_way_c6[0]
    way_way_vld124_c6_1_1 <= enc_c_vec124_way_c6[1]
    way_way_vld124_c6 <= cat(dir_hit_vec124_c6, way_way_vld124_c6_1_1, way_way_vld124_c6_0_0)
    dirdp_req_vec_c6_0_0 <= (((dir_hit_vec0_c6 | dir_hit_vec32_c6) | dir_hit_vec64_c6) | dir_hit_vec96_c6)
    dirdp_req_vec_c6_1_1 <= (((dir_hit_vec4_c6 | dir_hit_vec36_c6) | dir_hit_vec68_c6) | dir_hit_vec100_c6)
    dirdp_req_vec_c6_2_2 <= (((dir_hit_vec8_c6 | dir_hit_vec40_c6) | dir_hit_vec72_c6) | dir_hit_vec104_c6)
    dirdp_req_vec_c6_3_3 <= (((dir_hit_vec12_c6 | dir_hit_vec44_c6) | dir_hit_vec76_c6) | dir_hit_vec108_c6)
    dirdp_req_vec_c6_4_4 <= (((dir_hit_vec16_c6 | dir_hit_vec48_c6) | dir_hit_vec80_c6) | dir_hit_vec112_c6)
    dirdp_req_vec_c6_5_5 <= (((dir_hit_vec20_c6 | dir_hit_vec52_c6) | dir_hit_vec84_c6) | dir_hit_vec116_c6)
    dirdp_req_vec_c6_6_6 <= (((dir_hit_vec24_c6 | dir_hit_vec56_c6) | dir_hit_vec88_c6) | dir_hit_vec120_c6)
    dirdp_req_vec_c6_7_7 <= (((dir_hit_vec28_c6 | dir_hit_vec60_c6) | dir_hit_vec92_c6) | dir_hit_vec124_c6)
    dirdp_req_vec_c6 <= cat(
      dirdp_req_vec_c6_7_7, dirdp_req_vec_c6_6_6, dirdp_req_vec_c6_5_5, dirdp_req_vec_c6_4_4,
      dirdp_req_vec_c6_3_3, dirdp_req_vec_c6_2_2, dirdp_req_vec_c6_1_1, dirdp_req_vec_c6_0_0
    )
    dirdp_inval_pckt_c6_31_0 <= cat(
      enc_c_vec28_way_c6, ic_dir_vec28_c6, dc_dir_vec28_c6, enc_c_vec24_way_c6, ic_dir_vec24_c6,
      dc_dir_vec24_c6, enc_c_vec20_way_c6, ic_dir_vec20_c6, dc_dir_vec20_c6, enc_c_vec16_way_c6,
      ic_dir_vec16_c6, dc_dir_vec16_c6, enc_c_vec12_way_c6, ic_dir_vec12_c6, dc_dir_vec12_c6,
      enc_c_vec8_way_c6, ic_dir_vec8_c6, dc_dir_vec8_c6, enc_c_vec4_way_c6, ic_dir_vec4_c6,
      dc_dir_vec4_c6, enc_c_vec0_way_c6, ic_dir_vec0_c6, dc_dir_vec0_c6
    )
    dirdp_inval_pckt_c6_55_32 <= cat(
      enc_c_vec60_way_c6, dc_dir_vec60_c6, enc_c_vec56_way_c6, dc_dir_vec56_c6, enc_c_vec52_way_c6,
      dc_dir_vec52_c6, enc_c_vec48_way_c6, dc_dir_vec48_c6, enc_c_vec44_way_c6, dc_dir_vec44_c6,
      enc_c_vec40_way_c6, dc_dir_vec40_c6, enc_c_vec36_way_c6, dc_dir_vec36_c6, enc_c_vec32_way_c6,
      dc_dir_vec32_c6
    )
    dirdp_inval_pckt_c6_87_56 <= cat(
      enc_c_vec92_way_c6, ic_dir_vec92_c6, dc_dir_vec92_c6, enc_c_vec88_way_c6, ic_dir_vec88_c6,
      dc_dir_vec88_c6, enc_c_vec84_way_c6, ic_dir_vec84_c6, dc_dir_vec84_c6, enc_c_vec80_way_c6,
      ic_dir_vec80_c6, dc_dir_vec80_c6, enc_c_vec76_way_c6, ic_dir_vec76_c6, dc_dir_vec76_c6,
      enc_c_vec72_way_c6, ic_dir_vec72_c6, dc_dir_vec72_c6, enc_c_vec68_way_c6, ic_dir_vec68_c6,
      dc_dir_vec68_c6, enc_c_vec64_way_c6, ic_dir_vec64_c6, dc_dir_vec64_c6
    )
    dirdp_inval_pckt_c6_111_88 <= cat(
      enc_c_vec124_way_c6, dc_dir_vec124_c6, enc_c_vec120_way_c6, dc_dir_vec120_c6,
      enc_c_vec116_way_c6, dc_dir_vec116_c6, enc_c_vec112_way_c6, dc_dir_vec112_c6,
      enc_c_vec108_way_c6, dc_dir_vec108_c6, enc_c_vec104_way_c6, dc_dir_vec104_c6,
      enc_c_vec100_way_c6, dc_dir_vec100_c6, enc_c_vec96_way_c6, dc_dir_vec96_c6
    )
    dirdp_inval_pckt_c6 <= cat(
      dirdp_inval_pckt_c6_111_88, dirdp_inval_pckt_c6_87_56, dirdp_inval_pckt_c6_55_32,
      dirdp_inval_pckt_c6_31_0
    )
    ic_cam_hit_c5 <= cat(mux2_cam_hit_c5_dout, mux1_cam_hit_c5_dout)
    ic_cam_hit_c6 <= cat(lit(0, width: 32), ff_dc2_cam_hit_c6_q, lit(0, width: 32), ff_dc1_cam_hit_c6_q)
    so <= lit(0, width: 1)
  end
end
