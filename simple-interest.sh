#!/bin/bash
# Skrip Bash untuk menghitung bunga sederhana

echo "--- Kalkulator Bunga Sederhana ---"

# Meminta input dari pengguna
echo -n "Masukkan uang pokok (Principal): "
read p

echo -n "Masukkan suku bunga per tahun dalam % (Rate): "
read r

echo -n "Masukkan periode waktu dalam tahun (Time): "
read t

# Melakukan kalkulasi rumus matematika
# Rumus: Bunga = (Pokok * Suku Bunga * Waktu) / 100
bunga=$(echo "scale=2; ($p * $r * $t) / 100" | bc -l 2>/dev/null || expr $p \* $r \* $t / 100)

echo "----------------------------------"
echo "Total Bunga Sederhana Anda adalah: $bunga"
