# MODUL 14 – OPTIMISASI QUERY, TRANSAKSI, DAN EVALUASI JENIS BASIS DATA

## 3.3 Perbandingan Optimisasi

| Indikator | Sebelum | Sesudah |
|---|---|---|
| **Query** | `EXPLAIN SELECT * FROM pendaftaran p JOIN mahasiswa m ON p.id_mahasiswa = m.id_mahasiswa JOIN program_bantuan pb ON p.id_program = pb.id_program WHERE p.status_pengajuan = 'Dalam Verifikasi';` | `EXPLAIN SELECT p.id_pendaftaran, m.nim, m.nama_mahasiswa, pb.nama_program, p.tanggal_daftar, p.status_pengajuan FROM pendaftaran p JOIN mahasiswa m ON p.id_mahasiswa = m.id_mahasiswa JOIN program_bantuan pb ON p.id_program = pb.id_program WHERE p.status_pengajuan = 'Dalam Verifikasi';` |
| **Access type** | - p: ALL<br>- m: eq_ref<br>- pb: eq_ref | - p: ref<br>- m: eq_ref<br>- pb: eq_ref |
| **Indeks digunakan** | - p: NULL<br>- m: PRIMARY<br>- pb: PRIMARY | - p: idx_pendaftaran_status<br>- m: PRIMARY<br>- pb: PRIMARY |
| **Estimasi rows** | - p: 3<br>- m: 1<br>- pb: 1 | - p: 1<br>- m: 1<br>- pb: 1 |
| **Extra** | - p: Using where<br>- m: NULL<br>- pb: NULL | - p: NULL<br>- m: NULL<br>- pb: NULL |
| **Waktu aktual (jika diuji)** | Tidak diuji | Tidak diuji |
| **Kesimpulan** | Tabel pendaftaran melakukan full table scan dan belum menggunakan indeks status pengajuan. | Indeks berhasil digunakan, access type berubah dari ALL menjadi ref, dan estimasi baris berkurang dari 3 menjadi 1. |

## 3.5 Analisis DBMS Tambahan

| Aspek | Hasil Analisis |
|---|---|
| **Workload yang ditangani** | MongoDB digunakan untuk menyimpan dan mengambil data pendaftaran bantuan mahasiswa dalam bentuk dokumen. Data mahasiswa, program bantuan, kategori, atribut khusus, dan berkas pendaftaran disimpan sebagai embedded document dan embedded array dalam collection `pendaftaran`. |
| **Keunggulan DBMS** | MongoDB memiliki struktur data fleksibel, mendukung embedded document dan array, serta memungkinkan data yang saling berkaitan diakses dalam satu dokumen tanpa banyak operasi JOIN. |
| **Keterbatasan DBMS** | MongoDB tidak menggunakan relasi dan foreign key seperti MySQL. Data yang disimpan secara embedded dapat mengalami duplikasi dan perlu disinkronkan apabila data sumber di MySQL berubah. |
| **Data yang tetap di MySQL** | Seluruh 6 tabel asli, yaitu `mahasiswa`, `pendaftaran`, `berkas_pendaftaran`, `program_bantuan`, `bantuan_objek`, dan `kategori`, tetap disimpan di MySQL sebagai database utama untuk menjaga relasi dan integritas data. |
| **Alasan pembagian data** | MySQL digunakan sebagai sumber data utama karena mendukung relasi antar tabel, foreign key, dan transaksi. MongoDB digunakan sebagai penyimpanan dokumen hasil migrasi agar data pendaftaran beserta informasi terkait dapat diakses dalam satu dokumen. |
