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
