-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;

entity tb_control is end tb_control;
architecture behavior of tb_control is
    subtype word is std_logic_vector(15 downto 0);
    signal clk : std_logic := '0';
    signal init,trafo,result : std_logic := '0';
    signal a,b,c : std_logic;
    signal s,st : std_logic_vector(1 downto 0);
begin
    uut: entity work.control port map(clk,init,trafo,a,b,c,result,s,st);
    process
        procedure tick is
        begin
            wait for 5 ns; clk <= '1';
            wait for 5 ns; clk <= '0';
        end procedure;
    begin
        trafo <= '0'; init <= '1'; tick; init <= '0';
        assert s="00" and st="00" and std_logic_vector'(a & b & c & result)="1000" severity failure;
        tick;
        assert s="00" and st="00" and std_logic_vector'(a & b & c & result)="0000" severity failure;
        tick;
        assert s="01" and st="01" and std_logic_vector'(a & b & c & result)="0100" severity failure;
        tick;
        assert s="01" and st="01" and std_logic_vector'(a & b & c & result)="0000" severity failure;
        tick;
        assert s="10" and st="10" and std_logic_vector'(a & b & c & result)="0010" severity failure;
        tick;
        assert s="10" and st="10" and std_logic_vector'(a & b & c & result)="0000" severity failure;
        tick;
        assert s="11" and st="11" and std_logic_vector'(a & b & c & result)="0001" severity failure;
        tick;
        assert result='0' severity failure;
        trafo <= '1'; init <= '1'; tick; init <= '0';
        assert s="00" and st="01" and std_logic_vector'(a & b & c & result)="1000" severity failure;
        tick;
        assert s="00" and st="01" and std_logic_vector'(a & b & c & result)="0000" severity failure;
        tick;
        assert s="01" and st="00" and std_logic_vector'(a & b & c & result)="0100" severity failure;
        tick;
        assert s="01" and st="00" and std_logic_vector'(a & b & c & result)="0000" severity failure;
        tick;
        assert s="11" and st="10" and std_logic_vector'(a & b & c & result)="0001" severity failure;
        tick;
        assert result='0' severity failure;

        report "PASS tb_control";
        wait;
    end process;
end behavior;
