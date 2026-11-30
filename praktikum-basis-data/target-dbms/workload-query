// Workload Query: Menampilkan data pendaftaran mahasiswa beserta informasi program bantuan, kategori, dan berkas
db.pendaftaran.find(
  { status_pengajuan: "Menunggu" },
  {
    _id: 1,
    id_mahasiswa: 1,
    "mahasiswa.nim": 1,
    "mahasiswa.nama_mahasiswa": 1,
    "program_bantuan.nama_program": 1,
    "program_bantuan.kategori.nama_kategori": 1,
    berkas: 1,
    status_pengajuan: 1
  }
).sort({ tanggal_daftar: -1 });



