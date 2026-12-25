-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity key_generator is
    Port (
        KEY   : in  STD_LOGIC_VECTOR (127 downto 0);
        ROUND : in  STD_LOGIC_VECTOR (3 downto 0);
        Z1    : out STD_LOGIC_VECTOR (15 downto 0);
        Z2    : out STD_LOGIC_VECTOR (15 downto 0);
        Z3    : out STD_LOGIC_VECTOR (15 downto 0);
        Z4    : out STD_LOGIC_VECTOR (15 downto 0);
        Z5    : out STD_LOGIC_VECTOR (15 downto 0);
        Z6    : out STD_LOGIC_VECTOR (15 downto 0)
    );
end key_generator;

architecture Behavioral of key_generator is
begin
    process (KEY, ROUND)
    begin
        case ROUND is
            when "0000" =>
                Z1 <= KEY(127 downto 112);
                Z2 <= KEY(111 downto 96);
                Z3 <= KEY(95 downto 80);
                Z4 <= KEY(79 downto 64);
                Z5 <= KEY(63 downto 48);
                Z6 <= KEY(47 downto 32);
            when "0001" =>
                Z1 <= KEY(31 downto 16);
                Z2 <= KEY(15 downto 0);
                Z3 <= KEY(102 downto 87);
                Z4 <= KEY(86 downto 71);
                Z5 <= KEY(70 downto 55);
                Z6 <= KEY(54 downto 39);
            when "0010" =>
                Z1 <= KEY(38 downto 23);
                Z2 <= KEY(22 downto 7);
                Z3 <= KEY(6 downto 0) & KEY(127 downto 119);
                Z4 <= KEY(118 downto 103);
                Z5 <= KEY(77 downto 62);
                Z6 <= KEY(61 downto 46);
            when "0011" =>
                Z1 <= KEY(45 downto 30);
                Z2 <= KEY(29 downto 14);
                Z3 <= KEY(13 downto 0) & KEY(127 downto 126);
                Z4 <= KEY(125 downto 110);
                Z5 <= KEY(109 downto 94);
                Z6 <= KEY(93 downto 78);
            when "0100" =>
                Z1 <= KEY(52 downto 37);
                Z2 <= KEY(36 downto 21);
                Z3 <= KEY(20 downto 5);
                Z4 <= KEY(4 downto 0) & KEY(127 downto 117);
                Z5 <= KEY(116 downto 101);
                Z6 <= KEY(100 downto 85);
            when "0101" =>
                Z1 <= KEY(84 downto 69);
                Z2 <= KEY(68 downto 53);
                Z3 <= KEY(27 downto 12);
                Z4 <= KEY(11 downto 0) & KEY(127 downto 124);
                Z5 <= KEY(123 downto 108);
                Z6 <= KEY(107 downto 92);
            when "0110" =>
                Z1 <= KEY(91 downto 76);
                Z2 <= KEY(75 downto 60);
                Z3 <= KEY(59 downto 44);
                Z4 <= KEY(43 downto 28);
                Z5 <= KEY(2 downto 0) & KEY(127 downto 115);
                Z6 <= KEY(114 downto 99);
            when "0111" =>
                Z1 <= KEY(98 downto 83);
                Z2 <= KEY(82 downto 67);
                Z3 <= KEY(66 downto 51);
                Z4 <= KEY(50 downto 35);
                Z5 <= KEY(34 downto 19);
                Z6 <= KEY(18 downto 3);
            when "1000" =>
                Z1 <= KEY(105 downto 90);
                Z2 <= KEY(89 downto 74);
                Z3 <= KEY(73 downto 58);
                Z4 <= KEY(57 downto 42);
                Z5 <= (others => '0');
                Z6 <= (others => '0');
            when others =>
                Z1 <= (others => 'X');
                Z2 <= (others => 'X');
                Z3 <= (others => 'X');
                Z4 <= (others => 'X');
                Z5 <= (others => 'X');
                Z6 <= (others => 'X');
        end case;
    end process;
end Behavioral;
