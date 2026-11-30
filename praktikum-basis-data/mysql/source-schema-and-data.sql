-- Tabel Mahasiswa --
CREATE TABLE mahasiswa (
    id_mahasiswa VARCHAR(10) PRIMARY KEY,
    nim VARCHAR(20) NOT NULL UNIQUE,
    nama_mahasiswa VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

-- Data Tabel Mahasiswa --
INSERT INTO mahasiswa 
(id_mahasiswa, nim, nama_mahasiswa)
VALUES 
('M001', '264311033', 'Akbar Putra Pratama'), 
('M002', '264311036', 'Annisa Nimasturna'),
('M003', '264311052', 'Nazril Desta');


-- Tabel Program Bantuan --
CREATE TABLE program_bantuan (
    id_program VARCHAR(10) PRIMARY KEY,
    nama_program VARCHAR(150) NOT NULL,
    kategori VARCHAR(50) NOT NULL,
    tenggat_waktu DATE NOT NULL,
    spesifikasi JSON NOT NULL
) ENGINE=InnoDB;

-- Data Tabel Program Bantuan --
INSERT INTO program_bantuan (
    id_program,
    nama_program,
    kategori,
    tenggat_waktu,
    spesifikasi
)
VALUES
(
    'PB001',
    'Beasiswa Prestasi Akademik PNM',
    'Beasiswa',
    '2026-11-30',
    '{
        "jenis": "Beasiswa Prestasi",
        "target": "Mahasiswa berprestasi",
        "kategori": "Akademik",
        "persyaratan": [
            "KTM",
            "Transkrip Nilai"
        ]
    }'
);

INSERT INTO program_bantuan (
    id_program,
    nama_program,
    kategori,
    tenggat_waktu,
    spesifikasi
)
VALUES
(
    'PB002',
    'Bantuan Biaya UKT Semester Genap',
    'Bantuan',
    '2026-12-15',
    '{
        "jenis": "Bantuan Pendidikan",
        "target": "Mahasiswa yang membutuhkan bantuan biaya pendidikan",
        "periode": "Semester Genap",
        "persyaratan": [
            "KTM",
            "Kartu Keluarga"
        ]
    }'
);

INSERT INTO program_bantuan (
    id_program,
    nama_program,
    kategori,
    tenggat_waktu,
    spesifikasi
)
VALUES 
(
    'PB003',
    'Bantuan Biaya Hidup Mahasiswa',
    'Bantuan Ekonomi',
    '2026-12-20',
    '{
        "jenis": "Bantuan Ekonomi",
        "target": "Mahasiswa dengan kondisi ekonomi kurang mampu",
        "persyaratan": [
            "KTM",
            "Kartu Keluarga",
            "Surat Keterangan Penghasilan Orang Tua",
            "Surat Keterangan Tidak Mampu"
        ],
        "prioritas": "Mahasiswa dengan kondisi ekonomi kurang mampu"
    }'
);

-- Tabel Pendaftaran --
CREATE TABLE pendaftaran (
    id_pendaftaran VARCHAR(10) PRIMARY KEY,
    id_mahasiswa VARCHAR(10) NOT NULL,
    id_program VARCHAR(10) NOT NULL,
    tanggal_daftar DATETIME,
    status_pengajuan VARCHAR(30) NOT NULL,
    catatan_verifikasi TEXT,
    tanggal_verifikasi DATETIME,

    CONSTRAINT fk_pendaftaran_mahasiswa
        FOREIGN KEY (id_mahasiswa)
        REFERENCES mahasiswa(id_mahasiswa)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_pendaftaran_program
        FOREIGN KEY (id_program)
        REFERENCES program_bantuan(id_program)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Data Tabel Pendaftaran --
INSERT INTO pendaftaran 
(id_pendaftaran, id_mahasiswa, id_program, tanggal_daftar, status_pengajuan)
VALUES 
('P001', 'M001', 'PB001', '2026-10-01', 'Diterima'), 
('P002', 'M002', 'PB001', '2026-10-02', 'Dalam Verifikasi'), 
('P003', 'M003', 'PB002', '2026-10-05', 'Terkirim');

-- Data Tabel Berkas Pendaftaraan --
INSERT INTO pendaftaran 
(id_pendaftaran, id_mahasiswa, id_program, tanggal_daftar, status_pengajuan)
VALUES 
('P001', 'M001', 'PB001', '2026-10-01', 'Diterima'), 
('P002', 'M002', 'PB001', '2026-10-02', 'Dalam Verifikasi'), 
('P003', 'M003', 'PB002', '2026-10-05', 'Terkirim');

-- Tabel Berkas Pendaftaran --
CREATE TABLE berkas_pendaftaran (
    id_berkas VARCHAR(10) PRIMARY KEY,
    id_pendaftaran VARCHAR(10) NOT NULL,
    nama_berkas VARCHAR(100) NOT NULL,
    file_berkas VARCHAR(255),
    tanggal_upload DATETIME,
    status_verifikasi VARCHAR(30) NOT NULL,

    CONSTRAINT fk_berkas_pendaftaran
        FOREIGN KEY (id_pendaftaran)
        REFERENCES pendaftaran(id_pendaftaran)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Data Tabel Berkas Pendaftaran --
INSERT INTO berkas_pendaftaran
(id_berkas, id_pendaftaran, nama_berkas, file_berkas, tanggal_upload, status_verifikasi)
VALUES
('B001', 'P001', 'Kartu Tanda Mahasiswa', 'ktm_akbar.pdf', '2026-10-01', 'Terverifikasi'),
('B002', 'P001', 'Kartu Keluarga', 'kk_akbar.pdf', '2026-10-01', 'Terverifikasi'),
('B003', 'P002', 'Kartu Tanda Mahasiswa', 'ktm_annisa.pdf', '2026-10-02', 'Menunggu'),
('B004', 'P002', 'Kartu Keluarga', 'kk_annisa.pdf', '2026-10-02', 'Menunggu'),
('B005', 'P003', 'Kartu Tanda Mahasiswa', 'ktm_nazril.pdf', '2026-10-05', 'Menunggu'),
('B006', 'P003', 'Kartu Keluarga', 'kk_nazril.pdf', '2026-10-05', 'Menunggu');

-- Tabel Kategori --
CREATE TABLE kategori (
    id_kategori VARCHAR(10) PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL,
    deskripsi TEXT
) ENGINE=InnoDB;

-- Data Tabel Kategori --
INSERT INTO kategori (id_kategori, nama_kategori, deskripsi)
VALUES
('K001', 'Beasiswa Prestasi', 'Bantuan untuk mahasiswa berprestasi'),
('K002', 'Bantuan Ekonomi', 'Bantuan untuk mahasiswa yang membutuhkan'),
('K003', 'Bantuan Pendidikan', 'Bantuan untuk menunjang biaya pendidikan');

-- Tabel Objek Bantuan --
CREATE TABLE bantuan_objek (
    id_bantuan VARCHAR(10) PRIMARY KEY,
    nama_bantuan VARCHAR(150) NOT NULL,
    jenis_bantuan VARCHAR(50) NOT NULL,
    tenggat_waktu DATE NOT NULL,
    atribut_khusus JSON NOT NULL
) ENGINE=InnoDB;

-- Data Tabel Objek Bantuan --
INSERT INTO bantuan_objek
(id_bantuan, nama_bantuan, jenis_bantuan, tenggat_waktu, atribut_khusus)
VALUES
('PB001', 'Beasiswa Prestasi Akademik PNM', 'Beasiswa Prestasi', '2026-11-30',
 '{"target": "Mahasiswa berprestasi", "kategori": "Akademik",
   "persyaratan": ["KTM", "Transkrip Nilai"]}'),

('PB002', 'Bantuan Biaya UKT Semester Genap', 'Bantuan Pendidikan', '2026-12-15',
 '{"target": "Mahasiswa yang membutuhkan bantuan biaya pendidikan",
   "periode": "Semester Genap",
   "persyaratan": ["KTM", "Kartu Keluarga"]}'),

('PB003', 'Bantuan Biaya Hidup Mahasiswa', 'Bantuan Ekonomi', '2026-12-20',
 '{"target": "Mahasiswa dengan kondisi ekonomi kurang mampu",
   "prioritas": "Mahasiswa dengan kondisi ekonomi kurang mampu",
   "persyaratan": ["KTM", "Kartu Keluarga", "Surat Keterangan Penghasilan Orang Tua", "Surat Keterangan Tidak Mampu"]}');
