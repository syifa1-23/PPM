<?php

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

include "koneksi.php";

$id = $_POST['id_transaksi'];
$query = mysqli_query($conn, "DELETE FROM transaksi WHERE id_transaksi = '$id'");

if ($query) echo json_encode(["status" => "berhasil"]);
