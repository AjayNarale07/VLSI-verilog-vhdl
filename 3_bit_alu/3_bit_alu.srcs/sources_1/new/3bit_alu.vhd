library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu3 is
    Port (
        A    : in  STD_LOGIC_VECTOR(2 downto 0);
        B    : in  STD_LOGIC_VECTOR(2 downto 0);
        mode : in  STD_LOGIC;
        op   : in  STD_LOGIC_VECTOR(2 downto 0);
        Y    : out STD_LOGIC_VECTOR(5 downto 0);
        Cout : out STD_LOGIC;
        Z    : out STD_LOGIC
    );
end alu3;

architecture Behavioral of alu3 is
begin
    process(A, B, mode, op)
        variable result_v : unsigned(5 downto 0);
        variable temp     : unsigned(3 downto 0);
        variable a_ext    : unsigned(3 downto 0);
        variable b_ext    : unsigned(3 downto 0);
        variable carry_v  : STD_LOGIC;
    begin
        result_v := (others => '0');
        temp     := (others => '0');
        carry_v  := '0';

        a_ext := '0' & unsigned(A);
        b_ext := '0' & unsigned(B);

        if mode = '0' then
            case op is
                when "000" =>
                    temp := a_ext + b_ext;
                    result_v := resize(temp, 6);
                    carry_v := temp(3);

                when "001" =>
                    result_v := resize(unsigned(A), 6)
                              - resize(unsigned(B), 6);
                    if unsigned(A) < unsigned(B) then
                        carry_v := '1';
                    end if;

                when "010" =>
                    result_v := resize(unsigned(A), 6) + 1;
                    if unsigned(A) = to_unsigned(7, 3) then
                        carry_v := '1';
                    end if;

                when "011" =>
                    result_v := resize(unsigned(A), 6) - 1;
                    if unsigned(A) = to_unsigned(0, 3) then
                        carry_v := '1';
                    end if;

                when "100" =>
                    result_v := unsigned(A) * unsigned(B);

                when "101" =>
                    result_v := resize(unsigned(A), 6);

                when "110" =>
                    result_v := resize(unsigned(B), 6);

                when others =>
                    result_v := (others => '0');
            end case;

        else
            case op is
                when "000" =>
                    result_v := resize(unsigned(A and B), 6);

                when "001" =>
                    result_v := resize(unsigned(A or B), 6);

                when "010" =>
                    result_v := resize(unsigned(A xor B), 6);

                when "011" =>
                    result_v := resize(unsigned(not A), 6);

                when "100" =>
                    result_v := resize(unsigned(A xnor B), 6);

                when "101" =>
                    result_v := resize(shift_left(unsigned(A), 1), 6);

                when "110" =>
                    result_v := resize(shift_right(unsigned(A), 1), 6);

                when others =>
                    result_v := (others => '0');
            end case;
        end if;

        Y <= std_logic_vector(result_v);
        Cout <= carry_v;

        if result_v = to_unsigned(0, 6) then
            Z <= '1';
        else
            Z <= '0';
        end if;
    end process;
end Behavioral;


