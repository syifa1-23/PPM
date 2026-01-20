import 'package:flutter/material.dart';
import 'api_service.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  final ApiService apiService = ApiService();

  // Menggunakan Key yang sama dengan main.dart untuk memaksa refresh
  Key keyRiwayat = UniqueKey();

  void _refreshRiwayat() async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      keyRiwayat = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Transaksi"),
        backgroundColor: Colors.green,
      ),
      body: FutureBuilder<List<dynamic>>(
        key: keyRiwayat,
        future: apiService.getRiwayatTransaksi(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada transaksi"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, i) {
              var item = snapshot.data![i];
              return ListTile(
                leading: const Icon(Icons.shopping_cart, color: Colors.green),
                title: Text(item['nama_produk'] ?? "Produk"),
                subtitle: Text(
                  "Qty: ${item['qty']} | Total: Rp ${item['total_harga']}",
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () =>
                      _konfirmasiHapus(item['id_transaksi'].toString()),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _konfirmasiHapus(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Riwayat"),
        content: const Text("Yakin ingin menghapus catatan ini?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              if (await apiService.hapusTransaksi(id)) {
                Navigator.pop(context);
                _refreshRiwayat();
              }
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
