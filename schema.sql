CREATE DATABASE IF NOT EXISTS db_inventaris_sekolah
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE db_inventaris_sekolah;

CREATE TABLE penanggung_jawab (
  nip_pj VARCHAR(18) PRIMARY KEY,
  nama_pj VARCHAR(100) NOT NULL
) ENGINE = InnoDB;

CREATE TABLE ruangan (
  no_ruangan VARCHAR(10) PRIMARY KEY,
  nama_ruang VARCHAR(100) NOT NULL,
  nip_pj VARCHAR(18) NULL,
  CONSTRAINT fk_ruangan_pj
    FOREIGN KEY (nip_pj) REFERENCES penanggung_jawab (nip_pj)
    ON UPDATE CASCADE
    ON DELETE SET NULL
) ENGINE = InnoDB;

CREATE TABLE barang (
  kode_barang VARCHAR(15) PRIMARY KEY,
  jenis VARCHAR(50) NOT NULL,
  nama_barang VARCHAR(100) NOT NULL,
  merk VARCHAR(100) NULL,
  satuan VARCHAR(20) NOT NULL DEFAULT 'Buah'
) ENGINE = InnoDB;

CREATE TABLE inventaris_ruangan (
  id_inventaris_ruangan INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  no_ruangan VARCHAR(10) NOT NULL,
  kode_barang VARCHAR(15) NOT NULL,
  tahun_pengadaan YEAR NULL,
  jumlah INT UNSIGNED NOT NULL DEFAULT 1,
  kondisi ENUM('Baik', 'Rusak') NOT NULL DEFAULT 'Baik',
  tanggal DATE NOT NULL,
  CONSTRAINT fk_inventaris_ruangan
    FOREIGN KEY (no_ruangan) REFERENCES ruangan (no_ruangan)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_inventaris_barang
    FOREIGN KEY (kode_barang) REFERENCES barang (kode_barang)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  INDEX idx_inventaris_ruangan (no_ruangan),
  INDEX idx_inventaris_barang (kode_barang),
  INDEX idx_inventaris_kondisi (kondisi)
) ENGINE = InnoDB;

CREATE TABLE mutasi (
  id_mutasi INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  id_inventaris_ruangan INT UNSIGNED NOT NULL,
  ruangan_asal VARCHAR(10) NOT NULL,
  ruangan_tujuan VARCHAR(10) NOT NULL,
  tanggal DATE NOT NULL,
  keterangan VARCHAR(255) NULL,
  CONSTRAINT fk_mutasi_inventaris
    FOREIGN KEY (id_inventaris_ruangan) REFERENCES inventaris_ruangan (id_inventaris_ruangan)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_mutasi_asal
    FOREIGN KEY (ruangan_asal) REFERENCES ruangan (no_ruangan)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,
  CONSTRAINT fk_mutasi_tujuan
    FOREIGN KEY (ruangan_tujuan) REFERENCES ruangan (no_ruangan)
    ON UPDATE CASCADE
    ON DELETE RESTRICT
) ENGINE = InnoDB;

CREATE TABLE users (
  id_user INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nama_user VARCHAR(100) NOT NULL,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  role ENUM('admin', 'petugas') NOT NULL DEFAULT 'petugas'
) ENGINE = InnoDB;
