// Embedded Document (Tabel mahasiswa, program_bantuan, kategori, dan objek_bantuan)

// Embedded Document P001
db.pendaftaran.updateOne(
  { _id: "P001" },
  {
    $set: {
      mahasiswa: {
        nim: "264311033",
        nama_mahasiswa: "Akbar Putra Pratama"
      },
      program_bantuan: {
        nama_program: "Beasiswa Prestasi Akademik PNM",
        kategori: {
          id_kategori: "K001",
          nama_kategori: "Beasiswa Prestasi",
          deskripsi: "Bantuan untuk mahasiswa berprestasi"
        },
        tenggat_waktu: ISODate("2026-11-30T00:00:00Z"),
        spesifikasi: "{\"jenis\": \"Beasiswa Prestasi\", \"target\": \"Mahasiswa berprestasi\", \"kategori\": \"Akademik\", \"persyaratan\": [\"KTM\", \"Transkrip Nilai\"]}",
        atribut_khusus: {
          target: "Mahasiswa berprestasi",
          kategori: "Akademik",
          persyaratan: [
            "KTM",
            "Transkrip Nilai"
          ]
        }
      }
    }
  }
);

// Embedded Document P002
db.pendaftaran.updateOne(
  { _id: "P002" },
  {
    $set: {
      mahasiswa: {
        nim: "264311036",
        nama_mahasiswa: "Annisa Nimasturna"
      },
      program_bantuan: {
        nama_program: "Bantuan Biaya UKT Semester Genap",
        kategori: {
          id_kategori: "K002",
          nama_kategori: "Bantuan Pendidikan",
          deskripsi: "Bantuan untuk menunjang biaya pendidikan"
        },
        tenggat_waktu: ISODate("2026-12-15T00:00:00Z"),
        spesifikasi: "{\"jenis\": \"Bantuan Pendidikan\", \"target\": \"Mahasiswa yang membutuhkan bantuan biaya pendidikan\", \"periode\": \"Semester Genap\", \"persyaratan\": [\"KTM\", \"Kartu Keluarga\"]}",
        atribut_khusus: {
          target: "Mahasiswa yang membutuhkan bantuan biaya pendidikan",
          periode: "Semester Genap",
          persyaratan: [
            "KTM",
            "Kartu Keluarga"
          ]
        }
      }
    }
  }
);

// Embedded Document P003
db.pendaftaran.updateOne(
  { _id: "P003" },
  {
    $set: {
      mahasiswa: {
        nim: "264311052",
        nama_mahasiswa: "Nazril Desta"
      },
      program_bantuan: {
        nama_program: "Bantuan Biaya Hidup Mahasiswa",
        kategori: {
          id_kategori: "K003",
          nama_kategori: "Bantuan Ekonomi",
          deskripsi: "Bantuan untuk mahasiswa yang membutuhkan"
        },
        tenggat_waktu: ISODate("2026-12-20T00:00:00Z"),
        spesifikasi: "{\"jenis\": \"Bantuan Ekonomi\", \"target\": \"Mahasiswa dengan kondisi ekonomi kurang mampu\", \"prioritas\": \"Mahasiswa dengan kondisi ekonomi kurang mampu\", \"persyaratan\": [\"KTM\", \"Kartu Keluarga\", \"Surat Keterangan Penghasilan Orang Tua\", \"Surat Keterangan Tidak Mampu\"]}",
        atribut_khusus: {
          target: "Mahasiswa dengan kondisi ekonomi kurang mampu",
          prioritas: "Mahasiswa dengan kondisi ekonomi kurang mampu",
          persyaratan: [
            "KTM",
            "Kartu Keluarga",
            "Surat Keterangan Penghasilan Orang Tua",
            "Surat Keterangan Tidak Mampu"
          ]
        }
      }
    }
  }
);
