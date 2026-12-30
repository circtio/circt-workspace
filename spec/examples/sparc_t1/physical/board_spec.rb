# frozen_string_literal: true

require_relative 'support'
require_relative '../../../../examples/sparc_t1/utilities/fabric'

RSpec.describe 'OpenSPARC T1 chip8 simulation board' do
  include T1PhysicalSupport

  def board_test(code)
    Dir.mktmpdir('t1-board') do |dir|
      file = File.join(dir, 'test.cpp')
      exe = File.join(dir, 'test')
      File.write(file, code)
      command('c++', '-std=c++17', '-Wall', '-Wextra', '-Werror', '-I', T1PhysicalSupport::ROOT, file, '-o', exe)
      expect(command(exe)).to eq("ok\n")
    end
  end

  def dut_declarations
    pins = SparcT1::Fabric.prepare('rtl/iop.v', stage('rtl/iop.v'), ->(*) {}, profile: :raised)
    pins.scan(/^[ \t]*(?:input|output)\s+(?:\[(\d+):0\]\s+)?(\w+)\s*;/).map do |msb, name|
      type = msb.to_i >= 64 ? 'std::array<uint32_t,4>' : 'uint64_t'
      "#{type} #{name}{};"
    end.join("\n")
  end

  it 'drives both pin sets, follows real CTU readiness, resolves buses and transports delayed events' do
    board_test(<<~CPP)
      #include "simulation/physical/board.hpp"
      #include <cassert>
      #include <iostream>
      struct Reference { #{dut_declarations} };
      struct Raised: Reference { uint32_t phase_10ps=0; };
      using sparc_t1::physical::Board;

      template<class Dut> void settle(Board& b, Dut& d, uint64_t t) {
        b.drive(d, t);
        while (b.resolve(d, t)) {}
      }
      template<class Dut> void until(Board& b, Dut& d, uint64_t t) {
        while (b.next_time()<=t) settle(b,d,b.next_time());
      }
      int main() {
        Reference ref;
        Board slow(false);
        slow.initialize(ref);
        ref.physical_pad_invalid=1;
        ref.physical_ddr_clock_disagree=8;
        ref.physical_jbus_clock_disagree=4;
        ref.clock_disagree=16;
        until(slow,ref,300000);
        assert(!ref.physical_accelerate && !ref.J_RST_L && !slow.ready());
        Raised d;
        Board b;
        b.write_byte(0xfff0000000ULL,0xfe);
        b.initialize(d);
        settle(b,d,0);
        assert(d.J_AD_in[0]==0xffffffffu && d.J_ADTYPE_in==255 && d.J_ADP_in==15);
        d.J_AD_oe[2]=0x00f000ffu;
        d.J_AD_out[2]=0x00e00000u;
        d.DRAM3_DQ_oe[0]=0xf0;
        d.DRAM3_DQ_out[0]=0xaa;
        d.DRAM2_DQS_delay_src=0xaa1234567ULL;
        d.physical_efa_request=1;
        d.physical_cmp_clock=1;
        settle(b,d,1);
        assert(d.J_AD_in[2]==0xffefff00u && d.DRAM3_DQ_in[0]==0xa0);
        assert(!d.phase_10ps && b.next_time()==11);
        until(b,d,11);
        assert(d.phase_10ps);
        d.DRAM2_DQS_delay_src=0;
        settle(b,d,70);
        until(b,d,1250);
        assert(!d.DRAM2_DQS_delayed && !d.PWRON_RST_L);
        until(b,d,1251);
        assert(d.DRAM2_DQS_delayed==0xaa1234567ULL);
        until(b,d,1320);
        assert(!d.DRAM2_DQS_delayed);
        assert(d.J_REQ0_OUT_L_in==1 && d.J_REQ1_OUT_L_in==1 && d.J_ERR_in==0);
        assert(d.J_PACK0_in==7 && d.J_PACK1_in==7);
        d.J_REQ1_OUT_L_oe=1;
        d.J_ERR_out=d.J_ERR_oe=1;
        settle(b,d,1321);
        assert(d.J_REQ1_OUT_L_in==0 && d.J_ERR_in==1);
        until(b,d,3411);
        assert(d.J_CLK==1 && d.pll_raw_clock==0);
        until(b,d,3711);
        assert(d.pll_raw_clock==1);
        until(b,d,8411);
        assert(d.J_PAR==1);
        d.J_REQ0_OUT_L_oe=1;
        d.J_PACK1_oe=1;
        settle(b,d,8412);
        assert(d.J_PACK1_in==6 && d.J_REQ0_OUT_L_in==0);
        until(b,d,18411);
        assert(d.J_PAR==0);
        until(b,d,19999);
        assert(!d.TRST_L);
        until(b,d,20000);
        assert(d.TRST_L);
        until(b,d,23411);
        assert(d.J_PAR==1);
        until(b,d,45000);
        assert(!d.physical_efa_ack);
        until(b,d,45001);
        assert(d.physical_efa_ack && d.physical_efa_word0==0xe60000ff);
        until(b,d,73410);
        assert(!d.PWRON_RST_L);
        until(b,d,73411);
        assert(d.PWRON_RST_L && !d.J_RST_L);
        d.physical_all_cken=1;
        until(b,d,178410);
        assert(!b.ready());
        until(b,d,178411);
        assert(b.ready() && d.J_RST_L);
        assert(!b.describe().empty());
        auto reject = [&](uint64_t t,const char *message) {
          try { settle(b,d,t); }
          catch (const std::runtime_error& e) {
            assert(std::string(e.what()).find(message)!=std::string::npos);
            return;
          }
          assert(false);
        };
        // A mismatch limited to the falling phase must also stop a run.
        d.physical_cmp_clock=0;
        d.clock_disagree=16;
        reject(178412,"disagreeing internal clock");
        d.clock_disagree=0;
        d.physical_pad_invalid=1;
        reject(178412,"invalid chip8 pad");
        d.physical_pad_invalid=0;
        d.physical_ddr_clock_disagree=8;
        reject(178413,"disagreeing pad clock");
        d.physical_ddr_clock_disagree=0;
        d.physical_jbus_clock_disagree=4;
        reject(178414,"disagreeing pad clock");
        d.physical_jbus_clock_disagree=0;
        b.ddr[3].dq[0]={0x50,0xf0};
        reject(178415,"pad contention on DRAM3_DQ");
        b.ddr[3].dq[0]={};
        d.physical_efa_request=0;
        settle(b,d,178416);
        d.physical_efa_request=1;
        reject(178417,"overlapping eFuse read");
        std::cout << "ok\\n";
      }
    CPP
  end

  it 'reports a warm-reset request only for four consecutive resolved DOK cycles on one pack after cold reset' do
    board_test(<<~CPP)
      #include "simulation/physical/board.hpp"
      #include <cassert>
      #include <iostream>
      struct Dut { #{dut_declarations} };
      using sparc_t1::physical::Board;

      int main() {
        for(unsigned bank : {0u, 1u}) {
          Dut d;
          Board b;
          b.initialize(d);
          d.physical_all_cken=1;
          auto next_edge = [&]() {
            for (;;) {
              auto t=b.next_time();
              bool was_high=d.J_CLK==1;
              b.drive(d,t);
              while (b.resolve(d,t)) {}
              if (!was_high && d.J_CLK==1) break;
            }
          };
          // Cold reset: both J_PACK outputs are high-impedance and pulled up.
          while (!b.ready()) next_edge();
          d.J_PACK0_oe=d.J_PACK1_oe=7;
          auto& pack=bank ? d.J_PACK1_out : d.J_PACK0_out;
          auto& other=bank ? d.J_PACK0_out : d.J_PACK1_out;
          pack=7;
          for(int i=0;i<3;i++) next_edge();
          pack=0;
          other=7;
          for(int i=0;i<3;i++) next_edge();
          other=0;
          pack=7;
          for(int i=0;i<3;i++) next_edge();
          bool rejected=false;
          try { next_edge(); }
          catch (const std::runtime_error& e) {
            auto expected=std::string("J_PACK")+std::to_string(bank);
            rejected=std::string(e.what()).find(expected)!=std::string::npos;
          }
          assert(rejected);
        }
        std::cout << "ok\\n";
      }
    CPP
  end

  it 'serves raw boot ROM packets with offset, size, parity, exact response latency and write acknowledgments' do
    board_test(<<~'CPP')
      #include "simulation/physical/ssi.hpp"
      #include <cassert>
      #include <iostream>
      using sparc_t1::physical::Ssi;

      bool request(Ssi& bus, bool read, int size, uint32_t address, uint64_t data, bool corrupt=false) {
        uint32_t command = (uint32_t(read) << 30) | (size << 28) | address;
        int parity=1;
        assert(!bus.edge(true));
        for(int i=30; i>=0; --i) {
          int bit = (command >> i) & 1;
          assert(!bus.edge(bit));
          parity ^= bit;
        }
        for(int i=63; i>=0; --i) {
          int bit = (data >> i) & 1;
          assert(!bus.edge(bit));
          parity ^= bit;
        }
        bool on_parity = bus.edge(parity ^ corrupt);
        assert(!on_parity && !bus.edge(0));
        return bus.edge(0);
      }

      uint64_t response(Ssi& bus, int count) {
        uint64_t data=0;
        bool parity=true;
        for(int i=0; i<count; ++i) {
          bool bit=bus.edge(0);
          data=(data<<1)|bit;
          parity ^= bit;
        }
        assert(bus.edge(0)==parity);
        assert(!bus.edge(0));
        return data;
      }

      int main() {
        Ssi bus;
        for(int i=0; i<8; ++i) bus.write_byte(0xfff0000120ULL+i,0xa0+i);
        for(int s=0; s<4; ++s) {
          int size=1<<s;
          assert(request(bus,true,s,0x128-size,0));
          uint64_t expected=0;
          for(int i=8-size;i<8;++i) expected=(expected<<8)|(0xa0+i);
          assert(response(bus,8*size)==expected);
        }
        assert(request(bus,false,1,0x122,0x89ab000000000000ULL));
        assert(response(bus,1)==1);
        assert(request(bus,true,3,0x120,0));
        assert(response(bus,64)==0xa0a189aba4a5a6a7ULL);
        assert(bus.reads()==5 && bus.writes()==1);
        for(bool corrupt: {false, true}) {
          Ssi invalid;
          bool failed=false;
          try { request(invalid,true,0,0,0,corrupt); }
          catch(const std::runtime_error& e) {
            failed=std::string(e.what()).find(corrupt ? "parity" : "uninitialized")!=std::string::npos;
          }
          assert(failed);
        }
        std::cout << "ok\n";
      }
    CPP
  end
end
