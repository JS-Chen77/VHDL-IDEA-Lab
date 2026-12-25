-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_roundcounter is end tb_roundcounter;
architecture behavior of tb_roundcounter is
    subtype word is std_logic_vector(15 downto 0);
    signal clk : std_logic := '0';
    signal init,trafo,result : std_logic := '0';
    signal start,ready,first : std_logic := '0';
    signal r : std_logic_vector(3 downto 0);
begin
    uut: entity work.roundcounter port map(clk,start,result,ready,first,init,trafo,r);
    process
        procedure tick is
        begin
            wait for 5 ns; clk <= '1';
            wait for 5 ns; clk <= '0';
        end procedure;
    begin
        tick; assert ready='1' and r=x"8" severity failure;
        start <= '1'; tick; start <= '0';
        for i in 0 to 8 loop
            assert init='1' and ready='0' and unsigned(r)=i severity failure;
            assert (first='1')=(i=0) and (trafo='1')=(i=8) severity failure;
            tick; tick;
            assert init='0' and ready='0' and unsigned(r)=i severity failure;
            result <= '1'; tick; result <= '0';
        end loop;
        assert ready='1' and r=x"8" severity failure;
        report "PASS tb_roundcounter";
        wait;
    end process;
end behavior;
