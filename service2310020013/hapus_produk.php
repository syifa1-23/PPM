<?php

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");


include "koneksi.php";

$id = $_POST['id_produk'];

// Gunakan $conn sesuai file koneksi.php kamu
$query = mysqli_query($conn, "DELETE FROM produk WHERE id_produk = '$id'");

if ($query) {
    echo json_encode(["status" => "sukses"]);
} else {
    echo json_encode(["status" => "gagal"]);
}
