USE db_inventaris_sekolah;

INSERT INTO penanggung_jawab (nip_pj, nama_pj) VALUES
  ('PJ001', 'Penanggung Jawab Ruang Kepala Sekolah'),
  ('PJ002', 'Penanggung Jawab Ruang Tata Usaha'),
  ('PJ003', 'Penanggung Jawab Ruang Majelis Guru');

INSERT INTO ruangan (no_ruangan, nama_ruang, nip_pj) VALUES
  ('R001', 'Kepala Sekolah', 'PJ001'),
  ('R002', 'Tata Usaha', 'PJ002'),
  ('R003', 'Majelis Guru', 'PJ003');

INSERT INTO barang (kode_barang, jenis, nama_barang, merk, satuan) VALUES
  ('BRG001', 'Perabot', 'Lemari File', NULL, 'Buah'),
  ('BRG002', 'Perabot', 'Meja Tamu', NULL, 'Buah'),
  ('BRG003', 'Perabot', 'Kursi Tamu', NULL, 'Buah'),
  ('BRG004', 'Perabot', 'Meja Rapat', NULL, 'Buah'),
  ('BRG005', 'Perabot', 'Kursi Rapat', NULL, 'Buah'),
  ('BRG006', 'Perabot', 'Meja Kerja', NULL, 'Buah'),
  ('BRG007', 'Elektronik', 'WiFi Router', NULL, 'Unit'),
  ('BRG008', 'Elektronik', 'AC', NULL, 'Unit'),
  ('BRG009', 'Elektronik', 'Proyektor', NULL, 'Unit'),
  ('BRG010', 'Elektronik', 'Komputer', NULL, 'Unit'),
  ('BRG011', 'Elektronik', 'Printer', NULL, 'Unit'),
  ('BRG012', 'Elektronik', 'Kipas Angin', NULL, 'Unit'),
  ('BRG013', 'Perlengkapan', 'Kulkas', NULL, 'Unit'),
  ('BRG014', 'Perlengkapan', 'Bunga Meja', NULL, 'Buah'),
  ('BRG015', 'Perabot', 'Lemari Arsip', NULL, 'Buah'),
  ('BRG016', 'Perabot', 'Kursi Kerja', NULL, 'Buah'),
  ('BRG017', 'Perabot', 'Meja Guru', NULL, 'Buah'),
  ('BRG018', 'Perabot', 'Kursi', NULL, 'Buah'),
  ('BRG019', 'Elektronik', 'Speaker Aktif', NULL, 'Unit'),
  ('BRG020', 'Elektronik', 'Sound System', NULL, 'Unit');

INSERT INTO inventaris_ruangan (no_ruangan, kode_barang, tahun_pengadaan, jumlah, kondisi, tanggal) VALUES
  ('R001', 'BRG001', 2023, 4, 'Baik', '2023-07-17'),
  ('R001', 'BRG002', 2023, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG003', 2023, 4, 'Baik', '2023-07-17'),
  ('R001', 'BRG004', 2023, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG005', 2023, 20, 'Baik', '2023-07-17'),
  ('R001', 'BRG006', 2023, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG007', 2022, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG008', 2023, 2, 'Baik', '2023-07-17'),
  ('R001', 'BRG009', 2020, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG010', 2023, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG013', 2020, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG014', 2023, 5, 'Baik', '2023-07-17'),
  ('R001', 'BRG019', 2022, 1, 'Baik', '2023-07-17'),
  ('R001', 'BRG020', 2021, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG015', 2007, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG015', 2016, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG015', 2018, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG002', 2020, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG003', 2020, 2, 'Baik', '2023-07-17'),
  ('R002', 'BRG006', 2023, 10, 'Baik', '2023-07-17'),
  ('R002', 'BRG016', 2020, 10, 'Baik', '2023-07-17'),
  ('R002', 'BRG010', 2021, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG010', 2019, 2, 'Baik', '2023-07-17'),
  ('R002', 'BRG011', 2019, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG011', 2021, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG011', 2022, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG012', 2021, 1, 'Baik', '2023-07-17'),
  ('R002', 'BRG008', 2024, 2, 'Baik', '2023-07-17'),
  ('R003', 'BRG012', 2023, 4, 'Baik', '2023-07-17'),
  ('R003', 'BRG009', 2023, 1, 'Baik', '2023-07-17'),
  ('R003', 'BRG017', 2023, 40, 'Baik', '2023-07-17'),
  ('R003', 'BRG018', 2023, 40, 'Baik', '2023-07-17'),
  ('R003', 'BRG007', 2023, 1, 'Baik', '2023-07-17');
