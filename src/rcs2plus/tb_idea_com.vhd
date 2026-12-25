-- Lab submission: Jiashuo Chen | ge94bek | 03774532
library ieee;
use ieee.std_logic_1164.all;

entity tb_idea_com is end tb_idea_com;
architecture behavior of tb_idea_com is
    subtype octet is std_logic_vector(7 downto 0);
    type frame is array(natural range <>) of octet;
    -- X1..X4 little endian per word, then KEY least significant byte first.
    constant request : frame(0 to 23) := (
        x"00",x"00",x"01",x"00",x"02",x"00",x"03",x"00",
        x"08",x"00",x"07",x"00",x"06",x"00",x"05",x"00",
        x"04",x"00",x"03",x"00",x"02",x"00",x"01",x"00");
    constant reply : frame(0 to 7) :=
        (x"FB",x"11",x"2B",x"ED",x"98",x"01",x"E5",x"6D");
    constant bit_time : time := 52083 ns; -- 19200 baud, 8O1
    signal clk : std_logic := '0';
    signal reset,rx,tx : std_logic := '1';
    signal leds : octet;
    signal done : boolean := false;
begin
    dut: entity work.idea_com port map(clk,reset,rx,tx,leds);
    clk <= not clk after 10 ns when not done else '0';
    process
        variable parity : std_logic;
    begin
        wait for 30 us; reset <= '0'; wait for 100 us;
        for i in request'range loop
            rx <= '0'; wait for bit_time;
            parity := '1';
            for j in 0 to 7 loop
                rx <= request(i)(j); parity := parity xor request(i)(j);
                wait for bit_time;
            end loop;
            rx <= parity; wait for bit_time;
            rx <= '1'; wait for bit_time;
        end loop;
        wait;
    end process;
    process
        variable parity : std_logic;
    begin
        wait until reset='0';
        for i in reply'range loop
            wait until falling_edge(tx) for 16 ms;
            assert tx='0' report "UART timeout" severity failure;
            wait for bit_time * 3 / 2;
            parity := '1';
            for j in 0 to 7 loop
                assert tx=reply(i)(j) report "UART byte " & integer'image(i) severity failure;
                parity := parity xor tx;
                wait for bit_time;
            end loop;
            assert tx=parity report "UART parity" severity failure;
            wait for bit_time;
            assert tx='1' report "UART stop" severity failure;
        end loop;
        assert leds(3 downto 0)="1000" report "UART status" severity failure;
        done <= true;
        report "PASS tb_idea_com";
        wait;
    end process;
end behavior;
