-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux2x1 is
    Port (
        S  : in  STD_LOGIC;
        D0 : in  STD_LOGIC_VECTOR (15 downto 0);
        D1 : in  STD_LOGIC_VECTOR (15 downto 0);
        O  : out STD_LOGIC_VECTOR (15 downto 0)
    );
end mux2x1;

architecture Behavioral of mux2x1 is
begin
    process (S, D0, D1)
    begin
        case S is
            when '0' =>
                O <= D0;
            when '1' =>
                O <= D1;
            when others =>
                O <= (others => 'X');
        end case;
    end process;
end Behavioral;
