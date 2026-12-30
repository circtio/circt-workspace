# frozen_string_literal: true

require_relative 'support'

RSpec.describe 'OpenSPARC T1 physical DDR2 startup reads' do
  include T1PhysicalSupport

  def simulate(body)
    pins = stage('rtl/iop.v').scan(/^output\s+(?:\[[^\]]+\]\s*)?(DRAM[0-3]_(?:CK_P|CS_L|RAS_L|CAS_L|WE_L|BA|ADDR|CKE));/)
    Dir.mktmpdir('t1-ddr') do |dir|
      source = File.join(dir, 'ddr.cpp')
      File.write(source, <<~CPP)
        #include "simulation/physical/boot_memory.hpp"
        #include <cassert>
        #include <iostream>
        using namespace sparc_t1::physical;
        struct Pins { #{pins.flatten.map { |pin| "unsigned #{pin}=0;" }.join(' ')} };
        int main() {
          Pins dut;
          Board board;
          BootMemory memory;
          uint64_t now=0;
          auto half=[&](unsigned cs,unsigned command,unsigned bank,unsigned addr) {
            dut.DRAM0_CK_P ^= 15;
            dut.DRAM0_CS_L=cs;
            dut.DRAM0_RAS_L=command>>2;
            dut.DRAM0_CAS_L=(command>>1)&1;
            dut.DRAM0_WE_L=command&1;
            dut.DRAM0_BA=bank;
            dut.DRAM0_ADDR=addr;
            now+=2916;
            memory.observe(dut,board,now);
            memory.observe(dut,board,now);
          };
          dut.DRAM0_CKE=1;
          [[maybe_unused]] auto cmd=[&](unsigned cs,unsigned command,unsigned bank,unsigned addr) {
            half(cs,command,bank,addr);
            half(cs,command,bank,addr);
          };
          auto& pins=board.ddr[0];
          #{body}
        }
      CPP
      exe = File.join(dir, 'ddr')
      command('c++', '-std=c++17', '-Wall', '-Wextra', '-Werror', '-I', T1PhysicalSupport::ROOT, source, '-o', exe)
      command(exe)
    end
  end

  def sun_timing
    # Retain Sun's registered inputs and both-edge queue. Replace only
    # the external PLI memory contents with the low two column bits.
    dimm = File.read(File.join(T1PhysicalSupport::SOURCE, 'verif/model/verilog/mem/dram/dimm.v'))
    dimm = dimm.sub(/function \[71:0\] Read_mem;.*?endfunction/m, <<~SV)
      function [71:0] Read_mem;
        input [(total_width-1):0] faddr;
        Read_mem = {70'b0,faddr[1:0]};
      endfunction
    SV
    dimm = dimm.sub(/task Write_mem;.*?endtask/m, <<~SV)
      task Write_mem;
        input [(total_width-1):0] faddr;
        input [71:0] data;
        $fatal(1,"unexpected write");
      endtask
    SV
    tb = <<~SV
      module tb;
        reg ck=0;
        reg [2:0] cmd, ba;
        reg [16:0] addr;
        reg [1:0] cs;
        wire [63:0] dq;
        wire [7:0] cb;
        wire [8:0] dqs, rdqs;
        dimm sun(.clk({3{ck}}),.cs(cs),.ras(cmd[2]),.cas(cmd[1]),.we(cmd[0]),.ba(ba),.addr(addr),
          .cs_sel(8'b0),.dataq(dq),.ecc(cb),.dqs(dqs),.dm_rdqs(rdqs));
        task cycle(input idle, input [2:0] command, input [2:0] bank, input [16:0] address);
          begin
            cs={2{idle}}; cmd=command; ba=bank; addr=address;
            repeat (2) begin
              #100 ck=~ck; #800;
              if (dqs !== rdqs) $fatal(1,"strobe mismatch");
              $display("%b %b %b %d",sun.dqs_oe,sun.dqs_out,sun.dataq_oe,sun.dataq_oe ? dq[1:0] : 2'b0);
              #2016;
            end
          end
        endtask
        initial begin
          #5000;
          cycle(0,0,1,'h400); cycle(0,0,0,'h432); cycle(0,3,1,0);
          cycle(1,7,0,0); cycle(0,5,1,'h202);
          cycle(1,7,0,0); cycle(0,5,1,'h201);
          repeat (10) cycle(1,7,0,0);
        end
      endmodule
    SV
    run_icarus("`define SYSTEM_DV_MATCH\n#{dimm}", tb, args: ['+SYSTEM_DV_MATCH=2'])
  end

  it 'matches the original DIMM delay, strobe and column order across adjacent read bursts' do
    result = simulate(<<~'CPP')
      for (unsigned i=0; i<64; ++i) memory.write_byte(0x40000+i,i/16);
      auto cycle=[&](unsigned cs,unsigned op,unsigned ba,unsigned addr) {
        for (int i=0;i<2;++i) {
          half(cs,op,ba,addr);
          std::cout << bool(pins.dqs.enable) << " " << bool(pins.dqs.value) << " "
                    << bool(pins.dq[0].enable) << " " << (pins.dq[0].value & 3) << "\n";
        }
      };
      cycle(0,0,1,0x400); cycle(0,0,0,0x432); cycle(14,3,1,0);
      cycle(15,7,0,0); cycle(14,5,1,0x202);
      cycle(15,7,0,0); cycle(14,5,1,0x201);
      for(int i=0;i<10;++i) cycle(15,7,0,0);
      assert(memory.reads()==2);
    CPP
    expect(result.lines.size).to eq(34)
    expect(result).to eq(sun_timing)
  end

  it 'serves a critical-word-first burst from ACT and READ pins, including CB and all 36 strobes' do
    result = simulate(<<~'CPP')
      DramImage expected;
      for (unsigned i=0; i<64; ++i) {
        memory.write_byte(0x40000+i,i);
        expected.write_byte(0x40000+i,i);
      }
      cmd(0,0,1,0x400);
      cmd(0,0,0,0x432);
      cmd(14,3,1,0);
      cmd(15,7,0,0);
      half(14,5,1,0x602);
      for (unsigned i=1; i<=14; i++) {
        half(15,7,0,0);
        const bool data = i>=10 && i<14;
        assert(pins.dqs.enable == ((i>=8 && i<14) ? 0xfffffffffULL : 0));
        assert(pins.dqs.value == (data && !(i&1) ? 0xfffffffffULL : 0));
        assert(pins.cb.enable == (data ? 65535 : 0));
        for (const auto& word : pins.dq) assert(word.enable == (data ? 0xffffffffu : 0));
        if (!data) continue;
        unsigned base=(i&3)*16;
        for (unsigned j=0; j<4; ++j) {
          unsigned n = base + 12 - 4*j;
          assert(pins.dq[j].value==0x01010101U*n+0x00010203);
        }
        assert(pins.cb.value == expected.read(0,0,1,0,0x200|(i&3)).cb);
      }
      assert(memory.reads()==1);
      std::cout << "ok\n";
    CPP
    expect(result).to eq("ok\n")
  end

  it 'separates four channels and rank selects, strips A10 and retains the high column bit' do
    result = simulate(<<~'CPP')
      for (unsigned n=0;n<4;n++) {
        // PA[36:35] selects the rank, PA[7:6] the channel. BA hashes
        // PA[20:18] with PA[10:8], so each of these addresses uses BA0.
        const uint64_t base=(uint64_t(n)<<35) | (1<<20) | (1<<19) | (6<<8) | (n<<6);
        for (unsigned i=0;i<64;i++) memory.write_byte(base+i,0x11+n+i/16);
      }
      auto step=[&](unsigned command,unsigned address) {
        #define CHANNEL(n) \
          dut.DRAM##n##_CK_P ^= 15; \
          dut.DRAM##n##_CS_L = command==7 ? 15 : 15 ^ (1<<n); \
          dut.DRAM##n##_RAS_L = command>>2; \
          dut.DRAM##n##_CAS_L = (command>>1)&1; \
          dut.DRAM##n##_WE_L = command&1; \
          dut.DRAM##n##_ADDR = address;
        CHANNEL(0) CHANNEL(1) CHANNEL(2) CHANNEL(3)
        #undef CHANNEL
        memory.observe(dut,board,now+=2916);
      };
      step(0,0x432); step(7,0);
      step(3,1); step(7,0);
      step(5,0xc00);
      for (unsigned i=0;i<9;i++) step(7,0);
      for (unsigned beat=0;beat<4;beat++) {
        step(7,0);
        for (unsigned n=0;n<4;n++)
          for (const auto& word:board.ddr[n].dq)
            assert(word.enable==0xffffffffU && word.value==(0x11+n+beat)*0x01010101U);
      }
      step(7,0);
      assert(memory.reads()==4 && !pins.dqs.enable);
      std::cout << "ok\n";
    CPP
    expect(result).to eq("ok\n")
  end

  it 'rejects unsupported bus transactions and uninitialized memory' do
    result = simulate(<<~'CPP')
      auto reject=[&](const char* message,auto commands) {
        memory=BootMemory{};
        dut=Pins{};
        cmd(0,0,0,0x432);
        try { commands(); } catch (const std::runtime_error& e) {
          assert(!pins.cb.enable);
          for (const auto& word : pins.dq) assert(!word.enable);
          if (std::string(e.what()).find(message)!=std::string::npos) return;
          throw;
        }
        throw std::runtime_error(std::string("accepted ")+message);
      };
      reject("write", [&]{ cmd(14,4,1,0); });
      reject("matching ACTIVATE", [&]{ cmd(14,5,1,0); });
      reject("matching ACTIVATE", [&]{ cmd(13,3,1,0); cmd(14,5,1,0); });
      reject("multiple DDR2 ranks", [&]{ cmd(12,3,1,0); });
      reject("unsupported DDR2 mode", [&]{ cmd(0,0,0,0x433); cmd(14,3,1,0); cmd(14,5,1,0); });
      reject("overlapping", [&]{ cmd(14,3,1,0); cmd(14,5,1,0); cmd(14,5,1,0); });
      reject("uninitialized", [&]{
        cmd(14,3,1,0); cmd(14,5,1,0);
        for (unsigned i=0;i<5;i++) cmd(15,7,0,0);
      });
      std::cout << "ok\n";
    CPP
    expect(result).to eq("ok\n")
  end
end
