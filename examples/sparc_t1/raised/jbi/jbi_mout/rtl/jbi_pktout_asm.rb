# frozen_string_literal: true
# Translated to Ruby by circtio on 2026-12-30 from OpenSPARC T1 1.7 (chip8).
# // ========== Copyright Header Begin ==========================================
# //
# // OpenSPARC T1 Processor File: jbi_pktout_asm.v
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

# design/sys/iop/jbi/jbi_mout/rtl/jbi_pktout_asm.v:34 (fixed configuration)
class JbiPktoutAsm < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "jbi_pktout_asm"
  end

  output :jbi_io_j_adtype, width: 8
  output :jbi_io_j_ad, width: 128
  output :jbi_io_j_adp, width: 4
  input :sel_j_adbus, width: 4
  input :sel_queue, width: 3
  input :sct0rdq_install_state
  input :sct0rdq_unmapped_error
  input :sct0rdq_jid, width: 6
  input :sct0rdq_data, width: 128
  input :sct0rdq_ue_err
  input :sct1rdq_install_state
  input :sct1rdq_unmapped_error
  input :sct1rdq_jid, width: 6
  input :sct1rdq_data, width: 128
  input :sct1rdq_ue_err
  input :sct2rdq_install_state
  input :sct2rdq_unmapped_error
  input :sct2rdq_jid, width: 6
  input :sct2rdq_data, width: 128
  input :sct2rdq_ue_err
  input :sct3rdq_install_state
  input :sct3rdq_unmapped_error
  input :sct3rdq_jid, width: 6
  input :sct3rdq_data, width: 128
  input :sct3rdq_ue_err
  input :ncio_pio_ue
  input :ncio_pio_be, width: 16
  input :ncio_pio_ad, width: 64
  input :ncio_mondo_agnt_id, width: 5
  input :ncio_mondo_cpu_id, width: 5
  input :dbg_data, width: 128
  input :unused_jid, width: 6
  input :inj_err_j_ad, width: 4
  input :csr_jbi_debug_info_enb
  input :thread_id, width: 5
  input :sct0rdq_trans_count, width: 4
  input :sct1rdq_trans_count, width: 4
  input :sct2rdq_trans_count, width: 4
  input :sct3rdq_trans_count, width: 4
  input :ncio_prqq_level, width: 5
  input :ncio_makq_level, width: 5
  input :clk

  wire :pktout_mux_jbi_io_j_adtype, width: 8
  wire :pktout_mux_jbi_io_j_ad, width: 128
  wire :pktout_mux_jbi_io_j_adp, width: 4

  instance :pktout_mux, JbiPktoutMux
  port [:pktout_mux, :jbi_io_j_adtype] => :pktout_mux_jbi_io_j_adtype
  port [:pktout_mux, :jbi_io_j_ad] => :pktout_mux_jbi_io_j_ad
  port [:pktout_mux, :jbi_io_j_adp] => :pktout_mux_jbi_io_j_adp
  port :sel_queue => [:pktout_mux, :sel_queue]
  port :sel_j_adbus => [:pktout_mux, :sel_j_adbus]
  port :sct0rdq_install_state => [:pktout_mux, :sct0rdq_install_state]
  port :sct0rdq_unmapped_error => [:pktout_mux, :sct0rdq_unmapped_error]
  port :sct0rdq_jid => [:pktout_mux, :sct0rdq_jid]
  port :sct0rdq_data => [:pktout_mux, :sct0rdq_data]
  port :sct0rdq_ue_err => [:pktout_mux, :sct0rdq_ue_err]
  port :sct1rdq_install_state => [:pktout_mux, :sct1rdq_install_state]
  port :sct1rdq_unmapped_error => [:pktout_mux, :sct1rdq_unmapped_error]
  port :sct1rdq_jid => [:pktout_mux, :sct1rdq_jid]
  port :sct1rdq_data => [:pktout_mux, :sct1rdq_data]
  port :sct1rdq_ue_err => [:pktout_mux, :sct1rdq_ue_err]
  port :sct2rdq_install_state => [:pktout_mux, :sct2rdq_install_state]
  port :sct2rdq_unmapped_error => [:pktout_mux, :sct2rdq_unmapped_error]
  port :sct2rdq_jid => [:pktout_mux, :sct2rdq_jid]
  port :sct2rdq_data => [:pktout_mux, :sct2rdq_data]
  port :sct2rdq_ue_err => [:pktout_mux, :sct2rdq_ue_err]
  port :sct3rdq_install_state => [:pktout_mux, :sct3rdq_install_state]
  port :sct3rdq_unmapped_error => [:pktout_mux, :sct3rdq_unmapped_error]
  port :sct3rdq_jid => [:pktout_mux, :sct3rdq_jid]
  port :sct3rdq_data => [:pktout_mux, :sct3rdq_data]
  port :sct3rdq_ue_err => [:pktout_mux, :sct3rdq_ue_err]
  port :ncio_pio_ue => [:pktout_mux, :ncio_pio_ue]
  port :ncio_pio_be => [:pktout_mux, :ncio_pio_be]
  port :ncio_pio_ad => [:pktout_mux, :ncio_pio_ad]
  port :ncio_mondo_agnt_id => [:pktout_mux, :ncio_mondo_agnt_id]
  port :ncio_mondo_cpu_id => [:pktout_mux, :ncio_mondo_cpu_id]
  port :dbg_data => [:pktout_mux, :dbg_data]
  port :unused_jid => [:pktout_mux, :unused_jid]
  port :inj_err_j_ad => [:pktout_mux, :inj_err_j_ad]
  port :csr_jbi_debug_info_enb => [:pktout_mux, :csr_jbi_debug_info_enb]
  port :thread_id => [:pktout_mux, :thread_id]
  port :sct0rdq_trans_count => [:pktout_mux, :sct0rdq_trans_count]
  port :sct1rdq_trans_count => [:pktout_mux, :sct1rdq_trans_count]
  port :sct2rdq_trans_count => [:pktout_mux, :sct2rdq_trans_count]
  port :sct3rdq_trans_count => [:pktout_mux, :sct3rdq_trans_count]
  port :ncio_prqq_level => [:pktout_mux, :ncio_prqq_level]
  port :ncio_makq_level => [:pktout_mux, :ncio_makq_level]
  port :clk => [:pktout_mux, :clk]

  behavior do
    jbi_io_j_adtype <= pktout_mux_jbi_io_j_adtype
    jbi_io_j_ad <= pktout_mux_jbi_io_j_ad
    jbi_io_j_adp <= pktout_mux_jbi_io_j_adp
  end
end
