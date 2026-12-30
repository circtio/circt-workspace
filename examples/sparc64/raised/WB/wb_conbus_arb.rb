# frozen_string_literal: true
# Modified 2026-12-30 by circtio. Translated from W1 RTL for two-state simulation.
# /////////////////////////////////////////////////////////////////////
# ////                                                             ////
# ////  General Round Robin Arbiter                                ////
# ////                                                             ////
# ////                                                             ////
# ////  Author: Rudolf Usselmann                                   ////
# ////          rudi@asics.ws                                      ////
# ////                                                             ////
# ////                                                             ////
# ////  Downloaded from: http://www.opencores.org/cores/wb_conmax/ ////
# ////                                                             ////
# /////////////////////////////////////////////////////////////////////
# ////                                                             ////
# //// Copyright (C) 2000-2002 Rudolf Usselmann                    ////
# ////                         www.asics.ws                        ////
# ////                         rudi@asics.ws                       ////
# ////                                                             ////
# //// This source file may be used and distributed without        ////
# //// restriction provided that this copyright statement is not   ////
# //// removed from the file and that any derivative work contains ////
# //// the original copyright notice and the associated disclaimer.////
# ////                                                             ////
# ////     THIS SOFTWARE IS PROVIDED ``AS IS'' AND WITHOUT ANY     ////
# //// EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED   ////
# //// TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS   ////
# //// FOR A PARTICULAR PURPOSE. IN NO EVENT SHALL THE AUTHOR      ////
# //// OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,         ////
# //// INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES    ////
# //// (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE   ////
# //// GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR        ////
# //// BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF  ////
# //// LIABILITY, WHETHER IN  CONTRACT, STRICT LIABILITY, OR TORT  ////
# //// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT  ////
# //// OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE         ////
# //// POSSIBILITY OF SUCH DAMAGE.                                 ////
# ////                                                             ////
# /////////////////////////////////////////////////////////////////////
#
#
# //
# //	copy from wb_conmax
# //
# //
# //
# //
# //

# WB/wb_conbus_arb.v:50 (fixed configuration)
class WbConbusArb < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "wb_conbus_arb"
  end

  input :clk
  input :rst
  input :req, width: 8
  output :gnt, width: 3

  wire :state, width: 3
  wire :next_state, width: 3

  sequential clock: :clk, reset: :rst, reset_active_low: false,
             reset_values: { state: 0 } do
    state <= next_state
  end

  behavior do
    gnt <= state
    _next_state_1 = mux(req[5], lit(5, width: 3), mux(req[6], lit(6, width: 3), mux(req[7], lit(7, width: 3), state)))
    _next_state_2 = mux(req[2], lit(2, width: 3), mux(req[3], lit(3, width: 3), mux(req[4], lit(4, width: 3), _next_state_1)))
    _next_state_3 = mux(req[6], lit(6, width: 3), mux(req[7], lit(7, width: 3), mux(req[0], lit(0, width: 3), state)))
    _next_state_4 = mux(req[3], lit(3, width: 3), mux(req[4], lit(4, width: 3), mux(req[5], lit(5, width: 3), _next_state_3)))
    _next_state_5 = mux(req[7], lit(7, width: 3), mux(req[0], lit(0, width: 3), mux(req[1], lit(1, width: 3), state)))
    _next_state_6 = mux(req[4], lit(4, width: 3), mux(req[5], lit(5, width: 3), mux(req[6], lit(6, width: 3), _next_state_5)))
    _next_state_7 = mux(req[0], lit(0, width: 3), mux(req[1], lit(1, width: 3), mux(req[2], lit(2, width: 3), state)))
    _next_state_8 = mux(req[5], lit(5, width: 3), mux(req[6], lit(6, width: 3), mux(req[7], lit(7, width: 3), _next_state_7)))
    _next_state_9 = mux(req[1], lit(1, width: 3), mux(req[2], lit(2, width: 3), mux(req[3], lit(3, width: 3), state)))
    _next_state_10 = mux(req[6], lit(6, width: 3), mux(req[7], lit(7, width: 3), mux(req[0], lit(0, width: 3), _next_state_9)))
    _next_state_11 = mux(req[2], lit(2, width: 3), mux(req[3], lit(3, width: 3), mux(req[4], lit(4, width: 3), state)))
    _next_state_12 = mux(req[7], lit(7, width: 3), mux(req[0], lit(0, width: 3), mux(req[1], lit(1, width: 3), _next_state_11)))
    _next_state_13 = mux(req[3], lit(3, width: 3), mux(req[4], lit(4, width: 3), mux(req[5], lit(5, width: 3), state)))
    _next_state_14 = mux(req[0], lit(0, width: 3), mux(req[1], lit(1, width: 3), mux(req[2], lit(2, width: 3), _next_state_13)))
    _next_state_15 = mux(req[4], lit(4, width: 3), mux(req[5], lit(5, width: 3), mux(req[6], lit(6, width: 3), state)))
    _next_state_16 = mux(req[1], lit(1, width: 3), mux(req[2], lit(2, width: 3), mux(req[3], lit(3, width: 3), _next_state_15)))
    next_state <= case_expr(state, {
      0 => mux((~req[0]), mux(req[1], lit(1, width: 3), _next_state_2), state),
      1 => mux((~req[1]), mux(req[2], lit(2, width: 3), _next_state_4), state),
      2 => mux((~req[2]), mux(req[3], lit(3, width: 3), _next_state_6), state),
      3 => mux((~req[3]), mux(req[4], lit(4, width: 3), _next_state_8), state),
      4 => mux((~req[4]), mux(req[5], lit(5, width: 3), _next_state_10), state),
      5 => mux((~req[5]), mux(req[6], lit(6, width: 3), _next_state_12), state),
      6 => mux((~req[6]), mux(req[7], lit(7, width: 3), _next_state_14), state)
    }, default: mux((~req[7]), mux(req[0], lit(0, width: 3), _next_state_16), state), width: 3)
  end
end
