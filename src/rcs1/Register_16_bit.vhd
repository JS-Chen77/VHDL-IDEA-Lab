-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity register16 is
    Port (
        Clock  : in  STD_LOGIC;
        ENABLE : in  STD_LOGIC;
        D      : in  STD_LOGIC_VECTOR (15 downto 0);
        Q      : out STD_LOGIC_VECTOR (15 downto 0)
    );
end register16;

architecture Behavioral of register16 is
    signal stored : std_logic_vector(15 downto 0) := (others => '0');
begin
    Q <= stored;
    process (Clock)
    begin
       if (Clock = '1' and Clock'event) then
            if (ENABLE = '1') then
                stored <= D;
            end if;
        end if;
    end process;
end Behavioral;
