-- SPDX-License-Identifier: MIT
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity spram is
  generic(a:positive; d:positive);
  port(clock:in std_logic;
       address:in std_logic_vector(a-1 downto 0);
       data:in std_logic_vector(d-1 downto 0);
       wren:in std_logic;
       q:out std_logic_vector(d-1 downto 0));
end;
architecture sim of spram is
 type t is array(0 to 2**a-1) of std_logic_vector(d-1 downto 0);
 signal mem:t:=(others=>(others=>'0'));
begin
 process(clock) begin
  if rising_edge(clock) then
   if wren='1' then mem(to_integer(unsigned(address)))<=data; end if;
   q<=mem(to_integer(unsigned(address)));
  end if;
 end process;

end;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity mlab is
  generic(a:positive; d:positive);
  port(clock:in std_logic;
       wraddress,rdaddress:in std_logic_vector(a-1 downto 0);
       data:in std_logic_vector(d-1 downto 0);
       wren:in std_logic;
       q:out std_logic_vector(d-1 downto 0));
end;
architecture sim of mlab is
 type t is array(0 to 2**a-1) of std_logic_vector(d-1 downto 0);
 signal mem:t:=(others=>(others=>'0'));
begin
 process(clock) begin
  if rising_edge(clock) then
   if wren='1' then mem(to_integer(unsigned(wraddress)))<=data; end if;

  end if;
 end process;
 q<=mem(to_integer(unsigned(rdaddress)));
end;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity dpram_dif is
  generic(a:positive; d:positive; ab:positive; db:positive);
  port(clock:in std_logic;
       address_a:in std_logic_vector(a-1 downto 0);
       address_b:in std_logic_vector(ab-1 downto 0);
       data_a:in std_logic_vector(d-1 downto 0);
       wren_a:in std_logic;
       q_b:out std_logic_vector(db-1 downto 0);
       q_a:out std_logic_vector(d-1 downto 0));
end;
architecture sim of dpram_dif is
 type t is array(0 to 2**a-1) of std_logic_vector(d-1 downto 0);
 signal mem:t:=(others=>(others=>'0'));
begin
 process(clock) begin
  if rising_edge(clock) then
   if wren_a='1' then mem(to_integer(unsigned(address_a)))<=data_a; end if;
   q_a<=mem(to_integer(unsigned(address_a)));
   q_b<=mem(2*to_integer(unsigned(address_b))+1)&mem(2*to_integer(unsigned(address_b)));
  end if;
 end process;

end;
