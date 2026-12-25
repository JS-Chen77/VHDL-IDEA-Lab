-- Lab submission: Jiashuo Chen | ge94bek | 03774532
----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date:
-- Design Name:
-- Module Name:    idea_rcs2plus - Structural
-- Project Name:
-- Target Devices:
-- Tool versions:
-- Description:
--
-- Dependencies:
--
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity idea_rcs2plus is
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
end idea_rcs2plus;

architecture structural of idea_rcs2plus is
    type words is array(1 to 4) of std_logic_vector(15 downto 0);
    signal inputs, selected, feedback, outputs : words := (others => (others => '0'));
    signal z1,z2,z3,z4,z5,z6 : std_logic_vector(15 downto 0) := (others => '0');
    signal index_r : std_logic_vector(3 downto 0) := "1000";
    signal first, init, trafo, result : std_logic := '0';
begin
    counter: entity work.roundcounter port map(CLOCK, START, result, READY,
                                               first, init, trafo, index_r);
    keys: entity work.key_generator port map(KEY, index_r, z1,z2,z3,z4,z5,z6);
    inputs <= (X_1, X_2, X_3, X_4);
    lanes: for i in 1 to 4 generate
        mux: entity work.mux2x1 port map(first, feedback(i), inputs(i), selected(i));
        reg: entity work.register16 port map(CLOCK, result, outputs(i), feedback(i));
    end generate;
    core: entity work.clockedround port map(CLOCK, init, trafo,
        selected(1), selected(2), selected(3), selected(4), z1,z2,z3,z4,z5,z6,
        outputs(1), outputs(2), outputs(3), outputs(4), result, Y_1,Y_2,Y_3,Y_4);
end structural;
