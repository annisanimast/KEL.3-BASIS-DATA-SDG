// Create
db.pendaftaran.insertOne({
  _id: "P004",
  id_mahasiswa: "M001",
  id_program: "PB001",
  tanggal_daftar: ISODate("2026-11-28"),
  status: "Terkirim",
  berkas: [
    {
      id_berkas: "B007",
      nama_berkas: "KTM",
      file_berkas: "ktm_mahasiswa.pdf",
      status_verifikasi: "Menunggu"
    }
  ]
});


//Read
db.pendaftaran.find({_id:"P004"});


//Update
db.pendaftaran.updateOne(
  { _id: "P004" },
  { $set: { status: "Dalam Verifikasi" } }
);


//Delete
db.pendaftaran.deleteOne({ _id: "P004" });
