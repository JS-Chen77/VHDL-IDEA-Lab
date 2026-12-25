-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux4x1 is end tb_mux4x1;
architecture behavior of tb_mux4x1 is
    subtype word is std_logic_vector(15 downto 0);
    signal s : std_logic_vector(1 downto 0);
    signal d,y : word := x"0000";
begin
    uut: entity work.mux4x1 port map(s,x"0000",x"0001",x"0002",d,y);
    process
    begin
        d <= x"0003";
        for i in 0 to 3 loop
            s <= std_logic_vector(to_unsigned(i,2)); wait for 1 ns;
            assert unsigned(y)=i severity failure;
        end loop;
        d <= x"ABCD"; wait for 1 ns; assert y=x"ABCD" severity failure;
        s <= "0X"; wait for 1 ns; assert y=(y'range => 'X') severity failure;
        report "PASS tb_mux4x1";
        wait;
    end process;
end behavior;
