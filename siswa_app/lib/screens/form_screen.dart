import 'package:flutter/material.dart';
import '../models/siswa.dart';
import '../services/api_service.dart';

class FormScreen extends StatefulWidget {
  final Siswa? siswa; // null = mode tambah, ada data = mode edit

  const FormScreen({super.key, this.siswa});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey      = GlobalKey<FormState>();
  final _namaCtrl     = TextEditingController();
  final _kelasCtrl    = TextEditingController();
  final _nisCtrl      = TextEditingController();
  bool  _isLoading    = false;

  bool get _isEdit => widget.siswa != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _namaCtrl.text  = widget.siswa!.nama;
      _kelasCtrl.text = widget.siswa!.kelas;
      _nisCtrl.text   = widget.siswa!.nis;
    }
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _kelasCtrl.dispose();
    _nisCtrl.dispose();
    super.dispose();
  }

  // ── Simpan / Update data ─────────────────────────────────────
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final siswa = Siswa(
      nama  : _namaCtrl.text.trim(),
      kelas : _kelasCtrl.text.trim(),
      nis   : _nisCtrl.text.trim(),
    );

    try {
      bool success;
      if (_isEdit) {
        success = await ApiService.updateSiswa(widget.siswa!.id!, siswa);
      } else {
        success = await ApiService.addSiswa(siswa);
      }

      if (!mounted) return;
      setState(() => _isLoading = false);

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEdit
                ? 'Data berhasil diupdate!'
                : 'Data berhasil ditambahkan!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, true);
      } else {
        _showError(_isEdit ? 'Gagal mengupdate data' : 'Gagal menambah data');
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showError('Error: $e');
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }

  // ── Build UI ─────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        title: Text(
          _isEdit ? 'Edit Data Siswa' : 'Tambah Siswa',
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.indigo.shade100),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.indigo,
                      child: Icon(
                        _isEdit ? Icons.edit : Icons.person_add,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      _isEdit
                          ? 'Edit data: ${widget.siswa!.nama}'
                          : 'Masukkan data siswa baru',
                      style: TextStyle(
                          color: Colors.indigo.shade700,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Field Nama
              _buildLabel('Nama Lengkap', required: true),
              const SizedBox(height: 6),
              TextFormField(
                controller: _namaCtrl,
                decoration: _inputDeco(
                  hint   : 'Contoh: Budi Santoso',
                  icon   : Icons.person_outline,
                ),
                textCapitalization: TextCapitalization.words,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Nama tidak boleh kosong' : null,
              ),

              const SizedBox(height: 16),

              // Field Kelas
              _buildLabel('Kelas', required: true),
              const SizedBox(height: 6),
              TextFormField(
                controller: _kelasCtrl,
                decoration: _inputDeco(
                  hint : 'Contoh: X IPA 1',
                  icon : Icons.class_outlined,
                ),
                textCapitalization: TextCapitalization.characters,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Kelas tidak boleh kosong' : null,
              ),

              const SizedBox(height: 16),

              // Field NIS
              _buildLabel('NIS (Nomor Induk Siswa)', required: true),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nisCtrl,
                decoration: _inputDeco(
                  hint : 'Contoh: 2024001',
                  icon : Icons.badge_outlined,
                ),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'NIS tidak boleh kosong' : null,
              ),

              const SizedBox(height: 32),

              // Tombol Simpan / Update
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : Text(
                          _isEdit ? '  Update Data  ' : '  Simpan Data  ',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                ),
              ),

              const SizedBox(height: 12),

              // Tombol Batal
              SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.indigo),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(
                    'Batal',
                    style: TextStyle(
                        color: Colors.indigo,
                        fontSize: 16,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Helper Widget ─────────────────────────────────────────────
  Widget _buildLabel(String text, {bool required = false}) {
    return RichText(
      text: TextSpan(
        text: text,
        style: const TextStyle(
            fontWeight: FontWeight.w600, fontSize: 14, color: Colors.black87),
        children: required
            ? [
                const TextSpan(
                    text: ' *', style: TextStyle(color: Colors.red))
              ]
            : [],
      ),
    );
  }

  InputDecoration _inputDeco({required String hint, required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.indigo),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.indigo, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.red),
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    );
  }
}
