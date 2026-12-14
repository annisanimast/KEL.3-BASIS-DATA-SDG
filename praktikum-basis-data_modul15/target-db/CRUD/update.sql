db.pendaftaran.updateOne(
    { _id: "P004" },
    {
        $set: {
            status_pengajuan: "Dalam Verifikasi"
        }
    }
);
