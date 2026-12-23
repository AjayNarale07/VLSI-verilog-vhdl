
----------------tb---------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity memory_tb is
end memory_tb;

architecture Behavioral of memory_tb is

    -- Inputs to the memory
    signal clk  : STD_LOGIC := '0';
    signal rst  : STD_LOGIC := '0';
    signal Din  : STD_LOGIC_VECTOR(7 downto 0) := (others => '0');
    signal RW   : STD_LOGIC := '0';

    -- Output from the memory
    signal Dout : STD_LOGIC_VECTOR(7 downto 0);

    -- Clock period
    constant clk_period : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: entity work.memory(Behavioral)
        port map (
            clk  => clk,
            rst  => rst,
            Din  => Din,
            RW   => RW,
            Dout => Dout
        );

    -- Clock generation
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
    end process;

    -- Stimulus process
    stim_process: process
    begin

        -- Step 1: Apply reset
        rst <= '1';
        wait for clk_period * 2;
        wait until falling_edge(clk);
        rst <= '0';

        -- Step 2: Write 16 bytes into memory
        RW <= '1';

        for i in 0 to 15 loop
            Din <= STD_LOGIC_VECTOR(to_unsigned(i, 8));
            wait until rising_edge(clk);
            wait for 1 ns;
        end loop;

        -- Step 3: Switch to read mode
        wait until falling_edge(clk);
        RW <= '0';

        -- Step 4: Read all 16 memory locations
        for i in 0 to 15 loop
            wait until rising_edge(clk);
            wait for 1 ns;
               
        end loop;

       
    end process;

end Behavioral;