<?php
$host = "localhost";
$user = "root";
$pass = ""; // Default Laragon biasanya kosong
$db   = "mobile_2310020013"; // Sesuaikan nama database Anda

$conn = mysqli_connect($host, $user, $pass, $db);

if (!$conn) {
    die("Koneksi gagal: " . mysqli_connect_error());
}
