-- SIPERPUS AI - Database schema (minimal)

CREATE DATABASE IF NOT EXISTS siperpus_ai DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE siperpus_ai;

-- users (super admin & admins)
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  name VARCHAR(150) NOT NULL,
  role ENUM('superadmin','admin') DEFAULT 'admin',
  email VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- siswa (anggota)
CREATE TABLE IF NOT EXISTS siswa (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nis VARCHAR(50) UNIQUE,
  nama VARCHAR(150),
  kelas VARCHAR(50),
  jenis_kelamin ENUM('L','P'),
  alamat TEXT,
  email VARCHAR(150),
  no_hp VARCHAR(30),
  qr_code VARCHAR(255),
  foto VARCHAR(255),
  password VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- kategori
CREATE TABLE IF NOT EXISTS kategori (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(150) NOT NULL,
  slug VARCHAR(150) UNIQUE,
  keterangan TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- penerbit
CREATE TABLE IF NOT EXISTS penerbit (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(150) NOT NULL,
  alamat TEXT,
  telp VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- rak
CREATE TABLE IF NOT EXISTS rak (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100),
  lokasi VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- buku
CREATE TABLE IF NOT EXISTS buku (
  id INT AUTO_INCREMENT PRIMARY KEY,
  isbn VARCHAR(50) UNIQUE,
  judul VARCHAR(255) NOT NULL,
  penulis VARCHAR(255),
  penerbit_id INT,
  tahun YEAR,
  kategori_id INT,
  rak_id INT,
  cover VARCHAR(255),
  ebook VARCHAR(255),
  deskripsi TEXT,
  kata_kunci TEXT,
  status ENUM('tersedia','dipinjam') DEFAULT 'tersedia',
  jumlah INT DEFAULT 1,
  stok INT DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (penerbit_id) REFERENCES penerbit(id) ON DELETE SET NULL,
  FOREIGN KEY (kategori_id) REFERENCES kategori(id) ON DELETE SET NULL,
  FOREIGN KEY (rak_id) REFERENCES rak(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- peminjaman
CREATE TABLE IF NOT EXISTS peminjaman (
  id INT AUTO_INCREMENT PRIMARY KEY,
  siswa_id INT,
  tanggal_pinjam DATE,
  tanggal_kembali DATE,
  deadline DATE,
  status ENUM('dipinjam','selesai','terlambat') DEFAULT 'dipinjam',
  total_denda DECIMAL(10,2) DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (siswa_id) REFERENCES siswa(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- detail_peminjaman
CREATE TABLE IF NOT EXISTS detail_peminjaman (
  id INT AUTO_INCREMENT PRIMARY KEY,
  peminjaman_id INT,
  buku_id INT,
  qty INT DEFAULT 1,
  status ENUM('dipinjam','dikembalikan') DEFAULT 'dipinjam',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (peminjaman_id) REFERENCES peminjaman(id) ON DELETE CASCADE,
  FOREIGN KEY (buku_id) REFERENCES buku(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- pengembalian
CREATE TABLE IF NOT EXISTS pengembalian (
  id INT AUTO_INCREMENT PRIMARY KEY,
  peminjaman_id INT,
  tanggal_pengembalian DATE,
  denda DECIMAL(10,2) DEFAULT 0,
  keterangan TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (peminjaman_id) REFERENCES peminjaman(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- chatbot dataset
CREATE TABLE IF NOT EXISTS chatbot_dataset (
  id INT AUTO_INCREMENT PRIMARY KEY,
  question TEXT,
  answer TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- keyword
CREATE TABLE IF NOT EXISTS keyword (
  id INT AUTO_INCREMENT PRIMARY KEY,
  kata VARCHAR(100),
  buku_id INT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (buku_id) REFERENCES buku(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- log & rekomendasi
CREATE TABLE IF NOT EXISTS log_aktivitas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  action VARCHAR(255),
  meta TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS rekomendasi (
  id INT AUTO_INCREMENT PRIMARY KEY,
  siswa_id INT,
  buku_id INT,
  skor FLOAT,
  alasan TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- sample admin user (username: admin, password: admin123) - password hash should be generated via PHP seeder
INSERT INTO users (username, password, name, role) VALUES ('admin', '$2y$10$EXAMPLEPLACEHOLDERHASH0000000000000000000000', 'Administrator', 'superadmin');
