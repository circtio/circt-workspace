# frozen_string_literal: true

# cache/l1_icache.v:2 (fixed configuration)
class L1Icache < RHDL::Sim::SequentialComponent
  include RHDL::DSL::Behavior
  include RHDL::DSL::Sequential

  def self.verilog_module_name
    "l1_icache"
  end

  START = 0
  IDLE = 1
  WRITEONE = 2
  READONE = 3
  CACHEBURST = 4
  ADDRBITS = 29
  RAMSIZEBITS = 10
  FILLCACHE = 4
  LINESIZE_BITS = 3
  LINEMASKMSB = 9
  LINEMASKLSB = 3
  READCACHE_OUT = 5

  input :CLK
  input :RESET
  input :pr_reset
  input :DISABLE
  input :CPU_REQ
  input :CPU_ADDR, width: 32
  output :CPU_VALID
  output :CPU_DONE
  output :CPU_DATA, width: 32
  output :MEM_REQ
  output :MEM_ADDR, width: 32
  input :MEM_DONE
  input :MEM_DATA, width: 32
  input :snoop_addr, width: 26
  input :snoop_data, width: 32
  input :snoop_be, width: 4
  input :snoop_we

  wire :tags_dirty_in, width: 4
  wire :tags_dirty_out, width: 4
  wire :tags_read_0, width: 20
  wire :tags_read_1, width: 20
  wire :tags_read_2, width: 20
  wire :tags_read_3, width: 20
  wire :update_tag_we
  wire :update_tag_addr, width: 7
  wire :LRU_in_0, width: 2
  wire :LRU_in_1, width: 2
  wire :LRU_in_2, width: 2
  wire :LRU_in_3, width: 2
  wire :LRU_out_0, width: 2
  wire :LRU_out_1, width: 2
  wire :LRU_out_2, width: 2
  wire :LRU_out_3, width: 2
  wire :LRU_we
  wire :LRU_addr, width: 7
  wire :readdata_cache_0, width: 32
  wire :readdata_cache_1, width: 32
  wire :readdata_cache_2, width: 32
  wire :readdata_cache_3, width: 32
  wire :cache_mux, width: 2
  wire :read_addr, width: 30
  wire :memory_addr_a, width: 10
  wire :memory_datain, width: 32
  wire :memory_we, width: 4
  wire :memory_be, width: 4
  wire :fillcount, width: 3
  wire :burstleft, width: 2
  wire :state, width: 3
  wire :CPU_REQ_hold
  wire :Fifo_dout, width: 62
  wire :Fifo_empty
  wire :force_fetch
  wire :force_next
  wire :mainfsm_match, width: 2
  wire :isimple_fifo_rst_n
  wire :isimple_fifo_rdreq
  wire :isimple_fifo_data, width: 62
  wire :dirtyram_rdaddress, width: 7
  wire :dirtyram_aclr
  wire :dirtyram_byteena
  wire :dirtyram_inclocken
  wire :dirtyram_outclocken
  wire :dirtyram_rdaddressstall
  wire :dirtyram_rden
  wire :dirtyram_sclr
  wire :dirtyram_wraddressstall
  wire :gcache_0_tagram_data, width: 20
  wire :gcache_0_tagram_rdaddress, width: 7
  wire :gcache_0_tagram_wraddress, width: 7
  wire :gcache_0_tagram_wren
  wire :gcache_0_tagram_q, width: 20
  wire :gcache_0_tagram_aclr
  wire :gcache_0_tagram_byteena
  wire :gcache_0_tagram_inclocken
  wire :gcache_0_tagram_outclocken
  wire :gcache_0_tagram_rdaddressstall
  wire :gcache_0_tagram_rden
  wire :gcache_0_tagram_sclr
  wire :gcache_0_tagram_wraddressstall
  wire :gcache_0_LRUram_q, width: 2
  wire :gcache_0_LRUram_aclr
  wire :gcache_0_LRUram_byteena
  wire :gcache_0_LRUram_inclocken
  wire :gcache_0_LRUram_outclocken
  wire :gcache_0_LRUram_rdaddressstall
  wire :gcache_0_LRUram_rden
  wire :gcache_0_LRUram_sclr
  wire :gcache_0_LRUram_wraddressstall
  wire :gcache_0_ram_address_b, width: 10
  wire :gcache_0_ram_clock1
  wire :gcache_0_ram_clocken0
  wire :gcache_0_ram_clocken1
  wire :gcache_0_ram_clocken2
  wire :gcache_0_ram_clocken3
  wire :gcache_0_ram_data_b, width: 32
  wire :gcache_0_ram_byteena_b
  wire :gcache_0_ram_wren_a
  wire :gcache_0_ram_wren_b
  wire :gcache_0_ram_aclr0
  wire :gcache_0_ram_aclr1
  wire :gcache_0_ram_addressstall_a
  wire :gcache_0_ram_addressstall_b
  wire :gcache_0_ram_rden_a
  wire :gcache_0_ram_rden_b
  wire :gcache_0_ram_q_b, width: 32
  wire :gcache_1_tagram_data, width: 20
  wire :gcache_1_tagram_rdaddress, width: 7
  wire :gcache_1_tagram_wraddress, width: 7
  wire :gcache_1_tagram_wren
  wire :gcache_1_tagram_q, width: 20
  wire :gcache_1_tagram_aclr
  wire :gcache_1_tagram_byteena
  wire :gcache_1_tagram_inclocken
  wire :gcache_1_tagram_outclocken
  wire :gcache_1_tagram_rdaddressstall
  wire :gcache_1_tagram_rden
  wire :gcache_1_tagram_sclr
  wire :gcache_1_tagram_wraddressstall
  wire :gcache_1_LRUram_q, width: 2
  wire :gcache_1_LRUram_aclr
  wire :gcache_1_LRUram_byteena
  wire :gcache_1_LRUram_inclocken
  wire :gcache_1_LRUram_outclocken
  wire :gcache_1_LRUram_rdaddressstall
  wire :gcache_1_LRUram_rden
  wire :gcache_1_LRUram_sclr
  wire :gcache_1_LRUram_wraddressstall
  wire :gcache_1_ram_address_b, width: 10
  wire :gcache_1_ram_clock1
  wire :gcache_1_ram_clocken0
  wire :gcache_1_ram_clocken1
  wire :gcache_1_ram_clocken2
  wire :gcache_1_ram_clocken3
  wire :gcache_1_ram_data_b, width: 32
  wire :gcache_1_ram_byteena_b
  wire :gcache_1_ram_wren_a
  wire :gcache_1_ram_wren_b
  wire :gcache_1_ram_aclr0
  wire :gcache_1_ram_aclr1
  wire :gcache_1_ram_addressstall_a
  wire :gcache_1_ram_addressstall_b
  wire :gcache_1_ram_rden_a
  wire :gcache_1_ram_rden_b
  wire :gcache_1_ram_q_b, width: 32
  wire :gcache_2_tagram_data, width: 20
  wire :gcache_2_tagram_rdaddress, width: 7
  wire :gcache_2_tagram_wraddress, width: 7
  wire :gcache_2_tagram_wren
  wire :gcache_2_tagram_q, width: 20
  wire :gcache_2_tagram_aclr
  wire :gcache_2_tagram_byteena
  wire :gcache_2_tagram_inclocken
  wire :gcache_2_tagram_outclocken
  wire :gcache_2_tagram_rdaddressstall
  wire :gcache_2_tagram_rden
  wire :gcache_2_tagram_sclr
  wire :gcache_2_tagram_wraddressstall
  wire :gcache_2_LRUram_q, width: 2
  wire :gcache_2_LRUram_aclr
  wire :gcache_2_LRUram_byteena
  wire :gcache_2_LRUram_inclocken
  wire :gcache_2_LRUram_outclocken
  wire :gcache_2_LRUram_rdaddressstall
  wire :gcache_2_LRUram_rden
  wire :gcache_2_LRUram_sclr
  wire :gcache_2_LRUram_wraddressstall
  wire :gcache_2_ram_address_b, width: 10
  wire :gcache_2_ram_clock1
  wire :gcache_2_ram_clocken0
  wire :gcache_2_ram_clocken1
  wire :gcache_2_ram_clocken2
  wire :gcache_2_ram_clocken3
  wire :gcache_2_ram_data_b, width: 32
  wire :gcache_2_ram_byteena_b
  wire :gcache_2_ram_wren_a
  wire :gcache_2_ram_wren_b
  wire :gcache_2_ram_aclr0
  wire :gcache_2_ram_aclr1
  wire :gcache_2_ram_addressstall_a
  wire :gcache_2_ram_addressstall_b
  wire :gcache_2_ram_rden_a
  wire :gcache_2_ram_rden_b
  wire :gcache_2_ram_q_b, width: 32
  wire :gcache_3_tagram_data, width: 20
  wire :gcache_3_tagram_rdaddress, width: 7
  wire :gcache_3_tagram_wraddress, width: 7
  wire :gcache_3_tagram_wren
  wire :gcache_3_tagram_q, width: 20
  wire :gcache_3_tagram_aclr
  wire :gcache_3_tagram_byteena
  wire :gcache_3_tagram_inclocken
  wire :gcache_3_tagram_outclocken
  wire :gcache_3_tagram_rdaddressstall
  wire :gcache_3_tagram_rden
  wire :gcache_3_tagram_sclr
  wire :gcache_3_tagram_wraddressstall
  wire :gcache_3_LRUram_q, width: 2
  wire :gcache_3_LRUram_aclr
  wire :gcache_3_LRUram_byteena
  wire :gcache_3_LRUram_inclocken
  wire :gcache_3_LRUram_outclocken
  wire :gcache_3_LRUram_rdaddressstall
  wire :gcache_3_LRUram_rden
  wire :gcache_3_LRUram_sclr
  wire :gcache_3_LRUram_wraddressstall
  wire :gcache_3_ram_address_b, width: 10
  wire :gcache_3_ram_clock1
  wire :gcache_3_ram_clocken0
  wire :gcache_3_ram_clocken1
  wire :gcache_3_ram_clocken2
  wire :gcache_3_ram_clocken3
  wire :gcache_3_ram_data_b, width: 32
  wire :gcache_3_ram_byteena_b
  wire :gcache_3_ram_wren_a
  wire :gcache_3_ram_wren_b
  wire :gcache_3_ram_aclr0
  wire :gcache_3_ram_aclr1
  wire :gcache_3_ram_addressstall_a
  wire :gcache_3_ram_addressstall_b
  wire :gcache_3_ram_rden_a
  wire :gcache_3_ram_rden_b
  wire :gcache_3_ram_q_b, width: 32

  instance :isimple_fifo, SimpleFifoMlab0
  port :CLK => [:isimple_fifo, :clk]
  port :isimple_fifo_rst_n => [:isimple_fifo, :rst_n]
  port :RESET => [:isimple_fifo, :sclr]
  port :isimple_fifo_rdreq => [:isimple_fifo, :rdreq]
  port :snoop_we => [:isimple_fifo, :wrreq]
  port :isimple_fifo_data => [:isimple_fifo, :data]
  port [:isimple_fifo, :empty] => :Fifo_empty
  port [:isimple_fifo, :q] => :Fifo_dout

  instance :dirtyram, Altdpram
  port :CLK => [:dirtyram, :inclock]
  port :CLK => [:dirtyram, :outclock]
  port :tags_dirty_in => [:dirtyram, :data]
  port :dirtyram_rdaddress => [:dirtyram, :rdaddress]
  port :update_tag_addr => [:dirtyram, :wraddress]
  port :update_tag_we => [:dirtyram, :wren]
  port [:dirtyram, :q] => :tags_dirty_out
  port :dirtyram_aclr => [:dirtyram, :aclr]
  port :dirtyram_byteena => [:dirtyram, :byteena]
  port :dirtyram_inclocken => [:dirtyram, :inclocken]
  port :dirtyram_outclocken => [:dirtyram, :outclocken]
  port :dirtyram_rdaddressstall => [:dirtyram, :rdaddressstall]
  port :dirtyram_rden => [:dirtyram, :rden]
  port :dirtyram_sclr => [:dirtyram, :sclr]
  port :dirtyram_wraddressstall => [:dirtyram, :wraddressstall]

  instance :gcache_0_tagram, Altdpram1
  port :CLK => [:gcache_0_tagram, :inclock]
  port :CLK => [:gcache_0_tagram, :outclock]
  port :gcache_0_tagram_data => [:gcache_0_tagram, :data]
  port :gcache_0_tagram_rdaddress => [:gcache_0_tagram, :rdaddress]
  port :gcache_0_tagram_wraddress => [:gcache_0_tagram, :wraddress]
  port :gcache_0_tagram_wren => [:gcache_0_tagram, :wren]
  port [:gcache_0_tagram, :q] => :gcache_0_tagram_q
  port :gcache_0_tagram_aclr => [:gcache_0_tagram, :aclr]
  port :gcache_0_tagram_byteena => [:gcache_0_tagram, :byteena]
  port :gcache_0_tagram_inclocken => [:gcache_0_tagram, :inclocken]
  port :gcache_0_tagram_outclocken => [:gcache_0_tagram, :outclocken]
  port :gcache_0_tagram_rdaddressstall => [:gcache_0_tagram, :rdaddressstall]
  port :gcache_0_tagram_rden => [:gcache_0_tagram, :rden]
  port :gcache_0_tagram_sclr => [:gcache_0_tagram, :sclr]
  port :gcache_0_tagram_wraddressstall => [:gcache_0_tagram, :wraddressstall]

  instance :gcache_0_LRUram, Altdpram2
  port :CLK => [:gcache_0_LRUram, :inclock]
  port :CLK => [:gcache_0_LRUram, :outclock]
  port :LRU_in_0 => [:gcache_0_LRUram, :data]
  port :LRU_addr => [:gcache_0_LRUram, :rdaddress]
  port :LRU_addr => [:gcache_0_LRUram, :wraddress]
  port :LRU_we => [:gcache_0_LRUram, :wren]
  port [:gcache_0_LRUram, :q] => :gcache_0_LRUram_q
  port :gcache_0_LRUram_aclr => [:gcache_0_LRUram, :aclr]
  port :gcache_0_LRUram_byteena => [:gcache_0_LRUram, :byteena]
  port :gcache_0_LRUram_inclocken => [:gcache_0_LRUram, :inclocken]
  port :gcache_0_LRUram_outclocken => [:gcache_0_LRUram, :outclocken]
  port :gcache_0_LRUram_rdaddressstall => [:gcache_0_LRUram, :rdaddressstall]
  port :gcache_0_LRUram_rden => [:gcache_0_LRUram, :rden]
  port :gcache_0_LRUram_sclr => [:gcache_0_LRUram, :sclr]
  port :gcache_0_LRUram_wraddressstall => [:gcache_0_LRUram, :wraddressstall]

  instance :gcache_0_ram, Altsyncram
  port :memory_addr_a => [:gcache_0_ram, :address_a]
  port :gcache_0_ram_address_b => [:gcache_0_ram, :address_b]
  port :CLK => [:gcache_0_ram, :clock0]
  port :gcache_0_ram_clock1 => [:gcache_0_ram, :clock1]
  port :gcache_0_ram_clocken0 => [:gcache_0_ram, :clocken0]
  port :gcache_0_ram_clocken1 => [:gcache_0_ram, :clocken1]
  port :gcache_0_ram_clocken2 => [:gcache_0_ram, :clocken2]
  port :gcache_0_ram_clocken3 => [:gcache_0_ram, :clocken3]
  port :memory_datain => [:gcache_0_ram, :data_a]
  port :gcache_0_ram_data_b => [:gcache_0_ram, :data_b]
  port :memory_be => [:gcache_0_ram, :byteena_a]
  port :gcache_0_ram_byteena_b => [:gcache_0_ram, :byteena_b]
  port :gcache_0_ram_wren_a => [:gcache_0_ram, :wren_a]
  port :gcache_0_ram_wren_b => [:gcache_0_ram, :wren_b]
  port :gcache_0_ram_aclr0 => [:gcache_0_ram, :aclr0]
  port :gcache_0_ram_aclr1 => [:gcache_0_ram, :aclr1]
  port :gcache_0_ram_addressstall_a => [:gcache_0_ram, :addressstall_a]
  port :gcache_0_ram_addressstall_b => [:gcache_0_ram, :addressstall_b]
  port :gcache_0_ram_rden_a => [:gcache_0_ram, :rden_a]
  port :gcache_0_ram_rden_b => [:gcache_0_ram, :rden_b]
  port [:gcache_0_ram, :q_b] => :gcache_0_ram_q_b

  instance :gcache_1_tagram, Altdpram1
  port :CLK => [:gcache_1_tagram, :inclock]
  port :CLK => [:gcache_1_tagram, :outclock]
  port :gcache_1_tagram_data => [:gcache_1_tagram, :data]
  port :gcache_1_tagram_rdaddress => [:gcache_1_tagram, :rdaddress]
  port :gcache_1_tagram_wraddress => [:gcache_1_tagram, :wraddress]
  port :gcache_1_tagram_wren => [:gcache_1_tagram, :wren]
  port [:gcache_1_tagram, :q] => :gcache_1_tagram_q
  port :gcache_1_tagram_aclr => [:gcache_1_tagram, :aclr]
  port :gcache_1_tagram_byteena => [:gcache_1_tagram, :byteena]
  port :gcache_1_tagram_inclocken => [:gcache_1_tagram, :inclocken]
  port :gcache_1_tagram_outclocken => [:gcache_1_tagram, :outclocken]
  port :gcache_1_tagram_rdaddressstall => [:gcache_1_tagram, :rdaddressstall]
  port :gcache_1_tagram_rden => [:gcache_1_tagram, :rden]
  port :gcache_1_tagram_sclr => [:gcache_1_tagram, :sclr]
  port :gcache_1_tagram_wraddressstall => [:gcache_1_tagram, :wraddressstall]

  instance :gcache_1_LRUram, Altdpram2
  port :CLK => [:gcache_1_LRUram, :inclock]
  port :CLK => [:gcache_1_LRUram, :outclock]
  port :LRU_in_1 => [:gcache_1_LRUram, :data]
  port :LRU_addr => [:gcache_1_LRUram, :rdaddress]
  port :LRU_addr => [:gcache_1_LRUram, :wraddress]
  port :LRU_we => [:gcache_1_LRUram, :wren]
  port [:gcache_1_LRUram, :q] => :gcache_1_LRUram_q
  port :gcache_1_LRUram_aclr => [:gcache_1_LRUram, :aclr]
  port :gcache_1_LRUram_byteena => [:gcache_1_LRUram, :byteena]
  port :gcache_1_LRUram_inclocken => [:gcache_1_LRUram, :inclocken]
  port :gcache_1_LRUram_outclocken => [:gcache_1_LRUram, :outclocken]
  port :gcache_1_LRUram_rdaddressstall => [:gcache_1_LRUram, :rdaddressstall]
  port :gcache_1_LRUram_rden => [:gcache_1_LRUram, :rden]
  port :gcache_1_LRUram_sclr => [:gcache_1_LRUram, :sclr]
  port :gcache_1_LRUram_wraddressstall => [:gcache_1_LRUram, :wraddressstall]

  instance :gcache_1_ram, Altsyncram
  port :memory_addr_a => [:gcache_1_ram, :address_a]
  port :gcache_1_ram_address_b => [:gcache_1_ram, :address_b]
  port :CLK => [:gcache_1_ram, :clock0]
  port :gcache_1_ram_clock1 => [:gcache_1_ram, :clock1]
  port :gcache_1_ram_clocken0 => [:gcache_1_ram, :clocken0]
  port :gcache_1_ram_clocken1 => [:gcache_1_ram, :clocken1]
  port :gcache_1_ram_clocken2 => [:gcache_1_ram, :clocken2]
  port :gcache_1_ram_clocken3 => [:gcache_1_ram, :clocken3]
  port :memory_datain => [:gcache_1_ram, :data_a]
  port :gcache_1_ram_data_b => [:gcache_1_ram, :data_b]
  port :memory_be => [:gcache_1_ram, :byteena_a]
  port :gcache_1_ram_byteena_b => [:gcache_1_ram, :byteena_b]
  port :gcache_1_ram_wren_a => [:gcache_1_ram, :wren_a]
  port :gcache_1_ram_wren_b => [:gcache_1_ram, :wren_b]
  port :gcache_1_ram_aclr0 => [:gcache_1_ram, :aclr0]
  port :gcache_1_ram_aclr1 => [:gcache_1_ram, :aclr1]
  port :gcache_1_ram_addressstall_a => [:gcache_1_ram, :addressstall_a]
  port :gcache_1_ram_addressstall_b => [:gcache_1_ram, :addressstall_b]
  port :gcache_1_ram_rden_a => [:gcache_1_ram, :rden_a]
  port :gcache_1_ram_rden_b => [:gcache_1_ram, :rden_b]
  port [:gcache_1_ram, :q_b] => :gcache_1_ram_q_b

  instance :gcache_2_tagram, Altdpram1
  port :CLK => [:gcache_2_tagram, :inclock]
  port :CLK => [:gcache_2_tagram, :outclock]
  port :gcache_2_tagram_data => [:gcache_2_tagram, :data]
  port :gcache_2_tagram_rdaddress => [:gcache_2_tagram, :rdaddress]
  port :gcache_2_tagram_wraddress => [:gcache_2_tagram, :wraddress]
  port :gcache_2_tagram_wren => [:gcache_2_tagram, :wren]
  port [:gcache_2_tagram, :q] => :gcache_2_tagram_q
  port :gcache_2_tagram_aclr => [:gcache_2_tagram, :aclr]
  port :gcache_2_tagram_byteena => [:gcache_2_tagram, :byteena]
  port :gcache_2_tagram_inclocken => [:gcache_2_tagram, :inclocken]
  port :gcache_2_tagram_outclocken => [:gcache_2_tagram, :outclocken]
  port :gcache_2_tagram_rdaddressstall => [:gcache_2_tagram, :rdaddressstall]
  port :gcache_2_tagram_rden => [:gcache_2_tagram, :rden]
  port :gcache_2_tagram_sclr => [:gcache_2_tagram, :sclr]
  port :gcache_2_tagram_wraddressstall => [:gcache_2_tagram, :wraddressstall]

  instance :gcache_2_LRUram, Altdpram2
  port :CLK => [:gcache_2_LRUram, :inclock]
  port :CLK => [:gcache_2_LRUram, :outclock]
  port :LRU_in_2 => [:gcache_2_LRUram, :data]
  port :LRU_addr => [:gcache_2_LRUram, :rdaddress]
  port :LRU_addr => [:gcache_2_LRUram, :wraddress]
  port :LRU_we => [:gcache_2_LRUram, :wren]
  port [:gcache_2_LRUram, :q] => :gcache_2_LRUram_q
  port :gcache_2_LRUram_aclr => [:gcache_2_LRUram, :aclr]
  port :gcache_2_LRUram_byteena => [:gcache_2_LRUram, :byteena]
  port :gcache_2_LRUram_inclocken => [:gcache_2_LRUram, :inclocken]
  port :gcache_2_LRUram_outclocken => [:gcache_2_LRUram, :outclocken]
  port :gcache_2_LRUram_rdaddressstall => [:gcache_2_LRUram, :rdaddressstall]
  port :gcache_2_LRUram_rden => [:gcache_2_LRUram, :rden]
  port :gcache_2_LRUram_sclr => [:gcache_2_LRUram, :sclr]
  port :gcache_2_LRUram_wraddressstall => [:gcache_2_LRUram, :wraddressstall]

  instance :gcache_2_ram, Altsyncram
  port :memory_addr_a => [:gcache_2_ram, :address_a]
  port :gcache_2_ram_address_b => [:gcache_2_ram, :address_b]
  port :CLK => [:gcache_2_ram, :clock0]
  port :gcache_2_ram_clock1 => [:gcache_2_ram, :clock1]
  port :gcache_2_ram_clocken0 => [:gcache_2_ram, :clocken0]
  port :gcache_2_ram_clocken1 => [:gcache_2_ram, :clocken1]
  port :gcache_2_ram_clocken2 => [:gcache_2_ram, :clocken2]
  port :gcache_2_ram_clocken3 => [:gcache_2_ram, :clocken3]
  port :memory_datain => [:gcache_2_ram, :data_a]
  port :gcache_2_ram_data_b => [:gcache_2_ram, :data_b]
  port :memory_be => [:gcache_2_ram, :byteena_a]
  port :gcache_2_ram_byteena_b => [:gcache_2_ram, :byteena_b]
  port :gcache_2_ram_wren_a => [:gcache_2_ram, :wren_a]
  port :gcache_2_ram_wren_b => [:gcache_2_ram, :wren_b]
  port :gcache_2_ram_aclr0 => [:gcache_2_ram, :aclr0]
  port :gcache_2_ram_aclr1 => [:gcache_2_ram, :aclr1]
  port :gcache_2_ram_addressstall_a => [:gcache_2_ram, :addressstall_a]
  port :gcache_2_ram_addressstall_b => [:gcache_2_ram, :addressstall_b]
  port :gcache_2_ram_rden_a => [:gcache_2_ram, :rden_a]
  port :gcache_2_ram_rden_b => [:gcache_2_ram, :rden_b]
  port [:gcache_2_ram, :q_b] => :gcache_2_ram_q_b

  instance :gcache_3_tagram, Altdpram1
  port :CLK => [:gcache_3_tagram, :inclock]
  port :CLK => [:gcache_3_tagram, :outclock]
  port :gcache_3_tagram_data => [:gcache_3_tagram, :data]
  port :gcache_3_tagram_rdaddress => [:gcache_3_tagram, :rdaddress]
  port :gcache_3_tagram_wraddress => [:gcache_3_tagram, :wraddress]
  port :gcache_3_tagram_wren => [:gcache_3_tagram, :wren]
  port [:gcache_3_tagram, :q] => :gcache_3_tagram_q
  port :gcache_3_tagram_aclr => [:gcache_3_tagram, :aclr]
  port :gcache_3_tagram_byteena => [:gcache_3_tagram, :byteena]
  port :gcache_3_tagram_inclocken => [:gcache_3_tagram, :inclocken]
  port :gcache_3_tagram_outclocken => [:gcache_3_tagram, :outclocken]
  port :gcache_3_tagram_rdaddressstall => [:gcache_3_tagram, :rdaddressstall]
  port :gcache_3_tagram_rden => [:gcache_3_tagram, :rden]
  port :gcache_3_tagram_sclr => [:gcache_3_tagram, :sclr]
  port :gcache_3_tagram_wraddressstall => [:gcache_3_tagram, :wraddressstall]

  instance :gcache_3_LRUram, Altdpram2
  port :CLK => [:gcache_3_LRUram, :inclock]
  port :CLK => [:gcache_3_LRUram, :outclock]
  port :LRU_in_3 => [:gcache_3_LRUram, :data]
  port :LRU_addr => [:gcache_3_LRUram, :rdaddress]
  port :LRU_addr => [:gcache_3_LRUram, :wraddress]
  port :LRU_we => [:gcache_3_LRUram, :wren]
  port [:gcache_3_LRUram, :q] => :gcache_3_LRUram_q
  port :gcache_3_LRUram_aclr => [:gcache_3_LRUram, :aclr]
  port :gcache_3_LRUram_byteena => [:gcache_3_LRUram, :byteena]
  port :gcache_3_LRUram_inclocken => [:gcache_3_LRUram, :inclocken]
  port :gcache_3_LRUram_outclocken => [:gcache_3_LRUram, :outclocken]
  port :gcache_3_LRUram_rdaddressstall => [:gcache_3_LRUram, :rdaddressstall]
  port :gcache_3_LRUram_rden => [:gcache_3_LRUram, :rden]
  port :gcache_3_LRUram_sclr => [:gcache_3_LRUram, :sclr]
  port :gcache_3_LRUram_wraddressstall => [:gcache_3_LRUram, :wraddressstall]

  instance :gcache_3_ram, Altsyncram
  port :memory_addr_a => [:gcache_3_ram, :address_a]
  port :gcache_3_ram_address_b => [:gcache_3_ram, :address_b]
  port :CLK => [:gcache_3_ram, :clock0]
  port :gcache_3_ram_clock1 => [:gcache_3_ram, :clock1]
  port :gcache_3_ram_clocken0 => [:gcache_3_ram, :clocken0]
  port :gcache_3_ram_clocken1 => [:gcache_3_ram, :clocken1]
  port :gcache_3_ram_clocken2 => [:gcache_3_ram, :clocken2]
  port :gcache_3_ram_clocken3 => [:gcache_3_ram, :clocken3]
  port :memory_datain => [:gcache_3_ram, :data_a]
  port :gcache_3_ram_data_b => [:gcache_3_ram, :data_b]
  port :memory_be => [:gcache_3_ram, :byteena_a]
  port :gcache_3_ram_byteena_b => [:gcache_3_ram, :byteena_b]
  port :gcache_3_ram_wren_a => [:gcache_3_ram, :wren_a]
  port :gcache_3_ram_wren_b => [:gcache_3_ram, :wren_b]
  port :gcache_3_ram_aclr0 => [:gcache_3_ram, :aclr0]
  port :gcache_3_ram_aclr1 => [:gcache_3_ram, :aclr1]
  port :gcache_3_ram_addressstall_a => [:gcache_3_ram, :addressstall_a]
  port :gcache_3_ram_addressstall_b => [:gcache_3_ram, :addressstall_b]
  port :gcache_3_ram_rden_a => [:gcache_3_ram, :rden_a]
  port :gcache_3_ram_rden_b => [:gcache_3_ram, :rden_b]
  port [:gcache_3_ram, :q_b] => :gcache_3_ram_q_b

  sequential clock: :CLK do
    _mainfsm_match_1 = case_expr(cache_mux, {
      3 => self.LRU_out_3,
      2 => self.LRU_out_2,
      1 => self.LRU_out_1,
      0 => self.LRU_out_0
    }, default: mainfsm_match, width: 2)
    mainfsm_match <= mux(self.RESET, mainfsm_match, _mainfsm_match_1)
    _memory_we_2 = mux((~tags_dirty_out[0]), mux((tags_read_0 == read_addr[29..10]), lit(8, width: 4), lit(0, width: 4)), lit(0, width: 4))
    _memory_we_3 = mux((tags_read_1 == read_addr[29..10]), cat(_memory_we_2[3], lit(1, width: 1), _memory_we_2[1..0]), _memory_we_2)
    _memory_we_4 = cat(
      mux((~tags_dirty_out[1]), _memory_we_3, _memory_we_2)[3..2], lit(1, width: 1),
      mux((~tags_dirty_out[1]), _memory_we_3, _memory_we_2)[0]
    )
    _memory_we_5 = mux((tags_read_2 == read_addr[29..10]), _memory_we_4, mux((~tags_dirty_out[1]), _memory_we_3, _memory_we_2))
    _memory_we_6 = mux((~tags_dirty_out[2]), _memory_we_5, mux((~tags_dirty_out[1]), _memory_we_3, _memory_we_2))[3..1]
    _memory_we_7 = mux((tags_read_3 == read_addr[29..10]), cat(_memory_we_6, lit(1, width: 1)), mux((~tags_dirty_out[2]), _memory_we_5, mux((~tags_dirty_out[1]), _memory_we_3, _memory_we_2)))
    _memory_we_8 = mux((~tags_dirty_out[3]), _memory_we_7, mux((~tags_dirty_out[2]), _memory_we_5, mux((~tags_dirty_out[1]), _memory_we_3, _memory_we_2)))
    _memory_we_9 = ((lit(0, width: 4) & (~(lit(1, width: 4) << (lit(3, width: 2) - cache_mux)))) | (lit(1, width: 4) << (lit(3, width: 2) - cache_mux)))
    _memory_we_10 = case_expr(state, {
      START => lit(0, width: 4),
      IDLE => lit(0, width: 4),
      WRITEONE => _memory_we_8,
      READONE => lit(0, width: 4),
      FILLCACHE => mux(self.MEM_DONE, _memory_we_9, lit(0, width: 4))
    }, default: lit(0, width: 4), width: 4)
    memory_we <= mux(self.RESET, lit(0, width: 4), _memory_we_10)
    _cpu_done_11 = mux((~tags_dirty_out[0]), mux((tags_read_0 == read_addr[29..10]), (~reduce_or(burstleft)), lit(0, width: 1)), lit(0, width: 1))
    _cpu_done_12 = mux((tags_read_1 == read_addr[29..10]), mux((~reduce_or(burstleft)), lit(1, width: 1), _cpu_done_11), _cpu_done_11)
    _cpu_done_13 = mux((~reduce_or(burstleft)), lit(1, width: 1), mux((~tags_dirty_out[1]), _cpu_done_12, _cpu_done_11))
    _cpu_done_14 = mux((tags_read_2 == read_addr[29..10]), _cpu_done_13, mux((~tags_dirty_out[1]), _cpu_done_12, _cpu_done_11))
    _cpu_done_15 = mux((~reduce_or(burstleft)), lit(1, width: 1), mux((~tags_dirty_out[2]), _cpu_done_14, mux((~tags_dirty_out[1]), _cpu_done_12, _cpu_done_11)))
    _cpu_done_16 = mux((tags_read_3 == read_addr[29..10]), _cpu_done_15, mux((~tags_dirty_out[2]), _cpu_done_14, mux((~tags_dirty_out[1]), _cpu_done_12, _cpu_done_11)))
    _cpu_done_17 = mux((~tags_dirty_out[3]), _cpu_done_16, mux((~tags_dirty_out[2]), _cpu_done_14, mux((~tags_dirty_out[1]), _cpu_done_12, _cpu_done_11)))
    _cpu_done_18 = case_expr(state, {
      START => lit(0, width: 1),
      IDLE => lit(0, width: 1),
      WRITEONE => lit(0, width: 1),
      READONE => mux(pr_reset, lit(1, width: 1), mux((~force_next), _cpu_done_17, lit(0, width: 1)))
    }, default: lit(0, width: 1), width: 1)
    self.CPU_DONE <= mux(self.RESET, lit(0, width: 1), _cpu_done_18)
    _cpu_valid_19 = mux((tags_read_1 == read_addr[29..10]), lit(1, width: 1), mux((~tags_dirty_out[0]), (tags_read_0 == read_addr[29..10]), lit(0, width: 1)))
    _cpu_valid_20 = mux((~tags_dirty_out[1]), _cpu_valid_19, mux((~tags_dirty_out[0]), (tags_read_0 == read_addr[29..10]), lit(0, width: 1)))
    _cpu_valid_21 = mux((~tags_dirty_out[2]), mux((tags_read_2 == read_addr[29..10]), lit(1, width: 1), _cpu_valid_20), _cpu_valid_20)
    _cpu_valid_22 = mux((~tags_dirty_out[3]), mux((tags_read_3 == read_addr[29..10]), lit(1, width: 1), _cpu_valid_21), _cpu_valid_21)
    _cpu_valid_23 = case_expr(state, {
      START => lit(0, width: 1),
      IDLE => lit(0, width: 1),
      WRITEONE => lit(0, width: 1),
      READONE => mux(pr_reset, lit(0, width: 1), mux((~force_next), _cpu_valid_22, lit(0, width: 1)))
    }, default: lit(0, width: 1), width: 1)
    self.CPU_VALID <= mux(self.RESET, lit(0, width: 1), _cpu_valid_23)
    _state_24 = mux((~self.Fifo_empty), lit(WRITEONE, width: 3), mux((self.CPU_REQ | self.CPU_REQ_hold), lit(READONE, width: 3), state))
    _state_25 = mux((tags_read_0 == read_addr[29..10]), mux((~reduce_or(burstleft)), lit(IDLE, width: 3), lit(READONE, width: 3)), lit(FILLCACHE, width: 3))
    _state_26 = mux((tags_read_1 == read_addr[29..10]), mux((~reduce_or(burstleft)), lit(IDLE, width: 3), lit(READONE, width: 3)), mux((~tags_dirty_out[0]), _state_25, lit(FILLCACHE, width: 3)))
    _state_27 = mux((~tags_dirty_out[1]), _state_26, mux((~tags_dirty_out[0]), _state_25, lit(FILLCACHE, width: 3)))
    _state_28 = mux((tags_read_2 == read_addr[29..10]), mux((~reduce_or(burstleft)), lit(IDLE, width: 3), lit(READONE, width: 3)), _state_27)
    _state_29 = mux((tags_read_3 == read_addr[29..10]), mux((~reduce_or(burstleft)), lit(IDLE, width: 3), lit(READONE, width: 3)), mux((~tags_dirty_out[2]), _state_28, _state_27))
    _state_30 = mux((~force_next), mux((~tags_dirty_out[3]), _state_29, mux((~tags_dirty_out[2]), _state_28, _state_27)), lit(FILLCACHE, width: 3))
    _state_31 = mux(self.MEM_DONE, mux((fillcount.resize(32) < lit(7, width: 32)), state, lit(READCACHE_OUT, width: 3)), state)
    _state_32 = case_expr(state, {
      START => mux((update_tag_addr == lit(127, width: 7)), lit(IDLE, width: 3), state),
      IDLE => _state_24,
      WRITEONE => lit(IDLE, width: 3),
      READONE => mux(pr_reset, lit(IDLE, width: 3), _state_30),
      FILLCACHE => _state_31,
      READCACHE_OUT => lit(READONE, width: 3)
    }, default: state, width: 3)
    state <= mux(self.RESET, lit(START, width: 3), _state_32)
    _update_tag_addr_33 = case_expr(state, {
      START => (update_tag_addr + lit(1, width: 7)).resize(7),
      IDLE => update_tag_addr,
      WRITEONE => update_tag_addr,
      READONE => mux(pr_reset, update_tag_addr, read_addr[9..3])
    }, default: update_tag_addr, width: 7)
    update_tag_addr <= mux(self.RESET, lit(0, width: 7), _update_tag_addr_33)
    _update_tag_we_34 = mux(self.MEM_DONE, mux((fillcount.resize(32) < lit(7, width: 32)), update_tag_we, lit(1, width: 1)), update_tag_we)
    _update_tag_we_35 = case_expr(state, {
      START => mux((update_tag_addr == lit(127, width: 7)), lit(0, width: 1), update_tag_we),
      IDLE => update_tag_we,
      WRITEONE => update_tag_we,
      READONE => mux(pr_reset, update_tag_we, mux((~force_next), update_tag_we, lit(1, width: 1))),
      FILLCACHE => _update_tag_we_34,
      READCACHE_OUT => lit(0, width: 1)
    }, default: update_tag_we, width: 1)
    update_tag_we <= mux(self.RESET, lit(1, width: 1), _update_tag_we_35)
    _tags_dirty_in_36 = mux(self.MEM_DONE, ((tags_dirty_in & (~(lit(1, width: 4) << cache_mux))) | (lit(0, width: 4) << cache_mux)), tags_dirty_in)
    _tags_dirty_in_37 = case_expr(state, {
      START => tags_dirty_in,
      IDLE => tags_dirty_in,
      WRITEONE => tags_dirty_in,
      READONE => mux(pr_reset, tags_dirty_in, mux((~force_next), tags_dirty_out, lit(15, width: 4))),
      FILLCACHE => _tags_dirty_in_36
    }, default: tags_dirty_in, width: 4)
    tags_dirty_in <= mux(self.RESET, lit(15, width: 4), _tags_dirty_in_37)
    _mem_req_38 = mux((tags_read_1 == read_addr[29..10]), lit(0, width: 1), mux((~tags_dirty_out[0]), (~(tags_read_0 == read_addr[29..10])), lit(1, width: 1)))
    _mem_req_39 = mux((~tags_dirty_out[1]), _mem_req_38, mux((~tags_dirty_out[0]), (~(tags_read_0 == read_addr[29..10])), lit(1, width: 1)))
    _mem_req_40 = mux((~tags_dirty_out[2]), mux((tags_read_2 == read_addr[29..10]), lit(0, width: 1), _mem_req_39), _mem_req_39)
    _mem_req_41 = mux((~tags_dirty_out[3]), mux((tags_read_3 == read_addr[29..10]), lit(0, width: 1), _mem_req_40), _mem_req_40)
    _mem_req_42 = case_expr(state, {
      START => self.MEM_REQ,
      IDLE => self.MEM_REQ,
      WRITEONE => self.MEM_REQ,
      READONE => mux(pr_reset, self.MEM_REQ, mux((~force_next), _mem_req_41, lit(1, width: 1))),
      FILLCACHE => mux(self.MEM_DONE, lit(0, width: 1), self.MEM_REQ)
    }, default: self.MEM_REQ, width: 1)
    self.MEM_REQ <= mux(self.RESET, lit(0, width: 1), _mem_req_42)
    _cpu_req_hold_43 = mux((self.CPU_REQ | self.CPU_REQ_hold), lit(0, width: 1), mux(self.CPU_REQ, lit(1, width: 1), self.CPU_REQ_hold))
    _cpu_req_hold_44 = mux((~self.Fifo_empty), mux(self.CPU_REQ, lit(1, width: 1), self.CPU_REQ_hold), _cpu_req_hold_43)
    _cpu_req_hold_45 = case_expr(state, {
      START => mux(self.CPU_REQ, lit(1, width: 1), self.CPU_REQ_hold),
      IDLE => _cpu_req_hold_44
    }, default: mux(self.CPU_REQ, lit(1, width: 1), self.CPU_REQ_hold), width: 1)
    self.CPU_REQ_hold <= mux(self.RESET, lit(0, width: 1), _cpu_req_hold_45)
    self.LRU_we <= mux(self.RESET, self.LRU_we, mux((state == lit(START, width: 3)), lit(1, width: 1), (self.CPU_VALID & (~self.LRU_we))))
    _lru_in_0_46 = mux((self.LRU_out_0 < _mainfsm_match_1), (self.LRU_out_0 + lit(1, width: 2)).resize(2), mux((cache_mux == lit(0, width: 2)), lit(0, width: 2), self.LRU_out_0))
    self.LRU_in_0 <= mux(self.RESET, self.LRU_in_0, mux((state == lit(START, width: 3)), lit(0, width: 2), _lru_in_0_46))
    _lru_in_1_47 = mux((self.LRU_out_1 < _mainfsm_match_1), (self.LRU_out_1 + lit(1, width: 2)).resize(2), mux((cache_mux == lit(1, width: 2)), lit(0, width: 2), self.LRU_out_1))
    self.LRU_in_1 <= mux(self.RESET, self.LRU_in_1, mux((state == lit(START, width: 3)), lit(1, width: 2), _lru_in_1_47))
    _lru_in_2_48 = mux((self.LRU_out_2 < _mainfsm_match_1), (self.LRU_out_2 + lit(1, width: 2)).resize(2), mux((cache_mux == lit(2, width: 2)), lit(0, width: 2), self.LRU_out_2))
    self.LRU_in_2 <= mux(self.RESET, self.LRU_in_2, mux((state == lit(START, width: 3)), lit(2, width: 2), _lru_in_2_48))
    _lru_in_3_49 = mux((self.LRU_out_3 < _mainfsm_match_1), (self.LRU_out_3 + lit(1, width: 2)).resize(2), mux((cache_mux == lit(3, width: 2)), lit(0, width: 2), self.LRU_out_3))
    self.LRU_in_3 <= mux(self.RESET, self.LRU_in_3, mux((state == lit(START, width: 3)), lit(3, width: 2), _lru_in_3_49))
    _lru_addr_50 = case_expr(state, {
      START => update_tag_addr,
      IDLE => self.LRU_addr,
      WRITEONE => self.LRU_addr,
      READONE => mux(pr_reset, self.LRU_addr, read_addr[9..3])
    }, default: self.LRU_addr, width: 7)
    self.LRU_addr <= mux(self.RESET, self.LRU_addr, _lru_addr_50)
    _read_addr_51 = mux((~self.Fifo_empty), self.Fifo_dout[25..0].resize(30), mux((self.CPU_REQ | self.CPU_REQ_hold), self.CPU_ADDR[31..2], read_addr))
    _read_addr_52 = mux((tags_read_0 == read_addr[29..10]), mux((~reduce_or(burstleft)), read_addr, (read_addr + lit(1, width: 30)).resize(30)), read_addr)
    _read_addr_53 = mux((~reduce_or(burstleft)), mux((~tags_dirty_out[0]), _read_addr_52, read_addr), (read_addr + lit(1, width: 30)).resize(30))
    _read_addr_54 = mux((tags_read_1 == read_addr[29..10]), _read_addr_53, mux((~tags_dirty_out[0]), _read_addr_52, read_addr))
    _read_addr_55 = mux((~reduce_or(burstleft)), mux((~tags_dirty_out[1]), _read_addr_54, mux((~tags_dirty_out[0]), _read_addr_52, read_addr)), (read_addr + lit(1, width: 30)).resize(30))
    _read_addr_56 = mux((tags_read_2 == read_addr[29..10]), _read_addr_55, mux((~tags_dirty_out[1]), _read_addr_54, mux((~tags_dirty_out[0]), _read_addr_52, read_addr)))
    _read_addr_57 = mux((~tags_dirty_out[2]), _read_addr_56, mux((~tags_dirty_out[1]), _read_addr_54, mux((~tags_dirty_out[0]), _read_addr_52, read_addr)))
    _read_addr_58 = mux((tags_read_3 == read_addr[29..10]), mux((~reduce_or(burstleft)), _read_addr_57, (read_addr + lit(1, width: 30)).resize(30)), _read_addr_57)
    _read_addr_59 = mux(pr_reset, read_addr, mux((~force_next), mux((~tags_dirty_out[3]), _read_addr_58, _read_addr_57), read_addr))
    _read_addr_60 = case_expr(state, {
      START => read_addr,
      IDLE => _read_addr_51,
      WRITEONE => read_addr,
      READONE => _read_addr_59
    }, default: read_addr, width: 30)
    read_addr <= mux(self.RESET, read_addr, _read_addr_60)
    _memory_addr_a_61 = mux((fillcount.resize(32) > lit(0, width: 32)), (memory_addr_a + lit(1, width: 10)).resize(10), memory_addr_a)
    _memory_addr_a_62 = case_expr(state, {
      START => memory_addr_a,
      IDLE => mux((~self.Fifo_empty), self.Fifo_dout[9..0], memory_addr_a),
      WRITEONE => memory_addr_a,
      READONE => mux(pr_reset, memory_addr_a, cat(read_addr[9..3], lit(0, width: 1).replicate(3))),
      FILLCACHE => mux(self.MEM_DONE, _memory_addr_a_61, memory_addr_a)
    }, default: memory_addr_a, width: 10)
    memory_addr_a <= mux(self.RESET, memory_addr_a, _memory_addr_a_62)
    _memory_datain_63 = case_expr(state, {
      START => memory_datain,
      IDLE => mux((~self.Fifo_empty), self.Fifo_dout[57..26], memory_datain),
      WRITEONE => memory_datain,
      READONE => memory_datain,
      FILLCACHE => mux(self.MEM_DONE, self.MEM_DATA, memory_datain)
    }, default: memory_datain, width: 32)
    memory_datain <= mux(self.RESET, memory_datain, _memory_datain_63)
    _memory_be_64 = case_expr(state, {
      START => memory_be,
      IDLE => mux((~self.Fifo_empty), self.Fifo_dout[61..58], memory_be),
      WRITEONE => memory_be,
      READONE => memory_be,
      FILLCACHE => mux(self.MEM_DONE, lit(15, width: 4), memory_be)
    }, default: memory_be, width: 4)
    memory_be <= mux(self.RESET, memory_be, _memory_be_64)
    _force_fetch_65 = mux((~self.Fifo_empty), force_fetch, mux((self.CPU_REQ | self.CPU_REQ_hold), self.DISABLE, force_fetch))
    _force_fetch_66 = case_expr(state, {
      START => force_fetch,
      IDLE => _force_fetch_65
    }, default: force_fetch, width: 1)
    force_fetch <= mux(self.RESET, force_fetch, _force_fetch_66)
    _force_next_67 = mux((~self.Fifo_empty), force_next, mux((self.CPU_REQ | self.CPU_REQ_hold), self.DISABLE, force_next))
    _force_next_68 = case_expr(state, {
      START => force_next,
      IDLE => _force_next_67,
      WRITEONE => force_next,
      READONE => mux(pr_reset, force_next, mux(force_fetch, (~force_next), force_next))
    }, default: force_next, width: 1)
    force_next <= mux(self.RESET, force_next, _force_next_68)
    _burstleft_69 = mux((~self.Fifo_empty), burstleft, mux((self.CPU_REQ | self.CPU_REQ_hold), lit(3, width: 2), burstleft))
    _burstleft_70 = mux((tags_read_0 == read_addr[29..10]), mux((~reduce_or(burstleft)), burstleft, (burstleft - lit(1, width: 2))), burstleft)
    _burstleft_71 = mux((~reduce_or(burstleft)), mux((~tags_dirty_out[0]), _burstleft_70, burstleft), (burstleft - lit(1, width: 2)))
    _burstleft_72 = mux((tags_read_1 == read_addr[29..10]), _burstleft_71, mux((~tags_dirty_out[0]), _burstleft_70, burstleft))
    _burstleft_73 = mux((~reduce_or(burstleft)), mux((~tags_dirty_out[1]), _burstleft_72, mux((~tags_dirty_out[0]), _burstleft_70, burstleft)), (burstleft - lit(1, width: 2)))
    _burstleft_74 = mux((tags_read_2 == read_addr[29..10]), _burstleft_73, mux((~tags_dirty_out[1]), _burstleft_72, mux((~tags_dirty_out[0]), _burstleft_70, burstleft)))
    _burstleft_75 = mux((~tags_dirty_out[2]), _burstleft_74, mux((~tags_dirty_out[1]), _burstleft_72, mux((~tags_dirty_out[0]), _burstleft_70, burstleft)))
    _burstleft_76 = mux((tags_read_3 == read_addr[29..10]), mux((~reduce_or(burstleft)), _burstleft_75, (burstleft - lit(1, width: 2))), _burstleft_75)
    _burstleft_77 = mux(pr_reset, burstleft, mux((~force_next), mux((~tags_dirty_out[3]), _burstleft_76, _burstleft_75), burstleft))
    _burstleft_78 = case_expr(state, {
      START => burstleft,
      IDLE => _burstleft_69,
      WRITEONE => burstleft,
      READONE => _burstleft_77
    }, default: burstleft, width: 2)
    burstleft <= mux(self.RESET, burstleft, _burstleft_78)
    _mem_addr_79 = mux(pr_reset, self.MEM_ADDR, cat(read_addr[29..3], lit(0, width: 1).replicate(3), lit(0, width: 2)))
    _mem_addr_80 = case_expr(state, {
      START => self.MEM_ADDR,
      IDLE => self.MEM_ADDR,
      WRITEONE => self.MEM_ADDR,
      READONE => _mem_addr_79
    }, default: self.MEM_ADDR, width: 32)
    self.MEM_ADDR <= mux(self.RESET, self.MEM_ADDR, _mem_addr_80)
    _fillcount_81 = mux((fillcount.resize(32) < lit(7, width: 32)), (fillcount + lit(1, width: 3)).resize(3), fillcount)
    _fillcount_82 = case_expr(state, {
      START => fillcount,
      IDLE => fillcount,
      WRITEONE => fillcount,
      READONE => mux(pr_reset, fillcount, lit(0, width: 3)),
      FILLCACHE => mux(self.MEM_DONE, _fillcount_81, fillcount)
    }, default: fillcount, width: 3)
    fillcount <= mux(self.RESET, fillcount, _fillcount_82)
    _cache_mux_83 = mux((~tags_dirty_out[0]), mux((tags_read_0 == read_addr[29..10]), lit(0, width: 2), cache_mux), cache_mux)
    _cache_mux_84 = mux((~tags_dirty_out[1]), mux((tags_read_1 == read_addr[29..10]), lit(1, width: 2), _cache_mux_83), _cache_mux_83)
    _cache_mux_85 = mux((~tags_dirty_out[2]), mux((tags_read_2 == read_addr[29..10]), lit(2, width: 2), _cache_mux_84), _cache_mux_84)
    _cache_mux_86 = mux((~tags_dirty_out[3]), mux((tags_read_3 == read_addr[29..10]), lit(3, width: 2), _cache_mux_85), _cache_mux_85)
    _cache_mux_87 = mux((self.LRU_out_1 == lit(3, width: 2)), lit(1, width: 2), mux((self.LRU_out_0 == lit(3, width: 2)), lit(0, width: 2), cache_mux))
    _cache_mux_88 = mux((self.LRU_out_3 == lit(3, width: 2)), lit(3, width: 2), mux((self.LRU_out_2 == lit(3, width: 2)), lit(2, width: 2), _cache_mux_87))
    _cache_mux_89 = case_expr(state, {
      START => cache_mux,
      IDLE => cache_mux,
      WRITEONE => cache_mux,
      READONE => mux(pr_reset, cache_mux, mux((~force_next), _cache_mux_86, cache_mux)),
      FILLCACHE => _cache_mux_88
    }, default: cache_mux, width: 2)
    cache_mux <= mux(self.RESET, cache_mux, _cache_mux_89)
  end

  behavior do
    self.CPU_DATA <= case_expr(cache_mux, {
      3 => readdata_cache_3,
      2 => readdata_cache_2,
      1 => readdata_cache_1
    }, default: readdata_cache_0, width: 32)
    isimple_fifo_rst_n <= lit(1, width: 1)
    isimple_fifo_rdreq <= ((state == lit(IDLE, width: 3)) & (~self.Fifo_empty))
    isimple_fifo_data <= cat(snoop_be, snoop_data, snoop_addr)
    dirtyram_rdaddress <= read_addr[9..3]
    dirtyram_aclr <= lit(0, width: 1)
    dirtyram_byteena <= lit(1, width: 1)
    dirtyram_inclocken <= lit(1, width: 1)
    dirtyram_outclocken <= lit(1, width: 1)
    dirtyram_rdaddressstall <= lit(0, width: 1)
    dirtyram_rden <= lit(1, width: 1)
    dirtyram_sclr <= lit(0, width: 1)
    dirtyram_wraddressstall <= lit(0, width: 1)
    gcache_0_tagram_data <= read_addr[29..10]
    gcache_0_tagram_rdaddress <= read_addr[9..3]
    gcache_0_tagram_wraddress <= read_addr[9..3]
    gcache_0_tagram_wren <= ((state == lit(READCACHE_OUT, width: 3)) & (cache_mux.resize(32) == lit(0, width: 32)))
    tags_read_0 <= gcache_0_tagram_q
    gcache_0_tagram_aclr <= lit(0, width: 1)
    gcache_0_tagram_byteena <= lit(1, width: 1)
    gcache_0_tagram_inclocken <= lit(1, width: 1)
    gcache_0_tagram_outclocken <= lit(1, width: 1)
    gcache_0_tagram_rdaddressstall <= lit(0, width: 1)
    gcache_0_tagram_rden <= lit(1, width: 1)
    gcache_0_tagram_sclr <= lit(0, width: 1)
    gcache_0_tagram_wraddressstall <= lit(0, width: 1)
    self.LRU_out_0 <= gcache_0_LRUram_q
    gcache_0_LRUram_aclr <= lit(0, width: 1)
    gcache_0_LRUram_byteena <= lit(1, width: 1)
    gcache_0_LRUram_inclocken <= lit(1, width: 1)
    gcache_0_LRUram_outclocken <= lit(1, width: 1)
    gcache_0_LRUram_rdaddressstall <= lit(0, width: 1)
    gcache_0_LRUram_rden <= lit(1, width: 1)
    gcache_0_LRUram_sclr <= lit(0, width: 1)
    gcache_0_LRUram_wraddressstall <= lit(0, width: 1)
    gcache_0_ram_address_b <= read_addr[9..0]
    gcache_0_ram_clock1 <= lit(1, width: 1)
    gcache_0_ram_clocken0 <= lit(1, width: 1)
    gcache_0_ram_clocken1 <= lit(1, width: 1)
    gcache_0_ram_clocken2 <= lit(1, width: 1)
    gcache_0_ram_clocken3 <= lit(1, width: 1)
    gcache_0_ram_data_b <= lit(0, width: 32)
    gcache_0_ram_byteena_b <= lit(1, width: 1)
    gcache_0_ram_wren_a <= memory_we[3]
    gcache_0_ram_wren_b <= lit(0, width: 1)
    gcache_0_ram_aclr0 <= lit(0, width: 1)
    gcache_0_ram_aclr1 <= lit(0, width: 1)
    gcache_0_ram_addressstall_a <= lit(0, width: 1)
    gcache_0_ram_addressstall_b <= lit(0, width: 1)
    gcache_0_ram_rden_a <= lit(1, width: 1)
    gcache_0_ram_rden_b <= lit(1, width: 1)
    readdata_cache_0 <= gcache_0_ram_q_b
    gcache_1_tagram_data <= read_addr[29..10]
    gcache_1_tagram_rdaddress <= read_addr[9..3]
    gcache_1_tagram_wraddress <= read_addr[9..3]
    gcache_1_tagram_wren <= ((state == lit(READCACHE_OUT, width: 3)) & (cache_mux.resize(32) == lit(1, width: 32)))
    tags_read_1 <= gcache_1_tagram_q
    gcache_1_tagram_aclr <= lit(0, width: 1)
    gcache_1_tagram_byteena <= lit(1, width: 1)
    gcache_1_tagram_inclocken <= lit(1, width: 1)
    gcache_1_tagram_outclocken <= lit(1, width: 1)
    gcache_1_tagram_rdaddressstall <= lit(0, width: 1)
    gcache_1_tagram_rden <= lit(1, width: 1)
    gcache_1_tagram_sclr <= lit(0, width: 1)
    gcache_1_tagram_wraddressstall <= lit(0, width: 1)
    self.LRU_out_1 <= gcache_1_LRUram_q
    gcache_1_LRUram_aclr <= lit(0, width: 1)
    gcache_1_LRUram_byteena <= lit(1, width: 1)
    gcache_1_LRUram_inclocken <= lit(1, width: 1)
    gcache_1_LRUram_outclocken <= lit(1, width: 1)
    gcache_1_LRUram_rdaddressstall <= lit(0, width: 1)
    gcache_1_LRUram_rden <= lit(1, width: 1)
    gcache_1_LRUram_sclr <= lit(0, width: 1)
    gcache_1_LRUram_wraddressstall <= lit(0, width: 1)
    gcache_1_ram_address_b <= read_addr[9..0]
    gcache_1_ram_clock1 <= lit(1, width: 1)
    gcache_1_ram_clocken0 <= lit(1, width: 1)
    gcache_1_ram_clocken1 <= lit(1, width: 1)
    gcache_1_ram_clocken2 <= lit(1, width: 1)
    gcache_1_ram_clocken3 <= lit(1, width: 1)
    gcache_1_ram_data_b <= lit(0, width: 32)
    gcache_1_ram_byteena_b <= lit(1, width: 1)
    gcache_1_ram_wren_a <= memory_we[2]
    gcache_1_ram_wren_b <= lit(0, width: 1)
    gcache_1_ram_aclr0 <= lit(0, width: 1)
    gcache_1_ram_aclr1 <= lit(0, width: 1)
    gcache_1_ram_addressstall_a <= lit(0, width: 1)
    gcache_1_ram_addressstall_b <= lit(0, width: 1)
    gcache_1_ram_rden_a <= lit(1, width: 1)
    gcache_1_ram_rden_b <= lit(1, width: 1)
    readdata_cache_1 <= gcache_1_ram_q_b
    gcache_2_tagram_data <= read_addr[29..10]
    gcache_2_tagram_rdaddress <= read_addr[9..3]
    gcache_2_tagram_wraddress <= read_addr[9..3]
    gcache_2_tagram_wren <= ((state == lit(READCACHE_OUT, width: 3)) & (cache_mux.resize(32) == lit(2, width: 32)))
    tags_read_2 <= gcache_2_tagram_q
    gcache_2_tagram_aclr <= lit(0, width: 1)
    gcache_2_tagram_byteena <= lit(1, width: 1)
    gcache_2_tagram_inclocken <= lit(1, width: 1)
    gcache_2_tagram_outclocken <= lit(1, width: 1)
    gcache_2_tagram_rdaddressstall <= lit(0, width: 1)
    gcache_2_tagram_rden <= lit(1, width: 1)
    gcache_2_tagram_sclr <= lit(0, width: 1)
    gcache_2_tagram_wraddressstall <= lit(0, width: 1)
    self.LRU_out_2 <= gcache_2_LRUram_q
    gcache_2_LRUram_aclr <= lit(0, width: 1)
    gcache_2_LRUram_byteena <= lit(1, width: 1)
    gcache_2_LRUram_inclocken <= lit(1, width: 1)
    gcache_2_LRUram_outclocken <= lit(1, width: 1)
    gcache_2_LRUram_rdaddressstall <= lit(0, width: 1)
    gcache_2_LRUram_rden <= lit(1, width: 1)
    gcache_2_LRUram_sclr <= lit(0, width: 1)
    gcache_2_LRUram_wraddressstall <= lit(0, width: 1)
    gcache_2_ram_address_b <= read_addr[9..0]
    gcache_2_ram_clock1 <= lit(1, width: 1)
    gcache_2_ram_clocken0 <= lit(1, width: 1)
    gcache_2_ram_clocken1 <= lit(1, width: 1)
    gcache_2_ram_clocken2 <= lit(1, width: 1)
    gcache_2_ram_clocken3 <= lit(1, width: 1)
    gcache_2_ram_data_b <= lit(0, width: 32)
    gcache_2_ram_byteena_b <= lit(1, width: 1)
    gcache_2_ram_wren_a <= memory_we[1]
    gcache_2_ram_wren_b <= lit(0, width: 1)
    gcache_2_ram_aclr0 <= lit(0, width: 1)
    gcache_2_ram_aclr1 <= lit(0, width: 1)
    gcache_2_ram_addressstall_a <= lit(0, width: 1)
    gcache_2_ram_addressstall_b <= lit(0, width: 1)
    gcache_2_ram_rden_a <= lit(1, width: 1)
    gcache_2_ram_rden_b <= lit(1, width: 1)
    readdata_cache_2 <= gcache_2_ram_q_b
    gcache_3_tagram_data <= read_addr[29..10]
    gcache_3_tagram_rdaddress <= read_addr[9..3]
    gcache_3_tagram_wraddress <= read_addr[9..3]
    gcache_3_tagram_wren <= ((state == lit(READCACHE_OUT, width: 3)) & (cache_mux.resize(32) == lit(3, width: 32)))
    tags_read_3 <= gcache_3_tagram_q
    gcache_3_tagram_aclr <= lit(0, width: 1)
    gcache_3_tagram_byteena <= lit(1, width: 1)
    gcache_3_tagram_inclocken <= lit(1, width: 1)
    gcache_3_tagram_outclocken <= lit(1, width: 1)
    gcache_3_tagram_rdaddressstall <= lit(0, width: 1)
    gcache_3_tagram_rden <= lit(1, width: 1)
    gcache_3_tagram_sclr <= lit(0, width: 1)
    gcache_3_tagram_wraddressstall <= lit(0, width: 1)
    self.LRU_out_3 <= gcache_3_LRUram_q
    gcache_3_LRUram_aclr <= lit(0, width: 1)
    gcache_3_LRUram_byteena <= lit(1, width: 1)
    gcache_3_LRUram_inclocken <= lit(1, width: 1)
    gcache_3_LRUram_outclocken <= lit(1, width: 1)
    gcache_3_LRUram_rdaddressstall <= lit(0, width: 1)
    gcache_3_LRUram_rden <= lit(1, width: 1)
    gcache_3_LRUram_sclr <= lit(0, width: 1)
    gcache_3_LRUram_wraddressstall <= lit(0, width: 1)
    gcache_3_ram_address_b <= read_addr[9..0]
    gcache_3_ram_clock1 <= lit(1, width: 1)
    gcache_3_ram_clocken0 <= lit(1, width: 1)
    gcache_3_ram_clocken1 <= lit(1, width: 1)
    gcache_3_ram_clocken2 <= lit(1, width: 1)
    gcache_3_ram_clocken3 <= lit(1, width: 1)
    gcache_3_ram_data_b <= lit(0, width: 32)
    gcache_3_ram_byteena_b <= lit(1, width: 1)
    gcache_3_ram_wren_a <= memory_we[0]
    gcache_3_ram_wren_b <= lit(0, width: 1)
    gcache_3_ram_aclr0 <= lit(0, width: 1)
    gcache_3_ram_aclr1 <= lit(0, width: 1)
    gcache_3_ram_addressstall_a <= lit(0, width: 1)
    gcache_3_ram_addressstall_b <= lit(0, width: 1)
    gcache_3_ram_rden_a <= lit(1, width: 1)
    gcache_3_ram_rden_b <= lit(1, width: 1)
    readdata_cache_3 <= gcache_3_ram_q_b
  end
end
