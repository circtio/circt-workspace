# frozen_string_literal: true

require_relative 'support'

RSpec.describe SparcT1::Physical, 'pad boundary' do
  include T1PhysicalSupport

  %w[pad_jbus_common/rtl/bw_io_dtl_drv pad_jbus_common/rtl/bw_io_dtl_drv_zctl
     pad_misc/rtl/bw_io_hstl_drv].each do |cell|
    top = File.basename(cell)
    it "matches every Sun #{top} control pattern including POR, high impedance and illegal drives" do
      path = "pads/#{cell}.v"
      original = sun(path).sub("module #{top}", 'module sun_driver')
      controls = %w[por sel_data_n pad_up pad_dn_l pad_dn25_l bsr_up bsr_dn_l bsr_dn25_l]
      controls.reject! { |name| name.include?('25') } if top.include?('hstl')
      pins = controls.map.with_index { |name, index| ".#{name}(code[#{index}])" }.join(', ')
      tb = <<~SV
        module tb;
          integer code;
          wire expected, invalid, oe, data;
          supply1 vddo;
          sun_driver ref0(.pad(expected), .vddo(vddo), .cbu(8'd0), .cbd(8'd0), #{pins});
          #{top} dut(.pad_out(data), .pad_oe(oe), .pad_invalid(invalid),
                     .vddo(vddo), .cbu(8'd0), .cbd(8'd0), #{pins});
          initial begin
            for (code=0; code<#{1 << controls.size}; code=code+1) begin
              #2;
              if (invalid !== (expected === 1'bx) ||
                  oe !== ((expected === 1'b1) || (expected === 1'b0)) ||
                  (oe && data !== expected))
                $fatal(1,"pattern %0h: Sun %b, raised invalid=%b oe=%b data=%b",code,expected,invalid,oe,data);
            end
            $display("ok");
          end
        endmodule
      SV
      expect(run_icarus(original, stage(path, profile: :reference), tb)).to eq("ok\n")
      expect(run_icarus(original, raised_sv(top, stage(path)), tb)).to eq("ok\n")
    end
  end

  %w[bw_io_ddr_pad_txrx bw_io_ddr_mclk_txrx bw_io_ddr_pad_txrx_zctl].each do |top|
    it "preserves bidirectional readback at #{top} including off-chip drive and turnaround" do
      path = "pads/pad_ddr_common/rtl/#{top}.v"
      original = sun(path).sub("module #{top}", 'module sun_ddr')
      pins = ".vrefcode(8'd0), .vdd_h(1'b1), .cbu(8'd0), .cbd(8'd0), .odt_enable(1'b0), .data(code[0]), .oe(code[1])"
      tb = <<~SV
        module tb;
          integer code;
          tri pad;
          wire expected, data, oe, invalid, dout;
          assign pad = code[1] ? 1'bz : code[2];
          sun_ddr ref0(.pad(pad), .out(expected), #{pins});
          #{top} dut(.pad_in(oe ? data : code[2]), .out(dout), .pad_out(data),
                     .pad_oe(oe), .pad_invalid(invalid), #{pins});
          initial begin
            for (code=0; code<8; code=code+1) begin
              #2;
              if (invalid !== 1'b0 || oe !== code[1] || dout !== expected)
                $fatal(1,"pattern %0h: Sun %b, raised %b",code,expected,dout);
            end
            $display("ok");
          end
        endmodule
      SV
      expect(run_icarus(original, stage(path, profile: :reference), tb)).to eq("ok\n")
      expect(run_icarus(original, raised_sv(top, stage(path)), tb)).to eq("ok\n")
    end
  end

  it 'routes each JBus receiver through its own input, outside the combinational drive cone' do
    %i[raised reference].each do |profile|
      rtl = stage('rtl/iop.v', profile: profile)
      %w[J_PACK0 J_PACK1 J_REQ0_OUT_L J_REQ1_OUT_L J_ERR].each do |pin|
        expect(rtl[/\.#{pin.downcase}_in\((\w+)/, 1]).to eq("#{pin}_in")
        expect(rtl[/assign\s+#{pin}\s*=\s*([^;]+);/, 1]).to eq("#{pin}_in")
      end
    end
  end

  it 'drives the fixed supply sense pins independently of their receivers' do
    %i[raised reference].each do |profile|
      rtl = stage('rtl/iop.v', profile: profile)
      { 'VDD_SENSE' => 1, 'VSS_SENSE' => 0 }.each do |pin, level|
        expect(rtl[/assign\s+#{pin}_out\s*=\s*([^;]+);/, 1]).to eq("1'b#{level}")
        expect(rtl[/assign\s+#{pin}\s*=\s*([^;]+);/, 1]).to eq("#{pin}_in")
      end
    end
  end

  it 'routes actual DDR, JBus, SSI and monitor pad vectors all the way to the chip' do
    rtl = stage('rtl/iop.v')
    original = sun('rtl/iop.v')
    expect(rtl).to start_with(original.lines.first(20).join)
    expect(rtl).not_to match(/^\s*inout\b/)
    { 'DRAM3_DQ' => '127:0', 'DRAM0_CB' => '15:0', 'DRAM2_DQS' => '35:0',
      'J_AD' => '127:0', 'J_ADTYPE' => '7:0', 'SSI_MOSI' => nil, 'SSI_SCK' => nil }.each do |pin, width|
      %w[in out oe invalid].each do |suffix|
        direction = suffix == 'in' ? 'input' : 'output'
        range = width ? "\\[#{width}\\]\\s*" : ''
        expect(rtl).to match(/^\s*#{direction}\s+#{range}#{pin}_#{suffix}\s*;/)
      end
    end
  end
end
