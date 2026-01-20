import 'dart:convert';
import 'package:http/http.dart' as http;
import 'produk_model.dart';

class ApiService {
  static const String baseUrl = "http://localhost/service2310020013";

  // Ambil Data Produk
  Future<List<Produk>> getProduk() async {
    final response = await http.get(Uri.parse("$baseUrl/get_produk.php"));
    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((item) => Produk.fromJson(item)).toList();
    }
    return [];
  }

  // Tambah Produk
  Future<bool> tambahProduk(String nama, int harga, int stok) async {
    final res = await http.post(
      Uri.parse("$baseUrl/tambah_produk.php"),
      body: {
        "nama_produk": nama,
        "harga": harga.toString(),
        "stok": stok.toString(),
      },
    );
    return res.statusCode == 200;
  }

  // Update Stok
  Future<bool> updateStok(String id, int stok) async {
    final res = await http.post(
      Uri.parse("$baseUrl/update_produk.php"),
      body: {"id_produk": id, "stok": stok.toString()},
    );
    return res.statusCode == 200;
  }

  // Hapus Produk
  Future<bool> hapusProduk(String id) async {
    final res = await http.post(
      Uri.parse("$baseUrl/hapus_produk.php"),
      body: {"id_produk": id},
    );
    return res.statusCode == 200;
  }

  // Tambah Transaksi (Beli)
  Future<bool> tambahTransaksi(String idProduk, int qty, int total) async {
    final res = await http.post(
      Uri.parse("$baseUrl/tambah_transaksi.php"),
      body: {
        "id_produk": idProduk,
        "qty": qty.toString(),
        "total_harga": total.toString(),
      },
    );
    return res.statusCode == 200;
  }

  // Ambil Riwayat
  Future<List<dynamic>> getRiwayatTransaksi() async {
    final res = await http.get(Uri.parse("$baseUrl/get_transaksi.php"));
    return res.statusCode == 200 ? json.decode(res.body) : [];
  }

  // --- INI FUNGSI YANG SERING BIKIN ERROR KALAU HILANG ---
  Future<bool> hapusTransaksi(String id) async {
    final res = await http.post(
      Uri.parse("$baseUrl/hapus_transaksi.php"),
      body: {"id_transaksi": id},
    );
    return res.statusCode == 200;
  }
}
