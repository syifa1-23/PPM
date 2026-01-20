import 'package:flutter/material.dart';
import 'api_service.dart';
import 'produk_model.dart';
import 'riwayat_page.dart';

void main() {
  runApp(
    const MaterialApp(home: App2310020013(), debugShowCheckedModeBanner: false),
  );
}

class App2310020013 extends StatefulWidget {
  const App2310020013({super.key});

  @override
  State<App2310020013> createState() => _App2310020013State();
}

class _App2310020013State extends State<App2310020013> {
  final ApiService apiService = ApiService();

  // 1. Kunci Utama: Gunakan List manual, JANGAN pakai FutureBuilder langsung di body
  List<Produk> listProduk = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _panggilData();
  }

  // 2. Fungsi Ambil Data dengan paksaan refresh
  Future<void> _panggilData() async {
    setState(() => isLoading = true);
    try {
      final data = await apiService.getProduk();
      setState(() {
        listProduk = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      print("Gagal ambil data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("App 2310020013"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _panggilData),
          IconButton(
            icon: const Icon(Icons.add_box),
            onPressed: () => _dialogTambah(),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RiwayatPage()),
            ),
          ),
        ],
      ),
      // 3. UI menggunakan List yang dikontrol oleh setState
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : listProduk.isEmpty
          ? const Center(child: Text("Data tidak ditemukan di database"))
          : RefreshIndicator(
              onRefresh: _panggilData,
              child: ListView.builder(
                itemCount: listProduk.length,
                itemBuilder: (context, i) {
                  final p = listProduk[i];
                  return ListTile(
                    key: ValueKey(
                      p.idProduk,
                    ), // Penting agar list tahu item mana yang berubah
                    title: Text(
                      p.namaProduk,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Harga: ${p.harga} | Stok: ${p.stok}"),
                    onLongPress: () => _menuAksi(p),
                    trailing: ElevatedButton(
                      onPressed: () => _dialogBeli(p),
                      child: const Text("Beli"),
                    ),
                  );
                },
              ),
            ),
    );
  }

  // --- SEMUA FUNGSI AKSI WAJIB MEMANGGIL _panggilData() DI AKHIR ---

  void _menuAksi(Produk p) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.edit, color: Colors.blue),
            title: const Text("Edit Stok"),
            onTap: () {
              Navigator.pop(context);
              _dialogEdit(p);
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete, color: Colors.red),
            title: const Text("Hapus Produk"),
            onTap: () {
              Navigator.pop(context);
              _dialogHapus(p);
            },
          ),
        ],
      ),
    );
  }

  void _dialogTambah() {
    final n = TextEditingController(),
        h = TextEditingController(),
        s = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Produk"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: n,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: h,
              decoration: const InputDecoration(labelText: "Harga"),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: s,
              decoration: const InputDecoration(labelText: "Stok"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (await apiService.tambahProduk(
                n.text,
                int.parse(h.text),
                int.parse(s.text),
              )) {
                Navigator.pop(context);
                _panggilData(); // Refresh list
              }
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }

  void _dialogEdit(Produk p) {
    final s = TextEditingController(text: p.stok.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Stok"),
        content: TextField(controller: s, keyboardType: TextInputType.number),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (await apiService.updateStok(p.idProduk, int.parse(s.text))) {
                Navigator.pop(context);
                _panggilData(); // Refresh list
              }
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  void _dialogHapus(Produk p) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Hapus Produk?"),
        content: Text("Yakin ingin menghapus ${p.namaProduk}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              if (await apiService.hapusProduk(p.idProduk)) {
                Navigator.pop(context);
                _panggilData(); // Refresh list
              }
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _dialogBeli(Produk p) {
    final q = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Beli Produk"),
        content: TextField(
          controller: q,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: "Jumlah"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () async {
              int qty = int.parse(q.text);
              if (await apiService.tambahTransaksi(
                p.idProduk,
                qty,
                qty * p.harga,
              )) {
                Navigator.pop(context);
                _panggilData(); // Refresh list
              }
            },
            child: const Text("Beli"),
          ),
        ],
      ),
    );
  }
}
