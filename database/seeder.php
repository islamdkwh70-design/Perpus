<?php
// database/seeder.php - simple seeder to generate dummy data (MySQL via PDO)
require_once __DIR__ . '/../config/database.php';

$pdo = $pdo; // from config

function randomFrom($arr) { return $arr[array_rand($arr)]; }

// Categories (20)
$categories = [];
for ($i=1;$i<=20;$i++) {
    $name = "Kategori $i";
    $stmt = $pdo->prepare("INSERT INTO kategori (nama, slug, keterangan) VALUES (?, ?, ?)");
    $stmt->execute([$name, 'kategori-'.$i, 'Keterangan '.$i]);
    $categories[] = $pdo->lastInsertId();
}

// Publishers (50)
$publishers = [];
for ($i=1;$i<=50;$i++) {
    $name = "Penerbit $i";
    $stmt = $pdo->prepare("INSERT INTO penerbit (nama, alamat, telp) VALUES (?, ?, ?)");
    $stmt->execute([$name, 'Alamat penerbit '.$i, '0812'.rand(100000,999999)]);
    $publishers[] = $pdo->lastInsertId();
}

// Racks (10)
$racks = [];
for ($i=1;$i<=10;$i++) {
    $stmt = $pdo->prepare("INSERT INTO rak (nama, lokasi) VALUES (?, ?)");
    $stmt->execute(['Rak '.$i, 'Lantai '.(int)(($i-1)/5)+1]);
    $racks[] = $pdo->lastInsertId();
}

// Books (500)
for ($i=1;$i<=500;$i++) {
    $isbn = '978-'.str_pad($i,9,'0',STR_PAD_LEFT);
    $judul = "Buku Contoh $i";
    $penulis = "Penulis " . randomFrom(['A','B','C','D','E']) . ' ' . rand(1,50);
    $penerbit_id = randomFrom($publishers);
    $tahun = rand(1990,2024);
    $kategori_id = randomFrom($categories);
    $rak_id = randomFrom($racks);
    $cover = null;
    $ebook = null;
    $deskripsi = "Deskripsi singkat untuk Buku Contoh $i";
    $kata_kunci = implode(', ', ["kata$i","contoh","buku"]);
    $jumlah = rand(1,10);
    $stok = $jumlah;
    $stmt = $pdo->prepare("INSERT INTO buku (isbn, judul, penulis, penerbit_id, tahun, kategori_id, rak_id, cover, ebook, deskripsi, kata_kunci, jumlah, stok) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
    $stmt->execute([$isbn, $judul, $penulis, $penerbit_id, $tahun, $kategori_id, $rak_id, $cover, $ebook, $deskripsi, $kata_kunci, $jumlah, $stok]);
}

// Students (100)
for ($i=1;$i<=100;$i++) {
    $nis = 'NIS'.str_pad($i,4,'0',STR_PAD_LEFT);
    $nama = 'Siswa '.$i;
    $kelas = 'X-A';
    $jk = (rand(0,1) ? 'L' : 'P');
    $alamat = 'Alamat siswa '.$i;
    $email = "siswa{$i}@example.local";
    $nohp = '08'.rand(100000000,999999999);
    $qr = null;
    $foto = null;
    $password = password_hash('password', PASSWORD_DEFAULT);
    $stmt = $pdo->prepare("INSERT INTO siswa (nis, nama, kelas, jenis_kelamin, alamat, email, no_hp, qr_code, foto, password) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
    $stmt->execute([$nis, $nama, $kelas, $jk, $alamat, $email, $nohp, $qr, $foto, $password]);
}

// Chatbot dataset (100 sample Q&A)
$examplesQ = [
    'Buku matematika ada?',
    'Buku AI tersedia?',
    'Cara meminjam buku?',
    'Berapa batas peminjaman?',
    'Buku pemrograman PHP?',
    'Bagaimana cara mengembalikan buku?',
    'Apakah ada denda?',
    'Bagaimana membuat akun?',
    'Jam operasional perpustakaan?',
    'Dimana letak rak pemrograman?'
];
for ($i=1;$i<=100;$i++) {
    $q = $examplesQ[array_rand($examplesQ)];
    $a = "Jawaban otomatis untuk: " . $q . " (contoh)";
    $stmt = $pdo->prepare("INSERT INTO chatbot_dataset (question, answer) VALUES (?, ?)");
    $stmt->execute([$q, $a]);
}

echo "Seeding selesai.\n";
