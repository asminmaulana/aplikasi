-- Database: db_absensi

CREATE DATABASE IF NOT EXISTS db_absensi;
USE db_absensi;

-- TABEL ADMIN
CREATE TABLE admin (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    foto VARCHAR(100) DEFAULT 'default.png'
);

INSERT INTO admin (username, password) VALUES ('admin', '123');

-- TABEL SISWA
CREATE TABLE siswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100),
    username VARCHAR(50),
    password VARCHAR(50),
    kelas VARCHAR(20),
    foto VARCHAR(100) DEFAULT 'default_siswa.png'
);

-- TABEL ABSENSI
CREATE TABLE absensi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT,
    tanggal DATE,
    mapel VARCHAR(100),
    status ENUM('Hadir', 'Izin', 'Sakit', 'Alpha', 'Pulang'),
    FOREIGN KEY (id_siswa) REFERENCES siswa(id)
);

-- TABEL PENUGASAN
CREATE TABLE penugasan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    judul VARCHAR(255),
    mapel VARCHAR(100),
    deadline DATE
);

-- TABEL PENGUMPULAN TUGAS SISWA
CREATE TABLE tugas_siswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT,
    id_tugas INT,
    file_tugas VARCHAR(255),
    nilai INT DEFAULT 0,
    status VARCHAR(50) DEFAULT 'Belum Dinilai',
    FOREIGN KEY (id_siswa) REFERENCES siswa(id),
    FOREIGN KEY (id_tugas) REFERENCES penugasan(id)
);

-- TABEL BANK SOAL ULANGAN
CREATE TABLE soal_ulangan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mapel VARCHAR(100),
    pertanyaan TEXT,
    pilihan_a TEXT,
    pilihan_b TEXT,
    pilihan_c TEXT,
    pilihan_d TEXT,
    pilihan_e TEXT,
    jawaban CHAR(1),
    skor INT DEFAULT 10
);

-- TABEL JAWABAN SISWA
CREATE TABLE jawaban_siswa (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT,
    id_soal INT,
    jawaban CHAR(1),
    benar BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (id_siswa) REFERENCES siswa(id),
    FOREIGN KEY (id_soal) REFERENCES soal_ulangan(id)
);

-- TABEL NILAI ULANGAN
CREATE TABLE nilai_ulangan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_siswa INT,
    total_nilai INT DEFAULT 0,
    FOREIGN KEY (id_siswa) REFERENCES siswa(id)
);
