# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/vlibs/p_STRICTSYNC3DOTM_C_PPP.v:2 (fixed configuration)
class PStrictsync3dotmCPpp < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "p_STRICTSYNC3DOTM_C_PPP"
  end

  input :SRC_D_NEXT
  input :SRC_CLK
  input :SRC_CLRN
  input :DST_CLK
  input :DST_CLRN
  output :SRC_D
  output :DST_Q
  input :ATPG_CTL
  input :TEST_MODE

  wire :src_sel
  wire :dst_sel
  wire :src_d_f

  instance :sync3d, PSsync3doCPpp
  port :DST_CLK => [:sync3d, :clk]
  port :dst_sel => [:sync3d, :d]
  port :DST_CLRN => [:sync3d, :clr_]
  port [:sync3d, :q] => :DST_Q

  sequential clock: :SRC_CLK, reset: :SRC_CLRN, reset_active_low: true,
             reset_values: { src_d_f: 0 } do
    src_d_f <= src_sel
  end

  behavior do
    src_sel <= self.SRC_D_NEXT
    self.SRC_D <= src_d_f
    dst_sel <= src_d_f
  end
end
