-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity idea_single is
    Port ( CLOCK : in  STD_LOGIC;
           START : in  STD_LOGIC;
           KEY : in  STD_LOGIC_VECTOR (127 downto 0);
           X_1 : in  STD_LOGIC_VECTOR (15 downto 0);
           X_2 : in  STD_LOGIC_VECTOR (15 downto 0);
           X_3 : in  STD_LOGIC_VECTOR (15 downto 0);
           X_4 : in  STD_LOGIC_VECTOR (15 downto 0);
           Y_1 : out  STD_LOGIC_VECTOR (15 downto 0);
           Y_2 : out  STD_LOGIC_VECTOR (15 downto 0);
           Y_3 : out  STD_LOGIC_VECTOR (15 downto 0);
           Y_4 : out  STD_LOGIC_VECTOR (15 downto 0);
           READY : out  STD_LOGIC);
end idea_single;

architecture Structural of idea_single is

    component control
        Port ( CLK : in STD_LOGIC;
               START : in STD_LOGIC;
               ROUND : out STD_LOGIC_VECTOR (3 downto 0);
               READY : out STD_LOGIC;
               EN : out STD_LOGIC;
               S : out STD_LOGIC);
    end component;

    component key_generator
        Port ( KEY : in STD_LOGIC_VECTOR (127 downto 0);
               ROUND : in STD_LOGIC_VECTOR (3 downto 0);
               Z1 : out STD_LOGIC_VECTOR (15 downto 0);
               Z2 : out STD_LOGIC_VECTOR (15 downto 0);
               Z3 : out STD_LOGIC_VECTOR (15 downto 0);
               Z4 : out STD_LOGIC_VECTOR (15 downto 0);
               Z5 : out STD_LOGIC_VECTOR (15 downto 0);
               Z6 : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    component mux2x1
        Port ( S : in STD_LOGIC;
               D0 : in STD_LOGIC_VECTOR (15 downto 0);
               D1 : in STD_LOGIC_VECTOR (15 downto 0);
               O : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    component register16
        Port ( Clock : in STD_LOGIC;
               ENABLE : in STD_LOGIC;
               D : in STD_LOGIC_VECTOR (15 downto 0);
               Q : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    component round
        Port ( X1 : in STD_LOGIC_VECTOR (15 downto 0);
               X2 : in STD_LOGIC_VECTOR (15 downto 0);
               X3 : in STD_LOGIC_VECTOR (15 downto 0);
               X4 : in STD_LOGIC_VECTOR (15 downto 0);
               Z1 : in STD_LOGIC_VECTOR (15 downto 0);
               Z2 : in STD_LOGIC_VECTOR (15 downto 0);
               Z3 : in STD_LOGIC_VECTOR (15 downto 0);
               Z4 : in STD_LOGIC_VECTOR (15 downto 0);
               Z5 : in STD_LOGIC_VECTOR (15 downto 0);
               Z6 : in STD_LOGIC_VECTOR (15 downto 0);
               Y1 : out STD_LOGIC_VECTOR (15 downto 0);
               Y2 : out STD_LOGIC_VECTOR (15 downto 0);
               Y3 : out STD_LOGIC_VECTOR (15 downto 0);
               Y4 : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    component trafo
        Port ( X1 : in STD_LOGIC_VECTOR (15 downto 0);
               X2 : in STD_LOGIC_VECTOR (15 downto 0);
               X3 : in STD_LOGIC_VECTOR (15 downto 0);
               X4 : in STD_LOGIC_VECTOR (15 downto 0);
               Z1 : in STD_LOGIC_VECTOR (15 downto 0);
               Z2 : in STD_LOGIC_VECTOR (15 downto 0);
               Z3 : in STD_LOGIC_VECTOR (15 downto 0);
               Z4 : in STD_LOGIC_VECTOR (15 downto 0);
               Y1 : out STD_LOGIC_VECTOR (15 downto 0);
               Y2 : out STD_LOGIC_VECTOR (15 downto 0);
               Y3 : out STD_LOGIC_VECTOR (15 downto 0);
               Y4 : out STD_LOGIC_VECTOR (15 downto 0));
    end component;

    signal sig_round : STD_LOGIC_VECTOR (3 downto 0);
    signal sig_en, sig_s : STD_LOGIC;
    signal z1, z2, z3, z4, z5, z6 : STD_LOGIC_VECTOR (15 downto 0);
    signal mux_out_1, mux_out_2, mux_out_3, mux_out_4 : STD_LOGIC_VECTOR (15 downto 0);
    signal round_out_1, round_out_2, round_out_3, round_out_4 : STD_LOGIC_VECTOR (15 downto 0);
    signal reg_out_1, reg_out_2, reg_out_3, reg_out_4 : STD_LOGIC_VECTOR (15 downto 0);

begin

    ctrl_inst : control port map (
        CLK => CLOCK,
        START => START,
        ROUND => sig_round,
        READY => READY,
        EN => sig_en,
        S => sig_s
    );

    keygen_inst : key_generator port map (
        KEY => KEY,
        ROUND => sig_round,
        Z1 => z1,
        Z2 => z2,
        Z3 => z3,
        Z4 => z4,
        Z5 => z5,
        Z6 => z6
    );

    mux_1 : mux2x1 port map (S => sig_s, D0 => X_1, D1 => reg_out_1, O => mux_out_1);
    mux_2 : mux2x1 port map (S => sig_s, D0 => X_2, D1 => reg_out_2, O => mux_out_2);
    mux_3 : mux2x1 port map (S => sig_s, D0 => X_3, D1 => reg_out_3, O => mux_out_3);
    mux_4 : mux2x1 port map (S => sig_s, D0 => X_4, D1 => reg_out_4, O => mux_out_4);

    round_inst : round port map (
        X1 => mux_out_1, X2 => mux_out_2, X3 => mux_out_3, X4 => mux_out_4,
        Z1 => z1, Z2 => z2, Z3 => z3, Z4 => z4, Z5 => z5, Z6 => z6,
        Y1 => round_out_1, Y2 => round_out_2, Y3 => round_out_3, Y4 => round_out_4
    );

    reg_1 : register16 port map (Clock => CLOCK, ENABLE => sig_en, D => round_out_1, Q => reg_out_1);
    reg_2 : register16 port map (Clock => CLOCK, ENABLE => sig_en, D => round_out_2, Q => reg_out_2);
    reg_3 : register16 port map (Clock => CLOCK, ENABLE => sig_en, D => round_out_3, Q => reg_out_3);
    reg_4 : register16 port map (Clock => CLOCK, ENABLE => sig_en, D => round_out_4, Q => reg_out_4);

    trafo_inst : trafo port map (
        X1 => reg_out_1, X2 => reg_out_2, X3 => reg_out_3, X4 => reg_out_4,
        Z1 => z1, Z2 => z2, Z3 => z3, Z4 => z4,
        Y1 => Y_1, Y2 => Y_2, Y3 => Y_3, Y4 => Y_4
    );

end Structural;
