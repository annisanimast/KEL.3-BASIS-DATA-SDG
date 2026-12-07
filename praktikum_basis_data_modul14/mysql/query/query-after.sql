-- Query setelah optimisasi (pemilihan kolom spesifik & agregasi)

EXPLAIN
SELECT
    p.id_pendaftaran,
    m.nim,
    m.nama_mahasiswa,
    pb.nama_program,
    p.tanggal_daftar,
    p.status_pengajuan
FROM pendaftaran p
JOIN mahasiswa m
    ON p.id_mahasiswa = m.id_mahasiswa
JOIN program_bantuan pb
    ON p.id_program = pb.id_program
WHERE p.status_pengajuan = 'Dalam Verifikasi';
