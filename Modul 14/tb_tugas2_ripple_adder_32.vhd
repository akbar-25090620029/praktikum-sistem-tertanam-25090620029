-- Tugas 2: uji ripple_adder_n dengan N = 32 (termasuk kasus batas / overflow carry)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_tugas2_ripple_adder_32 is
end tb_tugas2_ripple_adder_32;

architecture Sim of tb_tugas2_ripple_adder_32 is
    signal a, b, s : STD_LOGIC_VECTOR(31 downto 0) := (others => '0');
    signal cin, cout : STD_LOGIC := '0';

    procedure check(signal a, b : in STD_LOGIC_VECTOR(31 downto 0);
                    signal cin  : in STD_LOGIC;
                    signal s    : in STD_LOGIC_VECTOR(31 downto 0);
                    signal cout : in STD_LOGIC;
                    tag : in string) is
        variable ci  : natural := 0;
        variable exp : unsigned(32 downto 0);
    begin
        if cin = '1' then ci := 1; end if;
        exp := resize(unsigned(a), 33) + resize(unsigned(b), 33) + ci;
        assert STD_LOGIC_VECTOR(exp) = (cout & s)
            report "ERROR N=32 pada kasus: " & tag severity error;
    end procedure;
begin
    DUT: entity work.ripple_adder_n
        generic map (N => 32)
        port map (a => a, b => b, cin => cin, sum => s, cout => cout);

    stim: process
    begin
        a <= x"00000000"; b <= x"00000000"; cin <= '0'; wait for 10 ns; check(a,b,cin,s,cout,"nol");
        a <= x"FFFFFFFF"; b <= x"00000001"; cin <= '0'; wait for 10 ns; check(a,b,cin,s,cout,"overflow");
        a <= x"FFFFFFFF"; b <= x"FFFFFFFF"; cin <= '1'; wait for 10 ns; check(a,b,cin,s,cout,"maks + cin");
        a <= x"12345678"; b <= x"9ABCDEF0"; cin <= '0'; wait for 10 ns; check(a,b,cin,s,cout,"acak 1");
        a <= x"7FFFFFFF"; b <= x"00000001"; cin <= '1'; wait for 10 ns; check(a,b,cin,s,cout,"acak 2");

        for i in 0 to 255 loop
            a   <= STD_LOGIC_VECTOR(to_unsigned((i * 1664525 + 1013904223) mod 2147483647, 32));
            b   <= STD_LOGIC_VECTOR(to_unsigned((i * 6364137 + 1) mod 2147483647, 32));
            if (i mod 2) = 0 then cin <= '0'; else cin <= '1'; end if;
            wait for 10 ns;
            check(a,b,cin,s,cout,"acak loop " & integer'image(i));
        end loop;

        report "Simulasi selesai: pengujian ripple_adder_n N=32 lulus bila tidak ada ERROR." severity note;
        wait;
    end process;
end Sim;
