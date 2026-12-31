# frozen_string_literal: true
# Modified by circtio for Ruby and FIRRTL. NVDLA Open Source Project. Copyright (c) 2016-2017 NVIDIA Corporation. NVDLA Open Hardware License. See ../LICENSE.

# import/nvdla/cdp/NV_NVDLA_CDP_DP_mul.v:2 (fixed configuration)
class NvNvdlaCdpDpMul < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "NV_NVDLA_CDP_DP_mul"
  end

  input :nvdla_core_clk
  input :nvdla_core_rstn
  input :intp2mul_pd_0, width: 17
  input :intp2mul_pvld
  input :mul2ocvt_prdy
  input :reg2dp_mul_bypass
  input :sync2mul_pd, width: 9
  input :sync2mul_pvld
  output :intp2mul_prdy
  output :mul2ocvt_pd, width: 25
  output :mul2ocvt_pvld
  output :sync2mul_prdy

  wire :mul_bypass_en
  wire :intp_out_ext, width: 25
  wire :mul2ocvt_pd_f, width: 25
  wire :mul2ocvt_pvld_f
  wire :mul_in_rdy
  wire :mul_in_vld
  wire :mul_unit_pd_0, width: 25
  wire :mul_ina_pd_0, width: 9
  wire :mul_inb_pd_0, width: 16
  wire :mul_unit_rdy
  wire :mul_unit_vld
  wire :mul_vld
  wire :mul_rdy
  wire :mul2ocvt_prdy_f
  wire :skid_flop_mul2ocvt_prdy_f
  wire :skid_flop_mul2ocvt_pvld_f
  wire :skid_flop_mul2ocvt_pd_f, width: 25
  wire :pipe_skid_mul2ocvt_pvld_f
  wire :pipe_skid_mul2ocvt_pd_f, width: 25
  wire :skid_mul2ocvt_pvld_f
  wire :skid_mul2ocvt_pd_f, width: 25
  wire :skid_mul2ocvt_prdy_f
  wire :pipe_skid_mul2ocvt_prdy_f
  wire :u_mul_unit0_mul_rdy
  wire :u_mul_unit0_mul_unit_vld

  instance :u_mul_unit0, NvNvdlaCdpDpMulUnit
  port :nvdla_core_clk => [:u_mul_unit0, :nvdla_core_clk]
  port :nvdla_core_rstn => [:u_mul_unit0, :nvdla_core_rstn]
  port :mul_ina_pd_0 => [:u_mul_unit0, :mul_ina_pd]
  port :mul_inb_pd_0 => [:u_mul_unit0, :mul_inb_pd]
  port :mul_unit_rdy => [:u_mul_unit0, :mul_unit_rdy]
  port :mul_vld => [:u_mul_unit0, :mul_vld]
  port [:u_mul_unit0, :mul_rdy] => :u_mul_unit0_mul_rdy
  port [:u_mul_unit0, :mul_unit_pd] => :mul_unit_pd_0
  port [:u_mul_unit0, :mul_unit_vld] => :u_mul_unit0_mul_unit_vld

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mul2ocvt_prdy_f: 1, skid_flop_mul2ocvt_prdy_f: 1 } do
    mul2ocvt_prdy_f <= skid_mul2ocvt_prdy_f
    skid_flop_mul2ocvt_prdy_f <= skid_mul2ocvt_prdy_f
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { skid_flop_mul2ocvt_pvld_f: 0 } do
    skid_flop_mul2ocvt_pvld_f <= mux(skid_flop_mul2ocvt_prdy_f, mul2ocvt_pvld_f, skid_flop_mul2ocvt_pvld_f)
  end

  sequential clock: :nvdla_core_clk do
    skid_flop_mul2ocvt_pd_f <= mux((skid_flop_mul2ocvt_prdy_f & mul2ocvt_pvld_f), mul2ocvt_pd_f, skid_flop_mul2ocvt_pd_f)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { pipe_skid_mul2ocvt_pvld_f: 0 } do
    pipe_skid_mul2ocvt_pvld_f <= mux(skid_mul2ocvt_prdy_f, skid_mul2ocvt_pvld_f, pipe_skid_mul2ocvt_pvld_f)
  end

  sequential clock: :nvdla_core_clk do
    pipe_skid_mul2ocvt_pd_f <= mux((skid_mul2ocvt_prdy_f & skid_mul2ocvt_pvld_f), skid_mul2ocvt_pd_f, pipe_skid_mul2ocvt_pd_f)
  end

  sequential clock: :nvdla_core_clk, reset: :nvdla_core_rstn, reset_active_low: true,
             reset_values: { mul_bypass_en: 0 } do
    mul_bypass_en <= (reg2dp_mul_bypass == lit(1, width: 1))
  end

  behavior do
    skid_mul2ocvt_pvld_f <= mux(skid_flop_mul2ocvt_prdy_f, mul2ocvt_pvld_f, skid_flop_mul2ocvt_pvld_f)
    skid_mul2ocvt_pd_f <= mux(skid_flop_mul2ocvt_prdy_f, mul2ocvt_pd_f, skid_flop_mul2ocvt_pd_f)
    skid_mul2ocvt_prdy_f <= (pipe_skid_mul2ocvt_prdy_f | (~pipe_skid_mul2ocvt_pvld_f))
    pipe_skid_mul2ocvt_prdy_f <= mul2ocvt_prdy
    mul2ocvt_pvld <= pipe_skid_mul2ocvt_pvld_f
    mul2ocvt_pd <= pipe_skid_mul2ocvt_pd_f
    intp2mul_prdy <= (mux(mul_bypass_en, mul2ocvt_prdy_f, mul_in_rdy) & sync2mul_pvld)
    sync2mul_prdy <= (mux(mul_bypass_en, mul2ocvt_prdy_f, mul_in_rdy) & intp2mul_pvld)
    mul_in_vld <= mux(mul_bypass_en, lit(0, width: 1), (sync2mul_pvld & intp2mul_pvld))
    mul_in_rdy <= reduce_and(mul_rdy)
    mul_vld <= (mul_in_vld & mul_rdy)
    mul_inb_pd_0 <= intp2mul_pd_0[15..0]
    mul_ina_pd_0 <= sync2mul_pd
    mul_unit_rdy <= (mul2ocvt_prdy_f & mul_unit_vld)
    intp_out_ext <= cat(intp2mul_pd_0[16].replicate(8), intp2mul_pd_0)
    mul2ocvt_pd_f <= mux(mul_bypass_en, intp_out_ext, mul_unit_pd_0)
    mul2ocvt_pvld_f <= mux(mul_bypass_en, (sync2mul_pvld & intp2mul_pvld), reduce_and(mul_unit_vld))
    mul_rdy <= u_mul_unit0_mul_rdy
    mul_unit_vld <= u_mul_unit0_mul_unit_vld
  end
end
