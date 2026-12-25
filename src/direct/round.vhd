-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity round is
    Port ( X1, X2, X3, X4 : in  STD_LOGIC_VECTOR (15 downto 0);
           Z1, Z2, Z3, Z4, Z5, Z6 : in  STD_LOGIC_VECTOR (15 downto 0);
           Y1, Y2, Y3, Y4 : out STD_LOGIC_VECTOR (15 downto 0));
end round;

architecture Structural of round is
    component xorop is Port ( A, B : in STD_LOGIC_VECTOR(15 downto 0); O : out STD_LOGIC_VECTOR(15 downto 0)); end component;
    component addop is Port ( A, B : in STD_LOGIC_VECTOR(15 downto 0); O : out STD_LOGIC_VECTOR(15 downto 0)); end component;
    component mulop is Port ( I_1, I_2 : in STD_LOGIC_VECTOR(15 downto 0); O_1 : out STD_LOGIC_VECTOR(15 downto 0)); end component;

	 signal m1_out, a1_out, a2_out, m2_out : std_logic_vector(15 downto 0);
    signal x1_out, x2_out, x3_out : std_logic_vector(15 downto 0);
    signal m3_out, a3_out, m4_out, a4_out : std_logic_vector(15 downto 0);

begin

    M1: mulop port map(X1, Z1, m1_out);
    A1: addop port map(X2, Z2, a1_out);
    A2: addop port map(X3, Z3, a2_out);
    M2: mulop port map(X4, Z4, m2_out);

    XOR1: xorop port map(m1_out, a2_out, x1_out);
    XOR2: xorop port map(a1_out, m2_out, x2_out);

    M3: mulop port map(x1_out, Z5, m3_out);
    A3: addop port map(x2_out, m3_out, a3_out);
    M4: mulop port map(a3_out, Z6, m4_out);
    A4: addop port map(m3_out, m4_out, a4_out);

    XOR3: xorop port map(m1_out, m4_out, Y1);
    XOR4: xorop port map(a2_out, m4_out, Y2);
    XOR5: xorop port map(a1_out, a4_out, Y3);
    XOR6: xorop port map(m2_out, a4_out, Y4);
end Structural;
