-- Query sebelum optimisasi

EXPLAIN
SELECT *
FROM pendaftaran p
JOIN mahasiswa m
    ON p.id_mahasiswa = m.id_mahasiswa
JOIN program_bantuan pb
    ON p.id_program = pb.id_program
WHERE p.status_pengajuan = 'Dalam Verifikasi';
