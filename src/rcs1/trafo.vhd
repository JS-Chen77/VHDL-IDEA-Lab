-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity trafo is
    Port ( X1, X2, X3, X4 : in  STD_LOGIC_VECTOR (15 downto 0);
           Z1, Z2, Z3, Z4 : in  STD_LOGIC_VECTOR (15 downto 0);
           Y1, Y2, Y3, Y4 : out STD_LOGIC_VECTOR (15 downto 0));
end trafo;

architecture Structural of trafo is
    component addop is Port ( A, B : in STD_LOGIC_VECTOR(15 downto 0); O : out STD_LOGIC_VECTOR(15 downto 0)); end component;
    component mulop is Port ( I_1, I_2 : in STD_LOGIC_VECTOR(15 downto 0); O_1 : out STD_LOGIC_VECTOR(15 downto 0)); end component;
begin
    M1: mulop port map(X1, Z1, Y1);
    A1: addop port map(X3, Z2, Y2);
    A2: addop port map(X2, Z3, Y3);
    M2: mulop port map(X4, Z4, Y4);
end Structural;
