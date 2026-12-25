-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mulop is
    Port ( I_1 : in  STD_LOGIC_VECTOR (15 downto 0);
           I_2 : in  STD_LOGIC_VECTOR (15 downto 0);
           O_1 : out STD_LOGIC_VECTOR (15 downto 0));
end mulop;

architecture Behavioral of mulop is
begin
    process(I_1, I_2)
        variable a, b, phigh, plow, res : unsigned(16 downto 0) := (others => '0');
        variable p : unsigned(33 downto 0) := (others => '0');
    begin
        -- IDEA encodes 65536 as zero. Keep bit 32 for zero times zero.
        a := unsigned('0' & I_1);
        b := unsigned('0' & I_2);
        if I_1 = x"0000" then a(16) := '1'; end if;
        if I_2 = x"0000" then b(16) := '1'; end if;
        p := a * b;
        phigh := p(32 downto 16);
        plow := '0' & p(15 downto 0);
        res := plow - phigh;
        -- A borrow requires adding 65537 modulo 2^17.
        if res(16) = '1' then res := res + 65537; end if;
        O_1 <= std_logic_vector(res(15 downto 0));
    end process;
end Behavioral;
