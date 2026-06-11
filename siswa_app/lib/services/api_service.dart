import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/siswa.dart';

class ApiService {
  // ─────────────────────────────────────────────────────────────
  // Ganti sesuai perangkat yang dipakai:
  //   Android Emulator → http://10.0.2.2:3000
  //   iOS Simulator    → http://localhost:3000
  //   HP Fisik         → http://<IP-komputer-kamu>:3000
  // ─────────────────────────────────────────────────────────────
  static const String baseUrl = 'http://10.0.2.2:3000';

  static Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  // ── GET – Ambil semua siswa ──────────────────────────────────
  static Future<List<Siswa>> getSiswa() async {
    final response = await http
        .get(Uri.parse('$baseUrl/siswa'), headers: _headers)
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Siswa.fromJson(json)).toList();
    }
    throw Exception('Gagal mengambil data siswa (${response.statusCode})');
  }

  // ── POST – Tambah siswa baru ─────────────────────────────────
  static Future<bool> addSiswa(Siswa siswa) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/siswa'),
          headers: _headers,
          body: jsonEncode(siswa.toJson()),
        )
        .timeout(const Duration(seconds: 10));

    return response.statusCode == 200 || response.statusCode == 201;
  }

  // ── PUT – Update siswa ───────────────────────────────────────
  static Future<bool> updateSiswa(int id, Siswa siswa) async {
    final response = await http
        .put(
          Uri.parse('$baseUrl/siswa/$id'),
          headers: _headers,
          body: jsonEncode(siswa.toJson()),
        )
        .timeout(const Duration(seconds: 10));

    return response.statusCode == 200;
  }

  // ── DELETE – Hapus siswa ─────────────────────────────────────
  static Future<bool> deleteSiswa(int id) async {
    final response = await http
        .delete(Uri.parse('$baseUrl/siswa/$id'), headers: _headers)
        .timeout(const Duration(seconds: 10));

    return response.statusCode == 200;
  }
}
