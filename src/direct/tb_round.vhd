-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_round is
end tb_round;

architecture behavior of tb_round is
    component round
        Port ( X1, X2, X3, X4 : in  STD_LOGIC_VECTOR (15 downto 0);
               Z1, Z2, Z3, Z4, Z5, Z6 : in  STD_LOGIC_VECTOR (15 downto 0);
               Y1, Y2, Y3, Y4 : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

	 signal X1, X2, X3, X4 : std_logic_vector(15 downto 0) := (others => '0');
    signal Z1, Z2, Z3, Z4, Z5, Z6 : std_logic_vector(15 downto 0) := (others => '0');
    signal Y1, Y2, Y3, Y4 : std_logic_vector(15 downto 0);

begin
    uut: round port map (
        X1 => X1, X2 => X2, X3 => X3, X4 => X4,
        Z1 => Z1, Z2 => Z2, Z3 => Z3, Z4 => Z4, Z5 => Z5, Z6 => Z6,
        Y1 => Y1, Y2 => Y2, Y3 => Y3, Y4 => Y4
    );

	stim_proc: process
    begin

        X1 <= x"0000"; X2 <= x"0000"; X3 <= x"0000"; X4 <= x"0000";
        Z1 <= x"0000"; Z2 <= x"0000"; Z3 <= x"0000"; Z4 <= x"0000"; Z5 <= x"0000"; Z6 <= x"0000";
        wait for 20 ns;
        assert (Y1 & Y2 & Y3 & Y4) = x"0001000000000001" severity failure;

        X1 <= x"ffff"; X2 <= x"0000"; X3 <= x"0000"; X4 <= x"0000";
        Z1 <= x"0000"; Z2 <= x"0000"; Z3 <= x"0000"; Z4 <= x"0000"; Z5 <= x"0000"; Z6 <= x"0000";
        wait for 20 ns;
        assert (Y1 & Y2 & Y3 & Y4) = x"0003000100000001" severity failure;

        X1 <= x"ffff"; X2 <= x"aaaa"; X3 <= x"5555"; X4 <= x"2492";
        Z1 <= x"db6d"; Z2 <= x"1c71"; Z3 <= x"CCCC"; Z4 <= x"0002"; Z5 <= x"eeee"; Z6 <= x"8888";
        wait for 20 ns;
        assert (Y1 & Y2 & Y3 & Y4) = x"25214e282f99a1a6" severity failure;

        report "PASS tb_round";
        wait;
    end process;
end behavior;
