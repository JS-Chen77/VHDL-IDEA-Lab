-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_key_generator is end tb_key_generator;
architecture behavior of tb_key_generator is
    subtype word is std_logic_vector(15 downto 0);
    signal key : std_logic_vector(127 downto 0);
    signal r : std_logic_vector(3 downto 0);
    signal z : std_logic_vector(95 downto 0);
begin
    uut: entity work.key_generator port map(key,r,z(95 downto 80),z(79 downto 64),z(63 downto 48),z(47 downto 32),z(31 downto 16),z(15 downto 0));
    process
    begin
        key <= x"00010002000300040005000600070008";
        r <= x"0"; wait for 1 ns; assert z = x"000100020003000400050006" severity failure;
        r <= x"1"; wait for 1 ns; assert z = x"000700080400060008000A00" severity failure;
        r <= x"2"; wait for 1 ns; assert z = x"0C000E001000020000100014" severity failure;
        r <= x"3"; wait for 1 ns; assert z = x"0018001C002000040008000C" severity failure;
        r <= x"4"; wait for 1 ns; assert z = x"280030003800400008001000" severity failure;
        r <= x"5"; wait for 1 ns; assert z = x"180020000070008000100020" severity failure;
        r <= x"6"; wait for 1 ns; assert z = x"003000400050006000002000" severity failure;
        r <= x"7"; wait for 1 ns; assert z = x"400060008000A000C000E001" severity failure;
        r <= x"8"; wait for 1 ns; assert z = x"008000C00100014000000000" severity failure;
        key <= x"96B0702F1573F7B08E80A5988F7C1FB5";
        r <= x"0"; wait for 1 ns; assert z = x"96B0702F1573F7B08E80A598" severity failure;
        r <= x"1"; wait for 1 ns; assert z = x"8F7C1FB55E2AE7EF611D014B" severity failure;
        r <= x"2"; wait for 1 ns; assert z = x"311EF83F6B2D60E0DEC23A02" severity failure;
        r <= x"3"; wait for 1 ns; assert z = x"96623DF07ED65AC1C0BC55CF" severity failure;
        r <= x"4"; wait for 1 ns; assert z = x"052CC47BE0FDACB5838178AB" severity failure;
        r <= x"5"; wait for 1 ns; assert z = x"9FBD8474F7C1FB596B0702F1" severity failure;
        r <= x"6"; wait for 1 ns; assert z = x"573F7B08E80A5988B2D60E05" severity failure;
        r <= x"7"; wait for 1 ns; assert z = x"E2AE7EF611D014B311EF83F6" severity failure;
        r <= x"8"; wait for 1 ns; assert z = x"0BC55CFDEC23A02900000000" severity failure;

        report "PASS tb_key_generator";
        wait;
    end process;
end behavior;
