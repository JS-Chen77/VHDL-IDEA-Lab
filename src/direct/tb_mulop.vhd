-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mulop is
end tb_mulop;

architecture behavior of tb_mulop is
    component mulop
        Port ( I_1, I_2 : in  STD_LOGIC_VECTOR (15 downto 0);
               O_1      : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    signal I_1, I_2, O_1 : std_logic_vector(15 downto 0) := (others => '0');

begin
    uut: mulop port map (I_1 => I_1, I_2 => I_2, O_1 => O_1);

    stim_proc: process
    begin
        I_1 <= x"0000"; I_2 <= x"0000"; wait for 10 ns;
        assert O_1 = x"0001" severity failure;
        I_1 <= x"0001"; I_2 <= x"0000"; wait for 10 ns;
        assert O_1 = x"0000" severity failure;
        I_1 <= x"0002"; I_2 <= x"0003"; wait for 10 ns;
        assert O_1 = x"0006" severity failure;
        I_1 <= x"FFFF"; I_2 <= x"FFFF"; wait for 10 ns;
        assert O_1 = x"0004" severity failure;
        report "PASS tb_mulop";
        wait;
    end process;
end behavior;
