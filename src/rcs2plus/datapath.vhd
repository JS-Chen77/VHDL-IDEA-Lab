-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;

entity datapath is
    port (CLK, EN125, EN346, EN78 : in std_logic;
          S, S_T : in std_logic_vector(1 downto 0);
          X1, X2, X3, X4, Z1, Z2, Z3, Z4, Z5, Z6 : in std_logic_vector(15 downto 0);
          Y1, Y2, Y3, Y4, Y1_TRAFO, Y2_TRAFO, Y3_TRAFO, Y4_TRAFO :
              out std_logic_vector(15 downto 0));
end datapath;

architecture structural of datapath is
    subtype word is std_logic_vector(15 downto 0);
    signal r1,r2,r3,r4,r5,r6,r7,r8 : word := (others => '0');
    signal ma,mb,aa,ab,product,total,mix : word := (others => '0');
begin
    -- Fig. 5.14. Steps 0/1 compute the outer products and inner sums.
    -- Steps 2/3 feed the current product directly into the shared adder.
    m0: entity work.mux4x1 port map(S, X1, X4, Z5, Z6, ma);
    m1: entity work.mux4x1 port map(S, Z1, Z4, r5, r8, mb);
    m2: entity work.mux4x1 port map(S, X3, X2, r6, r7, aa);
    m3: entity work.mux4x1 port map(S_T, Z3, Z2, product, product, ab);
    mul: entity work.mulop port map(ma, mb, product);
    add: entity work.addop port map(aa, ab, total);
    mix <= product xor total;

    reg1: entity work.register16 port map(CLK, EN125, product, r1);
    reg2: entity work.register16 port map(CLK, EN125, total, r2);
    reg3: entity work.register16 port map(CLK, EN346, total, r3);
    reg4: entity work.register16 port map(CLK, EN346, product, r4);
    reg5: entity work.register16 port map(CLK, EN125, mix, r5);
    reg6: entity work.register16 port map(CLK, EN346, mix, r6);
    reg7: entity work.register16 port map(CLK, EN78, product, r7);
    reg8: entity work.register16 port map(CLK, EN78, total, r8);

    Y1 <= r1 xor product;
    Y2 <= r2 xor product;
    Y3 <= r3 xor total;
    Y4 <= r4 xor total;
    Y1_TRAFO <= r1;
    Y2_TRAFO <= r2;
    Y3_TRAFO <= r3;
    Y4_TRAFO <= r4;
end structural;
