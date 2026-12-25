-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity tb_addop is
end tb_addop;

architecture behavior of tb_addop is
    component addop
        Port ( A, B : in  STD_LOGIC_VECTOR (15 downto 0);
               O    : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    signal A, B, O : std_logic_vector(15 downto 0) := (others => '0');

begin
    uut: addop port map (A => A, B => B, O => O);

    stim_proc: process
    begin
        A <= x"0001"; B <= x"0002"; wait for 10 ns;
        assert O = x"0003" severity failure;
        A <= x"FFFF"; B <= x"0001"; wait for 10 ns;
        assert O = x"0000" severity failure;
        A <= x"8000"; B <= x"8000"; wait for 10 ns;
        assert O = x"0000" severity failure;
        report "PASS tb_addop";
        wait;
    end process;
end behavior;
