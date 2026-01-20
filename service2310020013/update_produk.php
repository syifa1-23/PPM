<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
include "koneksi.php";

$id    = $_POST['id_produk'];
$stok  = $_POST['stok'];

// Gunakan $conn di sini
$query = mysqli_query($conn, "UPDATE produk SET stok='$stok' WHERE id_produk='$id'");

if ($query) {
    echo json_encode(["status" => "sukses"]);
} else {
    echo json_encode(["status" => "gagal", "error" => mysqli_error($conn)]);
}
