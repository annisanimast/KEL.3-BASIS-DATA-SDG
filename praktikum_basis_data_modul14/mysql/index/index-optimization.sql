-- Membuat indeks komposit pada kolom status_pengajuan

CREATE INDEX idx_pendaftaran_status
ON pendaftaran(status_pengajuan);
