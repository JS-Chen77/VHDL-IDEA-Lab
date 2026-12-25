-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity control is
    Port (
        CLK   : in  STD_LOGIC;
        START : in  STD_LOGIC;
        ROUND : out STD_LOGIC_VECTOR (3 downto 0);
        READY : out STD_LOGIC;
        EN    : out STD_LOGIC;
        S     : out STD_LOGIC
    );
end control;

architecture Behavioral of control is

    signal current_round : STD_LOGIC_VECTOR(3 downto 0) := "1000";
begin

    process(CLK)
    begin
        if (CLK = '1' and CLK'event) then
            if current_round = "1000" then
                if START = '1' then
                    current_round <= "0000";
                end if;
            else
                current_round <= current_round + 1;
            end if;
        end if;
    end process;


    ROUND <= current_round;

    READY <= '1' when current_round = "1000" else '0';

    S <= '0' when current_round = "0000" else '1';

    EN <= '1' when current_round < "1000" else '0';

end Behavioral;
