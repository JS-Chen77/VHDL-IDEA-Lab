-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_clockedround is end tb_clockedround;
architecture behavior of tb_clockedround is
    subtype word is std_logic_vector(15 downto 0);
    signal clk : std_logic := '0';
    signal init,trafo,result : std_logic := '0';
    signal a,b,c,d,e,f,g,h : word;
begin
    uut: entity work.clockedround port map(clk,init,trafo,
        x"FFFF",x"AAAA",x"5555",x"2492",x"DB6D",x"1C71",x"CCCC",x"0002",x"EEEE",x"8888",
        a,b,c,d,result,e,f,g,h);
    process
        procedure tick is
        begin
            wait for 5 ns; clk <= '1';
            wait for 5 ns; clk <= '0';
        end procedure;
    begin
        init <= '1'; tick; init <= '0';
        for i in 1 to 3 loop tick; end loop;
        assert result='1' and (a & b & c & d)=x"25214E282F99A1A6" severity failure;
        tick; trafo <= '1'; init <= '1'; tick; init <= '0';
        for i in 1 to 2 loop tick; end loop;
        assert result='1' and (e & f & g & h)=x"492871C677764924" severity failure;
        report "PASS tb_clockedround";
        wait;
    end process;
end behavior;
