-- ============================================
-- Setup Database untuk REST API CRUD Siswa
-- ============================================

-- 1. Buat database
CREATE DATABASE IF NOT EXISTS db_sekolah;
USE db_sekolah;

-- 2. Buat tabel siswa
CREATE TABLE IF NOT EXISTS siswa (
  id       INT AUTO_INCREMENT PRIMARY KEY,
  nama     VARCHAR(100) NOT NULL,
  kelas    VARCHAR(50)  NOT NULL,
  nis      VARCHAR(40)  UNIQUE NOT NULL
);

-- 3. (Opsional) Masukkan data contoh
INSERT INTO siswa (nama, kelas, nis) VALUES
  ('Budi Santoso',   'X IPA 1',  '2024001'),
  ('Siti Rahayu',    'X IPA 2',  '2024002'),
  ('Ahmad Fauzi',    'XI IPS 1', '2024003');
