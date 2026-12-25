-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_idea_rcs2plus is end tb_idea_rcs2plus;
architecture behavior of tb_idea_rcs2plus is
    subtype word is std_logic_vector(15 downto 0);
    signal clk : std_logic := '0';
    signal key : std_logic_vector(127 downto 0) := (others => '0');
    signal x,y : std_logic_vector(63 downto 0) := (others => '0');
    signal start,ready : std_logic := '0';
begin
    uut: entity work.idea_rcs2plus port map(clk, start, key,
        x(63 downto 48), x(47 downto 32), x(31 downto 16), x(15 downto 0), y(63 downto 48), y(47 downto 32), y(31 downto 16), y(15 downto 0), ready);
    process
        procedure tick is
        begin
            wait for 5 ns; clk <= '1';
            wait for 5 ns; clk <= '0';
        end procedure;
        procedure check(k : std_logic_vector(127 downto 0);
                        plain, expected : std_logic_vector(63 downto 0);
                        id : natural) is
        begin
            key <= k; x <= plain;
            wait for 1 ns;
            assert ready = '1' report "idle" severity failure;
            start <= '1'; tick; start <= '0';
            for i in 1 to 44 loop
                assert ready = '0' report "early READY" severity failure;
                tick;
            end loop;
            assert ready = '1' report "late READY" severity failure;
            assert y = expected report "ciphertext case " & integer'image(id) severity failure;
        end procedure;
    begin
        check(x"00010002000300040005000600070008", x"0000000100020003", x"11FBED2B01986DE5", 0);
        check(x"00010002000300040005000600070008", x"1111222244448888", x"8AA90FEFC0C956F6", 1);
        check(x"00000000000000000000000000000000", x"0000000000000000", x"0001000100000000", 2);
        check(x"FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF", x"FFFFFFFFFFFFFFFF", x"CD1AB2C1211041FB", 3);
        check(x"96B0702F1573F7B08E80A5988F7C1FB5", x"EEE3F37341E544D5", x"D25214E358A097AB", 4);
        check(x"7510FA2BC9D95661E3BC4E732E22F4E8", x"9596B0E5B9434FC7", x"B8EE9D1896E38762", 5);
        check(x"7B1066B67F28BFD6C0C9D2594E4E2AAF", x"A6C85329AE49EDA3", x"A905A78E9CE6E646", 6);
        check(x"DDDA3AA6139C1B07EECCD21F6884C4F6", x"54B8198D52F930FF", x"A83582E9D15ECB0D", 7);
        check(x"13BA5A0C296836E6DAB72AAE83AA020B", x"951605A995739A1A", x"F4464E0964AE8B84", 8);
        check(x"70BE01C7A69BC637D2505901048DA8DA", x"3E04A9BE0DE1D4B0", x"870E6DD0DE256D8B", 9);
        check(x"0A13EE5D981A580778C1BD7D485D01E5", x"93ECAEC43BBE867F", x"F06948CD501F23C6", 10);
        check(x"21515F941966E516ED61A6D0BAD28ED7", x"4CB79867974ED7B8", x"E430692EFFF019E3", 11);
        check(x"6E63212B442B313B9EDEC2B18D5A22F3", x"007D236FB8F06422", x"E41311C0CE10DAB6", 12);
        check(x"1BDC1AF0BE9AB9307905DBA6483B1FFA", x"EED06C77F2E89B97", x"6EC4B6ADD50E6349", 13);
        check(x"271E8EB82DB7DE7DAE8CB730952401DA", x"145813FDB0144F4C", x"765637ADADC24D08", 14);
        check(x"F4BA16F0F171E1A7E76D0170674F9E20", x"DF872708203FFBA4", x"B8652CD91F65A217", 15);
        check(x"F8AF8E1BDE65377551B943FA36435299", x"47FE9A79A787258C", x"6EAA04776E977216", 16);
        check(x"6B78C9B7F8C6924D459441B680E168D2", x"E4BDB99271FD80AF", x"38B0AF3363C1D079", 17);
        check(x"084D1BD668F0F13F757ECC78B035F41C", x"7F867C977EF52AB0", x"2D324311DCA3B184", 18);
        check(x"6B1A987668B7B3710B77F6F333FFC439", x"6C5F692E3A58B70E", x"83AEE7A16710B9C5", 19);
        report "PASS tb_idea_rcs2plus";
        wait;
    end process;
end behavior;
