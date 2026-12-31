# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/ForwardingAgeLogic.sv:2 (fixed configuration)
class ForwardingAgeLogic < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "ForwardingAgeLogic"
  end

  input :io_addr_matches, width: 8
  input :io_youngest_st_idx, width: 3
  output :io_forwarding_idx, width: 3

  wire :_matches_T_1, width: 8

  behavior do
    __matches_t_1_1 = cat(
      lit(0, width: 1), reduce_and(io_youngest_st_idx), (io_youngest_st_idx > lit(5, width: 3)),
      (io_youngest_st_idx > lit(4, width: 3)), io_youngest_st_idx[2],
      (io_youngest_st_idx > lit(2, width: 3)), reduce_or(io_youngest_st_idx[2..1]),
      reduce_or(io_youngest_st_idx)
    )
    _matches_T_1 <= (io_addr_matches & __matches_t_1_1)
    _io_forwarding_idx_2 = mux(io_addr_matches[3], lit(3, width: 3), mux(io_addr_matches[2], lit(2, width: 3), cat(lit(0, width: 2), io_addr_matches[1])))
    _io_forwarding_idx_3 = mux(io_addr_matches[5], lit(5, width: 3), mux(io_addr_matches[4], lit(4, width: 3), _io_forwarding_idx_2))
    _io_forwarding_idx_4 = mux(io_addr_matches[7], lit(7, width: 3), mux(io_addr_matches[6], lit(6, width: 3), _io_forwarding_idx_3))
    _io_forwarding_idx_5 = mux(_matches_T_1[1], lit(1, width: 3), mux(_matches_T_1[0], lit(0, width: 3), _io_forwarding_idx_4))
    _io_forwarding_idx_6 = mux(_matches_T_1[3], lit(3, width: 3), mux(_matches_T_1[2], lit(2, width: 3), _io_forwarding_idx_5))
    _io_forwarding_idx_7 = mux(_matches_T_1[5], lit(5, width: 3), mux(_matches_T_1[4], lit(4, width: 3), _io_forwarding_idx_6))
    io_forwarding_idx <= mux(_matches_T_1[7], lit(7, width: 3), mux(_matches_T_1[6], lit(6, width: 3), _io_forwarding_idx_7))
  end
end
