-- Lab submission: Jiashuo Chen | ge94bek | 03774532
----------------------------------------------------------------------------------
-- Company:
-- Engineer:
--
-- Create Date:
-- Design Name:
-- Module Name:    roundcounter - Behavioral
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

use ieee.numeric_std.all;
entity roundcounter is
    Port ( CLK : in  STD_LOGIC;
           START : in  STD_LOGIC;
           RESULT : in  STD_LOGIC;
           READY : out  STD_LOGIC;
           S_i : out  STD_LOGIC;
           INIT : out  STD_LOGIC;
           TRAFO : out  STD_LOGIC;
           ROUND : out  STD_LOGIC_VECTOR (3 downto 0));
end roundcounter;

architecture structural of roundcounter is
    type phase is (sleep, setup, calc);
    signal state : phase := sleep;
    signal count : unsigned(3 downto 0) := "1000";
begin
    process(CLK)
    begin
        if rising_edge(CLK) then
            case state is
                when sleep =>
                    if START = '1' then
                        count <= "0000";
                        state <= setup;
                    end if;
                when setup => state <= calc;
                when calc =>
                    if RESULT = '1' then
                        if count = 8 then
                            state <= sleep;
                        else
                            count <= count + 1;
                            state <= setup;
                        end if;
                    end if;
            end case;
        end if;
    end process;
    ROUND <= std_logic_vector(count);
    READY <= '1' when state = sleep else '0';
    INIT <= '1' when state = setup else '0';
    S_i <= '1' when count = 0 else '0';
    TRAFO <= count(3);
end structural;
