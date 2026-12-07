-- 1. Transaksi berhasil (UPDATE + COMMIT)

START TRANSACTION;

UPDATE pendaftaran
SET status_pengajuan = 'Diterima'
WHERE id_pendaftaran = 'P003';

SELECT id_pendaftaran, id_mahasiswa, status_pengajuan
FROM pendaftaran
WHERE id_pendaftaran = 'P003';

COMMIT;

SELECT id_pendaftaran, id_mahasiswa, status_pengajuan
FROM pendaftaran
WHERE id_pendaftaran = 'P003';

-- 2. Transaksi dibatalkan (UPDATE + ROLLBACK)

START TRANSACTION;

UPDATE pendaftaran
SET status_pengajuan = 'Ditolak'
WHERE id_pendaftaran = 'P003';

SELECT id_pendaftaran, id_mahasiswa, status_pengajuan
FROM pendaftaran
WHERE id_pendaftaran = 'P003';

ROLLBACK;

SELECT id_pendaftaran, id_mahasiswa, status_pengajuan
FROM pendaftaran
WHERE id_pendaftaran = 'P003';

-- 3. Beberapa operasi dalam satu transaksi + COMMIT

START TRANSACTION;

UPDATE pendaftaran
SET status_pengajuan = 'Diterima'
WHERE id_pendaftaran = 'P003';

UPDATE pendaftaran
SET catatan_verifikasi = 'Dokumen telah diverifikasi'
WHERE id_pendaftaran = 'P003';

SELECT id_pendaftaran, status_pengajuan, catatan_verifikasi
FROM pendaftaran
WHERE id_pendaftaran = 'P003';

COMMIT;

SELECT id_pendaftaran, status_pengajuan, catatan_verifikasi
FROM pendaftaran
WHERE id_pendaftaran = 'P003';
