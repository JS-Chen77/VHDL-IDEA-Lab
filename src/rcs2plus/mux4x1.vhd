-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;

entity mux4x1 is
    port (S : in std_logic_vector(1 downto 0);
          D0, D1, D2, D3 : in std_logic_vector(15 downto 0);
          O : out std_logic_vector(15 downto 0));
end mux4x1;

architecture rtl of mux4x1 is
begin
    with S select O <= D0 when "00", D1 when "01",
                       D2 when "10", D3 when "11",
                       (others => 'X') when others;
end rtl;
