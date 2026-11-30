-- Tugas 1: testbench round-trip seg_to_bcd(bcd_to_seg(x)) = x untuk x = 0..9
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
library work;
use work.bcd7seg_pkg_tugas.all;

entity tb_tugas1_seg_to_bcd is
end tb_tugas1_seg_to_bcd;

architecture Sim of tb_tugas1_seg_to_bcd is
    signal digit_in  : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal seg       : STD_LOGIC_VECTOR(6 downto 0);
    signal digit_out : STD_LOGIC_VECTOR(3 downto 0);
begin
    seg       <= bcd_to_seg(digit_in);
    digit_out <= seg_to_bcd(seg);

    stim: process
    begin
        for i in 0 to 9 loop
            digit_in <= STD_LOGIC_VECTOR(to_unsigned(i, 4));
            wait for 10 ns;
            assert digit_out = digit_in
                report "ERROR round-trip untuk digit " & integer'image(i)
                severity error;
        end loop;
        report "Simulasi selesai: round-trip BCD -> segmen -> BCD lulus bila tidak ada ERROR." severity note;
        wait;
    end process;
end Sim;
