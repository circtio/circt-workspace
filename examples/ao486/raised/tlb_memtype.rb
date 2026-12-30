# frozen_string_literal: true

# /*
#  * Copyright (c) 2014, Aleksander Osman
#  * All rights reserved.
#  *
#  * Redistribution and use in source and binary forms, with or without
#  * modification, are permitted provided that the following conditions are met:
#  *
#  * * Redistributions of source code must retain the above copyright notice, this
#  *   list of conditions and the following disclaimer.
#  *
#  * * Redistributions in binary form must reproduce the above copyright notice,
#  *   this list of conditions and the following disclaimer in the documentation
#  *   and/or other materials provided with the distribution.
#  *
#  * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
#  * AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
#  * IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
#  * DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
#  * FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
#  * DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
#  * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
#  * CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
#  * OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
#  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
#  */

# ao486/memory/tlb_memtype.v:29 (fixed configuration)
class TlbMemtype < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "tlb_memtype"
  end

  input :physical, width: 32
  output :cache_disable
  output :write_transparent

  wire :_unused_ok

  behavior do
    cache_disable <= (physical[31..4].uge(lit(0xa000, width: 28)) & (physical[31..4] < lit(0xc000, width: 28)))
    write_transparent <= (physical[31..4].uge(lit(0xa000, width: 28)) & (physical[31..4] < lit(0xc000, width: 28)))
    _unused_ok <= reduce_and(cat(lit(0, width: 1), physical[3..0], lit(0, width: 1)))
  end
end
