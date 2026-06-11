const express    = require('express');
const mysql      = require('mysql2');
const bodyParser = require('body-parser');
const cors       = require('cors');

const app = express();

// ─── Middleware ────────────────────────────────────────────────
app.use(cors());
app.use(bodyParser.json());
// app.use(bodyParser.urlencoded({ extended: false }));

// ─── Koneksi Database ──────────────────────────────────────────
const db = mysql.createConnection({
  host     : 'localhost',
  user     : 'root',        // sesuaikan username MySQL-mu
  password : '',             // sesuaikan password MySQL-mu
  database : 'db_sekolah',
});

db.connect((err) => {
  if (err) {
    console.error('Database tidak terhubung:', err);
    return;
  }
  console.log('Terhubung ke MySQL');
});

// ─── GET  – Ambil semua siswa ──────────────────────────────────
app.get('/siswa', (req, res) => {
  db.query('SELECT * FROM siswa', (err, results) => {
    if (err) return res.status(500).send(err);
    res.json(results);
  });
});

// ─── GET  – Ambil siswa by ID ──────────────────────────────────
app.get('/siswa/:id', (req, res) => {
  const { id } = req.params;
  db.query('SELECT * FROM siswa WHERE id = ?', [id], (err, results) => {
    if (err) return res.status(500).send(err);
    if (results.length === 0)
      return res.status(404).json({ message: 'Data tidak ditemukan' });
    res.json(results[0]);
  });
});

// ─── POST – Tambah siswa baru ─────────────────────────────────
app.post('/siswa', (req, res) => {
  const { nama, kelas, nis } = req.body;

  if (!nama || !kelas || !nis)
    return res.status(400).json({ message: 'nama, kelas, dan nis wajib diisi' });

  db.query(
    'INSERT INTO siswa (nama, kelas, nis) VALUES (?, ?, ?)',
    [nama, kelas, nis],
    (err, result) => {
      if (err)
        return res.status(500).json({ message: 'Gagal menambah data', error: err });
      res.status(201).json({ message: 'Data berhasil ditambahkan', id: result.insertId });
    }
  );
});

// ─── PUT  – Update siswa ──────────────────────────────────────
app.put('/siswa/:id', (req, res) => {
  const { id } = req.params;
  const { nama, kelas, nis } = req.body;

  db.query(
    'UPDATE siswa SET nama = ?, kelas = ?, nis = ? WHERE id = ?',
    [nama, kelas, nis, id],
    (err, result) => {
      if (err)
        return res.status(500).json({ message: 'Gagal mengupdate data', error: err });
      if (result.affectedRows === 0)
        return res.status(404).json({ message: 'Data tidak ditemukan' });
      res.json({ message: 'Data berhasil diupdate' });
    }
  );
});

// ─── DELETE – Hapus siswa ─────────────────────────────────────
app.delete('/siswa/:id', (req, res) => {
  const { id } = req.params;
  db.query('DELETE FROM siswa WHERE id = ?', [id], (err, result) => {
    if (err)
      return res.status(500).json({ message: 'Gagal menghapus data', error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Data tidak ditemukan' });
    res.json({ message: 'Data berhasil dihapus' });
  });
});

// ─── Jalankan Server ──────────────────────────────────────────
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`Server berjalan di port ${PORT}`);
});
