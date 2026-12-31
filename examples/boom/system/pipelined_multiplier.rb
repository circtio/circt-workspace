# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# rtl/PipelinedMultiplier.sv:46 (fixed configuration)
class PipelinedMultiplier < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "PipelinedMultiplier"
  end

  input :clock
  input :reset
  input :io_req_valid
  input :io_req_bits_fn, width: 5
  input :io_req_bits_dw
  input :io_req_bits_in1, width: 64
  input :io_req_bits_in2, width: 64
  output :io_resp_bits_data, width: 64

  wire :in_pipe_v
  wire :in_pipe_b_fn, width: 5
  wire :in_pipe_b_dw
  wire :in_pipe_b_in1, width: 64
  wire :in_pipe_b_in2, width: 64
  wire :io_resp_bits_data_pipe_v
  wire :io_resp_bits_data_pipe_b, width: 64
  wire :io_resp_bits_data_pipe_pipe_b, width: 64
  wire :decoded_invInputs, width: 2
  wire :prod, width: 128

  sequential clock: :clock do
    in_pipe_v <= mux(reset, lit(0, width: 1), io_req_valid)
    io_resp_bits_data_pipe_v <= mux(reset, lit(0, width: 1), in_pipe_v)
    in_pipe_b_fn <= mux(io_req_valid, io_req_bits_fn, in_pipe_b_fn)
    in_pipe_b_dw <= mux(io_req_valid, io_req_bits_dw, in_pipe_b_dw)
    in_pipe_b_in1 <= mux(io_req_valid, io_req_bits_in1, in_pipe_b_in1)
    in_pipe_b_in2 <= mux(io_req_valid, io_req_bits_in2, in_pipe_b_in2)
    _io_resp_bits_data_pipe_b_1 = mux(reduce_or(cat(in_pipe_b_fn[0], in_pipe_b_fn[1])), prod[127..64], mux(in_pipe_b_dw, prod[63..0], cat(prod[31].replicate(32), prod[31..0])))
    io_resp_bits_data_pipe_b <= mux(in_pipe_v, _io_resp_bits_data_pipe_b_1, io_resp_bits_data_pipe_b)
    io_resp_bits_data_pipe_pipe_b <= mux(io_resp_bits_data_pipe_v, io_resp_bits_data_pipe_b, io_resp_bits_data_pipe_pipe_b)
  end

  behavior do
    decoded_invInputs <= (~in_pipe_b_fn[1..0])
    _prod_2 = (reduce_or(cat(decoded_invInputs[1], reduce_and(cat(decoded_invInputs[0], in_pipe_b_fn[1])))) & in_pipe_b_in1[63])
    prod <= (cat(_prod_2.replicate(64), in_pipe_b_in1) * cat((decoded_invInputs[1] & in_pipe_b_in2[63]).replicate(64), in_pipe_b_in2)).resize(128)
    io_resp_bits_data <= io_resp_bits_data_pipe_pipe_b
  end
end
