-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_control is end tb_control;
architecture behavior of tb_control is
    subtype word is std_logic_vector(15 downto 0);
    signal clk : std_logic := '0';
    signal start,ready,en,s : std_logic := '0';
    signal r : std_logic_vector(3 downto 0);
begin
    uut: entity work.control port map(clk,start,r,ready,en,s);
    process
        procedure tick is
        begin
            wait for 5 ns; clk <= '1';
            wait for 5 ns; clk <= '0';
        end procedure;
    begin
        for trial in 1 to 2 loop
            tick;
            assert ready='1' and en='0' and r=x"8" severity failure;
            start <= '1'; tick; start <= '0';
            for i in 0 to 7 loop
                assert unsigned(r)=i and ready='0' and en='1' severity failure;
                assert (s='0') = (i=0) severity failure;
                tick;
            end loop;
        end loop;
        report "PASS tb_control";
        wait;
    end process;
end behavior;
