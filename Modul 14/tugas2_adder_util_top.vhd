-- Tugas 2: wrapper untuk mengukur Utilization ripple_adder_n pada N = 8 dan N = 32.
-- Input/output diregister agar jalur kombinasional adder terukur secara wajar.
-- Cara pakai: set generic N (Settings > General > Generics: N=8, lalu N=32) pada
-- top module tugas2_adder_util_top, jalankan Synthesis, dan catat Utilization (LUT).
-- Karena jumlah port melebihi pin Basys 3 untuk N=32, gunakan Synthesis saja
-- (tanpa Implementation), atau aktifkan out-of-context synthesis.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tugas2_adder_util_top is
    Generic ( N : integer := 32 );
    Port ( clk  : in  STD_LOGIC;
           a_in, b_in : in  STD_LOGIC_VECTOR(N-1 downto 0);
           cin_in     : in  STD_LOGIC;
           sum_out    : out STD_LOGIC_VECTOR(N-1 downto 0);
           cout_out   : out STD_LOGIC );
end tugas2_adder_util_top;

architecture Behavioral of tugas2_adder_util_top is
    signal a_r, b_r, sum_w, sum_r : STD_LOGIC_VECTOR(N-1 downto 0);
    signal cin_r, cout_w, cout_r  : STD_LOGIC;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            a_r    <= a_in;
            b_r    <= b_in;
            cin_r  <= cin_in;
            sum_r  <= sum_w;
            cout_r <= cout_w;
        end if;
    end process;

    UUT: entity work.ripple_adder_n
        generic map (N => N)
        port map (a => a_r, b => b_r, cin => cin_r, sum => sum_w, cout => cout_w);

    sum_out  <= sum_r;
    cout_out <= cout_r;
end Behavioral;
