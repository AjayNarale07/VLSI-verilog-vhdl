
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.ALL;
-- Removed ieee.std_logic_unsigned.all

entity alu_3bit is
    Port (
        A    : in  std_logic_vector(2 downto 0);
        B    : in  STD_LOGIC_VECTOR(2 downto 0);
        Mode : in  STD_LOGIC;
        Op   : in  STD_LOGIC_VECTOR(1 downto 0);
        Y    : out STD_LOGIC_VECTOR(2 downto 0);
        Cout : out STD_LOGIC;
        Z    : out STD_LOGIC
    );
end alu_3bit;

architecture Behavioral of alu_3bit is
    signal result : STD_LOGIC_VECTOR(3 downto 0);
begin

    process(A, B, Mode, Op)
        variable temp : UNSIGNED(3 downto 0);
    begin
        temp := (others => '0');

        if Mode = '0' then
            -- Arithmetic operations
            case Op is
                when "00" =>
                    temp := ('0' & UNSIGNED(A)) + ('0' & UNSIGNED(B));
                when "01" =>
                    temp := ('0' & UNSIGNED(A)) - ('0' & UNSIGNED(B));
                when "10" =>
                    temp := ('0' & UNSIGNED(A)) + 1;
                when "11" =>
                    temp := ('0' & UNSIGNED(A)) - 1;
                when others =>
                    temp := (others => '0');
            end case;
        else
            -- Logical operations (cast result to UNSIGNED)
            case Op is
                when "00" =>
                    temp := UNSIGNED('0' & (A AND B));
                when "01" =>
                    temp := UNSIGNED('0' & (A OR B));
                when "10" =>
                    temp := UNSIGNED('0' & (A XOR B));
                when "11" =>
                    temp := UNSIGNED('0' & (NOT A));
                when others =>
                    temp := (others => '0');
            end case;
        end if;

        result <= STD_LOGIC_VECTOR(temp);
    end process;

    Y    <= result(2 downto 0);
    Cout <= result(3);
    Z    <= '1' when result(2 downto 0) = "000" else '0';

end Behavioral;


