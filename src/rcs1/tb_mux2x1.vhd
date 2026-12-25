-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux2x1 is end tb_mux2x1;
architecture behavior of tb_mux2x1 is
    subtype word is std_logic_vector(15 downto 0);
    signal s : std_logic := '0';
    signal d,y : word := x"0000";
begin
    uut: entity work.mux2x1 port map(s,d,x"2222",y);
    process
    begin
        wait for 1 ns; assert y = x"0000" severity failure;
        d <= x"1111"; wait for 1 ns; assert y = x"1111" severity failure;
        s <= '1'; wait for 1 ns; assert y = x"2222" severity failure;
        s <= 'X'; wait for 1 ns; assert y = (y'range => 'X') severity failure;
        report "PASS tb_mux2x1";
        wait;
    end process;
end behavior;
