-- Prosedur 1: package berisi function bcd_to_seg (refactor dari Jobsheet 5)
-- Output segmen: urutan "gfedcba", active-low (Basys 3)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package bcd7seg_pkg is
    function bcd_to_seg(digit : STD_LOGIC_VECTOR(3 downto 0)) return STD_LOGIC_VECTOR;
end package bcd7seg_pkg;

package body bcd7seg_pkg is
    function bcd_to_seg(digit : STD_LOGIC_VECTOR(3 downto 0)) return STD_LOGIC_VECTOR is
    begin
        case digit is
            when "0000" => return "1000000"; -- 0
            when "0001" => return "1111001"; -- 1
            when "0010" => return "0100100"; -- 2
            when "0011" => return "0110000"; -- 3
            when "0100" => return "0011001"; -- 4
            when "0101" => return "0010010"; -- 5
            when "0110" => return "0000010"; -- 6
            when "0111" => return "1111000"; -- 7
            when "1000" => return "0000000"; -- 8
            when "1001" => return "0010000"; -- 9
            when others => return "0111111"; -- tanda strip "-" (input tidak valid)
        end case;
    end function;
end package body bcd7seg_pkg;
