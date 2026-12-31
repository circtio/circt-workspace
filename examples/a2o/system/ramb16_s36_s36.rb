# frozen_string_literal: true
# Adapted by circtio on 2026-12-31 for the A2O single-thread configuration. See ../LICENSE.

# dev/verilog/unisims/RAMB16_S36_S36.v:3 (fixed configuration)
class Ramb16S36S36 < RHDL::Sim::Component
  include RHDL::DSL::Behavior

  def self.verilog_module_name
    "RAMB16_S36_S36"
  end

  output :DOA, width: 32
  output :DOB, width: 32
  output :DOPA, width: 4
  output :DOPB, width: 4
  input :ADDRA, width: 9
  input :ADDRB, width: 9
  input :CLKA
  input :CLKB
  input :DIA, width: 32
  input :DIB, width: 32
  input :DIPA, width: 4
  input :DIPB, width: 4
  input :ENA
  input :ENB
  input :SSRA
  input :SSRB
  input :WEA
  input :WEB

  wire :dina, width: 36
  wire :dinb, width: 36
  wire :douta, width: 36
  wire :doutb, width: 36
  wire :bAddrA, width: 9
  wire :bAddrB, width: 9
  wire :genblk1_ra_3_bram_model_DIA, width: 9
  wire :genblk1_ra_3_bram_model_DIB, width: 9
  wire :genblk1_ra_3_bram_model_DOA, width: 9
  wire :genblk1_ra_3_bram_model_DOB, width: 9
  wire :genblk1_ra_2_bram_model_DIA, width: 9
  wire :genblk1_ra_2_bram_model_DIB, width: 9
  wire :genblk1_ra_2_bram_model_DOA, width: 9
  wire :genblk1_ra_2_bram_model_DOB, width: 9
  wire :genblk1_ra_1_bram_model_DIA, width: 9
  wire :genblk1_ra_1_bram_model_DIB, width: 9
  wire :genblk1_ra_1_bram_model_DOA, width: 9
  wire :genblk1_ra_1_bram_model_DOB, width: 9
  wire :genblk1_ra_0_bram_model_DIA, width: 9
  wire :genblk1_ra_0_bram_model_DIB, width: 9
  wire :genblk1_ra_0_bram_model_DOA, width: 9
  wire :genblk1_ra_0_bram_model_DOB, width: 9
  wire :dina_8_0, width: 9
  wire :dina_17_9, width: 9
  wire :dina_26_18, width: 9
  wire :dina_35_27, width: 9
  wire :dinb_8_0, width: 9
  wire :dinb_17_9, width: 9
  wire :dinb_26_18, width: 9
  wire :dinb_35_27, width: 9
  wire :DOA_7_0, width: 8
  wire :DOA_15_8, width: 8
  wire :DOA_23_16, width: 8
  wire :DOA_31_24, width: 8
  wire :DOB_7_0, width: 8
  wire :DOB_15_8, width: 8
  wire :DOB_23_16, width: 8
  wire :DOB_31_24, width: 8

  instance :genblk1_ra_3_bram_model, BramModel
  port :genblk1_ra_3_bram_model_DIA => [:genblk1_ra_3_bram_model, :DIA]
  port :genblk1_ra_3_bram_model_DIB => [:genblk1_ra_3_bram_model, :DIB]
  port :ENA => [:genblk1_ra_3_bram_model, :ENA]
  port :ENB => [:genblk1_ra_3_bram_model, :ENB]
  port :WEA => [:genblk1_ra_3_bram_model, :WEA]
  port :WEB => [:genblk1_ra_3_bram_model, :WEB]
  port :SSRA => [:genblk1_ra_3_bram_model, :SSRA]
  port :SSRB => [:genblk1_ra_3_bram_model, :SSRB]
  port :CLKA => [:genblk1_ra_3_bram_model, :CLKA]
  port :CLKB => [:genblk1_ra_3_bram_model, :CLKB]
  port :bAddrA => [:genblk1_ra_3_bram_model, :ADDRA]
  port :bAddrB => [:genblk1_ra_3_bram_model, :ADDRB]
  port [:genblk1_ra_3_bram_model, :DOA] => :genblk1_ra_3_bram_model_DOA
  port [:genblk1_ra_3_bram_model, :DOB] => :genblk1_ra_3_bram_model_DOB

  instance :genblk1_ra_2_bram_model, BramModel
  port :genblk1_ra_2_bram_model_DIA => [:genblk1_ra_2_bram_model, :DIA]
  port :genblk1_ra_2_bram_model_DIB => [:genblk1_ra_2_bram_model, :DIB]
  port :ENA => [:genblk1_ra_2_bram_model, :ENA]
  port :ENB => [:genblk1_ra_2_bram_model, :ENB]
  port :WEA => [:genblk1_ra_2_bram_model, :WEA]
  port :WEB => [:genblk1_ra_2_bram_model, :WEB]
  port :SSRA => [:genblk1_ra_2_bram_model, :SSRA]
  port :SSRB => [:genblk1_ra_2_bram_model, :SSRB]
  port :CLKA => [:genblk1_ra_2_bram_model, :CLKA]
  port :CLKB => [:genblk1_ra_2_bram_model, :CLKB]
  port :bAddrA => [:genblk1_ra_2_bram_model, :ADDRA]
  port :bAddrB => [:genblk1_ra_2_bram_model, :ADDRB]
  port [:genblk1_ra_2_bram_model, :DOA] => :genblk1_ra_2_bram_model_DOA
  port [:genblk1_ra_2_bram_model, :DOB] => :genblk1_ra_2_bram_model_DOB

  instance :genblk1_ra_1_bram_model, BramModel
  port :genblk1_ra_1_bram_model_DIA => [:genblk1_ra_1_bram_model, :DIA]
  port :genblk1_ra_1_bram_model_DIB => [:genblk1_ra_1_bram_model, :DIB]
  port :ENA => [:genblk1_ra_1_bram_model, :ENA]
  port :ENB => [:genblk1_ra_1_bram_model, :ENB]
  port :WEA => [:genblk1_ra_1_bram_model, :WEA]
  port :WEB => [:genblk1_ra_1_bram_model, :WEB]
  port :SSRA => [:genblk1_ra_1_bram_model, :SSRA]
  port :SSRB => [:genblk1_ra_1_bram_model, :SSRB]
  port :CLKA => [:genblk1_ra_1_bram_model, :CLKA]
  port :CLKB => [:genblk1_ra_1_bram_model, :CLKB]
  port :bAddrA => [:genblk1_ra_1_bram_model, :ADDRA]
  port :bAddrB => [:genblk1_ra_1_bram_model, :ADDRB]
  port [:genblk1_ra_1_bram_model, :DOA] => :genblk1_ra_1_bram_model_DOA
  port [:genblk1_ra_1_bram_model, :DOB] => :genblk1_ra_1_bram_model_DOB

  instance :genblk1_ra_0_bram_model, BramModel
  port :genblk1_ra_0_bram_model_DIA => [:genblk1_ra_0_bram_model, :DIA]
  port :genblk1_ra_0_bram_model_DIB => [:genblk1_ra_0_bram_model, :DIB]
  port :ENA => [:genblk1_ra_0_bram_model, :ENA]
  port :ENB => [:genblk1_ra_0_bram_model, :ENB]
  port :WEA => [:genblk1_ra_0_bram_model, :WEA]
  port :WEB => [:genblk1_ra_0_bram_model, :WEB]
  port :SSRA => [:genblk1_ra_0_bram_model, :SSRA]
  port :SSRB => [:genblk1_ra_0_bram_model, :SSRB]
  port :CLKA => [:genblk1_ra_0_bram_model, :CLKA]
  port :CLKB => [:genblk1_ra_0_bram_model, :CLKB]
  port :bAddrA => [:genblk1_ra_0_bram_model, :ADDRA]
  port :bAddrB => [:genblk1_ra_0_bram_model, :ADDRB]
  port [:genblk1_ra_0_bram_model, :DOA] => :genblk1_ra_0_bram_model_DOA
  port [:genblk1_ra_0_bram_model, :DOB] => :genblk1_ra_0_bram_model_DOB

  behavior do
    self.DOPA <= cat(
      genblk1_ra_3_bram_model_DOA[8], genblk1_ra_2_bram_model_DOA[8], genblk1_ra_1_bram_model_DOA[8],
      genblk1_ra_0_bram_model_DOA[8]
    )
    self.DOPB <= cat(
      genblk1_ra_3_bram_model_DOB[8], genblk1_ra_2_bram_model_DOB[8], genblk1_ra_1_bram_model_DOB[8],
      genblk1_ra_0_bram_model_DOB[8]
    )
    bAddrA <= self.ADDRA
    bAddrB <= self.ADDRB
    genblk1_ra_3_bram_model_DIA <= dina_35_27
    genblk1_ra_3_bram_model_DIB <= dinb_35_27
    genblk1_ra_2_bram_model_DIA <= dina_26_18
    genblk1_ra_2_bram_model_DIB <= dinb_26_18
    genblk1_ra_1_bram_model_DIA <= dina_17_9
    genblk1_ra_1_bram_model_DIB <= dinb_17_9
    genblk1_ra_0_bram_model_DIA <= dina_8_0
    genblk1_ra_0_bram_model_DIB <= dinb_8_0
    dina_8_0 <= cat(self.DIPA[0], self.DIA[7..0])
    dina_17_9 <= cat(self.DIPA[1], self.DIA[15..8])
    dina_26_18 <= cat(self.DIPA[2], self.DIA[23..16])
    dina_35_27 <= cat(self.DIPA[3], self.DIA[31..24])
    dina <= cat(dina_35_27, dina_26_18, dina_17_9, dina_8_0)
    dinb_8_0 <= cat(self.DIPB[0], self.DIB[7..0])
    dinb_17_9 <= cat(self.DIPB[1], self.DIB[15..8])
    dinb_26_18 <= cat(self.DIPB[2], self.DIB[23..16])
    dinb_35_27 <= cat(self.DIPB[3], self.DIB[31..24])
    dinb <= cat(dinb_35_27, dinb_26_18, dinb_17_9, dinb_8_0)
    self.DOA_7_0 <= genblk1_ra_0_bram_model_DOA[7..0]
    self.DOA_15_8 <= genblk1_ra_1_bram_model_DOA[7..0]
    self.DOA_23_16 <= genblk1_ra_2_bram_model_DOA[7..0]
    self.DOA_31_24 <= genblk1_ra_3_bram_model_DOA[7..0]
    self.DOA <= cat(self.DOA_31_24, self.DOA_23_16, self.DOA_15_8, self.DOA_7_0)
    self.DOB_7_0 <= genblk1_ra_0_bram_model_DOB[7..0]
    self.DOB_15_8 <= genblk1_ra_1_bram_model_DOB[7..0]
    self.DOB_23_16 <= genblk1_ra_2_bram_model_DOB[7..0]
    self.DOB_31_24 <= genblk1_ra_3_bram_model_DOB[7..0]
    self.DOB <= cat(self.DOB_31_24, self.DOB_23_16, self.DOB_15_8, self.DOB_7_0)
    douta <= cat(
      genblk1_ra_3_bram_model_DOA, genblk1_ra_2_bram_model_DOA, genblk1_ra_1_bram_model_DOA,
      genblk1_ra_0_bram_model_DOA
    )
    doutb <= cat(
      genblk1_ra_3_bram_model_DOB, genblk1_ra_2_bram_model_DOB, genblk1_ra_1_bram_model_DOB,
      genblk1_ra_0_bram_model_DOB
    )
  end
end
