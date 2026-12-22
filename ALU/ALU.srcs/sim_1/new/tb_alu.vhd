library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu_3bit_tb is
end alu_3bit_tb;

architecture Behavioral of alu_3bit_tb is

    -- Input signals
    signal A    : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal B    : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Mode : STD_LOGIC := '0';
    signal Op   : STD_LOGIC_VECTOR(1 downto 0) := "00";

    -- Output signals
    signal Y    : STD_LOGIC_VECTOR(2 downto 0);
    signal Cout : STD_LOGIC;
    signal Z    : STD_LOGIC;

begin

    -- DUT Instantiation
    DUT: entity work.alu_3bit
        port map (
            A    => A,
            B    => B,
            Mode => Mode,
            Op   => Op,
            Y    => Y,
            Cout => Cout,
            Z    => Z
        );

    -- Test Process
    process
    begin

        -- Arithmetic Operations

        Mode <= '0';

        -- Addition
        A <= "101"; B <= "011"; Op <= "00";
        wait for 10 ns;

        -- Subtraction
        A <= "101"; B <= "011"; Op <= "01";
        wait for 10 ns;

        -- Increment
        A <= "011"; B <= "000"; Op <= "10";
        wait for 10 ns;

        -- Decrement
        A <= "011"; B <= "000"; Op <= "11";
        wait for 10 ns;

        -- Logical Operations

        Mode <= '1';

        -- AND
        A <= "101"; B <= "011"; Op <= "00";
        wait for 10 ns;

        -- OR
        A <= "101"; B <= "011"; Op <= "01";
        wait for 10 ns;

        -- XOR
        A <= "101"; B <= "011"; Op <= "10";
        wait for 10 ns;

        -- NOT
        A <= "101"; B <= "000"; Op <= "11";
        wait for 10 ns;

        wait;

    end process;

end Behavioral;
