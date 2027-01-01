-- SPDX-License-Identifier: MIT
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.slvtypes.all;
use work.iblib.all;
use work.pdp11.all;

entity Eleven is
  port (clk, reset, start : in slbit;
        req, we, cancel : out slbit;
        mem_addr : out slv22_1;
        be : out slv2;
        data_out : out slv16;
        ack_r, ack_w : in slbit;
        data_in : in slv16;
        go, done, tx : out slbit;
        char_out : out slv8;
        run_state : out slv4;
        pc, instr : out slv16);
end Eleven;

architecture rtl of Eleven is
  signal command : cp_cntl_type;
  signal status : cp_stat_type;
  signal em : em_mreq_type;
  signal answer : em_sres_type;
  signal ib, serial_ib : ib_mreq_type;
  signal reply, serial_reply : ib_sres_type;
  signal ss : dm_stat_se_type;
  signal dp : dm_stat_dp_type;
  signal breset, attention : slbit;
  signal pending : slbit := '0';
begin
  command <= (start, c_cpfunc_start, "000");
  answer <= (ack_r, ack_w, data_in);
  req <= em.req;
  cancel <= em.cancel;
  we <= em.we;
  mem_addr <= em.addr;
  be <= em.be;
  data_out <= em.din;
  run_state <= status.cpurust;
  go <= status.cpugo;
  done <= ss.idone;
  pc <= dp.pc;
  instr <= dp.ireg;

  cpu : entity work.pdp11_core
    port map (CLK => clk, RESET => reset, CP_CNTL => command, CP_ADDR => cp_addr_init,
              CP_DIN => (others => '0'), CP_STAT => status, CP_DOUT => open,
              ESUSP_O => open, ESUSP_I => '0', HBPT => '0',
              EI_PRI => (others => '0'), EI_VECT => (others => '0'), EI_ACKM => open,
              EM_MREQ => em, EM_SRES => answer, CRESET => open, BRESET => breset,
              IB_MREQ_M => ib, IB_SRES_M => reply, DM_STAT_SE => ss,
              DM_STAT_DP => dp, DM_STAT_VM => open, DM_STAT_CO => open);

  console : entity work.ibdr_dl11
    port map (clk, reset, breset, (others => '1'), attention, serial_ib,
              serial_reply, open, open, '0', '0');

  -- The DL11 requests service when the guest fills XBUF. The address
  -- is still selected on the following idle bus cycle. Issue a remote
  -- read then, so XRdy is also updated by the actual device.
  process(clk)
  begin
    if rising_edge(clk) then
      if reset = '1' or breset = '1' then pending <= '0';
      elsif attention = '1' then pending <= '1';
      elsif serial_ib.racc = '1' and serial_reply.ack = '1' then pending <= '0';
      end if;
    end if;
  end process;
  serial_ib <= ('1','1','0','0','1','1','0','1',
                slv(to_unsigned(8#17566#/2, 12)), x"0000")
               when pending = '1' and ib.we = '0' and ib.re = '0' else ib;
  reply <= ib_sres_init when serial_ib.racc = '1' else serial_reply;
  tx <= serial_ib.racc and serial_reply.ack and serial_reply.dout(15);
  char_out <= serial_reply.dout(7 downto 0);
end rtl;
