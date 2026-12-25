-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_register16 is end tb_register16;
architecture behavior of tb_register16 is
    subtype word is std_logic_vector(15 downto 0);
    signal clk : std_logic := '0';
    signal en : std_logic := '0';
    signal d,q : word := x"0000";
begin
    uut: entity work.register16 port map(clk,en,d,q);
    process
        procedure tick is
        begin
            wait for 5 ns; clk <= '1';
            wait for 5 ns; clk <= '0';
        end procedure;
    begin
        d <= x"1234"; tick;
        assert q = x"0000" severity failure;
        en <= '1'; tick; d <= x"5678"; wait for 1 ns;
        assert q = x"1234" severity failure;
        en <= '0'; tick;
        assert q = x"1234" severity failure;
        report "PASS tb_register16";
        wait;
    end process;
end behavior;
