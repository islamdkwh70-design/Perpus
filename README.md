# SIPERPUS AI

Sistem Informasi Perpustakaan Berbasis Web

Studi kasus: SMA Negeri 1 Peukan Baro

Teknologi: PHP Native (MVC), MySQL, PDO, Composer, Bootstrap 5, JS, AJAX, SweetAlert2, Chart.js, DataTables, PHP-ML, Sastrawi

README ini berisi petunjuk instalasi awal.

Instalasi singkat:
1. Clone repo ke folder htdocs XAMPP.
2. Jalankan composer install.
3. Buat database MySQL (mis. siperpus_ai) dan import file database/siperpus_schema.sql.
4. Sesuaikan koneksi di file config/.env atau config/database.php.
5. Jalankan database/seeder.php dari command line (php database/seeder.php) untuk menghasilkan dummy data atau import SQL hasil seeder.
6. Akses http://localhost/perpus

Catatan: jalankan composer install untuk menginstal dependensi seperti sastrawi (stemmer), php-ml, phpoffice/phpspreadsheet.
