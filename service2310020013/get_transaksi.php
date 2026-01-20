<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
include "koneksi.php";

// Menggunakan JOIN untuk mengambil nama produk dari tabel produk
$sql = "SELECT transaksi.id_transaksi, produk.nama_produk, transaksi.qty, transaksi.total_harga 
        FROM transaksi 
        JOIN produk ON transaksi.id_produk = produk.id_produk 
        ORDER BY transaksi.id_transaksi DESC";

$query = mysqli_query($conn, $sql);
$data = array();

while ($row = mysqli_fetch_assoc($query)) {
    $data[] = $row;
}

echo json_encode($data);
