-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity addop is
    Port ( A : in  STD_LOGIC_VECTOR (15 downto 0);
           B : in  STD_LOGIC_VECTOR (15 downto 0);
           O : out STD_LOGIC_VECTOR (15 downto 0));
end addop;

architecture Behavioral of addop is
begin
    process(A, B)
    begin
        O <= std_logic_vector(unsigned(A) + unsigned(B));
    end process;
end Behavioral;
