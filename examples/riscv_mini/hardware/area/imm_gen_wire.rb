# frozen_string_literal: true

# Elaborated FIRRTL (fixed configuration): src/main/scala/mini/ImmGen.scala:20:7
class ImmGenWire < RHDL::Sim::Component
  def self.verilog_module_name = "ImmGenWire"

  input :clock
  input :reset
  class IoFields < RHDL::Sim::Bundle
    field :inst, width: 32, direction: :input
    field :sel, width: 3, direction: :input
    field :out, width: 32, direction: :output
  end
  output_bundle :io, IoFields, flipped: false

  wire :Iimm, width: 12
  wire :Simm, width: 12
  wire :Bimm_lo, width: 5
  wire :Bimm_hi_hi, width: 2
  wire :Bimm_hi, width: 8
  wire :Bimm, width: 13
  wire :Uimm, width: 32
  wire :Jimm_lo_hi, width: 10
  wire :Jimm_lo, width: 11
  wire :Jimm_hi_hi, width: 9
  wire :Jimm_hi, width: 10
  wire :Jimm, width: 21
  wire :Zimm, width: 6
  wire :_io_out_T_3, width: 12
  wire :_io_out_T_7, width: 13
  wire :_io_out_T_9, width: 32
  wire :_io_out_T_11, width: 32
  wire :_io_out_T_13, width: 32

  behavior do
    self.send(:Iimm) <= io_inst[31..20]
    self.send(:Simm) <= cat(io_inst[31..25], io_inst[11..7])
    self.send(:Bimm_lo) <= cat(io_inst[11..8], lit(0, width: 1))
    self.send(:Bimm_hi_hi) <= cat(io_inst[31], io_inst[7])
    self.send(:Bimm_hi) <= cat(self.send(:Bimm_hi_hi), io_inst[30..25])
    self.send(:Bimm) <= cat(self.send(:Bimm_hi), self.send(:Bimm_lo))
    self.send(:Uimm) <= cat(io_inst[31..12], lit(0, width: 12))
    self.send(:Jimm_lo_hi) <= cat(io_inst[30..25], io_inst[24..21])
    self.send(:Jimm_lo) <= cat(self.send(:Jimm_lo_hi), lit(0, width: 1))
    self.send(:Jimm_hi_hi) <= cat(io_inst[31], io_inst[19..12])
    self.send(:Jimm_hi) <= cat(self.send(:Jimm_hi_hi), io_inst[20])
    self.send(:Jimm) <= cat(self.send(:Jimm_hi), self.send(:Jimm_lo))
    self.send(:Zimm) <= cat(lit(0, width: 1), io_inst[19..15])
    _io_out_T_3 <= mux((lit(1, width: 3) == io_sel), self.send(:Iimm), (self.send(:Iimm) & cat(lit(2, width: 2)[1].replicate(10), lit(2, width: 2))))
    _io_out_T_7 <= mux((lit(5, width: 3) == io_sel), self.send(:Bimm), cat(mux((lit(2, width: 3) == io_sel), self.send(:Simm), _io_out_T_3)[11].replicate(1), mux((lit(2, width: 3) == io_sel), self.send(:Simm), _io_out_T_3)))
    _io_out_T_9 <= mux((lit(3, width: 3) == io_sel), self.send(:Uimm), cat(_io_out_T_7[12].replicate(19), _io_out_T_7))
    _io_out_T_11 <= mux((lit(4, width: 3) == io_sel), cat(self.send(:Jimm)[20].replicate(11), self.send(:Jimm)), _io_out_T_9)
    _io_out_T_13 <= mux((lit(6, width: 3) == io_sel), cat(self.send(:Zimm)[5].replicate(26), self.send(:Zimm)), _io_out_T_11)
    io_out <= _io_out_T_13
  end
end
