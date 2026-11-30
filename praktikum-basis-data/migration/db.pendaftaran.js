// Mengubah id_pendaftaran menjadi _id dan mengonversi tanggal_daftar menjadi ISODate

db.pendaftaran.aggregate([
  {
    $match: {
      type: "table",
      name: "pendaftaran"
    }
  },
  {
    $unwind: "$data"
  },
  {
    $replaceRoot: {
      newRoot: "$data"
    }
  },
  {
    $set: {
      _id: "$id_pendaftaran",
      tanggal_daftar: {
        $dateFromString: {
          dateString: "$tanggal_daftar",
          format: "%Y-%m-%d %H:%M:%S",
          timezone: "UTC"
        }
      }
    }
  },
  {
    $unset: "id_pendaftaran"
  },
  {
    $out: "pendaftaran_baru"
  }
]);
