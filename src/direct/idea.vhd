-- Lab submission: Jiashuo Chen | ge94bek | 03774532

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity idea is
    Port ( KEY : in  STD_LOGIC_VECTOR (127 downto 0);
           X_1 : in  STD_LOGIC_VECTOR (15 downto 0);
           X_2 : in  STD_LOGIC_VECTOR (15 downto 0);
           X_3 : in  STD_LOGIC_VECTOR (15 downto 0);
           X_4 : in  STD_LOGIC_VECTOR (15 downto 0);
           Y_1 : out  STD_LOGIC_VECTOR (15 downto 0);
           Y_2 : out  STD_LOGIC_VECTOR (15 downto 0);
           Y_3 : out  STD_LOGIC_VECTOR (15 downto 0);
           Y_4 : out  STD_LOGIC_VECTOR (15 downto 0));
end idea;

architecture Structural of idea is

    component round is
        Port ( X1, X2, X3, X4 : in  STD_LOGIC_VECTOR (15 downto 0);
               Z1, Z2, Z3, Z4, Z5, Z6 : in  STD_LOGIC_VECTOR (15 downto 0);
               Y1, Y2, Y3, Y4 : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    component trafo is
        Port ( X1, X2, X3, X4 : in  STD_LOGIC_VECTOR (15 downto 0);
               Z1, Z2, Z3, Z4 : in  STD_LOGIC_VECTOR (15 downto 0);
               Y1, Y2, Y3, Y4 : out STD_LOGIC_VECTOR (15 downto 0));
    end component;


    signal S0, S1, S2, S3, S4, S5, S6 : std_logic_vector(127 downto 0);


    signal R1_1, R1_2, R1_3, R1_4 : std_logic_vector(15 downto 0);
    signal R2_1, R2_2, R2_3, R2_4 : std_logic_vector(15 downto 0);
    signal R3_1, R3_2, R3_3, R3_4 : std_logic_vector(15 downto 0);
    signal R4_1, R4_2, R4_3, R4_4 : std_logic_vector(15 downto 0);
    signal R5_1, R5_2, R5_3, R5_4 : std_logic_vector(15 downto 0);
    signal R6_1, R6_2, R6_3, R6_4 : std_logic_vector(15 downto 0);
    signal R7_1, R7_2, R7_3, R7_4 : std_logic_vector(15 downto 0);
    signal R8_1, R8_2, R8_3, R8_4 : std_logic_vector(15 downto 0);

begin

    S0 <= KEY;
    S1 <= S0(102 downto 0) & S0(127 downto 103);
    S2 <= S1(102 downto 0) & S1(127 downto 103);
    S3 <= S2(102 downto 0) & S2(127 downto 103);
    S4 <= S3(102 downto 0) & S3(127 downto 103);
    S5 <= S4(102 downto 0) & S4(127 downto 103);
    S6 <= S5(102 downto 0) & S5(127 downto 103);

    -- Round 1
    R1: round port map(
        X1 => X_1, X2 => X_2, X3 => X_3, X4 => X_4,
        Z1 => S0(127 downto 112), Z2 => S0(111 downto 96), Z3 => S0(95 downto 80),
        Z4 => S0(79 downto 64), Z5 => S0(63 downto 48), Z6 => S0(47 downto 32),
        Y1 => R1_1, Y2 => R1_2, Y3 => R1_3, Y4 => R1_4
    );

    -- Round 2
    R2: round port map(
        X1 => R1_1, X2 => R1_2, X3 => R1_3, X4 => R1_4,
        Z1 => S0(31 downto 16), Z2 => S0(15 downto 0), Z3 => S1(127 downto 112),
        Z4 => S1(111 downto 96), Z5 => S1(95 downto 80), Z6 => S1(79 downto 64),
        Y1 => R2_1, Y2 => R2_2, Y3 => R2_3, Y4 => R2_4
    );

    -- Round 3
    R3: round port map(
        X1 => R2_1, X2 => R2_2, X3 => R2_3, X4 => R2_4,
        Z1 => S1(63 downto 48), Z2 => S1(47 downto 32), Z3 => S1(31 downto 16),
        Z4 => S1(15 downto 0), Z5 => S2(127 downto 112), Z6 => S2(111 downto 96),
        Y1 => R3_1, Y2 => R3_2, Y3 => R3_3, Y4 => R3_4
    );

    -- Round 4
    R4: round port map(
        X1 => R3_1, X2 => R3_2, X3 => R3_3, X4 => R3_4,
        Z1 => S2(95 downto 80), Z2 => S2(79 downto 64), Z3 => S2(63 downto 48),
        Z4 => S2(47 downto 32), Z5 => S2(31 downto 16), Z6 => S2(15 downto 0),
        Y1 => R4_1, Y2 => R4_2, Y3 => R4_3, Y4 => R4_4
    );

    -- Round 5
    R5: round port map(
        X1 => R4_1, X2 => R4_2, X3 => R4_3, X4 => R4_4,
        Z1 => S3(127 downto 112), Z2 => S3(111 downto 96), Z3 => S3(95 downto 80),
        Z4 => S3(79 downto 64), Z5 => S3(63 downto 48), Z6 => S3(47 downto 32),
        Y1 => R5_1, Y2 => R5_2, Y3 => R5_3, Y4 => R5_4
    );

    -- Round 6
    R6: round port map(
        X1 => R5_1, X2 => R5_2, X3 => R5_3, X4 => R5_4,
        Z1 => S3(31 downto 16), Z2 => S3(15 downto 0), Z3 => S4(127 downto 112),
        Z4 => S4(111 downto 96), Z5 => S4(95 downto 80), Z6 => S4(79 downto 64),
        Y1 => R6_1, Y2 => R6_2, Y3 => R6_3, Y4 => R6_4
    );

    -- Round 7
    R7: round port map(
        X1 => R6_1, X2 => R6_2, X3 => R6_3, X4 => R6_4,
        Z1 => S4(63 downto 48), Z2 => S4(47 downto 32), Z3 => S4(31 downto 16),
        Z4 => S4(15 downto 0), Z5 => S5(127 downto 112), Z6 => S5(111 downto 96),
        Y1 => R7_1, Y2 => R7_2, Y3 => R7_3, Y4 => R7_4
    );

    -- Round 8
    R8: round port map(
        X1 => R7_1, X2 => R7_2, X3 => R7_3, X4 => R7_4,
        Z1 => S5(95 downto 80), Z2 => S5(79 downto 64), Z3 => S5(63 downto 48),
        Z4 => S5(47 downto 32), Z5 => S5(31 downto 16), Z6 => S5(15 downto 0),
        Y1 => R8_1, Y2 => R8_2, Y3 => R8_3, Y4 => R8_4
    );

    T1: trafo port map(
        X1 => R8_1, X2 => R8_2, X3 => R8_3, X4 => R8_4,
        Z1 => S6(127 downto 112), Z2 => S6(111 downto 96), Z3 => S6(95 downto 80), Z4 => S6(79 downto 64),
        Y1 => Y_1, Y2 => Y_2, Y3 => Y_3, Y4 => Y_4
    );

end Structural;
