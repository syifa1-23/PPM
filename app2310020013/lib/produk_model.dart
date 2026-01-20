class Produk {
  final String idProduk;
  final String namaProduk;
  final int harga;
  final int stok;

  Produk({
    required this.idProduk,
    required this.namaProduk,
    required this.harga,
    required this.stok,
  });

  factory Produk.fromJson(Map<String, dynamic> json) {
    return Produk(
      idProduk: json['id_produk'].toString(),
      namaProduk: json['nama_produk'],
      harga: int.parse(json['harga'].toString()),
      stok: int.parse(json['stok'].toString()),
    );
  }
}
