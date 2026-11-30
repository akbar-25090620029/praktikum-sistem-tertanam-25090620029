## ============================================================
## Jobsheet 14 - Timing constraint dasar (Prosedur 3 & Tugas 3)
## Tambahkan ke berkas XDC proyek Jobsheet 13.
## PENTING: nama port/sinyal di bawah adalah CONTOH. Ganti dengan
## nama asli pada desain Jobsheet 13 Anda (cek di Schematic atau
## Netlist Vivado), lalu hapus tanda '#' pada baris yang dipakai.
## ============================================================

## ---- Clock utama 100 MHz (Basys 3) ----
## Jika Basys-3-Master.xdc sudah memuat baris ini, JANGAN diduplikasi.
# set_property PACKAGE_PIN W5 [get_ports clk]
# set_property IOSTANDARD LVCMOS33 [get_ports clk]
# create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 5.000} [get_ports clk]

## ---- False path (Kode 14.3) ----
## Reset asinkron dari tombol: tidak perlu dianalisis timing ketat
# set_false_path -from [get_ports rst_async]

## Tombol/switch dari luar chip (input asinkron terhadap clock)
# set_false_path -from [get_ports {btn[*]}]
# set_false_path -from [get_ports {sw[*]}]

## Keluaran ke LED / seven-segment (tidak kritis waktu)
# set_false_path -to [get_ports {led[*]}]
# set_false_path -to [get_ports {seg[*]}]
# set_false_path -to [get_ports {an[*]}]

## Jalur sebelum synchronizer tombol (flip-flop pertama synchronizer).
## Ganti 'btn_sync_reg[0]' dengan nama register synchronizer Anda.
# set_false_path -to [get_cells {btn_sync_reg[0]}]

## ---- Multicycle path (alternatif untuk Tugas 3) ----
## Dipakai bila suatu jalur sengaja diberi >1 siklus clock, misalnya
## register yang hanya di-enable setiap N siklus (clock-enable / tick).
## Setup = 2 siklus, hold dikoreksi menjadi 1 siklus.
## Ganti <reg_sumber> dan <reg_tujuan> dengan nama register sebenarnya.
# set_multicycle_path 2 -setup -from [get_cells <reg_sumber>] -to [get_cells <reg_tujuan>]
# set_multicycle_path 1 -hold  -from [get_cells <reg_sumber>] -to [get_cells <reg_tujuan>]

## ---- Opsional: input/output delay untuk perangkat eksternal ----
# set_input_delay  -clock sys_clk_pin -max 2.000 [get_ports data_in]
# set_input_delay  -clock sys_clk_pin -min 0.500 [get_ports data_in]
# set_output_delay -clock sys_clk_pin -max 2.000 [get_ports data_out]
# set_output_delay -clock sys_clk_pin -min 0.000 [get_ports data_out]
