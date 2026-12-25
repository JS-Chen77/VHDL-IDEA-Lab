-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_xorop is
end tb_xorop;

architecture behavior of tb_xorop is
    component xorop
        Port ( A : in  STD_LOGIC_VECTOR (15 downto 0);
               B : in  STD_LOGIC_VECTOR (15 downto 0);
               O : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    signal A, B, O : std_logic_vector(15 downto 0) := (others => '0');

begin
    uut: xorop port map (A => A, B => B, O => O);

    stim_proc: process
    begin
        A <= x"AAAA"; B <= x"5555"; wait for 10 ns;
        assert O = x"FFFF" severity failure;
        A <= x"00FF"; B <= x"FF00"; wait for 10 ns;
        assert O = x"FFFF" severity failure;
        A <= x"1234"; B <= x"1234"; wait for 10 ns;
        assert O = x"0000" severity failure;
        report "PASS tb_xorop";
        wait;
    end process;
end behavior;
