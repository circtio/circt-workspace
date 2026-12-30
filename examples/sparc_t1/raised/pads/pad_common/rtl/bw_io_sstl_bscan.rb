# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // Modified by circtio on 2026-12-30 for the chip8 digital model.
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: bw_io_sstl_bscan.v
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

# design/sys/iop/pads/pad_common/rtl/bw_io_sstl_bscan.v:22 (fixed configuration)
class BwIoSstlBscan < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "bw_io_sstl_bscan"
  end

  input :hiz_l
  output :odt_enable
  input :odt_enable_mask
  output :to_core
  input :drv_oe
  input :rcv_in
  output :data_out
  output :bso
  output :oe
  input :data_in
  input :mode_ctrl
  input :bsi
  input :clock_dr
  input :update_dr
  input :shift_dr

  wire :vss
  wire :bso_1
  wire :bso_2
  wire :bso_3
  wire :odt_enable_in

  instance :bscan_input, BwIoJpSstlBscan
  port :rcv_in => [:bscan_input, :_in]
  port :update_dr => [:bscan_input, :update_dr]
  port :mode_ctrl => [:bscan_input, :mode_ctl]
  port :shift_dr => [:bscan_input, :shift_dr]
  port :clock_dr => [:bscan_input, :clock_dr]
  port [:bscan_input, :bsr_so] => :bso_1
  port [:bscan_input, :out] => :to_core
  port :bsi => [:bscan_input, :bsr_si]

  instance :bscan_oe, BwIoJpSstlOebscan
  port :bso_3 => [:bscan_oe, :bsr_si]
  port :update_dr => [:bscan_oe, :update_dr]
  port :drv_oe => [:bscan_oe, :_in]
  port :hiz_l => [:bscan_oe, :bsr_hiz_l]
  port :vss => [:bscan_oe, :test_mode_oe]
  port :mode_ctrl => [:bscan_oe, :mode_ctl]
  port :shift_dr => [:bscan_oe, :shift_dr]
  port :clock_dr => [:bscan_oe, :clock_dr]
  port :vss => [:bscan_oe, :out_type]
  port [:bscan_oe, :bsr_so] => :bso
  port [:bscan_oe, :out] => :oe

  instance :odt_nor2, BwU1Nor21x
  port [:odt_nor2, :z] => :odt_enable_in
  port :drv_oe => [:odt_nor2, :a]
  port :odt_enable_mask => [:odt_nor2, :b]

  instance :bscan_output, BwIoJpSstlBscan
  port :data_in => [:bscan_output, :_in]
  port :update_dr => [:bscan_output, :update_dr]
  port :mode_ctrl => [:bscan_output, :mode_ctl]
  port :shift_dr => [:bscan_output, :shift_dr]
  port :clock_dr => [:bscan_output, :clock_dr]
  port [:bscan_output, :bsr_so] => :bso_3
  port [:bscan_output, :out] => :data_out
  port :bso_2 => [:bscan_output, :bsr_si]

  instance :bscan_odt_en, BwIoJpSstlOebscan
  port :bso_1 => [:bscan_odt_en, :bsr_si]
  port :update_dr => [:bscan_odt_en, :update_dr]
  port :odt_enable_in => [:bscan_odt_en, :_in]
  port :hiz_l => [:bscan_odt_en, :bsr_hiz_l]
  port :vss => [:bscan_odt_en, :test_mode_oe]
  port :mode_ctrl => [:bscan_odt_en, :mode_ctl]
  port :shift_dr => [:bscan_odt_en, :shift_dr]
  port :clock_dr => [:bscan_odt_en, :clock_dr]
  port :vss => [:bscan_odt_en, :out_type]
  port [:bscan_odt_en, :bsr_so] => :bso_2
  port [:bscan_odt_en, :out] => :odt_enable

  behavior do
    vss <= lit(0, width: 1)
  end
end
