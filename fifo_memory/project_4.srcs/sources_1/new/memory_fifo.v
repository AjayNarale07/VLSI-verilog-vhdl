library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

use IEEE.STD_LOGIC_unsigned.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity memory is
    Port ( clk, rst : in STD_LOGIC;
           Din : in STD_LOGIC_VECTOR (7 downto 0);
           RW : in STD_LOGIC;
         --  addr : in STD_LOGIC_VECTOR (3 downto 0);
           Dout : out STD_LOGIC_VECTOR (7 downto 0));
end memory;

architecture Behavioral of memory is
 type memloc is array (0 to 15) of std_logic_vector(7 downto 0);
 signal tmp : memloc;
 signal PCR , PCW : std_logic_vector(3 downto 0);
begin
process (clk, rst)
begin 
if clk = '1' and clk'event then
if rst = '1' then
tmp(0) <= X"00";
tmp(1) <= X"00";
tmp(2) <= X"00";
tmp(3) <= X"00";
tmp(4) <= X"00";
tmp(5) <= X"00";
tmp(6) <= X"00";
tmp(7) <= X"00";
tmp(8) <= X"00";
tmp(9) <= X"00";
tmp(10) <= X"00";
tmp(11) <= X"00";
tmp(12) <= X"00";
tmp(13) <= X"00";
tmp(14) <= X"00";
tmp(15) <= X"00";
PCR <= "0000";
PCW <= "0000";
else
if RW = '1' then
case PCW is 
when "0000" => tmp (0) <= Din;
when "0001" => tmp (1) <= Din;
when "0010" => tmp (2) <= Din;
when "0011" => tmp (3) <= Din;
when "0100" => tmp (4) <= Din;
when "0101" => tmp (5) <= Din;
when "0110" => tmp (6) <= Din;
when "0111" => tmp (7) <= Din;
when "1000" => tmp (8) <= Din;
when "1001" => tmp (9) <= Din;
when "1010" => tmp (10) <= Din;
when "1011" => tmp (11) <= Din;
when "1100" => tmp (12) <= Din;
when "1101" => tmp (13) <= Din;
when "1110" => tmp (14) <= Din;
when "1111" => tmp (15) <= Din;
when others => null;
end case;
 if(PCW = "1111") then
   PCW <="0000";
 else  
   PCW <= PCW+1;
  end if;
else
case PCR is 
when "0000" => Dout <= tmp (0);
when "0001" => Dout <= tmp (1);
when "0010" => Dout <= tmp (2);
when "0011" => Dout <= tmp (3);
when "0100" => Dout <= tmp (4);
when "0101" => Dout <= tmp (5);
when "0110" => Dout <= tmp (6);
when "0111" => Dout <= tmp (7);
when "1000" => Dout <= tmp (8);
when "1001" => Dout <= tmp (9);
when "1010" => Dout <= tmp (10);
when "1011" => Dout <= tmp (11);
when "1100" => Dout <= tmp (12);
when "1101" => Dout <= tmp (13);
when "1110" => Dout <= tmp (14);
when "1111" => Dout <= tmp (15);
when others => null;
end case;
if (PCR = "1111") then
  PCR <= "0000";
else  
   PCR <= PCR+1;
end if;   
end if;
end if;
end if;
end process;

end Behavioral;



