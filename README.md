# Linux Server Resource Monitoring Script
Shell script berbasis Bash ini ditujukan untuk memantau penggunaan memori dan ruang penyimpanan disk pada server Linux secara berkala.

## Fitur Utama
- **Pemantauan Memori:** Menampilkan kapasitas dan penggunaan RAM/Swap dalam satuan Megabytes (`MB`).
- **Pemantauan Kapasitas Disk:** Menampilkan penggunaan ruang penyimpanan pada seluruh *filesystem* dalam satuan Gigabytes (`GB`).
- **Ringkasan Persentase Disk:** Menampilkan kolom `Filesystem` dan `Use%` tanpa menyertakan `tmpfs` untuk memudahkan pembacaan cepat.
- **Eksekusi Berulang:** Menggunakan perulangan `while` sebanyak 3 iterasi dengan jeda 1 detik antar perintah.

## Struktur Berkas
- `script.sh` : Berkas utama Bash script.
- `history.txt` : Log riwayat perintah terminal selama proses pengembangan dan pengujian.

## Cara Menjalankan
1. Berikan izin eksekusi pada berkas script:
   ```bash
   chmod +x script.sh
