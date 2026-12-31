# frozen_string_literal: true
# SonicBOOM v3. Copyright (c) 2012-2020, The Regents of the University of California. See ../LICENSE.

# // See LICENSE.SiFive for license details.
#
# //VCS coverage exclude_file
#
# // No default parameter values are intended, nor does IEEE 1800-2012 require them (clause A.2.4 param_assignment),
# // but Incisive demands them. These default values should never be used.

# rtl/plusarg_reader.v:7 (fixed configuration)
class PlusargReader < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "plusarg_reader"
  end

  output :out, width: 32

  behavior do
    out <= lit(0, width: 32)
  end
end
