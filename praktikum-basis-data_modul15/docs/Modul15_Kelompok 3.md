# Modul Praktikum 15 — Proyek Perancangan Basis Data

## A. Lembar Kerja Praktikum

### 1. Identitas Proyek Kelompok

| Komponen | Keterangan |
|----------|------------|
| Nama Kelompok | Kelompok 3 |
| Anggota kelompok (NIM & Nama) | 1. 264311033_Akbar Putra Pratama<br>2. 264311036_Annisa Nimasturna M.<br>3. 264311052_Nazril Desta Adhanda |
| Objek & proses bisnis organisasi | Sistem Informasi Bantuan Terpadu Politeknik Negeri Madiun (SIBANTU PNM), untuk mengelola informasi program bantuan, pendaftaran mahasiswa, pengunggahan berkas persyaratan, dan verifikasi pengajuan |
| DBMS sumber | MySQL |
| DBMS tujuan migrasi | MongoDB |
| Tautan repositori Git | <https://github.com/annisanimast/KEL.3-BASISDATA-SDG> |

### 2. Pemetaan Proses Bisnis ke Struktur Database

| No | Proses Bisnis Utama | Tabel di MySQL (Jika Tetap) | Struktur / Koleksi di DBMS Tujuan |
|----|---------------------|-----------------------------|-----------------------------------|
| 1 | Pengelolaan program bantuan | program_bantuan, kategori, bantuan_objek | Embedded document program_bantuan (berisi kategori dan atribut_khusus) |
| 2 | Pendaftaran bantuan oleh mahasiswa | mahasiswa, pendaftaran | Collection pendaftaran dengan embedded document mahasiswa |
| 3 | Unggah berkas persyaratan | berkas_pendaftaran | Embedded array berkas[] |
| 4 | Verifikasi dan pembaruan status | pendaftaran, berkas_pendaftaran | Field status_pengajuan, catatan_verifikasi, berkas.status_verifikasi |

### 3. Bukti Unjuk Kerja CRUD pada DBMS Tujuan

#### SELECT

Perintah yang dijalankan:

```javascript
db.pendaftaran.findOne({_id: "P004"});
```

Hasil / kondisi data setelah eksekusi: Menampilkan satu dokumen pengajuan dengan ID P004 beserta data mahasiswa dan program bantuannya.

#### INSERT

Perintah yang dijalankan:

```javascript
db.pendaftaran.insertOne({
  _id: "P004",
  id_mahasiswa: "M004",
  id_program: "PB004",
  tanggal_daftar: new Date(),
  status_pengajuan: "Terkirim",
  catatan_verifikasi: null,
  tanggal_verifikasi: null,
  mahasiswa: {
    nim: "264311060",
    nama_mahasiswa: "Budi Santoso"
  },
  program_bantuan: {
    nama_program: "Bantuan Pendidikan Mahasiswa",
    kategori: {
      id_kategori: "K004",
      nama_kategori: "Bantuan Pendidikan"
    }
  },
  berkas: []
});
```

Hasil / kondisi data setelah eksekusi: Data pengajuan baru dengan ID P004 berhasil ditambahkan ke collection pendaftaran.

#### UPDATE

Perintah yang dijalankan:

```javascript
db.pendaftaran.updateOne(
  { _id: "P004" },
  {
    $set: {
      status_pengajuan: "Dalam Verifikasi"
    }
  }
);
```

Hasil / kondisi data setelah eksekusi: Status pengajuan P004 yang sebelumnya Terkirim berubah menjadi Dalam Verifikasi.

#### DELETE

Perintah yang dijalankan:

```javascript
db.pendaftaran.deleteOne({
  _id: "P004"
});
```

Hasil / kondisi data setelah eksekusi: Dokumen pengajuan dengan ID P004 berhasil dihapus dari collection pendaftaran.

## B. Pertanyaan Post-Test

1. Jelaskan keterkaitan antara proses bisnis organisasi yang Anda pilih dengan struktur database yang dibuat!
2. Apa perbedaan cara menjalankan SELECT, INSERT, UPDATE, dan DELETE antara MySQL dan DBMS tujuan kelompok Anda?
3. Kendala apa yang muncul saat mengimplementasikan rancangan ke DBMS tujuan dan bagaimana kelompok menyelesaikannya?

### Jawaban

1. Proses di SIBANTU PNM dimulai saat mahasiswa memilih program bantuan, mendaftar, lalu mengunggah berkas yang kemudian diverifikasi. Di MySQL data tersebut dipisah ke tabel mahasiswa, program_bantuan, pendaftaran, dan berkas_pendaftaran. Di MongoDB semuanya digabung dalam satu dokumen pendaftaran karena biasanya dibaca bersamaan.

2. MySQL memakai perintah SQL pada tabel, misalnya SELECT ... WHERE, INSERT INTO, UPDATE ... SET, dan DELETE FROM. MongoDB memakai method pada collection, yaitu findOne(), insertOne(), updateOne(), dan deleteOne(), dengan filter dan data berbentuk dokumen. Untuk mengambil data terkait, MySQL perlu JOIN, sedangkan di sini MongoDB cukup membaca satu dokumen.

3. Nama field status pada data uji CRUD lama (status) berbeda dengan data hasil migrasi (status_pengajuan), sehingga data baru tidak ikut tersaring. Query workload juga mencari status "Menunggu", padahal itu status berkas, bukan status pengajuan. Penyelesaiannya, nama field diseragamkan menjadi status_pengajuan dan filternya memakai nilai status pengajuan yang benar.

## C. Dokumentasi GIT

<https://github.com/annisanimast/KEL.3-BASIS-DATA-SDG/tree/main/praktikum-basisdata_modul15>
