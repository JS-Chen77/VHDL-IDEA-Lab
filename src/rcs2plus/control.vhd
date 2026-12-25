-- Lab submission: Jiashuo Chen | ge94bek | 03774532
----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date:
-- Design Name:
-- Module Name:    control - Behavioral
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

entity control is
    Port ( CLK : in  STD_LOGIC;
           INIT : in  STD_LOGIC;
           TRAFO : in STD_LOGIC;
           EN125 : out  STD_LOGIC;
           EN346 : out  STD_LOGIC;
           EN78 : out  STD_LOGIC;
           RESULT : out  STD_LOGIC;
           S : out  STD_LOGIC_VECTOR(1 downto 0);
           S_T: out STD_LOGIC_VECTOR(1 downto 0));
end control;

architecture structural of control is
    -- One cycle per operation. State 4 is idle, 3 presents the result.
    signal state : integer range 0 to 4 := 4;
    signal sel : std_logic_vector(1 downto 0) := "11";
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            if state = 4 then
                if INIT = '1' then state <= 0; end if;
            elsif state = 1 and TRAFO = '1' then
                state <= 3;
            else
                state <= state + 1;
            end if;
        end if;
    end process;
    sel <= "00" when state = 0 else "01" when state = 1 else
           "10" when state = 2 else "11";
    S <= sel;
    S_T <= sel(1) & (sel(0) xor TRAFO);
    EN125 <= '1' when state = 0 else '0';
    EN346 <= '1' when state = 1 else '0';
    EN78 <= '1' when state = 2 else '0';
    RESULT <= '1' when state = 3 else '0';
end structural;
