<?php
header("Access-Control-Allow-Origin: *");
include "koneksi.php";

$id_produk = $_POST['id_produk'];
$qty = $_POST['qty'];
$total = $_POST['total_harga'];

// 1. Simpan Transaksi
$insert = mysqli_query($conn, "INSERT INTO transaksi (id_produk, qty, total_harga) VALUES ('$id_produk', '$qty', '$total')");

if ($insert) {
    // 2. KURANGI STOK di tabel produk berdasarkan id_produk
    mysqli_query($conn, "UPDATE produk SET stok = stok - $qty WHERE id_produk = '$id_produk'");
    echo json_encode(["status" => "berhasil"]);
} else {
    echo json_encode(["status" => "gagal"]);
}
