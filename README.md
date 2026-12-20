# Optimasi Kinerja Pompa Sentrifugal

Repository ini berisi program MATLAB untuk melakukan optimasi kinerja pompa sentrifugal menggunakan dua metode, yaitu **Genetic Algorithm (GA)** dan **Nonlinear Programming (`fmincon`)**.

## Tujuan
Menentukan debit aliran (Q) dan kecepatan putaran pompa (N) yang menghasilkan daya listrik minimum dengan tetap memenuhi kendala kesetimbangan head dan efisiensi minimum pompa.

## Struktur File

| File | Deskripsi |
|---|---|
| `powerPump.m` | Fungsi objektif untuk menghitung daya listrik pompa. |
| `pumpConstraint.m` | Fungsi kendala optimasi, meliputi kesetimbangan head dan efisiensi minimum. |
| `optimasi_pompa_fmincon.m` | Program optimasi menggunakan metode `fmincon`. |
| `optimasi_pompa_ga.m` | Program optimasi menggunakan Genetic Algorithm. |

## Persyaratan
- MATLAB
- Optimization Toolbox
- Global Optimization Toolbox

## Cara Menjalankan
1. Unduh seluruh file MATLAB dari repository ini.
2. Simpan seluruh file dalam satu folder yang sama.
3. Buka folder tersebut melalui MATLAB.
4. Jalankan `optimasi_pompa_fmincon.m` untuk optimasi menggunakan `fmincon`.
5. Jalankan `optimasi_pompa_ga.m` untuk optimasi menggunakan Genetic Algorithm.

## Hasil Optimasi

Kedua metode menghasilkan solusi optimum yang sama:

| Parameter | Hasil |
|---|---:|
| Debit optimum (Q) | 0,015 m³/s |
| Kecepatan putaran (N) | 2.521,92 rpm |
| Head sistem | 19 m |
| Efisiensi pompa | 77,60% |
| Daya listrik minimum | 4,0376 kW |

## Keterangan
Program ini dikembangkan sebagai bagian dari Final Project mata kuliah Pemrosesan Sinyal dan Optimasi (PSO), dengan studi kasus optimasi kinerja pompa sentrifugal.
