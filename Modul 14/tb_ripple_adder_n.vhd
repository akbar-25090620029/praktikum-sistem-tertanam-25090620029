-- Prosedur 2: testbench ripple_adder_n dengan generic N = 4, 8, dan 16
-- Hasil diverifikasi dengan assert terhadap penjumlahan referensi (numeric_std).
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ripple_adder_n is
end tb_ripple_adder_n;

architecture Sim of tb_ripple_adder_n is
    signal a, b : STD_LOGIC_VECTOR(15 downto 0) := (others => '0');
    signal cin  : STD_LOGIC := '0';

    signal s4  : STD_LOGIC_VECTOR(3 downto 0);
    signal s8  : STD_LOGIC_VECTOR(7 downto 0);
    signal s16 : STD_LOGIC_VECTOR(15 downto 0);
    signal c4, c8, c16 : STD_LOGIC;
begin
    -- Tiga instans dari entity yang sama dengan generic berbeda (reusable)
    DUT4: entity work.ripple_adder_n
        generic map (N => 4)
        port map (a => a(3 downto 0), b => b(3 downto 0), cin => cin, sum => s4, cout => c4);

    DUT8: entity work.ripple_adder_n
        generic map (N => 8)
        port map (a => a(7 downto 0), b => b(7 downto 0), cin => cin, sum => s8, cout => c8);

    DUT16: entity work.ripple_adder_n
        generic map (N => 16)
        port map (a => a, b => b, cin => cin, sum => s16, cout => c16);

    stim: process
        variable ci   : natural;
        variable e4   : unsigned(4 downto 0);
        variable e8   : unsigned(8 downto 0);
        variable e16  : unsigned(16 downto 0);
    begin
        for i in 0 to 511 loop
            a   <= STD_LOGIC_VECTOR(to_unsigned((i * 2731) mod 65536, 16));
            b   <= STD_LOGIC_VECTOR(to_unsigned((i * 40503 + 7) mod 65536, 16));
            if (i mod 2) = 1 then cin <= '1'; ci := 1; else cin <= '0'; ci := 0; end if;
            wait for 10 ns;

            e4  := resize(unsigned(a(3 downto 0)), 5)  + resize(unsigned(b(3 downto 0)), 5)  + ci;
            e8  := resize(unsigned(a(7 downto 0)), 9)  + resize(unsigned(b(7 downto 0)), 9)  + ci;
            e16 := resize(unsigned(a), 17)             + resize(unsigned(b), 17)             + ci;

            assert STD_LOGIC_VECTOR(e4)  = (c4  & s4)  report "ERROR N=4 pada iterasi "  & integer'image(i) severity error;
            assert STD_LOGIC_VECTOR(e8)  = (c8  & s8)  report "ERROR N=8 pada iterasi "  & integer'image(i) severity error;
            assert STD_LOGIC_VECTOR(e16) = (c16 & s16) report "ERROR N=16 pada iterasi " & integer'image(i) severity error;
        end loop;

        report "Simulasi selesai: semua pengujian ripple_adder_n (N=4, 8, 16) lulus bila tidak ada ERROR." severity note;
        wait;
    end process;
end Sim;
