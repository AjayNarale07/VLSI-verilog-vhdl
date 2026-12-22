library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alu3_tb is
end alu3_tb;

architecture Behavioral of alu3_tb is

    signal A    : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal B    : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal mode : STD_LOGIC := '0';
    signal op   : STD_LOGIC_VECTOR(2 downto 0) := "000";
    signal Y    : STD_LOGIC_VECTOR(5 downto 0);
    signal Cout : STD_LOGIC;
    signal Z    : STD_LOGIC;

begin

    uut: entity work.alu3
        port map (
            A    => A,
            B    => B,
            mode => mode,
            op   => op,
            Y    => Y,
            Cout => Cout,
            Z    => Z
        );

    stimulus: process
    begin
        mode <= '0'; op <= "000"; A <= "011"; B <= "010";
        wait for 10 ns;

        mode <= '0'; op <= "001"; A <= "101"; B <= "010";
        wait for 10 ns;

        mode <= '0'; op <= "010"; A <= "111"; B <= "000";
        wait for 10 ns;

        mode <= '0'; op <= "011"; A <= "000"; B <= "000";
        wait for 10 ns;

        mode <= '0'; op <= "100"; A <= "110"; B <= "101";
        wait for 10 ns;

        mode <= '0'; op <= "101"; A <= "101"; B <= "000";
        wait for 10 ns;

        mode <= '0'; op <= "110"; A <= "000"; B <= "110";
        wait for 10 ns;

        mode <= '1'; op <= "000"; A <= "101"; B <= "011";
        wait for 10 ns;

        mode <= '1'; op <= "001"; A <= "101"; B <= "011";
        wait for 10 ns;

        mode <= '1'; op <= "010"; A <= "101"; B <= "011";
        wait for 10 ns;

        mode <= '1'; op <= "011"; A <= "101"; B <= "000";
        wait for 10 ns;

        mode <= '1'; op <= "100"; A <= "101"; B <= "011";
        wait for 10 ns;

        mode <= '1'; op <= "101"; A <= "011"; B <= "000";
        wait for 10 ns;

        mode <= '1'; op <= "110"; A <= "110"; B <= "000";
        wait for 10 ns;

        mode <= '0'; op <= "000"; A <= "111"; B <= "001";
        wait for 10 ns;

        mode <= '0'; op <= "001"; A <= "001"; B <= "011";
        wait for 10 ns;

        mode <= '0'; op <= "100"; A <= "111"; B <= "111";
        wait for 10 ns;

        wait;
    end process;

end Behavioral;
