-- Prosedur 1: seven_seg_driver memanggil function dari package bcd7seg_pkg
-- CATATAN: sesuaikan port dengan seven_seg_driver.vhd versi Jobsheet 5 Anda.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library work;
use work.bcd7seg_pkg.all;

entity seven_seg_driver is
    Port ( digit_value : in  STD_LOGIC_VECTOR(3 downto 0);
           seg         : out STD_LOGIC_VECTOR(6 downto 0);
           an          : out STD_LOGIC_VECTOR(3 downto 0) );
end seven_seg_driver;

architecture Behavioral of seven_seg_driver is
begin
    seg <= bcd_to_seg(digit_value);  -- memanggil function dari package
    an  <= "1110";                   -- aktifkan digit paling kanan (active-low)
end Behavioral;
