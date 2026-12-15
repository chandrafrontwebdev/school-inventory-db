USE db_inventaris_sekolah;

SELECT
  r.nama_ruang,
  b.jenis,
  b.nama_barang,
  i.tahun_pengadaan,
  i.jumlah,
  b.satuan,
  i.kondisi
FROM inventaris_ruangan i
JOIN ruangan r ON r.no_ruangan = i.no_ruangan
JOIN barang b ON b.kode_barang = i.kode_barang
ORDER BY r.nama_ruang, b.jenis, b.nama_barang;

SELECT
  r.nama_ruang,
  pj.nama_pj,
  COUNT(i.id_inventaris_ruangan) AS total_jenis_barang,
  SUM(i.jumlah) AS total_unit
FROM ruangan r
LEFT JOIN penanggung_jawab pj ON pj.nip_pj = r.nip_pj
LEFT JOIN inventaris_ruangan i ON i.no_ruangan = r.no_ruangan
GROUP BY r.no_ruangan, r.nama_ruang, pj.nama_pj
ORDER BY r.nama_ruang;

SELECT
  r.nama_ruang,
  b.nama_barang,
  i.tahun_pengadaan,
  i.jumlah
FROM inventaris_ruangan i
JOIN ruangan r ON r.no_ruangan = i.no_ruangan
JOIN barang b ON b.kode_barang = i.kode_barang
WHERE i.kondisi = 'Rusak'
ORDER BY r.nama_ruang, b.nama_barang;

SELECT
  b.jenis,
  SUM(i.jumlah) AS total_unit
FROM inventaris_ruangan i
JOIN barang b ON b.kode_barang = i.kode_barang
GROUP BY b.jenis
ORDER BY total_unit DESC;

SELECT
  b.nama_barang,
  r.nama_ruang,
  i.tahun_pengadaan,
  i.jumlah,
  i.kondisi
FROM inventaris_ruangan i
JOIN barang b ON b.kode_barang = i.kode_barang
JOIN ruangan r ON r.no_ruangan = i.no_ruangan
WHERE b.nama_barang LIKE '%Komputer%'
ORDER BY r.nama_ruang, i.tahun_pengadaan;

SELECT
  m.tanggal,
  b.nama_barang,
  ra.nama_ruang AS ruangan_asal,
  rt.nama_ruang AS ruangan_tujuan,
  m.keterangan
FROM mutasi m
JOIN inventaris_ruangan i ON i.id_inventaris_ruangan = m.id_inventaris_ruangan
JOIN barang b ON b.kode_barang = i.kode_barang
JOIN ruangan ra ON ra.no_ruangan = m.ruangan_asal
JOIN ruangan rt ON rt.no_ruangan = m.ruangan_tujuan
ORDER BY m.tanggal DESC;
