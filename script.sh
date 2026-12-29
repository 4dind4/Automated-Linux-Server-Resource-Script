#!/bin/bash

#mendefinisikan variabel nama lengkap
name="Adinda Tariska"

#mencetak kalimat sapaan menggunakan variabale nama
echo "Hello, my name is ${name}"
echo ""

#inisialisasi variabel penghitung untuk while
counter=1

#memulai perulangan while agar seluruh perintah berjalan sebanyak 3x
while [ $counter -le 3 ]
do
	#menampilkan penanda iterasi perulangan saat ini
	echo "Iterasi ke-$counter"

	#menampilkan ketererangan sebelum memeriksa ukuran memory
	echo "Ukuran memory pada sistem (megabytes):"
	#menjalankan perintah free -m untuk melihat memory dalam MB
	free -m
	#mencetak baris baru agar output terpisah rapi
	echo ""
	#memberikan jeda waktu 1 detik sebelum perintah sebelumnya
	sleep 1

	#menampilkan keterangan sebelum memeriksa disk dalam GB
	echo "Penggunaan ruang disk pada filesystem (gigabytes):"
	#menjalankan perintah df -BG untuk melihat penggunaan disk dalam GB
	df -BG
	#mencetak baris baru agar output terpisah
	echo ""
	#memberikan jeda waktu 1s sebelum perintah berikutnya
	sleep 1


	#menampilkan keterangan sebelum memeriksa kolom Filesystem dan Use% tanpa tmpfs
	echo "Penggunaan ruang disk (Filesystem dan Use%) tanpa tmpfs:"
	#menjalankan perintah df untuk menampilkan kolom source dan pcent serta mengecualikan tmpfs
	df -h --output=source,pcent -x tmpfs
	#mencetak baris baru agar output terpisah
	echo ""
	#memberikan jeda waktu 1s sebelum iterasi berikutnya
	sleep 1

	#menambahkan nilai counter sebesar 1 pada setiap akhir iterasi
	((counter++))
done
