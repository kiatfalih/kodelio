-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Des 2026 pada 19.43
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kodelio`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `achievements`
--

CREATE TABLE `achievements` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `icon` varchar(40) DEFAULT 'bi-trophy',
  `xp_bonus` smallint(5) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `achievements`
--

INSERT INTO `achievements` (`id`, `code`, `name`, `description`, `icon`, `xp_bonus`) VALUES
(1, 'first_step', 'First Step', 'Menyelesaikan step pertama', 'bi-flag', 10),
(2, 'html_explorer', 'HTML Explorer', 'Menyelesaikan seluruh materi HTML', 'bi-code-slash', 50),
(3, 'css_designer', 'CSS Designer', 'Menyelesaikan seluruh materi CSS', 'bi-palette', 50),
(4, 'js_starter', 'JavaScript Starter', 'Menyelesaikan seluruh materi JavaScript', 'bi-lightning-charge', 50),
(5, 'perfect_quiz', 'Perfect Quiz', 'Nilai sempurna pada final quiz', 'bi-stars', 30),
(6, 'consistent_learner', 'Consistent Learner', 'Belajar 7 hari berturut-turut', 'bi-fire', 40);

-- --------------------------------------------------------

--
-- Struktur dari tabel `answers`
--

CREATE TABLE `answers` (
  `id` int(10) UNSIGNED NOT NULL,
  `question_id` int(10) UNSIGNED NOT NULL,
  `answer_text` text NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `feedback` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `answers`
--

INSERT INTO `answers` (`id`, `question_id`, `answer_text`, `is_correct`, `feedback`) VALUES
(1, 1, '<p>', 1, NULL),
(2, 1, '</p>', 0, '</p> adalah tag penutup, bukan tag pembuka.'),
(3, 1, '<para>', 0, 'Tag <para> tidak ada di HTML.'),
(4, 1, '<paragraph>', 0, 'HTML memakai singkatan <p>, bukan <paragraph>.'),
(5, 2, '1', 0, 'Ada dua element <p>, bukan satu.'),
(6, 2, '2', 1, NULL),
(7, 2, '3', 0, 'Hanya ada dua pasang <p>.'),
(8, 2, '0', 0, 'Teks di dalam <p> tetap tampil.'),
(9, 3, '<h1>', 1, NULL),
(10, 3, '<h6>', 0, '<h6> adalah heading terkecil.'),
(11, 3, '<head>', 0, '<head> bukan heading, melainkan wadah informasi halaman.'),
(12, 3, '<big>', 0, '<big> bukan tag heading dan sudah usang.'),
(13, 8, 'HyperText Markup Language', 1, NULL),
(14, 8, 'High Tech Modern Language', 0, 'Itu bukan kepanjangan HTML.'),
(15, 8, 'HyperTool Making Logic', 0, 'Itu bukan kepanjangan HTML.'),
(16, 8, 'Home Text Markup Level', 0, 'Itu bukan kepanjangan HTML.'),
(17, 9, 'Menentukan judul di tab browser', 1, NULL),
(18, 9, 'Membuat heading terbesar di halaman', 0, 'Itu fungsi <h1>, bukan <title>.'),
(19, 9, 'Membuat paragraf', 0, 'Paragraf dibuat dengan <p>.'),
(20, 9, 'Menambah gambar', 0, 'Gambar memakai <img>.'),
(21, 10, '<p>', 1, NULL),
(22, 10, '<h1>', 0, '<h1> untuk heading.'),
(23, 10, '<body>', 0, '<body> membungkus seluruh isi halaman.'),
(24, 10, '<html>', 0, '<html> adalah element akar dokumen.'),
(25, 11, 'Element', 1, NULL),
(26, 11, 'Atribut', 0, 'Atribut adalah informasi tambahan di dalam tag pembuka.'),
(27, 11, 'Komentar', 0, 'Komentar adalah catatan yang tidak tampil di halaman.'),
(28, 11, 'Selector', 0, 'Selector adalah istilah CSS.'),
(29, 12, '<body>', 1, NULL),
(30, 12, '<head>', 0, '<head> berisi informasi halaman, bukan isi yang tampil.'),
(31, 12, '<title>', 0, '<title> hanya judul di tab browser.'),
(32, 12, '<!DOCTYPE>', 0, '<!DOCTYPE> hanya menyatakan jenis dokumen.'),
(33, 13, 'strong', 0, 'strong digunakan untuk menandai teks penting.'),
(34, 13, 'p', 0, 'p digunakan untuk paragraf.'),
(35, 13, 'h6', 0, 'h6 merupakan heading tingkat keenam.'),
(36, 13, 'h1', 1, 'Benar! h1 adalah heading tingkat pertama.'),
(37, 14, 'em', 0, 'em digunakan untuk memberikan penekanan.'),
(38, 14, 'mark', 0, 'mark digunakan untuk menyorot teks.'),
(39, 14, 'h1', 0, 'h1 digunakan untuk heading.'),
(40, 14, 'p', 1, 'Benar! p digunakan untuk membuat paragraf.'),
(41, 15, 'Membuat tautan', 0, 'strong bukan tag untuk tautan.'),
(42, 15, 'Membuat gambar', 0, 'strong bukan tag untuk gambar.'),
(43, 15, 'Membuat tabel', 0, 'strong bukan tag untuk membuat tabel.'),
(44, 15, 'Menandai teks yang penting', 1, 'Benar! strong menandakan teks penting.'),
(45, 16, 'h2', 0, 'h2 digunakan untuk heading.'),
(46, 16, 'small', 0, 'small digunakan untuk memperkecil teks.'),
(47, 16, 'mark', 0, 'mark digunakan untuk menyorot teks.'),
(48, 16, 'em', 1, 'Benar! em memberikan penekanan pada teks.'),
(49, 17, 'Membuat teks menjadi tautan', 0, 'a digunakan untuk membuat tautan.'),
(50, 17, 'Membuat heading', 0, 'h1 sampai h6 digunakan untuk heading.'),
(51, 17, 'Membuat paragraf', 0, 'p digunakan untuk paragraf.'),
(52, 17, 'Menyorot atau menandai teks', 1, 'Benar! mark digunakan untuk menyorot teks.'),
(53, 18, 'h1', 0, 'h1 merupakan heading.'),
(54, 18, 'mark', 0, 'mark menyorot teks.'),
(55, 18, 'strong', 0, 'strong menandai teks penting.'),
(56, 18, 'small', 1, 'Benar! small membuat teks berukuran lebih kecil.'),
(57, 19, 'b membuat tautan dan strong membuat paragraf', 0, 'b dan strong bukan tag tautan maupun paragraf.'),
(58, 19, 'Tidak ada tag strong dalam HTML', 0, 'strong merupakan tag HTML yang valid.'),
(59, 19, 'Strong membuat gambar dan b membuat tabel', 0, 'Kedua tag tersebut bukan untuk gambar maupun tabel.'),
(60, 19, 'Strong menandai kepentingan teks, sedangkan b hanya memberikan tampilan tebal', 1, 'Benar! strong memiliki makna semantik, sedangkan b umumnya hanya untuk tampilan.'),
(64, 20, 'Membuat formulir', 0, 'Formulir menggunakan tag form.'),
(65, 20, 'Membuat tabel', 0, 'Tabel menggunakan tag table.'),
(66, 20, 'Membuat gambar', 0, 'Tag gambar menggunakan img.'),
(67, 20, 'Membuat heading atau judul', 1, 'Benar! h1 sampai h6 digunakan untuk heading.'),
(68, 21, 'Menyorot teks', 0, 'mark digunakan untuk menyorot teks.'),
(69, 21, 'Membuat tautan', 0, 'Tautan menggunakan tag a.'),
(70, 21, 'Membuat heading', 0, 'Heading menggunakan h1 sampai h6.'),
(71, 21, 'Membuat paragraf teks', 1, 'Benar! p digunakan untuk membuat paragraf.'),
(72, 22, 'Keduanya tidak dapat digunakan dalam HTML', 0, 'b dan strong merupakan tag HTML yang valid.'),
(73, 22, 'b membuat paragraf dan strong membuat tautan', 0, 'Kedua tag tersebut bukan untuk paragraf maupun tautan.'),
(74, 22, 'b digunakan untuk tabel dan strong digunakan untuk gambar', 0, 'Kedua tag tersebut bukan untuk tabel maupun gambar.'),
(75, 22, 'b memberikan tampilan tebal, sedangkan strong menunjukkan bahwa teks memiliki kepentingan secara semantik', 1, 'Benar! strong memiliki makna semantik, sedangkan b umumnya hanya menampilkan teks tebal.'),
(76, 23, 'Membuat heading', 0, 'Heading menggunakan h1 sampai h6.'),
(77, 23, 'Membuat gambar', 0, 'Gambar menggunakan tag img.'),
(78, 23, 'Membuat tabel', 0, 'Tabel menggunakan tag table.'),
(79, 23, 'Memberikan penekanan pada teks', 1, 'Benar! em digunakan untuk memberikan penekanan.'),
(80, 24, 'Menggunakan tag table', 0, 'table digunakan untuk membuat tabel.'),
(81, 24, 'Menggunakan tag p', 0, 'p digunakan untuk paragraf.'),
(82, 24, 'Menggunakan tag h1', 0, 'h1 digunakan untuk heading.'),
(83, 24, 'Menggunakan tag mark', 1, 'Benar! mark digunakan untuk menyorot teks.'),
(95, 25, 'h1', 0, 'h1 digunakan untuk heading.'),
(96, 25, 'p', 0, 'p digunakan untuk paragraf.'),
(97, 25, 'img', 0, 'img digunakan untuk menampilkan gambar.'),
(98, 25, 'a', 1, 'Benar! a digunakan untuk membuat tautan.'),
(99, 26, 'Membuat paragraf', 0, 'p digunakan untuk membuat paragraf.'),
(100, 26, 'Mengubah warna teks', 0, 'Warna teks dapat diatur melalui CSS.'),
(101, 26, 'Menentukan ukuran gambar', 0, 'Ukuran gambar dapat diatur melalui width atau CSS.'),
(102, 26, 'Menentukan alamat tujuan tautan', 1, 'Benar! href menentukan alamat tujuan tautan.'),
(103, 27, 'Membuat teks menjadi tebal', 0, 'strong atau b digunakan untuk teks tebal.'),
(104, 27, 'Menampilkan gambar', 0, 'img digunakan untuk menampilkan gambar.'),
(105, 27, 'Menghapus tautan', 0, 'target blank tidak menghapus tautan.'),
(106, 27, 'Membuka tautan di tab baru', 1, 'Benar! target blank membuka tautan di tab baru.'),
(107, 28, 'Membuat paragraf baru', 0, 'p digunakan untuk membuat paragraf.'),
(108, 28, 'Menghapus alamat tujuan', 0, 'rel tidak menghapus alamat tujuan.'),
(109, 28, 'Mengubah tautan menjadi gambar', 0, 'rel bukan untuk mengubah tautan menjadi gambar.'),
(110, 28, 'Membantu menjaga keamanan dan privasi saat membuka tautan di tab baru', 1, 'Benar! noopener noreferrer membantu keamanan dan privasi.'),
(111, 29, 'p', 0, 'p digunakan untuk membuat paragraf.'),
(112, 29, 'table', 0, 'table digunakan untuk membuat tabel.'),
(113, 29, 'a', 0, 'a digunakan untuk membuat tautan.'),
(114, 29, 'img', 1, 'Benar! img digunakan untuk menampilkan gambar.'),
(115, 30, 'Menentukan warna teks', 0, 'Warna teks dapat diatur melalui CSS.'),
(116, 30, 'Membuat heading', 0, 'h1 sampai h6 digunakan untuk heading.'),
(117, 30, 'Menentukan tujuan tautan', 0, 'href digunakan untuk menentukan tujuan tautan.'),
(118, 30, 'Menentukan sumber atau lokasi gambar', 1, 'Benar! src menentukan lokasi gambar.'),
(119, 31, 'Menghapus gambar', 0, 'alt tidak menghapus gambar.'),
(120, 31, 'Mengatur ukuran gambar saja', 0, 'width dan height atau CSS digunakan untuk ukuran gambar.'),
(121, 31, 'Membuat tautan', 0, 'a digunakan untuk membuat tautan.'),
(122, 31, 'Memberikan teks alternatif untuk gambar', 1, 'Benar! alt memberikan teks alternatif pada gambar.'),
(126, 32, 'h1', 0, 'h1 digunakan untuk heading.'),
(127, 32, 'p', 0, 'p digunakan untuk paragraf.'),
(128, 32, 'img', 0, 'img digunakan untuk menampilkan gambar.'),
(129, 32, 'a', 1, 'Benar! a digunakan untuk membuat tautan.'),
(130, 33, 'Membuat paragraf', 0, 'p digunakan untuk membuat paragraf.'),
(131, 33, 'Mengubah warna teks', 0, 'Warna teks dapat diatur melalui CSS.'),
(132, 33, 'Menentukan ukuran gambar', 0, 'Ukuran gambar dapat diatur melalui width atau CSS.'),
(133, 33, 'Menentukan alamat tujuan tautan', 1, 'Benar! href menentukan alamat tujuan tautan.'),
(134, 34, 'Teks menjadi tebal', 0, 'strong atau b digunakan untuk teks tebal.'),
(135, 34, 'Gambar ditampilkan', 0, 'img digunakan untuk menampilkan gambar.'),
(136, 34, 'Tautan dihapus', 0, 'target blank tidak menghapus tautan.'),
(137, 34, 'Tautan dibuka di tab baru', 1, 'Benar! target blank membuka tautan di tab baru.'),
(138, 35, 'Membuat paragraf', 0, 'p digunakan untuk membuat paragraf.'),
(139, 35, 'Membuat tabel', 0, 'table digunakan untuk membuat tabel.'),
(140, 35, 'Membuat tautan', 0, 'a digunakan untuk membuat tautan.'),
(141, 35, 'Menampilkan gambar', 1, 'Benar! img digunakan untuk menampilkan gambar.'),
(142, 36, 'Membuat heading', 0, 'h1 sampai h6 digunakan untuk heading.'),
(143, 36, 'Mengatur warna gambar', 0, 'Warna dapat diatur melalui CSS.'),
(144, 36, 'Menentukan tujuan tautan', 0, 'href digunakan untuk tujuan tautan.'),
(145, 36, 'Memberikan teks alternatif untuk gambar', 1, 'Benar! alt memberikan teks alternatif.'),
(157, 37, 'section', 0, 'section digunakan untuk membagi bagian halaman.'),
(158, 37, 'form', 0, 'form digunakan untuk formulir.'),
(159, 37, 'div', 0, 'div bukan tag khusus untuk membuat tabel.'),
(160, 37, 'table', 1, 'Benar! table digunakan untuk membuat tabel.'),
(161, 38, 'Membuat formulir', 0, 'tr bukan tag untuk formulir.'),
(162, 38, 'Membuat gambar', 0, 'tr bukan tag untuk gambar.'),
(163, 38, 'Membuat kolom tabel', 0, 'tr digunakan untuk baris, bukan kolom.'),
(164, 38, 'Membuat baris tabel', 1, 'Benar! tr berarti table row.'),
(165, 39, 'Keduanya hanya untuk membuat formulir', 0, 'th dan td digunakan di dalam tabel.'),
(166, 39, 'th untuk baris, td untuk tabel', 0, 'th dan td bukan untuk membuat baris atau tabel utama.'),
(167, 39, 'th untuk gambar, td untuk teks', 0, 'Keduanya merupakan elemen sel tabel.'),
(168, 39, 'th untuk judul sel, td untuk data sel', 1, 'Benar! th adalah header cell dan td adalah data cell.'),
(169, 40, 'Menampilkan gambar', 0, 'thead bukan tag gambar.'),
(170, 40, 'Membuat formulir', 0, 'thead merupakan elemen struktur tabel.'),
(171, 40, 'Menghapus isi tabel', 0, 'thead tidak digunakan untuk menghapus data.'),
(172, 40, 'Mengelompokkan bagian kepala tabel', 1, 'Benar! thead digunakan untuk bagian header tabel.'),
(173, 41, 'h1', 0, 'h1 digunakan untuk judul.'),
(174, 41, 'img', 0, 'img digunakan untuk menampilkan gambar.'),
(175, 41, 'table', 0, 'table digunakan untuk tabel.'),
(176, 41, 'form', 1, 'Benar! form adalah wadah formulir.'),
(177, 42, 'Membuat dropdown', 0, 'Dropdown umumnya menggunakan select.'),
(178, 42, 'Menampilkan gambar', 0, 'email bukan tag gambar.'),
(179, 42, 'Membuat tabel', 0, 'email bukan tag tabel.'),
(180, 42, 'Menerima input alamat email', 1, 'Benar! input email digunakan untuk input alamat email.'),
(181, 43, 'Menampilkan gambar', 0, 'Gambar menggunakan img.'),
(182, 43, 'Membuat baris tabel', 0, 'Baris tabel menggunakan tr.'),
(183, 43, 'Membuat paragraf', 0, 'Paragraf menggunakan p.'),
(184, 43, 'Membuat pilihan dropdown', 1, 'Benar! select dan option membuat pilihan dropdown.'),
(188, 44, 'form', 0, 'form digunakan sebagai wadah formulir.'),
(189, 44, 'td', 0, 'td digunakan untuk sel data tabel.'),
(190, 44, 'tr', 0, 'tr digunakan untuk membuat baris tabel.'),
(191, 44, 'table', 1, 'Benar! table merupakan wadah utama tabel HTML.'),
(192, 45, 'Membuat formulir', 0, 'td merupakan elemen tabel.'),
(193, 45, 'Membuat baris tabel', 0, 'Baris tabel menggunakan tr.'),
(194, 45, 'Membuat judul halaman', 0, 'Judul halaman dapat menggunakan h1.'),
(195, 45, 'Menampilkan data pada sel tabel', 1, 'Benar! td digunakan untuk sel data.'),
(196, 46, 'Menampilkan gambar', 0, 'Gambar menggunakan img.'),
(197, 46, 'Membuat tombol', 0, 'Tombol menggunakan button.'),
(198, 46, 'Mengelompokkan judul halaman', 0, 'tbody merupakan bagian struktur tabel.'),
(199, 46, 'Mengelompokkan bagian isi tabel', 1, 'Benar! tbody mengelompokkan bagian isi tabel.'),
(200, 47, 'br', 0, 'br digunakan untuk membuat baris baru.'),
(201, 47, 'img', 0, 'img digunakan untuk menampilkan gambar.'),
(202, 47, 'table', 0, 'table digunakan untuk membuat tabel.'),
(203, 47, 'input type=\"text\"', 1, 'Benar! input type text digunakan untuk menerima teks.'),
(204, 48, 'h2', 0, 'h2 digunakan untuk subjudul.'),
(205, 48, 'table', 0, 'table digunakan untuk membuat tabel.'),
(206, 48, 'textarea', 0, 'textarea digunakan untuk input teks panjang.'),
(207, 48, 'select', 1, 'Benar! select digunakan untuk membuat dropdown.'),
(219, 49, 'meta', 0, 'meta digunakan untuk informasi metadata.'),
(220, 49, 'title', 0, 'title menentukan judul halaman pada tab browser.'),
(221, 49, 'head', 0, 'head berisi informasi dokumen, bukan konten utama yang ditampilkan.'),
(222, 49, 'body', 1, 'Benar! body menampung konten halaman yang ditampilkan.'),
(223, 50, 'img', 0, 'img digunakan untuk menampilkan gambar.'),
(224, 50, 'br', 0, 'br digunakan untuk membuat baris baru.'),
(225, 50, 'h1', 0, 'h1 digunakan untuk judul utama.'),
(226, 50, 'p', 1, 'Benar! p digunakan untuk membuat paragraf.'),
(227, 51, 'Membuat tautan', 0, 'Tautan menggunakan a.'),
(228, 51, 'Menampilkan gambar', 0, 'Gambar menggunakan img.'),
(229, 51, 'Membuat tabel', 0, 'Tabel dibuat menggunakan table.'),
(230, 51, 'Memberikan penekanan penting pada teks', 1, 'Benar! strong menunjukkan teks yang memiliki penekanan penting.'),
(231, 52, 'Membuat baris tabel', 0, 'Baris tabel menggunakan tr.'),
(232, 52, 'Mengubah warna teks', 0, 'href bukan atribut untuk mengubah warna.'),
(233, 52, 'Menentukan ukuran gambar', 0, 'Ukuran gambar dapat diatur menggunakan width atau height.'),
(234, 52, 'Menentukan alamat tujuan tautan', 1, 'Benar! href menentukan alamat tujuan tautan.'),
(235, 53, 'Mengatur jumlah baris tabel', 0, 'alt bukan atribut tabel.'),
(236, 53, 'Membuat formulir', 0, 'Formulir menggunakan form.'),
(237, 53, 'Menentukan alamat tautan', 0, 'Alamat tautan menggunakan href.'),
(238, 53, 'Memberikan teks alternatif untuk gambar', 1, 'Benar! alt memberikan teks alternatif gambar.'),
(239, 54, 'Membuat dropdown', 0, 'Dropdown menggunakan select.'),
(240, 54, 'Membuat baris tabel', 0, 'Baris tabel menggunakan tr.'),
(241, 54, 'Membuat judul halaman', 0, 'Judul halaman menggunakan title.'),
(242, 54, 'Menampilkan data pada sel tabel', 1, 'Benar! td digunakan untuk sel data tabel.'),
(243, 55, 'p', 0, 'p digunakan untuk paragraf.'),
(244, 55, 'img', 0, 'img digunakan untuk gambar.'),
(245, 55, 'table', 0, 'table digunakan untuk tabel.'),
(246, 55, 'form', 1, 'Benar! form digunakan sebagai wadah untuk input pengguna.'),
(250, 56, 'meta', 0, 'meta digunakan untuk metadata.'),
(251, 56, 'title', 0, 'title menentukan judul halaman.'),
(252, 56, 'head', 0, 'head berisi metadata dan informasi dokumen.'),
(253, 56, 'body', 1, 'Benar! body menampung konten utama halaman.'),
(254, 57, 'p', 0, 'p digunakan untuk paragraf.'),
(255, 57, 'mark', 0, 'mark digunakan untuk menandai teks.'),
(256, 57, 'small', 0, 'small digunakan untuk menampilkan teks berukuran lebih kecil.'),
(257, 57, 'strong', 1, 'Benar! strong memberikan penekanan penting pada teks.'),
(258, 58, 'width', 0, 'width digunakan untuk mengatur lebar.'),
(259, 58, 'alt', 0, 'alt memberikan teks alternatif gambar.'),
(260, 58, 'src', 0, 'src menentukan sumber media seperti gambar.'),
(261, 58, 'href', 1, 'Benar! href menentukan alamat tujuan tautan.'),
(262, 59, 'img', 0, 'img digunakan untuk menampilkan gambar.'),
(263, 59, 'div', 0, 'div merupakan wadah umum.'),
(264, 59, 'form', 0, 'form digunakan untuk formulir.'),
(265, 59, 'table', 1, 'Benar! table digunakan untuk membuat tabel.'),
(266, 60, 'button', 0, 'button digunakan untuk tombol.'),
(267, 60, 'select', 0, 'select digunakan untuk dropdown.'),
(268, 60, 'input type=\"checkbox\"', 0, 'checkbox digunakan untuk pilihan centang.'),
(269, 60, 'textarea', 1, 'Benar! textarea digunakan untuk input teks panjang.'),
(281, 61, 'Menghapus elemen HTML', 0, NULL),
(282, 61, 'Membuat server website', 0, NULL),
(283, 61, 'Menyimpan data ke database', 0, NULL),
(284, 61, 'Mengatur tampilan dan desain website', 1, NULL),
(285, 62, 'Bagian untuk menghapus halaman', 0, NULL),
(286, 62, 'Bagian untuk membuat database', 0, NULL),
(287, 62, 'Bagian untuk menyimpan data', 0, NULL),
(288, 62, 'Bagian untuk memilih elemen HTML yang akan diberi style', 1, NULL),
(289, 63, 'text-align', 0, NULL),
(290, 63, 'color', 1, NULL),
(291, 63, 'font-size', 0, NULL),
(292, 63, 'background-color', 0, NULL),
(293, 64, 'Mengatur posisi gambar', 0, NULL),
(294, 64, 'Mengatur garis tepi', 0, NULL),
(295, 64, 'Mengatur ukuran tulisan', 1, NULL),
(296, 64, 'Mengubah warna background', 0, NULL),
(297, 65, 'border-color', 0, NULL),
(298, 65, 'background-color', 1, NULL),
(299, 65, 'font-size', 0, NULL),
(300, 65, 'text-color', 0, NULL),
(301, 66, '<css>', 0, NULL),
(302, 66, '<link>', 1, NULL),
(303, 66, '<script>', 0, NULL),
(304, 66, '<style>', 0, NULL),
(305, 67, '<h1 color=\"red\">', 0, NULL),
(306, 67, 'h1 (color: red)', 0, NULL),
(307, 67, 'h1 = color red', 0, NULL),
(308, 67, 'h1 { color: red; }', 1, NULL),
(312, 68, 'Colorful Sheet Structure', 0, NULL),
(313, 68, 'Creative Styling Software', 0, NULL),
(314, 68, 'Cascading Style Sheets', 1, NULL),
(315, 68, 'Computer Style System', 0, NULL),
(316, 69, 'Menghubungkan website ke database', 0, NULL),
(317, 69, 'Memilih elemen HTML yang akan diberi style', 1, NULL),
(318, 69, 'Menghapus elemen HTML', 0, NULL),
(319, 69, 'Menyimpan data website', 0, NULL),
(320, 70, 'font-size', 1, NULL),
(321, 70, 'border', 0, NULL),
(322, 70, 'background-color', 0, NULL),
(323, 70, 'color', 0, NULL),
(324, 71, 'Mengatur jarak elemen', 0, NULL),
(325, 71, 'Mengatur jenis font', 0, NULL),
(326, 71, 'Mengatur warna latar belakang', 1, NULL),
(327, 71, 'Mengatur ukuran teks', 0, NULL),
(328, 72, '<style src=\"style.css\">', 0, NULL),
(329, 72, '<link rel=\"stylesheet\" href=\"style.css\">', 1, NULL),
(330, 72, '<css href=\"style.css\">', 0, NULL),
(331, 72, '<script src=\"style.css\">', 0, NULL),
(343, 73, 'border', 0, NULL),
(344, 73, 'color', 1, NULL),
(345, 73, 'font-size', 0, NULL),
(346, 73, 'background-color', 0, NULL),
(347, 74, 'Mengatur perataan teks', 0, NULL),
(348, 74, 'Mengatur jenis font', 0, NULL),
(349, 74, 'Mengatur warna latar belakang', 1, NULL),
(350, 74, 'Mengatur ukuran tulisan', 0, NULL),
(351, 75, 'color', 0, NULL),
(352, 75, 'font-size', 1, NULL),
(353, 75, 'text-align', 0, NULL),
(354, 75, 'font-family', 0, NULL),
(355, 76, 'background-color', 0, NULL),
(356, 76, 'font-family', 1, NULL),
(357, 76, 'border', 0, NULL),
(358, 76, 'font-size', 0, NULL),
(359, 77, 'Mengubah warna teks', 0, NULL),
(360, 77, 'Membuat teks rata tengah', 1, NULL),
(361, 77, 'Membuat teks rata kanan', 0, NULL),
(362, 77, 'Membuat teks rata kiri', 0, NULL),
(363, 78, 'border: 2 black solid;', 0, NULL),
(364, 78, 'border: solid black;', 0, NULL),
(365, 78, 'border: 2px solid black;', 1, NULL),
(366, 78, 'border: black 2 solid;', 0, NULL),
(367, 79, 'background-color', 0, NULL),
(368, 79, 'text-align: right', 1, NULL),
(369, 79, 'color', 0, NULL),
(370, 79, 'font-family', 0, NULL),
(374, 73, 'border', 0, NULL),
(375, 73, 'color', 1, NULL),
(376, 73, 'font-size', 0, NULL),
(377, 73, 'background-color', 0, NULL),
(378, 74, 'Mengatur perataan teks', 0, NULL),
(379, 74, 'Mengatur jenis font', 0, NULL),
(380, 74, 'Mengatur warna latar belakang', 1, NULL),
(381, 74, 'Mengatur ukuran tulisan', 0, NULL),
(382, 75, 'color', 0, NULL),
(383, 75, 'font-size', 1, NULL),
(384, 75, 'text-align', 0, NULL),
(385, 75, 'font-family', 0, NULL),
(386, 76, 'background-color', 0, NULL),
(387, 76, 'font-family', 1, NULL),
(388, 76, 'border', 0, NULL),
(389, 76, 'font-size', 0, NULL),
(390, 77, 'Mengubah warna teks', 0, NULL),
(391, 77, 'Membuat teks rata tengah', 1, NULL),
(392, 77, 'Membuat teks rata kanan', 0, NULL),
(393, 77, 'Membuat teks rata kiri', 0, NULL),
(394, 78, 'border: 2 black solid;', 0, NULL),
(395, 78, 'border: solid black;', 0, NULL),
(396, 78, 'border: 2px solid black;', 1, NULL),
(397, 78, 'border: black 2 solid;', 0, NULL),
(398, 79, 'background-color', 0, NULL),
(399, 79, 'text-align: right', 1, NULL),
(400, 79, 'color', 0, NULL),
(401, 79, 'font-family', 0, NULL),
(405, 80, 'border', 0, NULL),
(406, 80, 'color', 1, NULL),
(407, 80, 'font-size', 0, NULL),
(408, 80, 'background-color', 0, NULL),
(409, 81, 'Mengatur background', 0, NULL),
(410, 81, 'Mengatur jenis font tulisan', 1, NULL),
(411, 81, 'Mengatur warna tulisan', 0, NULL),
(412, 81, 'Mengatur ukuran tulisan', 0, NULL),
(413, 82, 'Mengubah ukuran teks', 0, NULL),
(414, 82, 'Membuat teks rata tengah', 1, NULL),
(415, 82, 'Membuat teks rata kanan', 0, NULL),
(416, 82, 'Membuat teks rata kiri', 0, NULL),
(417, 83, 'p { text-align: yellow; }', 0, NULL),
(418, 83, 'p { background-color: yellow; }', 1, NULL),
(419, 83, 'p { font-size: yellow; }', 0, NULL),
(420, 83, 'p { color: yellow; }', 0, NULL),
(421, 84, 'Memberikan garis tepi pada elemen HTML', 1, NULL),
(422, 84, 'Mengatur posisi teks', 0, NULL),
(423, 84, 'Mengubah warna teks', 0, NULL),
(424, 84, 'Mengatur ukuran font', 0, NULL),
(436, 85, 'Ruang antara border dan margin', 0, NULL),
(437, 85, 'Jarak di luar elemen', 0, NULL),
(438, 85, 'Garis tepi yang mengelilingi elemen', 0, NULL),
(439, 85, 'Bagian yang berisi teks, gambar, atau konten elemen', 1, NULL),
(440, 86, 'width', 0, NULL),
(441, 86, 'padding', 1, NULL),
(442, 86, 'border', 0, NULL),
(443, 86, 'margin', 0, NULL),
(444, 87, 'Memberikan garis tepi pada elemen', 1, NULL),
(445, 87, 'Mengatur ukuran font', 0, NULL),
(446, 87, 'Mengatur warna teks', 0, NULL),
(447, 87, 'Mengatur jarak di luar elemen', 0, NULL),
(448, 88, 'height', 0, NULL),
(449, 88, 'border', 0, NULL),
(450, 88, 'margin', 1, NULL),
(451, 88, 'padding', 0, NULL),
(452, 89, '260px', 0, NULL),
(453, 89, '250px', 1, NULL),
(454, 89, '240px', 0, NULL),
(455, 89, '220px', 0, NULL),
(456, 90, 'Mengubah ukuran font', 0, NULL),
(457, 90, 'Mengatur jarak antar elemen', 0, NULL),
(458, 90, 'Membuat width dan height mencakup content, padding, dan border', 1, NULL),
(459, 90, 'Menghapus border dari elemen', 0, NULL),
(460, 91, 'Padding otomatis menjadi 30px', 0, NULL),
(461, 91, 'Jarak di luar border bertambah 30px pada setiap sisi', 1, NULL),
(462, 91, 'Border menjadi lebih tebal 30px', 0, NULL),
(463, 91, 'Content menjadi lebih besar 30px', 0, NULL),
(467, 92, 'Header, body, footer, dan sidebar', 0, NULL),
(468, 92, 'Width, height, display, dan position', 0, NULL),
(469, 92, 'Font, color, background, dan text', 0, NULL),
(470, 92, 'Content, padding, border, dan margin', 1, NULL),
(471, 93, 'Padding mengatur ukuran font sedangkan margin mengatur warna', 0, NULL),
(472, 93, 'Padding adalah jarak di dalam border, sedangkan margin adalah jarak di luar border', 1, NULL),
(473, 93, 'Padding dan margin memiliki fungsi yang sama', 0, NULL),
(474, 93, 'Padding mengatur jarak di luar border dan margin di dalam border', 0, NULL),
(475, 94, '360px', 0, NULL),
(476, 94, '350px', 1, NULL),
(477, 94, '340px', 0, NULL),
(478, 94, '320px', 0, NULL),
(479, 95, 'box-sizing: border-box', 1, NULL),
(480, 95, 'border-style', 0, NULL),
(481, 95, 'content-box', 0, NULL),
(482, 95, 'margin-box', 0, NULL),
(483, 96, 'Ukuran font berubah menjadi 20px', 0, NULL),
(484, 96, 'Jarak di luar border menjadi 20px pada setiap sisi', 1, NULL),
(485, 96, 'Border menjadi lebih tebal 20px', 0, NULL),
(486, 96, 'Padding bertambah 20px', 0, NULL),
(498, 97, 'Mengatur warna border', 0, NULL),
(499, 97, 'Mengubah warna teks', 0, NULL),
(500, 97, 'Mengatur ukuran font', 0, NULL),
(501, 97, 'Menentukan bagaimana elemen ditampilkan', 1, NULL),
(502, 98, 'Container berubah menjadi gambar', 0, NULL),
(503, 98, 'Elemen anak selalu disusun secara vertikal', 0, NULL),
(504, 98, 'Elemen anak secara default disusun secara horizontal', 1, NULL),
(505, 98, 'Semua elemen anak otomatis disembunyikan', 0, NULL),
(506, 99, 'Mengatur ketebalan border', 0, NULL),
(507, 99, 'Memberikan jarak di antara elemen anak', 1, NULL),
(508, 99, 'Mengatur warna background', 0, NULL),
(509, 99, 'Mengubah ukuran elemen', 0, NULL),
(510, 100, 'Mengatur ukuran font', 0, NULL),
(511, 100, 'Mengatur posisi elemen ke tengah pada sumbu utama', 1, NULL),
(512, 100, 'Membuat elemen menghilang', 0, NULL),
(513, 100, 'Mengatur warna elemen', 0, NULL),
(514, 101, 'Mengubah ukuran gambar', 0, NULL),
(515, 101, 'Menambahkan jarak di luar elemen', 0, NULL),
(516, 101, 'Mengatur warna border', 0, NULL),
(517, 101, 'Mengatur posisi elemen pada tengah sumbu silang', 1, NULL),
(518, 102, 'Menempatkan elemen relatif terhadap viewport dan tetap pada posisinya saat halaman digulir', 1, NULL),
(519, 102, 'Mengubah warna background', 0, NULL),
(520, 102, 'Mengatur jarak antar elemen', 0, NULL),
(521, 102, 'Membuat elemen selalu berada di baris baru', 0, NULL),
(522, 103, 'Mengatur ukuran font menjadi lebih kecil', 0, NULL),
(523, 103, 'Menghilangkan seluruh elemen anak', 0, NULL),
(524, 103, 'Memungkinkan elemen berpindah ke baris berikutnya jika ruang tidak mencukupi', 1, NULL),
(525, 103, 'Mengubah warna elemen', 0, NULL),
(529, 104, 'Block hanya digunakan untuk gambar', 0, NULL),
(530, 104, 'Inline selalu dimulai pada baris baru', 0, NULL),
(531, 104, 'Block dan inline selalu memiliki ukuran yang sama', 0, NULL),
(532, 104, 'Block biasanya dimulai pada baris baru dan mengambil lebar yang tersedia, sedangkan inline mengikuti alur baris', 1, NULL),
(533, 105, 'Menghilangkan elemen anak', 0, NULL),
(534, 105, 'Menyusun dan mengatur elemen anak menggunakan Flexbox', 1, NULL),
(535, 105, 'Mengatur ukuran font', 0, NULL),
(536, 105, 'Mengubah warna teks', 0, NULL),
(537, 106, 'Mengatur warna background', 0, NULL),
(538, 106, 'Mengubah ukuran container menjadi 20px', 0, NULL),
(539, 106, 'Memberikan jarak 20px di antara elemen anak', 1, NULL),
(540, 106, 'Mengatur ketebalan border sebesar 20px', 0, NULL),
(541, 107, 'Menambahkan jarak di luar container', 0, NULL),
(542, 107, 'Mengatur ukuran gambar', 0, NULL),
(543, 107, 'Mengatur warna elemen', 0, NULL),
(544, 107, 'Mengatur posisi elemen pada tengah sumbu utama', 1, NULL),
(545, 108, 'Memungkinkan item berpindah ke baris berikutnya ketika ruang tidak mencukupi', 1, NULL),
(546, 108, 'Membuat item selalu berada pada satu baris', 0, NULL),
(547, 108, 'Menghilangkan semua item', 0, NULL),
(548, 108, 'Mengubah warna background', 0, NULL),
(560, 109, 'Menghapus elemen HTML', 0, NULL),
(561, 109, 'Menjalankan server', 0, NULL),
(562, 109, 'Mengatur database website', 0, NULL),
(563, 109, 'Mengatur tampilan dan desain website', 1, NULL),
(564, 110, 'Membuat elemen menjadi transparan', 0, NULL),
(565, 110, 'Mengubah warna border', 0, NULL),
(566, 110, 'Menghilangkan semua padding', 0, NULL),
(567, 110, 'Padding dan border dihitung dalam ukuran total elemen', 1, NULL),
(568, 111, 'layout: flex', 0, NULL),
(569, 111, 'flex: display', 0, NULL),
(570, 111, 'position: flex', 0, NULL),
(571, 111, 'display: flex', 1, NULL),
(572, 112, 'Mengubah ukuran font', 0, NULL),
(573, 112, 'Mengatur ketebalan border', 0, NULL),
(574, 112, 'Mengubah warna item', 0, NULL),
(575, 112, 'Mengatur jarak antar item', 1, NULL),
(576, 113, 'Mengatur ukuran halaman secara otomatis', 0, NULL),
(577, 113, 'Mengatur database', 0, NULL),
(578, 113, 'Menghapus elemen dari halaman', 0, NULL),
(579, 113, 'Mengubah tampilan ketika kursor berada di atas elemen', 1, NULL),
(580, 114, 'Menambahkan data ke tabel', 0, NULL),
(581, 114, 'Menghapus file CSS', 0, NULL),
(582, 114, 'Menghubungkan website ke database', 0, NULL),
(583, 114, 'Menyesuaikan tampilan berdasarkan kondisi layar', 1, NULL),
(584, 115, 'Mengubah warna latar belakang', 0, NULL),
(585, 115, 'Menghilangkan jarak antar item', 0, NULL),
(586, 115, 'Membuat item selalu berada di satu baris', 0, NULL),
(587, 115, 'Memungkinkan item berpindah ke baris berikutnya', 1, NULL),
(591, 116, 'Mengatur server website', 0, NULL),
(592, 116, 'Menggantikan HTML sepenuhnya', 0, NULL),
(593, 116, 'Mengelola database website', 0, NULL),
(594, 116, 'Mengatur tampilan website agar menarik dan rapi', 1, NULL),
(595, 117, 'Ukuran font berubah secara otomatis', 0, NULL),
(596, 117, 'Border menjadi tidak terlihat', 0, NULL),
(597, 117, 'Padding dihapus secara otomatis', 0, NULL),
(598, 117, 'Padding dan border ikut dihitung dalam ukuran total elemen', 1, NULL),
(599, 118, 'Menggunakan border: flex', 0, NULL),
(600, 118, 'Menggunakan color: flex', 0, NULL),
(601, 118, 'Menggunakan font-style: flex', 0, NULL),
(602, 118, 'Menggunakan display: flex', 1, NULL),
(603, 119, 'Menggunakan properti padding', 0, NULL),
(604, 119, 'Menggunakan properti margin', 0, NULL),
(605, 119, 'Menggunakan pseudo-class :visited', 0, NULL),
(606, 119, 'Menggunakan pseudo-class :hover', 1, NULL),
(607, 120, 'Mengganti bahasa pemrograman website', 0, NULL),
(608, 120, 'Menghubungkan website ke database', 0, NULL),
(609, 120, 'Menghapus elemen HTML secara permanen', 0, NULL),
(610, 120, 'Menyesuaikan tampilan website berdasarkan ukuran layar', 1, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `challenge_progress`
--

CREATE TABLE `challenge_progress` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `challenge_id` int(10) UNSIGNED NOT NULL,
  `xp_earned` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `completed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `challenge_progress`
--

INSERT INTO `challenge_progress` (`user_id`, `challenge_id`, `xp_earned`, `completed_at`) VALUES
(1, 1, 20, '2026-12-01 14:59:27');

-- --------------------------------------------------------

--
-- Struktur dari tabel `daily_challenges`
--

CREATE TABLE `daily_challenges` (
  `id` int(10) UNSIGNED NOT NULL,
  `challenge_date` date NOT NULL,
  `title` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `question_id` int(10) UNSIGNED DEFAULT NULL,
  `xp_reward` smallint(5) UNSIGNED NOT NULL DEFAULT 20
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `daily_challenges`
--

INSERT INTO `daily_challenges` (`id`, `challenge_date`, `title`, `description`, `question_id`, `xp_reward`) VALUES
(1, '2026-12-01', 'Tantangan Harian', 'Jawab satu soal hari ini untuk bonus XP.', 9, 20),
(2, '2026-12-02', 'Tantangan Harian', 'Jawab satu soal hari ini untuk bonus XP.', 12, 20);

-- --------------------------------------------------------

--
-- Struktur dari tabel `email_verifications`
--

CREATE TABLE `email_verifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `email_verifications`
--

INSERT INTO `email_verifications` (`id`, `user_id`, `token_hash`, `expires_at`, `used_at`, `created_at`) VALUES
(1, 1, '8b34c3dbde00284ac3ccbcd3f1eaa2936c6456cf7dbfc61266418e908f018538', '2026-12-02 21:41:06', NULL, '2026-12-01 14:41:06');

-- --------------------------------------------------------

--
-- Struktur dari tabel `final_projects`
--

CREATE TABLE `final_projects` (
  `id` int(10) UNSIGNED NOT NULL,
  `path_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(160) NOT NULL,
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `instructions` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `final_projects`
--

INSERT INTO `final_projects` (`id`, `path_id`, `title`, `description`, `requirements`, `instructions`) VALUES
(1, 1, 'Membangun Website Profil Pribadi', 'Buat sebuah website profil pribadi sederhana yang menampilkan identitas, informasi diri, hobi, dan kontak menggunakan HTML, CSS, serta JavaScript dasar.', '1. Website menggunakan HTML5.\n2. Website memiliki heading, paragraf, gambar, dan link.\n3. Website memiliki CSS untuk mengatur tampilan.\n4. Website memiliki interaksi JavaScript sederhana.\n5. Website dapat dibuka di browser.', '1. Buat halaman profil pribadi.\n2. Tambahkan bagian tentang diri kamu.\n3. Tambahkan bagian hobi atau minat.\n4. Tambahkan bagian kontak.\n5. Atur tampilan menggunakan CSS.\n6. Tambahkan satu interaksi sederhana menggunakan JavaScript, misalnya tombol yang menampilkan pesan.\n7. Upload atau publikasikan hasil proyek kamu.\n8. Kumpulkan link proyek pada Kodelio.'),
(2, 2, 'Membangun Aplikasi Web dengan Backend dan Database', 'Buat aplikasi web sederhana yang memiliki backend, database, CRUD, dan autentikasi dasar dengan menerapkan konsep JavaScript lanjutan, API, database, serta backend.', '1. Aplikasi memiliki backend.\n2. Aplikasi terhubung dengan database.\n3. Aplikasi memiliki fitur CRUD.\n4. Aplikasi memiliki API.\n5. Aplikasi memiliki autentikasi dasar.\n6. Aplikasi dapat diuji dan digunakan.', '1. Tentukan ide aplikasi web.\n2. Buat struktur database.\n3. Buat backend dan API.\n4. Implementasikan CRUD.\n5. Implementasikan autentikasi.\n6. Hubungkan frontend dengan backend.\n7. Uji seluruh fungsi aplikasi.\n8. Publikasikan hasil proyek.\n9. Kumpulkan link proyek pada Kodelio.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `game_results`
--

CREATE TABLE `game_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` int(10) UNSIGNED NOT NULL,
  `game_type` enum('code_arrangement','find_the_bug','guess_the_output','match_the_code','quick_quiz') NOT NULL,
  `score` tinyint(3) UNSIGNED NOT NULL,
  `xp_earned` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `played_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `game_results`
--

INSERT INTO `game_results` (`id`, `user_id`, `lesson_id`, `game_type`, `score`, `xp_earned`, `details`, `played_at`) VALUES
(1, 1, 49, 'quick_quiz', 100, 20, '[{\"q\":1,\"tries\":1},{\"q\":2,\"tries\":1},{\"q\":3,\"tries\":1},{\"q\":4,\"tries\":1},{\"q\":5,\"tries\":1},{\"q\":6,\"tries\":1},{\"q\":7,\"tries\":1}]', '2026-12-01 15:12:48'),
(2, 1, 39, 'quick_quiz', 100, 20, '[{\"q\":25,\"tries\":1},{\"q\":26,\"tries\":1},{\"q\":27,\"tries\":1},{\"q\":28,\"tries\":1},{\"q\":29,\"tries\":1},{\"q\":30,\"tries\":1},{\"q\":31,\"tries\":1}]', '2026-12-01 17:44:26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `learning_paths`
--

CREATE TABLE `learning_paths` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(40) NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `learning_paths`
--

INSERT INTO `learning_paths` (`id`, `slug`, `name`, `description`, `sort_order`) VALUES
(1, 'beginner', 'Beginner', 'HTML, CSS, dan JavaScript dari nol.', 1),
(2, 'intermediate', 'Intermediate', 'Advanced JavaScript, database, backend, API, dan aplikasi web.', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `lessons`
--

CREATE TABLE `lessons` (
  `id` int(10) UNSIGNED NOT NULL,
  `level_id` int(10) UNSIGNED NOT NULL,
  `step_no` tinyint(3) UNSIGNED NOT NULL,
  `type` enum('learn','understand','practice','minigame','quiz') NOT NULL,
  `title` varchar(160) NOT NULL,
  `content` mediumtext DEFAULT NULL,
  `starter_code` text DEFAULT NULL,
  `xp_reward` smallint(5) UNSIGNED NOT NULL DEFAULT 10,
  `check_rules` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `lessons`
--

INSERT INTO `lessons` (`id`, `level_id`, `step_no`, `type`, `title`, `content`, `starter_code`, `xp_reward`, `check_rules`) VALUES
(1, 1, 1, 'learn', 'Learn: CSS Challenge', '<h3>CSS Challenge: Membangun Tampilan Website</h3>\r\n\r\n<p>Selamat datang di CSS Challenge! Pada level ini, kamu akan mempelajari bagaimana menggabungkan berbagai konsep CSS untuk membuat tampilan website yang lebih menarik, rapi, dan terstruktur.</p>\r\n\r\n<h4>1. Menggabungkan Dasar CSS</h4>\r\n\r\n<p>CSS digunakan untuk mengatur tampilan elemen HTML. Beberapa property dasar yang telah dipelajari meliputi color, background-color, font-size, font-family, text-align, dan border.</p>\r\n\r\n<pre><code>h1 {\r\n    color: blue;\r\n    font-size: 32px;\r\n    text-align: center;\r\n}</code></pre>\r\n\r\n<p>Dengan menggabungkan property tersebut, kita dapat membuat judul website menjadi lebih menarik.</p>\r\n\r\n<h4>2. Mengatur Box Model</h4>\r\n\r\n<p>Box Model membantu kita mengatur ukuran serta jarak elemen menggunakan content, padding, border, dan margin.</p>\r\n\r\n<pre><code>.card {\r\n    width: 300px;\r\n    padding: 20px;\r\n    border: 2px solid black;\r\n    margin: 20px;\r\n    box-sizing: border-box;\r\n}</code></pre>\r\n\r\n<p>Dengan box-sizing: border-box, ukuran width yang ditentukan sudah mencakup content, padding, dan border.</p>\r\n\r\n<h4>3. Mengatur Layout dengan Flexbox</h4>\r\n\r\n<p>Flexbox digunakan untuk menyusun elemen agar lebih teratur. Kita dapat membuat beberapa kartu informasi tampil berdampingan.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    justify-content: center;\r\n    align-items: center;\r\n    gap: 20px;\r\n    flex-wrap: wrap;\r\n}</code></pre>\r\n\r\n<p>Property gap memberikan jarak antar elemen, justify-content mengatur posisi pada sumbu utama, align-items mengatur posisi pada sumbu silang, dan flex-wrap memungkinkan elemen berpindah baris ketika ruang tidak mencukupi.</p>\r\n\r\n<h4>4. Membuat Kartu Informasi</h4>\r\n\r\n<p>Kartu informasi merupakan salah satu komponen yang sering digunakan pada website. Kartu dapat berisi judul, deskripsi, gambar, atau tombol.</p>\r\n\r\n<pre><code>.card {\r\n    background-color: white;\r\n    border: 1px solid #ddd;\r\n    border-radius: 10px;\r\n    padding: 20px;\r\n    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);\r\n}</code></pre>\r\n\r\n<p>Border-radius digunakan untuk membuat sudut membulat, sedangkan box-shadow memberikan efek bayangan pada kartu.</p>\r\n\r\n<h4>5. Mengatur Tampilan Tombol</h4>\r\n\r\n<p>CSS juga dapat digunakan untuk mempercantik tombol agar lebih menarik dan mudah digunakan.</p>\r\n\r\n<pre><code>button {\r\n    background-color: blue;\r\n    color: white;\r\n    padding: 10px 20px;\r\n    border: none;\r\n    border-radius: 5px;\r\n    cursor: pointer;\r\n}</code></pre>\r\n\r\n<p>Property cursor: pointer membuat kursor berubah menjadi penunjuk ketika pengguna mengarahkan kursor ke tombol.</p>\r\n\r\n<h4>6. Mengenal Hover</h4>\r\n\r\n<p>Hover adalah kondisi ketika pengguna mengarahkan kursor ke suatu elemen. CSS dapat mengubah tampilan elemen ketika kondisi tersebut terjadi.</p>\r\n\r\n<pre><code>button:hover {\r\n    background-color: darkblue;\r\n}</code></pre>\r\n\r\n<p>Contoh tersebut mengubah background tombol menjadi darkblue ketika kursor berada di atas tombol.</p>\r\n\r\n<h4>7. Mengenal Responsive Layout</h4>\r\n\r\n<p>Responsive layout memungkinkan tampilan website menyesuaikan ukuran layar perangkat. Salah satu cara sederhana adalah menggunakan media query.</p>\r\n\r\n<pre><code>@media (max-width: 600px) {\r\n    .container {\r\n        flex-direction: column;\r\n    }\r\n}</code></pre>\r\n\r\n<p>Jika lebar layar 600px atau lebih kecil, kartu di dalam container akan disusun secara vertikal.</p>\r\n\r\n<h4>8. Kesimpulan</h4>\r\n\r\n<p>CSS Challenge menggabungkan berbagai konsep yang telah dipelajari, mulai dari styling dasar, Box Model, Flexbox, hover, hingga responsive layout. Dengan memahami konsep-konsep tersebut, kamu dapat mulai membangun tampilan website yang lebih menarik dan responsif.</p>', NULL, 10, NULL),
(2, 1, 2, 'understand', 'Understand the Code: CSS Challenge', '\r\n<h3>Memahami CSS Challenge</h3>\r\n\r\n<p>CSS Challenge merupakan tahap untuk menggabungkan berbagai teknik CSS yang telah dipelajari sebelumnya. Pada tahap ini, kita tidak hanya menggunakan satu properti CSS, tetapi menggabungkan beberapa properti agar menghasilkan tampilan website yang menarik, rapi, dan responsif.</p>\r\n\r\n<h4>1. Menggabungkan Properti CSS</h4>\r\n<p>Dalam membuat sebuah halaman website, kita dapat menggabungkan beberapa properti CSS seperti color, background-color, font-size, font-family, padding, margin, dan border.</p>\r\n\r\n<p>Contohnya, sebuah kartu profil dapat memiliki warna latar belakang, ukuran teks, jarak antar elemen, serta garis pembatas agar tampil lebih menarik.</p>\r\n\r\n<h4>2. Memahami Box Model</h4>\r\n<p>Box Model merupakan konsep yang mengatur ukuran dan jarak suatu elemen HTML. Box Model terdiri dari content, padding, border, dan margin.</p>\r\n\r\n<ul>\r\n<li><b>Content:</b> isi dari elemen.</li>\r\n<li><b>Padding:</b> jarak antara isi dan border.</li>\r\n<li><b>Border:</b> garis pembatas elemen.</li>\r\n<li><b>Margin:</b> jarak antara elemen dengan elemen lainnya.</li>\r\n</ul>\r\n\r\n<p>Properti box-sizing: border-box dapat membantu mengatur ukuran elemen agar padding dan border ikut dihitung dalam ukuran total elemen.</p>\r\n\r\n<h4>3. Menggunakan Flexbox</h4>\r\n<p>Flexbox digunakan untuk mengatur posisi elemen secara fleksibel. Dengan Flexbox, kita dapat menyusun elemen secara horizontal maupun vertikal.</p>\r\n\r\n<p>Beberapa properti Flexbox yang sering digunakan antara lain:</p>\r\n<ul>\r\n<li>display: flex untuk mengaktifkan Flexbox.</li>\r\n<li>justify-content untuk mengatur posisi horizontal.</li>\r\n<li>align-items untuk mengatur posisi vertikal.</li>\r\n<li>gap untuk memberikan jarak antar elemen.</li>\r\n<li>flex-wrap untuk mengizinkan elemen berpindah baris.</li>\r\n</ul>\r\n\r\n<h4>4. Membuat Efek Hover</h4>\r\n<p>Hover merupakan efek yang terjadi ketika kursor mouse berada di atas suatu elemen. Efek hover dapat digunakan pada tombol, kartu, link, dan elemen lainnya.</p>\r\n\r\n<p>Contohnya, tombol dapat berubah warna ketika kursor diarahkan ke tombol tersebut.</p>\r\n\r\n<h4>5. Membuat Website Responsif</h4>\r\n<p>Website responsif adalah website yang dapat menyesuaikan tampilannya dengan ukuran layar perangkat, seperti komputer, tablet, dan smartphone.</p>\r\n\r\n<p>CSS Media Query digunakan untuk mengubah tampilan website berdasarkan ukuran layar. Contohnya, kartu yang awalnya tersusun secara horizontal dapat berubah menjadi vertikal ketika website dibuka melalui smartphone.</p>\r\n\r\n<h4>6. Menggabungkan Semua Konsep</h4>\r\n<p>Dalam membuat CSS Challenge, kita dapat menggabungkan Box Model, Flexbox, hover, warna, typography, dan Media Query untuk menghasilkan sebuah halaman website yang lebih profesional.</p>\r\n\r\n<p>Dengan memahami dan menggabungkan konsep-konsep tersebut, kita dapat membuat website yang tidak hanya menarik secara visual, tetapi juga nyaman digunakan pada berbagai perangkat.</p>\r\n\r\n<h4>Kesimpulan</h4>\r\n<p>CSS Challenge membantu kita memahami bagaimana berbagai teknik CSS bekerja bersama. Kemampuan menggabungkan berbagai properti CSS merupakan salah satu keterampilan penting dalam membuat desain website modern.</p>\r\n', NULL, 10, NULL),
(3, 1, 3, 'practice', 'Code Practice: CSS Challenge', '\r\n<h3>Praktik CSS Challenge</h3>\r\n\r\n<p>Sekarang waktunya menerapkan semua materi CSS yang telah dipelajari. Dalam praktik ini, kamu akan mencoba membuat halaman profil sederhana yang memiliki tampilan menarik, rapi, dan responsif.</p>\r\n\r\n<h4>Tantangan: Membuat Halaman Profil</h4>\r\n<p>Buatlah sebuah halaman profil sederhana menggunakan HTML dan CSS dengan ketentuan berikut:</p>\r\n\r\n<h4>1. Membuat Header</h4>\r\n<ul>\r\n<li>Tambahkan judul halaman atau nama profil.</li>\r\n<li>Gunakan background-color untuk memberikan warna pada header.</li>\r\n<li>Gunakan color untuk mengatur warna teks.</li>\r\n<li>Gunakan padding agar header memiliki ruang yang cukup.</li>\r\n<li>Gunakan text-align untuk mengatur posisi teks.</li>\r\n</ul>\r\n\r\n<h4>2. Membuat Kartu Profil</h4>\r\n<ul>\r\n<li>Buat sebuah kartu profil menggunakan elemen HTML.</li>\r\n<li>Gunakan background-color untuk warna kartu.</li>\r\n<li>Gunakan border-radius agar sudut kartu terlihat membulat.</li>\r\n<li>Gunakan box-shadow untuk memberikan efek bayangan.</li>\r\n<li>Gunakan padding dan margin untuk mengatur jarak.</li>\r\n<li>Gunakan box-sizing: border-box untuk membantu mengatur ukuran elemen.</li>\r\n</ul>\r\n\r\n<h4>3. Membuat Bagian Skill</h4>\r\n<p>Buatlah minimal tiga kartu skill yang berisi nama kemampuan, seperti HTML, CSS, dan JavaScript.</p>\r\n<ul>\r\n<li>Gunakan display: flex untuk menyusun kartu.</li>\r\n<li>Gunakan gap untuk memberikan jarak antar kartu.</li>\r\n<li>Gunakan flex-wrap agar kartu dapat berpindah baris jika ruang tidak mencukupi.</li>\r\n</ul>\r\n\r\n<h4>4. Membuat Tombol</h4>\r\n<p>Tambahkan sebuah tombol pada halaman profil.</p>\r\n<ul>\r\n<li>Gunakan background-color untuk warna tombol.</li>\r\n<li>Gunakan color untuk warna teks.</li>\r\n<li>Gunakan padding untuk mengatur ukuran tombol.</li>\r\n<li>Gunakan border-radius untuk membuat sudut tombol membulat.</li>\r\n<li>Gunakan cursor: pointer agar kursor berubah menjadi tangan ketika diarahkan ke tombol.</li>\r\n</ul>\r\n\r\n<h4>5. Membuat Efek Hover</h4>\r\n<p>Tambahkan efek hover pada tombol atau kartu skill. Contohnya, tombol berubah warna ketika kursor diarahkan ke atasnya.</p>\r\n\r\n<h4>6. Membuat Tampilan Responsif</h4>\r\n<p>Gunakan CSS Media Query agar halaman profil dapat menyesuaikan ukuran layar smartphone.</p>\r\n<ul>\r\n<li>Atur kartu skill agar dapat tersusun secara vertikal pada layar kecil.</li>\r\n<li>Atur ukuran teks agar nyaman dibaca.</li>\r\n<li>Pastikan halaman tidak mengalami overflow horizontal.</li>\r\n</ul>\r\n\r\n<h4>Tujuan Praktik</h4>\r\n<p>Setelah menyelesaikan tantangan ini, kamu diharapkan mampu menggabungkan berbagai properti CSS, memahami Box Model, menggunakan Flexbox, membuat efek hover, dan menerapkan Media Query untuk membuat halaman profil yang responsif.</p>\r\n\r\n<h4>Kesimpulan</h4>\r\n<p>Praktik CSS Challenge menjadi kesempatan untuk menerapkan seluruh materi CSS yang telah dipelajari. Cobalah membuat desain yang kreatif dengan tetap memperhatikan kerapian kode, kenyamanan pengguna, dan responsivitas website.</p>\r\n', NULL, 20, NULL),
(4, 1, 4, 'minigame', 'Mini Game: CSS Challenge', '\r\n<h3>Mini Game: CSS Challenge</h3>\r\n\r\n<p>Selamat datang di Mini Game CSS Challenge! Pada permainan ini, kamu akan menguji pemahaman tentang berbagai konsep CSS yang telah dipelajari, mulai dari styling dasar, Box Model, Flexbox, hover, hingga responsive design.</p>\r\n\r\n<h4>Aturan Permainan</h4>\r\n<p>Jawablah setiap pertanyaan dengan memilih jawaban yang paling tepat. Setiap pertanyaan menguji pemahaman tentang penggunaan CSS dalam membangun tampilan website.</p>\r\n\r\n<h4>Materi yang Akan Diuji</h4>\r\n<ul>\r\n<li>Penggunaan properti CSS untuk mengatur tampilan website.</li>\r\n<li>Memahami Box Model dan box-sizing.</li>\r\n<li>Menggunakan Flexbox untuk mengatur layout.</li>\r\n<li>Menggunakan hover untuk memberikan efek interaktif.</li>\r\n<li>Menggunakan Media Query untuk membuat website responsif.</li>\r\n<li>Menggabungkan berbagai properti CSS dalam sebuah desain.</li>\r\n</ul>\r\n\r\n<h4>Tujuan Mini Game</h4>\r\n<p>Mini Game ini bertujuan untuk membantu kamu mengingat dan memahami penggunaan CSS secara lebih menyeluruh melalui pertanyaan interaktif.</p>\r\n\r\n<p>Siapkan dirimu, baca setiap pertanyaan dengan teliti, dan pilih jawaban yang paling tepat. Selamat bermain!</p>\r\n', NULL, 20, NULL),
(5, 1, 5, 'quiz', 'Final Quiz: CSS Challenge', '\r\n<h3>Final Quiz: CSS Challenge</h3>\r\n\r\n<p>Selamat datang di Final Quiz CSS Challenge! Ini merupakan tahap evaluasi untuk menguji pemahaman kamu terhadap seluruh materi CSS yang telah dipelajari pada level Beginner.</p>\r\n\r\n<h4>Materi yang Akan Diujikan</h4>\r\n<ul>\r\n<li>Dasar-dasar CSS dan penggunaannya untuk mengatur tampilan website.</li>\r\n<li>Penggunaan color, background-color, font-size, dan properti styling lainnya.</li>\r\n<li>Memahami Box Model yang terdiri dari content, padding, border, dan margin.</li>\r\n<li>Menggunakan box-sizing: border-box untuk mengatur ukuran elemen.</li>\r\n<li>Menggunakan Flexbox untuk mengatur layout website.</li>\r\n<li>Menggunakan hover untuk memberikan efek interaktif.</li>\r\n<li>Menggunakan Media Query untuk membuat website responsif.</li>\r\n<li>Menggabungkan berbagai teknik CSS dalam sebuah desain.</li>\r\n</ul>\r\n\r\n<h4>Aturan Final Quiz</h4>\r\n<p>Kerjakan setiap pertanyaan dengan teliti dan pilih satu jawaban yang paling tepat. Quiz ini dirancang untuk mengetahui seberapa baik kamu memahami materi CSS dari level pertama hingga level terakhir.</p>\r\n\r\n<h4>Tujuan Final Quiz</h4>\r\n<p>Final Quiz bertujuan untuk mengevaluasi pemahaman konsep CSS sekaligus memastikan kamu mampu mengenali penggunaan berbagai properti CSS dalam pengembangan tampilan website.</p>\r\n\r\n<p>Selamat mengerjakan dan semoga berhasil menyelesaikan Level Beginner CSS!</p>\r\n', NULL, 40, NULL),
(6, 2, 1, 'learn', 'Learn: Layout Design', '<h3>Mengenal CSS Layout Design</h3>\r\n\r\n<p>CSS Layout Design adalah teknik untuk mengatur posisi, susunan, dan tampilan elemen pada halaman website. Dengan CSS, kita dapat menentukan bagaimana elemen ditampilkan, apakah secara berurutan, berdampingan, atau ditempatkan pada posisi tertentu.</p>\r\n\r\n<h4>1. Apa Itu Layout?</h4>\r\n\r\n<p>Layout merupakan susunan elemen pada sebuah halaman website. Contohnya, website dapat memiliki header di bagian atas, menu navigasi, konten utama, sidebar, dan footer.</p>\r\n\r\n<h4>2. Mengenal Display</h4>\r\n\r\n<p>Property display digunakan untuk menentukan bagaimana sebuah elemen ditampilkan pada halaman.</p>\r\n\r\n<p><strong>Display Block</strong></p>\r\n\r\n<p>Elemen block biasanya mengambil seluruh lebar yang tersedia dan dimulai pada baris baru.</p>\r\n\r\n<pre><code>div {\r\n    display: block;\r\n}</code></pre>\r\n\r\n<p>Contoh elemen block adalah div, p, h1, dan section.</p>\r\n\r\n<p><strong>Display Inline</strong></p>\r\n\r\n<p>Elemen inline hanya menggunakan ruang sesuai ukuran kontennya dan tidak memulai baris baru.</p>\r\n\r\n<pre><code>span {\r\n    display: inline;\r\n}</code></pre>\r\n\r\n<p>Contoh elemen inline adalah span, a, dan strong.</p>\r\n\r\n<p><strong>Display Inline-block</strong></p>\r\n\r\n<p>Inline-block memungkinkan elemen tampil berdampingan sekaligus tetap dapat diatur width dan height-nya.</p>\r\n\r\n<pre><code>.box {\r\n    display: inline-block;\r\n    width: 150px;\r\n    height: 100px;\r\n}</code></pre>\r\n\r\n<h4>3. Mengenal Flexbox</h4>\r\n\r\n<p>Flexbox merupakan sistem layout CSS yang membantu kita mengatur posisi elemen dalam satu arah, baik secara horizontal maupun vertikal.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n}</code></pre>\r\n\r\n<p>Dengan display: flex, elemen anak di dalam container secara default akan disusun secara horizontal.</p>\r\n\r\n<h4>4. Mengatur Jarak dengan Gap</h4>\r\n\r\n<p>Property gap digunakan untuk memberikan jarak di antara elemen yang berada di dalam container Flexbox atau Grid.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    gap: 20px;\r\n}</code></pre>\r\n\r\n<p>Contoh tersebut memberikan jarak sebesar 20px di antara elemen anak.</p>\r\n\r\n<h4>5. Mengatur Posisi dengan Justify-content</h4>\r\n\r\n<p>Property justify-content digunakan untuk mengatur posisi elemen pada sumbu utama Flexbox.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    justify-content: center;\r\n}</code></pre>\r\n\r\n<p>Beberapa nilai justify-content yang umum digunakan:</p>\r\n\r\n<ul>\r\n<li>flex-start: elemen berada di awal.</li>\r\n<li>center: elemen berada di tengah.</li>\r\n<li>flex-end: elemen berada di akhir.</li>\r\n<li>space-between: elemen memiliki jarak di antara satu sama lain.</li>\r\n<li>space-around: elemen memiliki ruang di sekelilingnya.</li>\r\n</ul>\r\n\r\n<h4>6. Mengatur Posisi Vertikal dengan Align-items</h4>\r\n\r\n<p>Property align-items digunakan untuk mengatur posisi elemen pada sumbu silang Flexbox.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    align-items: center;\r\n}</code></pre>\r\n\r\n<p>Kode tersebut membantu menempatkan elemen anak pada posisi tengah secara vertikal jika sumbu utama container berada secara horizontal.</p>\r\n\r\n<h4>7. Mengenal Position</h4>\r\n\r\n<p>Property position digunakan untuk menentukan metode penempatan suatu elemen.</p>\r\n\r\n<ul>\r\n<li>static: posisi default elemen.</li>\r\n<li>relative: elemen dapat digeser dari posisi awalnya.</li>\r\n<li>absolute: elemen dapat ditempatkan relatif terhadap ancestor yang memiliki positioning.</li>\r\n<li>fixed: elemen tetap pada posisi tertentu di viewport ketika halaman digulir.</li>\r\n</ul>\r\n\r\n<pre><code>.box {\r\n    position: relative;\r\n    top: 10px;\r\n    left: 20px;\r\n}</code></pre>\r\n\r\n<h4>8. Kesimpulan</h4>\r\n\r\n<p>CSS Layout Design membantu kita menyusun elemen website agar lebih teratur. Display, Flexbox, gap, justify-content, align-items, dan position merupakan property serta konsep penting untuk membangun layout website yang menarik dan responsif.</p>', NULL, 10, NULL),
(7, 2, 2, 'understand', 'Understand the Code: Layout Design', '<h3>Memahami CSS Layout Design</h3>\r\n\r\n<p>CSS Layout Design membantu kita mengatur bagaimana elemen HTML ditampilkan, disusun, dan ditempatkan pada halaman website. Dengan memahami layout, kita dapat membuat halaman yang lebih rapi dan mudah digunakan.</p>\r\n\r\n<h4>1. Memahami Display</h4>\r\n\r\n<p>Property display menentukan bagaimana sebuah elemen ditampilkan.</p>\r\n\r\n<p><strong>Block</strong></p>\r\n\r\n<p>Elemen block dimulai dari baris baru dan umumnya mengambil seluruh lebar yang tersedia.</p>\r\n\r\n<pre><code>div {\r\n    display: block;\r\n}</code></pre>\r\n\r\n<p><strong>Inline</strong></p>\r\n\r\n<p>Elemen inline ditampilkan dalam satu baris bersama elemen lainnya dan ukuran width serta height tidak berlaku seperti pada elemen block.</p>\r\n\r\n<pre><code>span {\r\n    display: inline;\r\n}</code></pre>\r\n\r\n<p><strong>Inline-block</strong></p>\r\n\r\n<p>Inline-block memungkinkan elemen tampil berdampingan sambil tetap dapat diatur width dan height-nya.</p>\r\n\r\n<pre><code>.box {\r\n    display: inline-block;\r\n    width: 150px;\r\n    height: 100px;\r\n}</code></pre>\r\n\r\n<h4>2. Memahami Flexbox</h4>\r\n\r\n<p>Flexbox digunakan untuk mengatur posisi elemen anak dalam sebuah container. Secara default, flex menyusun elemen anak secara horizontal.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n}</code></pre>\r\n\r\n<p>Jika terdapat tiga elemen box di dalam container, ketiganya akan disusun berdampingan selama ruang yang tersedia mencukupi.</p>\r\n\r\n<h4>3. Memahami Gap</h4>\r\n\r\n<p>Gap digunakan untuk memberikan jarak di antara elemen anak pada container Flexbox atau Grid.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    gap: 20px;\r\n}</code></pre>\r\n\r\n<p>Nilai 20px berarti terdapat jarak 20px di antara elemen anak, bukan jarak tambahan di luar container.</p>\r\n\r\n<h4>4. Memahami Justify-content</h4>\r\n\r\n<p>Justify-content mengatur posisi elemen pada sumbu utama container Flexbox.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    justify-content: center;\r\n}</code></pre>\r\n\r\n<p>Beberapa nilai yang dapat digunakan:</p>\r\n\r\n<ul>\r\n<li>flex-start: elemen berada di awal sumbu utama.</li>\r\n<li>center: elemen berada di tengah sumbu utama.</li>\r\n<li>flex-end: elemen berada di akhir sumbu utama.</li>\r\n<li>space-between: ruang kosong dibagikan di antara elemen.</li>\r\n<li>space-around: ruang diberikan di sekitar elemen.</li>\r\n</ul>\r\n\r\n<h4>5. Memahami Align-items</h4>\r\n\r\n<p>Align-items mengatur posisi elemen pada sumbu silang.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    align-items: center;\r\n}</code></pre>\r\n\r\n<p>Jika container memiliki arah horizontal, align-items: center akan membantu menempatkan elemen anak di tengah secara vertikal.</p>\r\n\r\n<h4>6. Memahami Position</h4>\r\n\r\n<p>Property position digunakan untuk menentukan metode penempatan elemen.</p>\r\n\r\n<pre><code>.box {\r\n    position: relative;\r\n    top: 10px;\r\n    left: 20px;\r\n}</code></pre>\r\n\r\n<p>Dengan position: relative, elemen dapat digeser 10px ke bawah dan 20px ke kanan dari posisi awalnya tanpa menghilangkan ruang posisi awal elemen tersebut.</p>\r\n\r\n<p><strong>Position absolute</strong> memungkinkan elemen ditempatkan relatif terhadap ancestor terdekat yang memiliki positioning. Jika tidak ditemukan, elemen akan menggunakan containing block yang sesuai, biasanya viewport awal.</p>\r\n\r\n<pre><code>.parent {\r\n    position: relative;\r\n}\r\n\r\n.child {\r\n    position: absolute;\r\n    top: 0;\r\n    right: 0;\r\n}</code></pre>\r\n\r\n<p><strong>Position fixed</strong> membuat elemen ditempatkan relatif terhadap viewport dan umumnya tetap pada posisi tersebut ketika halaman digulir.</p>\r\n\r\n<pre><code>.button {\r\n    position: fixed;\r\n    bottom: 20px;\r\n    right: 20px;\r\n}</code></pre>\r\n\r\n<h4>7. Contoh Layout Sederhana</h4>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    justify-content: center;\r\n    align-items: center;\r\n    gap: 20px;\r\n}\r\n\r\n.box {\r\n    width: 150px;\r\n    height: 100px;\r\n    background-color: lightblue;\r\n}</code></pre>\r\n\r\n<p>Kode tersebut membuat elemen box disusun berdampingan, berada di tengah container pada sumbu utama dan sumbu silang, serta memiliki jarak 20px.</p>\r\n\r\n<h4>8. Kesimpulan</h4>\r\n\r\n<p>Display menentukan cara elemen ditampilkan, Flexbox membantu menyusun elemen, gap mengatur jarak, justify-content dan align-items mengatur posisi, sedangkan position digunakan untuk menentukan metode penempatan elemen. Dengan menggabungkan konsep-konsep tersebut, kita dapat membangun layout website yang lebih terstruktur.</p>', NULL, 10, NULL),
(8, 2, 3, 'practice', 'Code Practice: Layout Design', '<h3>Praktik CSS Layout Design</h3>\r\n\r\n<p>Pada praktik ini, kamu akan membuat layout sederhana menggunakan CSS Flexbox. Layout yang dibuat terdiri dari tiga kartu yang disusun berdampingan dengan jarak yang teratur.</p>\r\n\r\n<h4>Tujuan Praktik</h4>\r\n\r\n<ul>\r\n<li>Menggunakan display: flex untuk menyusun elemen.</li>\r\n<li>Mengatur jarak antar elemen menggunakan gap.</li>\r\n<li>Mengatur posisi elemen menggunakan justify-content.</li>\r\n<li>Mengatur posisi vertikal menggunakan align-items.</li>\r\n<li>Menggunakan border, padding, dan border-radius untuk mempercantik tampilan.</li>\r\n</ul>\r\n\r\n<h4>1. Siapkan HTML</h4>\r\n\r\n<p>Buat struktur HTML berikut untuk menampilkan tiga kartu informasi.</p>\r\n\r\n<pre><code>&lt;div class=\"container\"&gt;\r\n    &lt;div class=\"card\"&gt;\r\n        &lt;h2&gt;Card 1&lt;/h2&gt;\r\n        &lt;p&gt;Konten kartu pertama.&lt;/p&gt;\r\n    &lt;/div&gt;\r\n\r\n    &lt;div class=\"card\"&gt;\r\n        &lt;h2&gt;Card 2&lt;/h2&gt;\r\n        &lt;p&gt;Konten kartu kedua.&lt;/p&gt;\r\n    &lt;/div&gt;\r\n\r\n    &lt;div class=\"card\"&gt;\r\n        &lt;h2&gt;Card 3&lt;/h2&gt;\r\n        &lt;p&gt;Konten kartu ketiga.&lt;/p&gt;\r\n    &lt;/div&gt;\r\n&lt;/div&gt;</code></pre>\r\n\r\n<h4>2. Buat Layout Flexbox</h4>\r\n\r\n<p>Gunakan CSS berikut agar ketiga kartu dapat disusun secara berdampingan.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    justify-content: center;\r\n    align-items: center;\r\n    gap: 20px;\r\n}</code></pre>\r\n\r\n<p>Display flex menyusun kartu secara horizontal, justify-content mengatur posisi pada sumbu utama, align-items mengatur posisi pada sumbu silang, dan gap memberikan jarak antar kartu.</p>\r\n\r\n<h4>3. Styling Kartu</h4>\r\n\r\n<p>Tambahkan CSS berikut untuk mengatur tampilan kartu.</p>\r\n\r\n<pre><code>.card {\r\n    width: 200px;\r\n    padding: 20px;\r\n    background-color: lightblue;\r\n    border: 2px solid blue;\r\n    border-radius: 10px;\r\n    box-sizing: border-box;\r\n}</code></pre>\r\n\r\n<h4>4. Styling Container</h4>\r\n\r\n<p>Agar layout lebih menarik dan memiliki ruang yang cukup, tambahkan styling berikut.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    justify-content: center;\r\n    align-items: center;\r\n    gap: 20px;\r\n    min-height: 300px;\r\n    background-color: #f2f2f2;\r\n    padding: 20px;\r\n}</code></pre>\r\n\r\n<h4>5. Tugas Praktik</h4>\r\n\r\n<ul>\r\n<li>Buat tiga kartu informasi menggunakan div.</li>\r\n<li>Susun ketiga kartu menggunakan display: flex.</li>\r\n<li>Gunakan gap sebesar 20px.</li>\r\n<li>Atur posisi kartu agar berada di tengah container.</li>\r\n<li>Berikan width sebesar 200px pada setiap kartu.</li>\r\n<li>Tambahkan padding sebesar 20px.</li>\r\n<li>Gunakan border berwarna blue.</li>\r\n<li>Tambahkan border-radius sebesar 10px.</li>\r\n<li>Gunakan box-sizing: border-box.</li>\r\n</ul>\r\n\r\n<h4>6. Tantangan Tambahan</h4>\r\n\r\n<p>Cobalah ubah justify-content menjadi space-between, lalu space-around. Perhatikan perbedaan jarak dan posisi kartu.</p>\r\n\r\n<p>Tambahkan juga property flex-wrap: wrap agar kartu dapat berpindah baris ketika ruang container tidak mencukupi.</p>\r\n\r\n<pre><code>.container {\r\n    display: flex;\r\n    flex-wrap: wrap;\r\n    gap: 20px;\r\n}</code></pre>\r\n\r\n<p><strong>Jika kamu berhasil membuat tiga kartu yang tersusun rapi menggunakan Flexbox, berarti kamu sudah mempraktikkan dasar CSS Layout Design.</strong></p>', NULL, 20, NULL),
(9, 2, 4, 'minigame', 'Mini Game: Layout Design', '<h3>Mini Game: CSS Layout Design</h3>\r\n\r\n<p>Selamat datang di Mini Game CSS Layout Design! Pada permainan ini, kamu akan menguji pemahamanmu tentang cara mengatur tata letak elemen website menggunakan CSS.</p>\r\n\r\n<h4>Cara Bermain</h4>\r\n\r\n<ul>\r\n<li>Jawab setiap pertanyaan pilihan ganda dengan memilih jawaban yang paling tepat.</li>\r\n<li>Perhatikan fungsi property display dalam mengatur tampilan elemen.</li>\r\n<li>Pahami cara kerja Flexbox dalam menyusun elemen.</li>\r\n<li>Pelajari fungsi gap, justify-content, dan align-items.</li>\r\n<li>Kenali penggunaan position dalam mengatur penempatan elemen.</li>\r\n</ul>\r\n\r\n<h4>Materi yang Akan Diuji</h4>\r\n\r\n<ul>\r\n<li>Display block, inline, dan inline-block.</li>\r\n<li>Penggunaan display: flex.</li>\r\n<li>Pengaturan jarak menggunakan gap.</li>\r\n<li>Pengaturan posisi menggunakan justify-content.</li>\r\n<li>Pengaturan posisi silang menggunakan align-items.</li>\r\n<li>Penggunaan position: relative, absolute, dan fixed.</li>\r\n<li>Penerapan Flexbox untuk membuat layout sederhana.</li>\r\n</ul>\r\n\r\n<p><strong>Siap bermain? Uji kemampuanmu dalam mengatur layout website menggunakan CSS!</strong></p>', NULL, 20, NULL),
(10, 2, 5, 'quiz', 'Final Quiz: Layout Design', '<h3>Final Quiz: CSS Layout Design</h3>\r\n\r\n<p>Selamat datang di Final Quiz CSS Layout Design! Quiz ini bertujuan untuk menguji pemahamanmu mengenai cara mengatur susunan, posisi, dan tampilan elemen pada halaman website menggunakan CSS.</p>\r\n\r\n<h4>Materi yang Akan Diujikan</h4>\r\n\r\n<ul>\r\n<li>Penggunaan display block, inline, dan inline-block.</li>\r\n<li>Penggunaan display: flex untuk menyusun elemen.</li>\r\n<li>Pengaturan jarak antar elemen menggunakan gap.</li>\r\n<li>Penggunaan justify-content untuk mengatur posisi pada sumbu utama.</li>\r\n<li>Penggunaan align-items untuk mengatur posisi pada sumbu silang.</li>\r\n<li>Penggunaan position: relative, absolute, dan fixed.</li>\r\n<li>Penggunaan flex-wrap untuk mengatur perpindahan baris elemen.</li>\r\n</ul>\r\n\r\n<h4>Petunjuk Quiz</h4>\r\n\r\n<ul>\r\n<li>Baca setiap pertanyaan dengan teliti.</li>\r\n<li>Pilih satu jawaban yang paling tepat.</li>\r\n<li>Kerjakan semua pertanyaan secara mandiri.</li>\r\n<li>Periksa kembali jawaban sebelum menyelesaikan quiz.</li>\r\n</ul>\r\n\r\n<p>Quiz ini terdiri dari 5 pertanyaan pilihan ganda. Kerjakan dengan baik dan tunjukkan pemahamanmu tentang CSS Layout Design!</p>', NULL, 40, NULL),
(11, 3, 1, 'learn', 'Learn: Box Model', '<h3>Mengenal CSS Box Model</h3>\r\n\r\n<p>CSS Box Model merupakan konsep yang menjelaskan bagaimana setiap elemen HTML ditampilkan sebagai sebuah kotak pada halaman website. Setiap kotak memiliki beberapa bagian yang memengaruhi ukuran dan jarak elemen.</p>\r\n\r\n<p>Box Model terdiri dari empat bagian utama, yaitu content, padding, border, dan margin.</p>\r\n\r\n<h4>1. Content</h4>\r\n\r\n<p>Content merupakan bagian utama dari sebuah elemen yang berisi teks, gambar, atau konten lainnya. Ukuran content dapat diatur menggunakan property <code>width</code> dan <code>height</code>.</p>\r\n\r\n<pre><code>div {\r\n    width: 200px;\r\n    height: 100px;\r\n}</code></pre>\r\n\r\n<p>Contoh tersebut mengatur lebar content menjadi 200 piksel dan tinggi content menjadi 100 piksel.</p>\r\n\r\n<h4>2. Padding</h4>\r\n\r\n<p>Padding adalah ruang kosong yang berada di antara content dan border. Padding digunakan agar konten tidak terlalu dekat dengan garis tepi elemen.</p>\r\n\r\n<pre><code>div {\r\n    padding: 20px;\r\n}</code></pre>\r\n\r\n<p>Contoh tersebut memberikan ruang sebesar 20 piksel di seluruh sisi content.</p>\r\n\r\n<p>Padding juga dapat diatur pada sisi tertentu:</p>\r\n\r\n<pre><code>padding-top: 10px;\r\npadding-right: 20px;\r\npadding-bottom: 15px;\r\npadding-left: 25px;</code></pre>\r\n\r\n<h4>3. Border</h4>\r\n\r\n<p>Border merupakan garis tepi yang mengelilingi content dan padding. Border dapat diatur menggunakan ketebalan, jenis garis, dan warna.</p>\r\n\r\n<pre><code>div {\r\n    border: 2px solid black;\r\n}</code></pre>\r\n\r\n<p>Penjelasan:</p>\r\n\r\n<ul>\r\n<li><strong>2px:</strong> Ketebalan garis.</li>\r\n<li><strong>solid:</strong> Jenis garis lurus.</li>\r\n<li><strong>black:</strong> Warna garis hitam.</li>\r\n</ul>\r\n\r\n<h4>4. Margin</h4>\r\n\r\n<p>Margin adalah ruang kosong di luar border yang digunakan untuk memberikan jarak antara suatu elemen dengan elemen lainnya.</p>\r\n\r\n<pre><code>div {\r\n    margin: 20px;\r\n}</code></pre>\r\n\r\n<p>Contoh tersebut memberikan jarak sebesar 20 piksel di luar kotak pada seluruh sisi.</p>\r\n\r\n<p>Margin juga dapat diatur pada sisi tertentu:</p>\r\n\r\n<pre><code>margin-top: 10px;\r\nmargin-right: 20px;\r\nmargin-bottom: 15px;\r\nmargin-left: 25px;</code></pre>\r\n\r\n<h4>5. Memahami Box Model</h4>\r\n\r\n<p>Urutan bagian Box Model dari dalam ke luar adalah:</p>\r\n\r\n<ol>\r\n<li><strong>Content:</strong> Isi elemen.</li>\r\n<li><strong>Padding:</strong> Ruang antara content dan border.</li>\r\n<li><strong>Border:</strong> Garis tepi elemen.</li>\r\n<li><strong>Margin:</strong> Ruang di luar border.</li>\r\n</ol>\r\n\r\n<p>Keempat bagian ini memengaruhi ukuran dan posisi elemen pada halaman website.</p>\r\n\r\n<h4>6. Contoh Box Model</h4>\r\n\r\n<pre><code>div {\r\n    width: 200px;\r\n    padding: 20px;\r\n    border: 5px solid black;\r\n    margin: 30px;\r\n}</code></pre>\r\n\r\n<p>Dalam contoh tersebut, elemen memiliki lebar content sebesar 200px, padding 20px di setiap sisi, border 5px di setiap sisi, dan margin 30px di setiap sisi.</p>\r\n\r\n<p>Jika menggunakan pengaturan ukuran default <code>box-sizing: content-box</code>, lebar keseluruhan kotak yang mencakup content, padding, dan border adalah:</p>\r\n\r\n<p><strong>200px + 40px padding + 10px border = 250px.</strong></p>\r\n\r\n<p>Margin tidak termasuk dalam ukuran kotak tersebut, tetapi menambah jarak di luar kotak.</p>\r\n\r\n<h4>7. Kesimpulan</h4>\r\n\r\n<p>CSS Box Model membantu kita memahami bagaimana ukuran dan jarak elemen HTML diatur. Dengan memahami content, padding, border, dan margin, kita dapat membuat layout website yang lebih rapi dan teratur.</p>', NULL, 10, NULL),
(12, 3, 2, 'understand', 'Understand the Code: Box Model', '<h3>Memahami CSS Box Model</h3>\r\n\r\n<p>Setiap elemen HTML yang ditampilkan pada halaman website dapat dianggap sebagai sebuah kotak. CSS Box Model membantu kita memahami bagaimana ukuran kotak dan jarak di sekitarnya bekerja.</p>\r\n\r\n<h4>1. Memahami Content</h4>\r\n\r\n<p>Content adalah bagian utama yang berisi teks, gambar, atau elemen lainnya. Property <code>width</code> dan <code>height</code> digunakan untuk mengatur ukuran content.</p>\r\n\r\n<pre><code>div {\r\n    width: 300px;\r\n    height: 150px;\r\n}</code></pre>\r\n\r\n<p>Kode tersebut mengatur lebar content menjadi 300px dan tinggi content menjadi 150px.</p>\r\n\r\n<h4>2. Memahami Padding</h4>\r\n\r\n<p>Padding merupakan ruang di dalam kotak yang memisahkan content dengan border.</p>\r\n\r\n<pre><code>div {\r\n    padding: 20px;\r\n}</code></pre>\r\n\r\n<p>Artinya, ruang sebesar 20px diberikan pada sisi atas, kanan, bawah, dan kiri content.</p>\r\n\r\n<p>Padding dapat diatur secara berbeda pada setiap sisi:</p>\r\n\r\n<pre><code>div {\r\n    padding-top: 10px;\r\n    padding-right: 20px;\r\n    padding-bottom: 30px;\r\n    padding-left: 40px;\r\n}</code></pre>\r\n\r\n<h4>3. Memahami Border</h4>\r\n\r\n<p>Border merupakan garis tepi yang mengelilingi content dan padding.</p>\r\n\r\n<pre><code>div {\r\n    border: 5px solid red;\r\n}</code></pre>\r\n\r\n<p>Kode tersebut memberikan garis tepi merah dengan ketebalan 5px dan jenis garis solid.</p>\r\n\r\n<p>Border juga dapat diatur menggunakan property terpisah:</p>\r\n\r\n<pre><code>border-width: 5px;\r\nborder-style: solid;\r\nborder-color: red;</code></pre>\r\n\r\n<h4>4. Memahami Margin</h4>\r\n\r\n<p>Margin digunakan untuk memberikan jarak di luar border agar elemen tidak terlalu berdekatan dengan elemen lainnya.</p>\r\n\r\n<pre><code>div {\r\n    margin: 30px;\r\n}</code></pre>\r\n\r\n<p>Contoh tersebut memberikan jarak luar sebesar 30px pada setiap sisi elemen.</p>\r\n\r\n<h4>5. Menghitung Ukuran Kotak</h4>\r\n\r\n<p>Perhatikan kode berikut:</p>\r\n\r\n<pre><code>div {\r\n    width: 200px;\r\n    padding: 20px;\r\n    border: 5px solid black;\r\n    margin: 30px;\r\n}</code></pre>\r\n\r\n<p>Jika menggunakan <code>box-sizing: content-box</code>, perhitungan lebar kotak adalah:</p>\r\n\r\n<ul>\r\n<li>Content: 200px.</li>\r\n<li>Padding kiri dan kanan: 20px + 20px = 40px.</li>\r\n<li>Border kiri dan kanan: 5px + 5px = 10px.</li>\r\n</ul>\r\n\r\n<p><strong>Total lebar kotak tanpa margin = 200px + 40px + 10px = 250px.</strong></p>\r\n\r\n<p>Jika margin kiri dan kanan ikut dihitung sebagai ruang yang digunakan, total ruang horizontal menjadi 250px + 60px = 310px.</p>\r\n\r\n<h4>6. Mengenal Box-sizing</h4>\r\n\r\n<p>Property <code>box-sizing</code> digunakan untuk menentukan bagaimana ukuran width dan height dihitung.</p>\r\n\r\n<pre><code>div {\r\n    width: 200px;\r\n    padding: 20px;\r\n    border: 5px solid black;\r\n    box-sizing: border-box;\r\n}</code></pre>\r\n\r\n<p>Dengan <code>box-sizing: border-box</code>, ukuran width 200px sudah mencakup content, padding, dan border. Hal ini memudahkan kita mengatur ukuran elemen.</p>\r\n\r\n<h4>7. Kesimpulan</h4>\r\n\r\n<p>Content, padding, border, dan margin memiliki fungsi yang berbeda. Content berisi isi elemen, padding memberikan ruang di dalam kotak, border menjadi garis tepi, dan margin memberikan jarak di luar kotak. Property box-sizing juga membantu mengatur perhitungan ukuran elemen dengan lebih mudah.</p>', NULL, 10, NULL),
(13, 3, 3, 'practice', 'Code Practice: Box Model', '<h3>Praktik CSS Box Model</h3>\r\n\r\n<p>Pada latihan ini, kamu akan membuat sebuah kotak informasi menggunakan CSS Box Model. Kamu akan mengatur ukuran kotak, ruang di dalam kotak, garis tepi, dan jarak antar elemen.</p>\r\n\r\n<h4>Tujuan Praktik</h4>\r\n\r\n<ul>\r\n<li>Mengatur lebar dan tinggi elemen menggunakan width dan height.</li>\r\n<li>Menambahkan padding untuk memberikan ruang di dalam kotak.</li>\r\n<li>Menambahkan border untuk membuat garis tepi.</li>\r\n<li>Mengatur margin untuk memberikan jarak antar elemen.</li>\r\n<li>Menggunakan box-sizing agar ukuran kotak lebih mudah dikontrol.</li>\r\n</ul>\r\n\r\n<h4>1. Siapkan HTML</h4>\r\n\r\n<p>Buat sebuah elemen div dengan class box dan isi dengan teks informasi.</p>\r\n\r\n<pre><code>&lt;div class=\"box\"&gt;\r\n    &lt;h2&gt;Kotak Informasi&lt;/h2&gt;\r\n    &lt;p&gt;Ini adalah contoh penerapan CSS Box Model.&lt;/p&gt;\r\n&lt;/div&gt;</code></pre>\r\n\r\n<h4>2. Atur CSS Kotak</h4>\r\n\r\n<p>Tambahkan CSS berikut untuk mengatur tampilan kotak informasi.</p>\r\n\r\n<pre><code>.box {\r\n    width: 300px;\r\n    background-color: lightblue;\r\n    padding: 20px;\r\n    border: 5px solid blue;\r\n    margin: 30px;\r\n}</code></pre>\r\n\r\n<h4>3. Tambahkan Styling Tambahan</h4>\r\n\r\n<p>Agar tampilannya lebih menarik, tambahkan beberapa property berikut.</p>\r\n\r\n<pre><code>.box {\r\n    width: 300px;\r\n    background-color: lightblue;\r\n    padding: 20px;\r\n    border: 5px solid blue;\r\n    margin: 30px;\r\n    border-radius: 10px;\r\n    box-sizing: border-box;\r\n}</code></pre>\r\n\r\n<h4>4. Tugas Praktik</h4>\r\n\r\n<ul>\r\n<li>Buat kotak informasi dengan lebar 300px.</li>\r\n<li>Gunakan background berwarna lightblue.</li>\r\n<li>Tambahkan padding sebesar 20px.</li>\r\n<li>Buat border berwarna blue dengan ketebalan 5px.</li>\r\n<li>Tambahkan margin sebesar 30px.</li>\r\n<li>Gunakan border-radius sebesar 10px agar sudut kotak membulat.</li>\r\n<li>Gunakan box-sizing: border-box.</li>\r\n</ul>\r\n\r\n<h4>5. Tantangan Tambahan</h4>\r\n\r\n<p>Cobalah ubah padding menjadi 30px, border menjadi 3px solid green, dan margin menjadi 50px. Perhatikan bagaimana tampilan dan jarak kotak berubah.</p>\r\n\r\n<p><strong>Jika kamu berhasil membuat kotak informasi sesuai instruksi, berarti kamu sudah memahami penerapan dasar CSS Box Model.</strong></p>', NULL, 20, NULL),
(14, 3, 4, 'minigame', 'Mini Game: Box Model', '<h3>Mini Game: CSS Box Model</h3>\r\n\r\n<p>Selamat datang di Mini Game CSS Box Model! Pada permainan ini, kamu akan menguji pemahamanmu tentang content, padding, border, margin, width, height, dan box-sizing.</p>\r\n\r\n<h4>Cara Bermain</h4>\r\n\r\n<ul>\r\n<li>Jawab setiap pertanyaan pilihan ganda dengan memilih jawaban yang paling tepat.</li>\r\n<li>Perhatikan fungsi setiap property CSS yang ditanyakan.</li>\r\n<li>Pahami bagaimana padding, border, dan margin memengaruhi ukuran serta jarak elemen.</li>\r\n<li>Selesaikan semua pertanyaan untuk menguji pemahamanmu.</li>\r\n</ul>\r\n\r\n<h4>Materi yang Akan Diuji</h4>\r\n\r\n<ul>\r\n<li>Fungsi content dalam CSS Box Model.</li>\r\n<li>Fungsi padding sebagai ruang di dalam elemen.</li>\r\n<li>Fungsi border sebagai garis tepi elemen.</li>\r\n<li>Fungsi margin sebagai jarak di luar elemen.</li>\r\n<li>Perhitungan ukuran total kotak.</li>\r\n<li>Penggunaan box-sizing: border-box.</li>\r\n<li>Pengaturan ukuran dan jarak elemen menggunakan CSS.</li>\r\n</ul>\r\n\r\n<p><strong>Siap bermain? Uji pemahamanmu dan selesaikan tantangan CSS Box Model ini!</strong></p>', NULL, 20, NULL),
(15, 3, 5, 'quiz', 'Final Quiz: Box Model', '<h3>Final Quiz: CSS Box Model</h3>\r\n\r\n<p>Selamat datang di Final Quiz CSS Box Model! Quiz ini bertujuan untuk menguji pemahamanmu tentang struktur kotak pada CSS serta bagaimana ukuran dan jarak setiap elemen diatur.</p>\r\n\r\n<h4>Materi yang Akan Diujikan</h4>\r\n\r\n<ul>\r\n<li>Pengertian content dalam CSS Box Model.</li>\r\n<li>Fungsi padding dan cara menggunakannya.</li>\r\n<li>Fungsi border dan pengaturan garis tepi.</li>\r\n<li>Fungsi margin dalam mengatur jarak antar elemen.</li>\r\n<li>Perhitungan ukuran total kotak menggunakan width, padding, dan border.</li>\r\n<li>Penggunaan box-sizing: border-box.</li>\r\n</ul>\r\n\r\n<h4>Petunjuk Quiz</h4>\r\n\r\n<ul>\r\n<li>Baca setiap pertanyaan dengan teliti.</li>\r\n<li>Pilih satu jawaban yang paling tepat.</li>\r\n<li>Kerjakan semua pertanyaan secara mandiri.</li>\r\n<li>Periksa kembali jawaban sebelum menyelesaikan quiz.</li>\r\n</ul>\r\n\r\n<p>Quiz ini terdiri dari 5 pertanyaan pilihan ganda. Kerjakan dengan baik dan tunjukkan pemahamanmu tentang CSS Box Model!</p>', NULL, 40, NULL),
(16, 4, 1, 'learn', 'Learn: Styling Basics', '<h3>Mengenal Styling Basics pada CSS</h3>\r\n\r\n<p>CSS memungkinkan kita mengubah tampilan elemen HTML agar website terlihat lebih menarik, rapi, dan mudah dibaca. Pada materi ini, kita akan mempelajari beberapa styling dasar yang sering digunakan dalam pembuatan website.</p>\r\n\r\n<h4>1. Mengubah Warna Teks</h4>\r\n\r\n<p>Property <code>color</code> digunakan untuk mengubah warna teks pada sebuah elemen HTML.</p>\r\n\r\n<pre><code>h1 {\r\n    color: blue;\r\n}\r\n\r\np {\r\n    color: green;\r\n}</code></pre>\r\n\r\n<p>Contoh di atas akan membuat judul berwarna biru dan paragraf berwarna hijau.</p>\r\n\r\n<h4>2. Mengubah Warna Background</h4>\r\n\r\n<p>Property <code>background-color</code> digunakan untuk mengatur warna latar belakang suatu elemen.</p>\r\n\r\n<pre><code>body {\r\n    background-color: lightblue;\r\n}\r\n\r\nh1 {\r\n    background-color: yellow;\r\n}</code></pre>\r\n\r\n<p>Dengan property tersebut, kita dapat memberikan warna pada halaman maupun elemen tertentu.</p>\r\n\r\n<h4>3. Mengatur Ukuran dan Jenis Font</h4>\r\n\r\n<p>CSS menyediakan beberapa property untuk mengatur tampilan tulisan, seperti <code>font-size</code> dan <code>font-family</code>.</p>\r\n\r\n<pre><code>p {\r\n    font-size: 18px;\r\n    font-family: Arial, sans-serif;\r\n}</code></pre>\r\n\r\n<ul>\r\n<li><strong>font-size:</strong> Mengatur ukuran tulisan.</li>\r\n<li><strong>font-family:</strong> Mengatur jenis atau gaya font.</li>\r\n</ul>\r\n\r\n<h4>4. Mengatur Posisi Teks</h4>\r\n\r\n<p>Property <code>text-align</code> digunakan untuk mengatur posisi teks, misalnya rata kiri, tengah, atau kanan.</p>\r\n\r\n<pre><code>h1 {\r\n    text-align: center;\r\n}\r\n\r\np {\r\n    text-align: left;\r\n}</code></pre>\r\n\r\n<p>Value yang sering digunakan antara lain:</p>\r\n\r\n<ul>\r\n<li><code>left</code> untuk rata kiri.</li>\r\n<li><code>center</code> untuk rata tengah.</li>\r\n<li><code>right</code> untuk rata kanan.</li>\r\n<li><code>justify</code> untuk rata kiri dan kanan.</li>\r\n</ul>\r\n\r\n<h4>5. Menambahkan Border</h4>\r\n\r\n<p>Property <code>border</code> digunakan untuk memberikan garis tepi pada sebuah elemen HTML.</p>\r\n\r\n<pre><code>div {\r\n    border: 2px solid black;\r\n}</code></pre>\r\n\r\n<p>Penjelasan:</p>\r\n\r\n<ul>\r\n<li><strong>2px:</strong> Ketebalan garis.</li>\r\n<li><strong>solid:</strong> Jenis garis.</li>\r\n<li><strong>black:</strong> Warna garis.</li>\r\n</ul>\r\n\r\n<h4>6. Contoh Penggunaan Styling Basics</h4>\r\n\r\n<p>Berikut contoh penggunaan beberapa property CSS secara bersamaan:</p>\r\n\r\n<pre><code>h1 {\r\n    color: white;\r\n    background-color: blue;\r\n    font-size: 30px;\r\n    text-align: center;\r\n}\r\n\r\np {\r\n    color: black;\r\n    font-size: 18px;\r\n    font-family: Arial, sans-serif;\r\n}\r\n\r\ndiv {\r\n    border: 2px solid black;\r\n}</code></pre>\r\n\r\n<p>Dengan menggabungkan beberapa property CSS, kita dapat membuat tampilan website menjadi lebih menarik dan mudah disesuaikan.</p>\r\n\r\n<h4>Kesimpulan</h4>\r\n\r\n<p>Styling Basics merupakan dasar penting dalam mempelajari CSS. Dengan memahami color, background-color, font-size, font-family, text-align, dan border, kita sudah dapat mengubah tampilan HTML menjadi lebih menarik dan terstruktur.</p>', NULL, 10, NULL),
(17, 4, 2, 'understand', 'Understand the Code: Styling Basics', '<h3>Memahami Kode Styling Basics</h3>\r\n\r\n<p>Pada materi sebelumnya, kita sudah mempelajari beberapa property CSS yang digunakan untuk mengatur tampilan website. Sekarang, kita akan memahami bagaimana property tersebut bekerja ketika digabungkan dalam satu aturan CSS.</p>\r\n\r\n<h4>1. Memahami Penggunaan Color</h4>\r\n\r\n<p>Property <code>color</code> digunakan untuk mengubah warna teks suatu elemen.</p>\r\n\r\n<pre><code>h1 {\r\n    color: red;\r\n}</code></pre>\r\n\r\n<p>Penjelasan:</p>\r\n\r\n<ul>\r\n<li><code>h1</code> merupakan selector yang memilih elemen judul.</li>\r\n<li><code>color</code> merupakan property untuk mengubah warna teks.</li>\r\n<li><code>red</code> merupakan value yang menentukan warna teks menjadi merah.</li>\r\n</ul>\r\n\r\n<h4>2. Memahami Background-color</h4>\r\n\r\n<p>Property <code>background-color</code> digunakan untuk memberikan warna latar belakang pada elemen.</p>\r\n\r\n<pre><code>p {\r\n    background-color: yellow;\r\n}</code></pre>\r\n\r\n<p>Kode tersebut membuat latar belakang paragraf menjadi kuning. Warna background tidak mengubah warna teks secara otomatis.</p>\r\n\r\n<h4>3. Memahami Font-size dan Font-family</h4>\r\n\r\n<p>Perhatikan contoh kode berikut:</p>\r\n\r\n<pre><code>p {\r\n    font-size: 20px;\r\n    font-family: Arial, sans-serif;\r\n}</code></pre>\r\n\r\n<p>Penjelasan:</p>\r\n\r\n<ul>\r\n<li><code>font-size: 20px;</code> mengatur ukuran teks menjadi 20 piksel.</li>\r\n<li><code>font-family: Arial, sans-serif;</code> menggunakan font Arial. Jika Arial tidak tersedia, browser dapat menggunakan font sans-serif yang sesuai.</li>\r\n</ul>\r\n\r\n<h4>4. Memahami Text-align</h4>\r\n\r\n<p>Property <code>text-align</code> digunakan untuk mengatur perataan teks.</p>\r\n\r\n<pre><code>h1 {\r\n    text-align: center;\r\n}\r\n\r\np {\r\n    text-align: right;\r\n}</code></pre>\r\n\r\n<p>Hasilnya:</p>\r\n\r\n<ul>\r\n<li>Judul akan berada di tengah.</li>\r\n<li>Paragraf akan memiliki posisi teks rata kanan.</li>\r\n</ul>\r\n\r\n<h4>5. Memahami Border</h4>\r\n\r\n<p>Border digunakan untuk memberikan garis tepi pada elemen HTML.</p>\r\n\r\n<pre><code>div {\r\n    border: 3px solid blue;\r\n}</code></pre>\r\n\r\n<p>Property border pada contoh tersebut memiliki tiga bagian:</p>\r\n\r\n<ul>\r\n<li><strong>3px:</strong> Menentukan ketebalan garis.</li>\r\n<li><strong>solid:</strong> Menentukan jenis garis lurus.</li>\r\n<li><strong>blue:</strong> Menentukan warna garis menjadi biru.</li>\r\n</ul>\r\n\r\n<h4>6. Menggabungkan Beberapa Property CSS</h4>\r\n\r\n<p>Berikut contoh penerapan beberapa property CSS sekaligus:</p>\r\n\r\n<pre><code>&lt;h1&gt;Website Saya&lt;/h1&gt;\r\n&lt;p&gt;Saya sedang belajar CSS.&lt;/p&gt;\r\n&lt;div&gt;Ini adalah kotak.&lt;/div&gt;</code></pre>\r\n\r\n<p>CSS:</p>\r\n\r\n<pre><code>h1 {\r\n    color: white;\r\n    background-color: navy;\r\n    text-align: center;\r\n}\r\n\r\np {\r\n    color: green;\r\n    font-size: 18px;\r\n    font-family: Arial, sans-serif;\r\n}\r\n\r\ndiv {\r\n    border: 2px solid black;\r\n}</code></pre>\r\n\r\n<p>Penjelasan:</p>\r\n\r\n<ul>\r\n<li>Judul memiliki teks putih, background navy, dan posisi teks di tengah.</li>\r\n<li>Paragraf memiliki teks hijau dan ukuran 18px dengan font Arial.</li>\r\n<li>Elemen div memiliki garis tepi berwarna hitam dengan ketebalan 2px.</li>\r\n</ul>\r\n\r\n<h4>7. Kesimpulan</h4>\r\n\r\n<p>Property CSS dapat digabungkan dalam satu selector untuk menghasilkan tampilan yang sesuai dengan kebutuhan. Dengan memahami fungsi setiap property, kita dapat mengatur tampilan elemen HTML secara lebih terarah.</p>', NULL, 10, NULL);
INSERT INTO `lessons` (`id`, `level_id`, `step_no`, `type`, `title`, `content`, `starter_code`, `xp_reward`, `check_rules`) VALUES
(18, 4, 3, 'practice', 'Code Practice: Styling Basics', '<h3>Code Practice: Styling Basics</h3>\r\n\r\n<p>Saatnya mencoba mengatur tampilan halaman web menggunakan beberapa property CSS. Dalam latihan ini, kamu akan membuat halaman sederhana dengan judul, paragraf, dan kotak informasi.</p>\r\n\r\n<h4>Tujuan Latihan</h4>\r\n\r\n<ul>\r\n<li>Menggunakan property color.</li>\r\n<li>Menggunakan property background-color.</li>\r\n<li>Mengatur ukuran dan jenis font.</li>\r\n<li>Mengatur perataan teks.</li>\r\n<li>Menambahkan border pada elemen.</li>\r\n</ul>\r\n\r\n<h4>Instruksi Latihan</h4>\r\n\r\n<p>Buat halaman HTML dengan ketentuan berikut:</p>\r\n\r\n<ol>\r\n<li>Buat judul <strong>Website Belajar CSS</strong>.</li>\r\n<li>Ubah warna judul menjadi putih.</li>\r\n<li>Berikan background judul berwarna navy.</li>\r\n<li>Posisikan judul di tengah menggunakan <code>text-align</code>.</li>\r\n<li>Buat paragraf berisi <strong>CSS membantu saya membuat tampilan website menjadi lebih menarik.</strong></li>\r\n<li>Atur ukuran paragraf menjadi 18px dan gunakan font Arial.</li>\r\n<li>Buat sebuah elemen div berisi teks <strong>Ini adalah kotak informasi.</strong></li>\r\n<li>Berikan border pada div dengan ketebalan 2px, garis solid, dan warna hitam.</li>\r\n<li>Berikan background halaman berwarna <code>#f0f8ff</code>.</li>\r\n</ol>\r\n\r\n<h4>Template HTML</h4>\r\n\r\n<p>Gunakan kode berikut sebagai dasar latihan:</p>\r\n\r\n<pre><code>&lt;!DOCTYPE html&gt;\r\n&lt;html&gt;\r\n&lt;head&gt;\r\n    &lt;title&gt;Latihan Styling Basics&lt;/title&gt;\r\n    &lt;style&gt;\r\n        /* Tulis CSS kamu di sini */\r\n\r\n    &lt;/style&gt;\r\n&lt;/head&gt;\r\n&lt;body&gt;\r\n\r\n    &lt;h1&gt;Website Belajar CSS&lt;/h1&gt;\r\n\r\n    &lt;p&gt;CSS membantu saya membuat tampilan website menjadi lebih menarik.&lt;/p&gt;\r\n\r\n    &lt;div&gt;Ini adalah kotak informasi.&lt;/div&gt;\r\n\r\n&lt;/body&gt;\r\n&lt;/html&gt;</code></pre>\r\n\r\n<h4>Petunjuk Pengerjaan</h4>\r\n\r\n<p>Gunakan selector <code>h1</code> untuk mengatur judul, selector <code>p</code> untuk mengatur paragraf, selector <code>div</code> untuk mengatur kotak informasi, dan selector <code>body</code> untuk mengatur background halaman.</p>\r\n\r\n<p>Property yang dapat digunakan antara lain:</p>\r\n\r\n<pre><code>color\r\nbackground-color\r\nfont-size\r\nfont-family\r\ntext-align\r\nborder</code></pre>\r\n\r\n<h4>Tantangan Tambahan</h4>\r\n\r\n<ul>\r\n<li>Coba ubah warna background judul menjadi warna lain.</li>\r\n<li>Coba ubah ukuran paragraf menjadi 22px.</li>\r\n<li>Coba ubah ketebalan border kotak menjadi 4px.</li>\r\n<li>Coba tambahkan <code>text-align: center;</code> pada kotak informasi.</li>\r\n</ul>\r\n\r\n<p><strong>Selamat mengerjakan!</strong> Cobalah menyelesaikan latihan tanpa melihat contoh kode lengkap dari luar.</p>', NULL, 20, NULL),
(19, 4, 4, 'minigame', 'Mini Game: Styling Basics', '<h3>Mini Game: Styling Basics 🎮</h3>\r\n\r\n<p>Selamat datang di mini game Styling Basics! Dalam permainan ini, kamu akan menguji pengetahuan tentang berbagai property CSS yang digunakan untuk mempercantik tampilan website.</p>\r\n\r\n<h4>Aturan Permainan</h4>\r\n\r\n<ul>\r\n<li>Terdapat 7 pertanyaan.</li>\r\n<li>Setiap pertanyaan memiliki 4 pilihan jawaban.</li>\r\n<li>Pilih satu jawaban yang paling tepat.</li>\r\n<li>Perhatikan fungsi setiap property CSS sebelum menjawab.</li>\r\n<li>Selesaikan semua pertanyaan untuk menguji pemahamanmu.</li>\r\n</ul>\r\n\r\n<h4>Materi yang Akan Diuji</h4>\r\n\r\n<ul>\r\n<li>Property color.</li>\r\n<li>Property background-color.</li>\r\n<li>Property font-size.</li>\r\n<li>Property font-family.</li>\r\n<li>Property text-align.</li>\r\n<li>Property border.</li>\r\n<li>Penggabungan beberapa property CSS.</li>\r\n</ul>\r\n\r\n<p>Siap menguji kemampuan styling CSS-mu? Pilih jawaban yang benar dan selesaikan semua tantangan!</p>\r\n\r\n<p><strong>Selamat bermain!</strong></p>', NULL, 20, NULL),
(20, 4, 5, 'quiz', 'Final Quiz: Styling Basics', '<h3>Final Quiz: Styling Basics 📝</h3>\r\n\r\n<p>Selamat datang di Final Quiz Styling Basics! Quiz ini bertujuan untuk menguji pemahamanmu tentang berbagai property CSS yang digunakan untuk mengatur tampilan elemen HTML.</p>\r\n\r\n<h4>Aturan Quiz</h4>\r\n\r\n<ul>\r\n<li>Terdapat 5 pertanyaan pilihan ganda.</li>\r\n<li>Setiap pertanyaan memiliki 4 pilihan jawaban.</li>\r\n<li>Hanya terdapat 1 jawaban benar pada setiap pertanyaan.</li>\r\n<li>Pilih jawaban yang paling tepat.</li>\r\n<li>Kerjakan dengan teliti sebelum mengirim jawaban.</li>\r\n</ul>\r\n\r\n<h4>Materi yang Diujikan</h4>\r\n\r\n<ul>\r\n<li>Penggunaan color.</li>\r\n<li>Penggunaan background-color.</li>\r\n<li>Penggunaan font-size dan font-family.</li>\r\n<li>Penggunaan text-align.</li>\r\n<li>Penggunaan border.</li>\r\n</ul>\r\n\r\n<p>Kerjakan semua pertanyaan untuk mengetahui seberapa baik kamu memahami Styling Basics dalam CSS.</p>\r\n\r\n<p><strong>Semoga berhasil!</strong></p>', NULL, 40, NULL),
(21, 5, 1, 'learn', 'Learn: CSS Introduction', '<h3>Apa Itu CSS?</h3>\r\n\r\n<p><strong>CSS (Cascading Style Sheets)</strong> adalah bahasa yang digunakan untuk mengatur tampilan halaman web. Jika HTML digunakan untuk membuat struktur website, maka CSS digunakan untuk mempercantik tampilan struktur tersebut.</p>\r\n\r\n<p>Dengan CSS, kita bisa mengubah warna teks, ukuran tulisan, background, jarak antar elemen, posisi, hingga tata letak halaman website.</p>\r\n\r\n<h4>1. Fungsi CSS</h4>\r\n\r\n<ul>\r\n<li>Mengubah warna teks dan background.</li>\r\n<li>Mengatur ukuran dan jenis font.</li>\r\n<li>Mengatur jarak antar elemen.</li>\r\n<li>Membuat tata letak website lebih rapi.</li>\r\n<li>Membuat website lebih menarik dan responsif.</li>\r\n</ul>\r\n\r\n<h4>2. Cara Menulis CSS</h4>\r\n\r\n<p>CSS memiliki tiga bagian utama dalam sebuah aturan styling, yaitu selector, property, dan value.</p>\r\n\r\n<pre><code>h1 {\r\n    color: blue;\r\n    font-size: 30px;\r\n}</code></pre>\r\n\r\n<ul>\r\n<li><strong>Selector:</strong> <code>h1</code>, digunakan untuk memilih elemen HTML yang akan diberi style.</li>\r\n<li><strong>Property:</strong> <code>color</code> dan <code>font-size</code>, yaitu bagian yang menentukan apa yang akan diubah.</li>\r\n<li><strong>Value:</strong> <code>blue</code> dan <code>30px</code>, yaitu nilai dari property tersebut.</li>\r\n</ul>\r\n\r\n<h4>3. Menghubungkan CSS dengan HTML</h4>\r\n\r\n<p>CSS dapat ditulis di dalam file terpisah agar kode lebih rapi dan mudah dikelola. Biasanya file CSS disimpan dengan ekstensi <code>.css</code>.</p>\r\n\r\n<p>Contohnya, kita memiliki file <code>index.html</code> dan <code>style.css</code>.</p>\r\n\r\n<p>Untuk menghubungkan file CSS ke HTML, gunakan tag <code>&lt;link&gt;</code> di dalam bagian <code>&lt;head&gt;</code>.</p>\r\n\r\n<pre><code>&lt;!DOCTYPE html&gt;\r\n&lt;html&gt;\r\n&lt;head&gt;\r\n    &lt;title&gt;Belajar CSS&lt;/title&gt;\r\n    &lt;link rel=\"stylesheet\" href=\"style.css\"&gt;\r\n&lt;/head&gt;\r\n&lt;body&gt;\r\n    &lt;h1&gt;Halo, CSS!&lt;/h1&gt;\r\n    &lt;p&gt;Saya sedang belajar CSS.&lt;/p&gt;\r\n&lt;/body&gt;\r\n&lt;/html&gt;</code></pre>\r\n\r\n<p>Isi file <code>style.css</code>:</p>\r\n\r\n<pre><code>h1 {\r\n    color: blue;\r\n}\r\n\r\np {\r\n    color: gray;\r\n}</code></pre>\r\n\r\n<h4>4. Hasil Penggunaan CSS</h4>\r\n\r\n<p>Setelah CSS dihubungkan dengan HTML, judul akan berwarna biru dan paragraf akan berwarna abu-abu. Dengan demikian, tampilan website dapat diubah tanpa perlu mengubah struktur HTML-nya.</p>\r\n\r\n<p><strong>Kesimpulan:</strong> CSS merupakan bagian penting dalam pengembangan website karena membantu mengatur tampilan, warna, ukuran, dan tata letak agar website lebih nyaman dilihat dan digunakan.</p>', NULL, 10, NULL),
(22, 5, 2, 'understand', 'Understand the Code: CSS Introduction', '<h3>Memahami Cara Kerja CSS</h3>\r\n\r\n<p>Pada materi sebelumnya, kita sudah mengenal CSS dan fungsinya untuk mengatur tampilan website. Sekarang, kita akan memahami bagaimana kode CSS bekerja ketika diterapkan pada elemen HTML.</p>\r\n\r\n<h4>1. Mengenal Selector, Property, dan Value</h4>\r\n\r\n<p>CSS memiliki aturan yang terdiri dari selector, property, dan value. Ketiga bagian tersebut bekerja bersama untuk menentukan tampilan sebuah elemen HTML.</p>\r\n\r\n<pre><code>h1 {\r\n    color: red;\r\n    font-size: 32px;\r\n}</code></pre>\r\n\r\n<p>Penjelasan kode di atas:</p>\r\n\r\n<ul>\r\n<li><strong>h1:</strong> Selector yang memilih elemen judul HTML.</li>\r\n<li><strong>color:</strong> Property yang digunakan untuk mengubah warna teks.</li>\r\n<li><strong>red:</strong> Value yang menentukan warna teks menjadi merah.</li>\r\n<li><strong>font-size:</strong> Property yang mengatur ukuran tulisan.</li>\r\n<li><strong>32px:</strong> Value yang menentukan ukuran tulisan sebesar 32 piksel.</li>\r\n</ul>\r\n\r\n<h4>2. Memahami Struktur CSS</h4>\r\n\r\n<p>Setiap aturan CSS memiliki struktur seperti berikut:</p>\r\n\r\n<pre><code>selector {\r\n    property: value;\r\n}</code></pre>\r\n\r\n<p>Selector digunakan untuk memilih elemen HTML. Property menentukan bagian yang ingin diubah, sedangkan value menentukan nilai atau hasil perubahan yang diinginkan.</p>\r\n\r\n<h4>3. Contoh CSS pada HTML</h4>\r\n\r\n<p>Perhatikan kode HTML berikut:</p>\r\n\r\n<pre><code>&lt;h1&gt;Belajar CSS&lt;/h1&gt;\r\n&lt;p&gt;CSS membuat website lebih menarik.&lt;/p&gt;</code></pre>\r\n\r\n<p>Kemudian, kita membuat CSS seperti berikut:</p>\r\n\r\n<pre><code>h1 {\r\n    color: blue;\r\n}\r\n\r\np {\r\n    color: green;\r\n    font-size: 18px;\r\n}</code></pre>\r\n\r\n<p>Penjelasan:</p>\r\n\r\n<ul>\r\n<li>Judul <code>h1</code> akan ditampilkan dengan warna biru.</li>\r\n<li>Paragraf <code>p</code> akan ditampilkan dengan warna hijau.</li>\r\n<li>Ukuran tulisan paragraf diatur menjadi 18 piksel.</li>\r\n</ul>\r\n\r\n<h4>4. Mengenal Beberapa Property CSS</h4>\r\n\r\n<p>Berikut beberapa property CSS yang sering digunakan oleh pemula:</p>\r\n\r\n<table border=\"1\" cellpadding=\"8\" cellspacing=\"0\">\r\n<thead>\r\n<tr>\r\n<th>Property</th>\r\n<th>Fungsi</th>\r\n<th>Contoh</th>\r\n</tr>\r\n</thead>\r\n<tbody>\r\n<tr>\r\n<td>color</td>\r\n<td>Mengubah warna teks</td>\r\n<td>color: red;</td>\r\n</tr>\r\n<tr>\r\n<td>background-color</td>\r\n<td>Mengubah warna latar belakang</td>\r\n<td>background-color: yellow;</td>\r\n</tr>\r\n<tr>\r\n<td>font-size</td>\r\n<td>Mengatur ukuran teks</td>\r\n<td>font-size: 20px;</td>\r\n</tr>\r\n<tr>\r\n<td>text-align</td>\r\n<td>Mengatur posisi teks</td>\r\n<td>text-align: center;</td>\r\n</tr>\r\n<tr>\r\n<td>border</td>\r\n<td>Memberikan garis tepi</td>\r\n<td>border: 1px solid black;</td>\r\n</tr>\r\n</tbody>\r\n</table>\r\n\r\n<h4>5. Kesimpulan</h4>\r\n\r\n<p>CSS bekerja dengan memilih elemen HTML menggunakan selector, kemudian mengatur tampilannya melalui property dan value. Dengan memahami struktur dasar CSS, kita dapat mulai mengubah tampilan website sesuai kebutuhan.</p>', NULL, 10, NULL),
(23, 5, 3, 'practice', 'Code Practice: CSS Introduction', '<h3>Latihan Coding: CSS Introduction</h3>\r\n\r\n<p>Di latihan ini, kamu akan mencoba menggunakan CSS untuk mengubah tampilan elemen HTML. Kamu akan belajar mengubah warna teks, ukuran tulisan, dan warna background.</p>\r\n\r\n<h4>Tujuan Latihan</h4>\r\n\r\n<ul>\r\n<li>Mengenal penggunaan selector CSS.</li>\r\n<li>Menggunakan property <code>color</code>.</li>\r\n<li>Menggunakan property <code>font-size</code>.</li>\r\n<li>Menggunakan property <code>background-color</code>.</li>\r\n</ul>\r\n\r\n<h4>Instruksi</h4>\r\n\r\n<p>Buatlah sebuah halaman HTML sederhana yang berisi judul dan paragraf. Kemudian, gunakan CSS untuk mengatur tampilannya sesuai instruksi berikut:</p>\r\n\r\n<ol>\r\n<li>Buat judul dengan teks <strong>Belajar CSS Pertamaku</strong>.</li>\r\n<li>Ubah warna judul menjadi biru menggunakan <code>color</code>.</li>\r\n<li>Atur ukuran judul menjadi 32px menggunakan <code>font-size</code>.</li>\r\n<li>Buat paragraf dengan teks <strong>Saya sedang belajar mengatur tampilan website menggunakan CSS.</strong></li>\r\n<li>Ubah warna teks paragraf menjadi hijau.</li>\r\n<li>Ubah warna background halaman menjadi <code>#f0f8ff</code>.</li>\r\n</ol>\r\n\r\n<h4>Template HTML</h4>\r\n\r\n<p>Gunakan template berikut sebagai dasar latihan:</p>\r\n\r\n<pre><code>&lt;!DOCTYPE html&gt;\r\n&lt;html&gt;\r\n&lt;head&gt;\r\n    &lt;title&gt;Latihan CSS&lt;/title&gt;\r\n    &lt;style&gt;\r\n        /* Tulis CSS kamu di sini */\r\n\r\n    &lt;/style&gt;\r\n&lt;/head&gt;\r\n&lt;body&gt;\r\n\r\n    &lt;h1&gt;Belajar CSS Pertamaku&lt;/h1&gt;\r\n    &lt;p&gt;Saya sedang belajar mengatur tampilan website menggunakan CSS.&lt;/p&gt;\r\n\r\n&lt;/body&gt;\r\n&lt;/html&gt;</code></pre>\r\n\r\n<h4>Petunjuk</h4>\r\n\r\n<p>Gunakan selector <code>h1</code> untuk mengatur judul, selector <code>p</code> untuk mengatur paragraf, dan selector <code>body</code> untuk mengatur background halaman.</p>\r\n\r\n<p>Contoh penulisan property CSS:</p>\r\n\r\n<pre><code>color: blue;\r\nfont-size: 32px;\r\nbackground-color: #f0f8ff;</code></pre>\r\n\r\n<h4>Tantangan</h4>\r\n\r\n<p>Coba tambahkan property <code>text-align: center;</code> pada judul agar judul berada di tengah halaman.</p>\r\n\r\n<p><strong>Selamat mencoba!</strong> Jangan takut salah karena kesalahan merupakan bagian dari proses belajar coding.</p>', NULL, 20, NULL),
(24, 5, 4, 'minigame', 'Mini Game: CSS Introduction', '<h3>Mini Game: CSS Introduction 🎮</h3>\r\n\r\n<p>Selamat datang di mini game CSS Introduction! Di permainan ini, kamu akan menguji pemahamanmu tentang dasar-dasar CSS melalui 7 pertanyaan.</p>\r\n\r\n<h4>Aturan Permainan</h4>\r\n\r\n<ul>\r\n<li>Jawab 7 pertanyaan seputar dasar-dasar CSS.</li>\r\n<li>Setiap pertanyaan memiliki 4 pilihan jawaban.</li>\r\n<li>Pilih satu jawaban yang paling tepat.</li>\r\n<li>Perhatikan pertanyaan sebelum memilih jawaban.</li>\r\n<li>Uji pengetahuanmu tentang selector, property, value, dan fungsi CSS.</li>\r\n</ul>\r\n\r\n<h4>Materi yang Akan Diuji</h4>\r\n\r\n<ul>\r\n<li>Pengertian dan fungsi CSS.</li>\r\n<li>Selector CSS.</li>\r\n<li>Property dan value.</li>\r\n<li>Penggunaan color.</li>\r\n<li>Penggunaan font-size.</li>\r\n<li>Penggunaan background-color.</li>\r\n<li>Cara menghubungkan CSS dengan HTML.</li>\r\n</ul>\r\n\r\n<p>Siapkan dirimu dan selesaikan semua pertanyaan untuk membuktikan bahwa kamu memahami dasar-dasar CSS!</p>\r\n\r\n<p><strong>Selamat bermain!</strong></p>', NULL, 20, NULL),
(25, 5, 5, 'quiz', 'Final Quiz: CSS Introduction', '<h3>Final Quiz: CSS Introduction 📝</h3>\r\n\r\n<p>Selamat datang di Final Quiz CSS Introduction! Quiz ini merupakan evaluasi untuk mengukur pemahamanmu terhadap materi dasar CSS yang sudah dipelajari.</p>\r\n\r\n<h4>Aturan Quiz</h4>\r\n\r\n<ul>\r\n<li>Terdapat 5 pertanyaan pilihan ganda.</li>\r\n<li>Setiap pertanyaan memiliki 4 pilihan jawaban.</li>\r\n<li>Hanya ada 1 jawaban benar pada setiap pertanyaan.</li>\r\n<li>Pilih jawaban yang paling tepat berdasarkan materi.</li>\r\n<li>Kerjakan dengan teliti dan jangan terburu-buru.</li>\r\n</ul>\r\n\r\n<h4>Materi yang Diujikan</h4>\r\n\r\n<ul>\r\n<li>Pengertian dan fungsi CSS.</li>\r\n<li>Selector CSS.</li>\r\n<li>Property dan value.</li>\r\n<li>Penggunaan color dan font-size.</li>\r\n<li>Cara menghubungkan CSS dengan HTML.</li>\r\n</ul>\r\n\r\n<p>Kerjakan semua pertanyaan untuk mengetahui seberapa baik kamu memahami CSS Introduction.</p>\r\n\r\n<p><strong>Semoga berhasil!</strong></p>', NULL, 40, NULL),
(26, 6, 1, 'learn', 'Learn: HTML Challenge', '<h3>HTML Challenge: Membangun Halaman Web</h3><p>Pada level ini, kita akan menggabungkan seluruh materi HTML yang telah dipelajari sebelumnya untuk membangun halaman web sederhana yang lebih lengkap.</p><h4>1. Struktur dasar HTML</h4><p>Setiap halaman HTML memiliki struktur dasar yang terdiri dari doctype, html, head, dan body.</p><pre class=\"code-ex\"><code>&lt;!DOCTYPE html&gt;\r\n&lt;html&gt;\r\n&lt;head&gt;\r\n    &lt;title&gt;Website Saya&lt;/title&gt;\r\n&lt;/head&gt;\r\n&lt;body&gt;\r\n    &lt;h1&gt;Selamat Datang&lt;/h1&gt;\r\n    &lt;p&gt;Ini halaman website saya.&lt;/p&gt;\r\n&lt;/body&gt;\r\n&lt;/html&gt;</code></pre><h4>2. Menambahkan teks dan formatting</h4><p>Gunakan heading untuk judul, paragraph untuk teks, serta strong dan em untuk memberikan penekanan.</p><pre class=\"code-ex\"><code>&lt;h1&gt;Profil Saya&lt;/h1&gt;\r\n&lt;p&gt;Saya sedang belajar &lt;strong&gt;HTML&lt;/strong&gt;.&lt;/p&gt;\r\n&lt;p&gt;Belajar HTML &lt;em&gt;menyenangkan&lt;/em&gt;.&lt;/p&gt;</code></pre><h4>3. Menambahkan link dan gambar</h4><p>Gunakan tag a untuk membuat tautan dan img untuk menampilkan gambar.</p><pre class=\"code-ex\"><code>&lt;a href=\"https://www.google.com\"&gt;Google&lt;/a&gt;\r\n\r\n&lt;img src=\"foto.jpg\" alt=\"Foto profil\" width=\"300\"&gt;</code></pre><h4>4. Membuat tabel</h4><p>Tabel dapat digunakan untuk menampilkan informasi secara terstruktur menggunakan table, tr, th, dan td.</p><pre class=\"code-ex\"><code>&lt;table border=\"1\"&gt;\r\n    &lt;tr&gt;\r\n        &lt;th&gt;Nama&lt;/th&gt;\r\n        &lt;th&gt;Hobi&lt;/th&gt;\r\n    &lt;/tr&gt;\r\n    &lt;tr&gt;\r\n        &lt;td&gt;Andi&lt;/td&gt;\r\n        &lt;td&gt;Coding&lt;/td&gt;\r\n    &lt;/tr&gt;\r\n&lt;/table&gt;</code></pre><h4>5. Membuat formulir</h4><p>Form digunakan untuk mengumpulkan informasi dari pengguna.</p><pre class=\"code-ex\"><code>&lt;form&gt;\r\n    &lt;label for=\"nama\"&gt;Nama:&lt;/label&gt;\r\n    &lt;input type=\"text\" id=\"nama\"&gt;\r\n\r\n    &lt;label for=\"email\"&gt;Email:&lt;/label&gt;\r\n    &lt;input type=\"email\" id=\"email\"&gt;\r\n\r\n    &lt;button type=\"submit\"&gt;Kirim&lt;/button&gt;\r\n&lt;/form&gt;</code></pre><h4>6. Menggabungkan seluruh materi</h4><p>Dalam membangun website, kita dapat menggabungkan struktur HTML, formatting teks, link, gambar, tabel, dan formulir menjadi satu halaman yang utuh.</p><ul><li>Gunakan struktur HTML yang benar.</li><li>Gunakan heading dan paragraph untuk menyusun konten.</li><li>Gunakan formatting teks agar informasi lebih jelas.</li><li>Tambahkan link dan gambar untuk memperkaya halaman.</li><li>Gunakan tabel untuk menyajikan data.</li><li>Gunakan form untuk menerima input dari pengguna.</li></ul><p>Level ini akan menjadi bekal untuk membangun halaman website sederhana secara mandiri.</p>', NULL, 10, NULL),
(27, 6, 2, 'understand', 'Understand the Code: HTML Challenge', '<p>Perhatikan contoh halaman web berikut. Kode ini menggabungkan struktur dasar HTML, formatting teks, link, gambar, tabel, dan form.</p><div class=\"row g-3\"><div class=\"col-md-7\"><pre class=\"code-ex\"><code>&lt;!DOCTYPE html&gt;\r\n&lt;html&gt;\r\n&lt;head&gt;\r\n    &lt;title&gt;Profil Pelajar&lt;/title&gt;\r\n&lt;/head&gt;\r\n&lt;body&gt;\r\n\r\n    &lt;h1&gt;Profil Pelajar&lt;/h1&gt;\r\n    &lt;p&gt;Halo, saya sedang belajar \r\n    &lt;strong&gt;HTML&lt;/strong&gt;.&lt;/p&gt;\r\n\r\n    &lt;h2&gt;Tentang Saya&lt;/h2&gt;\r\n    &lt;p&gt;Saya suka belajar coding\r\n    dan membuat website.&lt;/p&gt;\r\n\r\n    &lt;a href=\"https://www.google.com\"\r\n       target=\"_blank\"\r\n       rel=\"noopener noreferrer\"&gt;\r\n       Kunjungi Google\r\n    &lt;/a&gt;\r\n\r\n    &lt;h2&gt;Foto&lt;/h2&gt;\r\n    &lt;img src=\"foto.jpg\"\r\n         alt=\"Foto profil\"\r\n         width=\"200\"&gt;\r\n\r\n    &lt;h2&gt;Hobi&lt;/h2&gt;\r\n    &lt;table border=\"1\"&gt;\r\n        &lt;tr&gt;\r\n            &lt;th&gt;No&lt;/th&gt;\r\n            &lt;th&gt;Hobi&lt;/th&gt;\r\n        &lt;/tr&gt;\r\n        &lt;tr&gt;\r\n            &lt;td&gt;1&lt;/td&gt;\r\n            &lt;td&gt;Coding&lt;/td&gt;\r\n        &lt;/tr&gt;\r\n        &lt;tr&gt;\r\n            &lt;td&gt;2&lt;/td&gt;\r\n            &lt;td&gt;Membaca&lt;/td&gt;\r\n        &lt;/tr&gt;\r\n    &lt;/table&gt;\r\n\r\n    &lt;h2&gt;Kontak&lt;/h2&gt;\r\n    &lt;form&gt;\r\n        &lt;label for=\"nama\"&gt;Nama:&lt;/label&gt;\r\n        &lt;input type=\"text\" id=\"nama\"&gt;\r\n\r\n        &lt;label for=\"email\"&gt;Email:&lt;/label&gt;\r\n        &lt;input type=\"email\" id=\"email\"&gt;\r\n\r\n        &lt;button type=\"submit\"&gt;Kirim&lt;/button&gt;\r\n    &lt;/form&gt;\r\n\r\n&lt;/body&gt;\r\n&lt;/html&gt;</code></pre></div><div class=\"col-md-5\"><ol class=\"ex-list\"><li>DOCTYPE HTML menunjukkan dokumen menggunakan HTML.</li><li>html menjadi elemen utama halaman.</li><li>head berisi informasi halaman seperti title.</li><li>body berisi konten yang ditampilkan kepada pengguna.</li><li>h1 dan h2 digunakan untuk judul.</li><li>p digunakan untuk paragraf.</li><li>strong memberikan penekanan penting pada teks.</li><li>a digunakan untuk membuat tautan.</li><li>target blank membuka tautan di tab baru.</li><li>img menampilkan gambar dengan src dan alt.</li><li>table menyusun data dalam bentuk tabel.</li><li>tr membuat baris, th membuat judul sel, dan td membuat sel data.</li><li>form menjadi wadah untuk menerima input.</li><li>input text dan email digunakan untuk menerima informasi.</li><li>button digunakan sebagai tombol tindakan.</li></ol></div></div><p>Dengan menggabungkan elemen-elemen tersebut, kita dapat membuat halaman web sederhana yang memiliki informasi, media, data, dan formulir.</p>', NULL, 10, NULL),
(28, 6, 3, 'practice', 'Code Practice: HTML Challenge', '<h3>Practice: Membuat Website Profil Pribadi</h3><p>Buat sebuah halaman website profil pribadi sederhana menggunakan seluruh materi HTML yang telah dipelajari pada Level 1 sampai Level 4.</p><h4>Ketentuan proyek latihan</h4><ul><li>Buat struktur HTML lengkap menggunakan <code>&lt;!DOCTYPE html&gt;</code>, <code>&lt;html&gt;</code>, <code>&lt;head&gt;</code>, dan <code>&lt;body&gt;</code>.</li><li>Buat judul halaman menggunakan <code>&lt;title&gt;</code>.</li><li>Buat judul utama menggunakan <code>&lt;h1&gt;</code>.</li><li>Tambahkan minimal dua paragraf menggunakan <code>&lt;p&gt;</code>.</li><li>Gunakan formatting teks seperti <code>&lt;strong&gt;</code>, <code>&lt;em&gt;</code>, atau <code>&lt;mark&gt;</code>.</li><li>Buat minimal satu tautan menggunakan <code>&lt;a&gt;</code> dan atribut <code>href</code>.</li><li>Gunakan <code>target=\"_blank\"</code> dan <code>rel=\"noopener noreferrer\"</code> pada salah satu tautan.</li><li>Tambahkan minimal satu gambar menggunakan <code>&lt;img&gt;</code>, atribut <code>src</code>, <code>alt</code>, dan <code>width</code>.</li><li>Buat tabel data sederhana menggunakan <code>&lt;table&gt;</code>, <code>&lt;tr&gt;</code>, <code>&lt;th&gt;</code>, dan <code>&lt;td&gt;</code>.</li><li>Gunakan <code>&lt;thead&gt;</code> dan <code>&lt;tbody&gt;</code> pada tabel.</li><li>Buat formulir menggunakan <code>&lt;form&gt;</code>.</li><li>Tambahkan input nama dan email menggunakan <code>&lt;input&gt;</code>.</li><li>Tambahkan dropdown menggunakan <code>&lt;select&gt;</code> dan <code>&lt;option&gt;</code>.</li><li>Tambahkan area pesan menggunakan <code>&lt;textarea&gt;</code>.</li><li>Tambahkan tombol menggunakan <code>&lt;button&gt;</code>.</li></ul><h4>Ide isi website</h4><ul><li>Profil singkat tentang diri sendiri.</li><li>Informasi pendidikan atau aktivitas.</li><li>Hobi atau kemampuan dalam bentuk tabel.</li><li>Foto profil atau gambar yang sesuai.</li><li>Link ke website favorit.</li><li>Form kontak sederhana.</li></ul><h4>Target hasil</h4><p>Website harus memiliki struktur yang jelas, teks yang mudah dibaca, tautan yang dapat diklik, gambar yang ditampilkan, tabel informasi, serta form yang berisi beberapa jenis input.</p><p>Kerjakan secara mandiri dengan memanfaatkan materi pada level sebelumnya. Klik <b>Run Code</b> untuk melihat hasilnya, lalu klik <b>Complete Step</b> setelah latihan selesai.</p>', NULL, 20, NULL),
(29, 6, 4, 'minigame', 'Mini Game: HTML Challenge', '<h3>Mini Game: HTML Challenge</h3><p>Selamat datang di Mini Game Level 5! Di sini kamu akan menguji pemahaman seluruh materi HTML Beginner yang telah dipelajari.</p><p>Jawablah pertanyaan seputar struktur HTML, teks, formatting, link, gambar, tabel, dan form.</p><ul><li>Struktur dasar HTML.</li><li>Heading dan paragraph.</li><li>Formatting teks.</li><li>Link dan atributnya.</li><li>Gambar dan atributnya.</li><li>Tabel dan struktur tabel.</li><li>Form dan jenis input.</li></ul><p>Jawab dengan teliti dan selesaikan semua pertanyaan untuk melanjutkan perjalanan belajarmu.</p><p>Selamat bermain!</p>', NULL, 20, NULL),
(30, 6, 5, 'quiz', 'Final Quiz: HTML Challenge', '<h3>Final Quiz: HTML Challenge</h3><p>Ini adalah ujian akhir HTML Beginner Level 5. Ujian ini mengukur pemahamanmu terhadap seluruh materi HTML dasar yang telah dipelajari.</p><p>Materi yang diujikan meliputi:</p><ul><li>Struktur dasar dokumen HTML.</li><li>Heading dan paragraph.</li><li>Formatting teks.</li><li>Link dan atributnya.</li><li>Gambar dan atributnya.</li><li>Tabel dan struktur tabel.</li><li>Form dan input pengguna.</li></ul><p>Kerjakan dengan teliti. Nilai minimal untuk menyelesaikan level mengikuti ketentuan yang telah ditetapkan.</p><p>Semangat mengerjakan ujian akhir!</p>', NULL, 40, NULL),
(31, 7, 1, 'learn', 'Learn: Table & Form', '<h3>Mengenal Table & Form di HTML</h3><p>HTML menyediakan tag untuk menampilkan data dalam bentuk tabel serta membuat formulir yang dapat diisi oleh pengguna. Pada materi ini kita akan mempelajari tag tabel dan elemen form dasar.</p><h4>1. Membuat tabel menggunakan table</h4><p>Tag <code>&lt;table&gt;</code> digunakan untuk membuat tabel. Tabel terdiri dari baris dan kolom.</p><pre class=\"code-ex\"><code>&lt;table border=\"1\"&gt;\r\n    &lt;tr&gt;\r\n        &lt;th&gt;Nama&lt;/th&gt;\r\n        &lt;th&gt;Kelas&lt;/th&gt;\r\n    &lt;/tr&gt;\r\n    &lt;tr&gt;\r\n        &lt;td&gt;Andi&lt;/td&gt;\r\n        &lt;td&gt;XI RPL&lt;/td&gt;\r\n    &lt;/tr&gt;\r\n&lt;/table&gt;</code></pre><p>Tag <code>tr</code> digunakan untuk membuat baris tabel, <code>th</code> untuk sel judul, dan <code>td</code> untuk sel data biasa.</p><h4>2. Membuat tabel lebih terstruktur</h4><p>HTML memiliki tag <code>&lt;thead&gt;</code>, <code>&lt;tbody&gt;</code>, dan <code>&lt;tfoot&gt;</code> untuk membagi bagian tabel.</p><pre class=\"code-ex\"><code>&lt;table border=\"1\"&gt;\r\n    &lt;thead&gt;\r\n        &lt;tr&gt;\r\n            &lt;th&gt;Nama&lt;/th&gt;\r\n            &lt;th&gt;Nilai&lt;/th&gt;\r\n        &lt;/tr&gt;\r\n    &lt;/thead&gt;\r\n    &lt;tbody&gt;\r\n        &lt;tr&gt;\r\n            &lt;td&gt;Budi&lt;/td&gt;\r\n            &lt;td&gt;90&lt;/td&gt;\r\n        &lt;/tr&gt;\r\n    &lt;/tbody&gt;\r\n&lt;/table&gt;</code></pre><h4>3. Mengenal form</h4><p>Tag <code>&lt;form&gt;</code> digunakan sebagai wadah untuk mengumpulkan input dari pengguna.</p><pre class=\"code-ex\"><code>&lt;form&gt;\r\n    &lt;label for=\"nama\"&gt;Nama:&lt;/label&gt;\r\n    &lt;input type=\"text\" id=\"nama\"&gt;\r\n&lt;/form&gt;</code></pre><h4>4. Jenis input</h4><p>Tag <code>&lt;input&gt;</code> memiliki berbagai jenis input, misalnya <code>text</code>, <code>password</code>, <code>email</code>, dan <code>number</code>.</p><pre class=\"code-ex\"><code>&lt;input type=\"text\" placeholder=\"Nama lengkap\"&gt;\r\n&lt;input type=\"email\" placeholder=\"Email\"&gt;\r\n&lt;input type=\"password\" placeholder=\"Password\"&gt;\r\n&lt;input type=\"number\" placeholder=\"Umur\"&gt;</code></pre><h4>5. Tombol dan pilihan</h4><p>Form juga dapat menggunakan tombol, pilihan dropdown, dan area teks.</p><pre class=\"code-ex\"><code>&lt;button type=\"submit\"&gt;Kirim&lt;/button&gt;\r\n\r\n&lt;select&gt;\r\n    &lt;option&gt;Pilih kelas&lt;/option&gt;\r\n    &lt;option&gt;XI RPL&lt;/option&gt;\r\n&lt;/select&gt;\r\n\r\n&lt;textarea placeholder=\"Pesan\"&gt;&lt;/textarea&gt;</code></pre><h4>Kesimpulan</h4><ul><li><code>table</code> digunakan untuk membuat tabel.</li><li><code>tr</code> digunakan untuk membuat baris.</li><li><code>th</code> digunakan untuk judul kolom.</li><li><code>td</code> digunakan untuk data tabel.</li><li><code>form</code> digunakan untuk mengumpulkan data.</li><li><code>input</code> digunakan untuk menerima data pengguna.</li><li><code>select</code> dan <code>textarea</code> menyediakan pilihan serta input teks yang lebih panjang.</li></ul>', NULL, 10, NULL),
(32, 7, 2, 'understand', 'Understand the Code: Table & Form', '<p>Perhatikan contoh kode berikut untuk memahami cara membuat tabel dan formulir pada HTML.</p><div class=\"row g-3\"><div class=\"col-md-7\"><pre class=\"code-ex\"><code>&lt;h2&gt;Data Siswa&lt;/h2&gt;\r\n\r\n&lt;table border=\"1\"&gt;\r\n    &lt;thead&gt;\r\n        &lt;tr&gt;\r\n            &lt;th&gt;Nama&lt;/th&gt;\r\n            &lt;th&gt;Kelas&lt;/th&gt;\r\n        &lt;/tr&gt;\r\n    &lt;/thead&gt;\r\n    &lt;tbody&gt;\r\n        &lt;tr&gt;\r\n            &lt;td&gt;Andi&lt;/td&gt;\r\n            &lt;td&gt;XI RPL&lt;/td&gt;\r\n        &lt;/tr&gt;\r\n    &lt;/tbody&gt;\r\n&lt;/table&gt;\r\n\r\n&lt;h2&gt;Form Pendaftaran&lt;/h2&gt;\r\n\r\n&lt;form&gt;\r\n    &lt;label for=\"nama\"&gt;Nama:&lt;/label&gt;\r\n    &lt;input type=\"text\" id=\"nama\" \r\n           placeholder=\"Nama lengkap\"&gt;\r\n\r\n    &lt;label for=\"email\"&gt;Email:&lt;/label&gt;\r\n    &lt;input type=\"email\" id=\"email\"&gt;\r\n\r\n    &lt;label for=\"kelas\"&gt;Kelas:&lt;/label&gt;\r\n    &lt;select id=\"kelas\"&gt;\r\n        &lt;option&gt;XI RPL&lt;/option&gt;\r\n        &lt;option&gt;XI TKJ&lt;/option&gt;\r\n    &lt;/select&gt;\r\n\r\n    &lt;button type=\"submit\"&gt;Daftar&lt;/button&gt;\r\n&lt;/form&gt;</code></pre></div><div class=\"col-md-5\"><ol class=\"ex-list\"><li><code>table</code> digunakan untuk menampilkan data dalam bentuk tabel.</li><li><code>thead</code> digunakan untuk bagian kepala tabel.</li><li><code>tbody</code> digunakan untuk bagian isi tabel.</li><li><code>tr</code> digunakan untuk membuat baris.</li><li><code>th</code> digunakan untuk membuat judul kolom.</li><li><code>td</code> digunakan untuk menampilkan data.</li><li><code>form</code> menjadi wadah untuk input pengguna.</li><li><code>label</code> memberikan keterangan pada input.</li><li><code>input type=\"text\"</code> menerima teks biasa.</li><li><code>input type=\"email\"</code> menerima alamat email.</li><li><code>select</code> menyediakan pilihan dropdown.</li><li><code>option</code> menentukan pilihan dalam dropdown.</li><li><code>button</code> digunakan untuk mengirim atau menjalankan tindakan.</li></ol></div></div><p>Tabel membantu menyajikan data secara terstruktur, sedangkan form memungkinkan pengguna memasukkan informasi ke dalam halaman web.</p>', NULL, 10, NULL),
(33, 7, 3, 'practice', 'Code Practice: Table & Form', '<p>Buat halaman HTML yang menampilkan tabel data siswa dan formulir pendaftaran sederhana.</p><p>Ketentuan latihan:</p><ul><li>Buat judul halaman menggunakan <code>&lt;h1&gt;</code> atau <code>&lt;h2&gt;</code>.</li><li>Buat tabel menggunakan <code>&lt;table&gt;</code>.</li><li>Buat minimal dua kolom tabel menggunakan <code>&lt;th&gt;</code>.</li><li>Tambahkan minimal dua baris data menggunakan <code>&lt;tr&gt;</code> dan <code>&lt;td&gt;</code>.</li><li>Gunakan <code>&lt;thead&gt;</code> dan <code>&lt;tbody&gt;</code> untuk membagi struktur tabel.</li><li>Buat formulir menggunakan <code>&lt;form&gt;</code>.</li><li>Tambahkan input nama menggunakan <code>type=\"text\"</code>.</li><li>Tambahkan input email menggunakan <code>type=\"email\"</code>.</li><li>Tambahkan dropdown menggunakan <code>&lt;select&gt;</code> dan <code>&lt;option&gt;</code>.</li><li>Tambahkan tombol menggunakan <code>&lt;button&gt;</code>.</li></ul><h4>Contoh hasil yang diharapkan</h4><p>Halaman berisi tabel data siswa yang menampilkan nama dan kelas, serta form pendaftaran yang berisi input nama, email, pilihan kelas, dan tombol daftar.</p><p>Gunakan materi sebelumnya sebagai panduan. Klik <b>Run Code</b> untuk melihat hasilnya, lalu klik <b>Complete Step</b> setelah latihan selesai.</p>', NULL, 20, NULL),
(34, 7, 4, 'minigame', 'Mini Game: Table & Form', '<h3>Mini Game: Table & Form</h3><p>Uji pemahamanmu tentang tabel dan formulir pada HTML.</p><p>Jawablah semua pertanyaan untuk menguji kemampuanmu dalam menggunakan tag tabel, baris, kolom, serta elemen form.</p><ul><li>Kenali fungsi table, tr, th, dan td.</li><li>Pahami struktur thead dan tbody.</li><li>Kenali fungsi form dan label.</li><li>Pahami jenis input pada HTML.</li><li>Kenali select, option, dan button.</li></ul><p>Selamat bermain!</p>', NULL, 20, NULL),
(35, 7, 5, 'quiz', 'Final Quiz: Table & Form', '<h3>Final Quiz: Table & Form</h3><p>Ini adalah ujian akhir Level 4. Jawablah pertanyaan berikut untuk menguji pemahamanmu tentang tabel dan formulir HTML.</p><p>Materi yang diujikan meliputi:</p><ul><li>Struktur tabel HTML.</li><li>Fungsi tr, th, dan td.</li><li>Penggunaan thead dan tbody.</li><li>Form dan label.</li><li>Jenis input HTML.</li><li>Dropdown dan tombol.</li></ul><p>Kerjakan dengan teliti. Kamu harus memperoleh nilai minimal sesuai ketentuan level untuk menyelesaikan ujian ini.</p><p>Semangat dan semoga berhasil!</p>', NULL, 40, NULL),
(36, 8, 1, 'learn', 'Learn: Links & Media', '<h3>Mengenal Links & Media di HTML</h3><p>HTML dapat digunakan untuk menghubungkan halaman web satu dengan halaman lainnya serta menampilkan media seperti gambar. Pada materi ini kita akan mempelajari tag <code>&lt;a&gt;</code> dan <code>&lt;img&gt;</code>.</p><h4>1. Membuat tautan menggunakan a</h4><p>Tag <code>&lt;a&gt;</code> atau anchor digunakan untuk membuat tautan. Atribut <code>href</code> menentukan alamat tujuan tautan.</p><pre class=\"code-ex\"><code>&lt;a href=\"https://www.google.com\"&gt;Buka Google&lt;/a&gt;</code></pre><p>Contoh tersebut akan menampilkan teks Buka Google yang dapat diklik untuk membuka halaman Google.</p><h4>2. Membuka tautan di tab baru</h4><p>Atribut <code>target=\"_blank\"</code> digunakan agar tautan dibuka pada tab baru.</p><pre class=\"code-ex\"><code>&lt;a href=\"https://www.google.com\" target=\"_blank\"&gt;Buka Google di Tab Baru&lt;/a&gt;</code></pre><p>Untuk keamanan, kita dapat menambahkan <code>rel=\"noopener noreferrer\"</code> pada tautan yang menggunakan target blank.</p><pre class=\"code-ex\"><code>&lt;a href=\"https://www.google.com\" target=\"_blank\" rel=\"noopener noreferrer\"&gt;Buka Google&lt;/a&gt;</code></pre><h4>3. Menampilkan gambar menggunakan img</h4><p>Tag <code>&lt;img&gt;</code> digunakan untuk menampilkan gambar pada halaman web. Tag ini tidak memiliki tag penutup.</p><pre class=\"code-ex\"><code>&lt;img src=\"gambar.jpg\" alt=\"Gambar pemandangan\"&gt;</code></pre><p>Atribut <code>src</code> menentukan lokasi gambar, sedangkan <code>alt</code> memberikan teks alternatif apabila gambar tidak dapat ditampilkan atau ketika gambar dibaca oleh pembaca layar.</p><h4>4. Mengatur ukuran gambar</h4><p>Gambar dapat diatur ukurannya menggunakan atribut <code>width</code> dan <code>height</code>, atau melalui CSS.</p><pre class=\"code-ex\"><code>&lt;img src=\"gambar.jpg\" alt=\"Pemandangan\" width=\"300\"&gt;</code></pre><h4>Kesimpulan</h4><ul><li><code>a</code> digunakan untuk membuat tautan.</li><li><code>href</code> menentukan tujuan tautan.</li><li><code>target=\"_blank\"</code> membuka tautan di tab baru.</li><li><code>img</code> digunakan untuk menampilkan gambar.</li><li><code>src</code> menentukan sumber gambar.</li><li><code>alt</code> memberikan teks alternatif gambar.</li></ul>', NULL, 10, NULL),
(37, 8, 2, 'understand', 'Understand the Code: Links & Media', '<p>Perhatikan contoh kode berikut untuk memahami cara membuat tautan dan menampilkan gambar pada HTML.</p><div class=\"row g-3\"><div class=\"col-md-7\"><pre class=\"code-ex\"><code>&lt;h1&gt;Website Belajar&lt;/h1&gt;\r\n\r\n&lt;p&gt;Kunjungi website berikut:&lt;/p&gt;\r\n\r\n&lt;a href=\"https://www.google.com\"&gt;\r\n    Buka Google\r\n&lt;/a&gt;\r\n\r\n&lt;a href=\"https://www.google.com\" target=\"_blank\" rel=\"noopener noreferrer\"&gt;\r\n    Buka Google di Tab Baru\r\n&lt;/a&gt;\r\n\r\n&lt;h2&gt;Gambar&lt;/h2&gt;\r\n\r\n&lt;img src=\"gambar.jpg\" alt=\"Pemandangan alam\" width=\"300\"&gt;</code></pre></div><div class=\"col-md-5\"><ol class=\"ex-list\"><li><code>h1</code> digunakan untuk judul utama.</li><li><code>p</code> digunakan untuk membuat paragraf.</li><li><code>a</code> digunakan untuk membuat tautan.</li><li><code>href</code> menentukan alamat tujuan tautan.</li><li><code>target=\"_blank\"</code> membuka tautan di tab baru.</li><li><code>rel=\"noopener noreferrer\"</code> membantu menjaga keamanan ketika membuka tautan di tab baru.</li><li><code>img</code> digunakan untuk menampilkan gambar.</li><li><code>src</code> menentukan lokasi gambar.</li><li><code>alt</code> memberikan teks alternatif gambar.</li><li><code>width=\"300\"</code> mengatur lebar gambar.</li></ol></div></div><p>Tautan dan gambar merupakan elemen penting dalam membangun halaman web yang informatif dan interaktif.</p>', NULL, 10, NULL),
(38, 8, 3, 'practice', 'Code Practice: Links & Media', '<p>Buat sebuah halaman HTML sederhana yang menampilkan tautan dan gambar menggunakan tag <code>&lt;a&gt;</code> dan <code>&lt;img&gt;</code>.</p><p>Ketentuan latihan:</p><ul><li>Buat satu judul menggunakan <code>&lt;h1&gt;</code>.</li><li>Buat satu paragraf menggunakan <code>&lt;p&gt;</code>.</li><li>Buat tautan menuju website menggunakan <code>&lt;a&gt;</code> dan atribut <code>href</code>.</li><li>Buat tautan yang terbuka di tab baru menggunakan <code>target=\"_blank\"</code>.</li><li>Tambahkan <code>rel=\"noopener noreferrer\"</code> pada tautan tab baru.</li><li>Tampilkan sebuah gambar menggunakan <code>&lt;img&gt;</code>.</li><li>Gunakan atribut <code>src</code> untuk menentukan sumber gambar.</li><li>Gunakan atribut <code>alt</code> untuk memberikan deskripsi gambar.</li><li>Atur lebar gambar menggunakan <code>width</code>.</li></ul><h4>Contoh hasil yang diharapkan</h4><p>Halaman berisi judul Website Favorit, paragraf singkat, tautan ke website favorit, dan satu gambar yang ditampilkan dengan ukuran sesuai.</p><p>Klik <b>Run Code</b> untuk melihat hasilnya, lalu klik <b>Complete Step</b> setelah latihan selesai.</p>', NULL, 20, NULL),
(39, 8, 4, 'minigame', 'Mini Game: Links & Media', '<h3>Mini Game: Links & Media</h3><p>Uji pemahamanmu tentang penggunaan tautan dan gambar pada HTML.</p><p>Jawablah semua pertanyaan untuk menguji kemampuanmu dalam menggunakan tag anchor, atribut tautan, serta tag gambar.</p><ul><li>Kenali fungsi tag a.</li><li>Pahami atribut href.</li><li>Kenali fungsi target blank dan rel.</li><li>Pahami penggunaan img, src, dan alt.</li></ul><p>Selamat bermain!</p>', NULL, 20, NULL),
(40, 8, 5, 'quiz', 'Final Quiz: Links & Media', '<h3>Final Quiz: Links & Media</h3><p>Uji pemahamanmu tentang pembuatan tautan dan penggunaan gambar pada HTML.</p><p>Jawablah 5 pertanyaan berikut. Nilai minimal 70 diperlukan untuk menyelesaikan level ini.</p><p>Perhatikan fungsi tag, atribut, serta cara penggunaannya dalam kode HTML.</p><p><b>Semangat mengerjakan!</b></p>', NULL, 40, NULL),
(41, 9, 1, 'learn', 'Learn: Text & Formatting', '<h3>Mengenal Text & Formatting di HTML</h3><p>HTML menyediakan berbagai tag untuk menampilkan teks dengan struktur dan format yang berbeda. Kita bisa membuat judul, paragraf, teks tebal, teks miring, dan penanda teks penting.</p><h4>1. Heading</h4><p>Heading digunakan untuk judul atau subjudul. HTML memiliki enam tingkat heading, mulai dari <code>&lt;h1&gt;</code> sampai <code>&lt;h6&gt;</code>.</p><pre class=\"code-ex\"><code>&lt;h1&gt;Judul Utama&lt;/h1&gt;\r\n&lt;h2&gt;Subjudul&lt;/h2&gt;\r\n&lt;h3&gt;Judul Bagian&lt;/h3&gt;</code></pre><h4>2. Paragraf</h4><p>Tag <code>&lt;p&gt;</code> digunakan untuk membuat paragraf teks.</p><pre class=\"code-ex\"><code>&lt;p&gt;Saya sedang belajar HTML.&lt;/p&gt;</code></pre><h4>3. Format teks</h4><ul><li><code>&lt;b&gt;</code> membuat teks tebal secara visual.</li><li><code>&lt;strong&gt;</code> menandai teks yang penting.</li><li><code>&lt;i&gt;</code> membuat teks miring.</li><li><code>&lt;em&gt;</code> memberikan penekanan pada teks.</li><li><code>&lt;mark&gt;</code> menandai teks.</li><li><code>&lt;small&gt;</code> membuat teks berukuran lebih kecil.</li></ul><h4>Contoh</h4><pre class=\"code-ex\"><code>&lt;p&gt;Ini teks &lt;strong&gt;penting&lt;/strong&gt;.&lt;/p&gt;\r\n&lt;p&gt;Ini teks &lt;em&gt;miring&lt;/em&gt;.&lt;/p&gt;\r\n&lt;p&gt;Ini teks &lt;mark&gt;ditandai&lt;/mark&gt;.&lt;/p&gt;</code></pre><p>Dengan menggunakan tag yang tepat, teks pada halaman web menjadi lebih terstruktur dan mudah dipahami.</p>', NULL, 10, NULL),
(42, 9, 2, 'understand', 'Understand the Code: Text & Formatting', '<p>Perhatikan kode HTML berikut. Klik penjelasan di sebelah kanan untuk memahami fungsi setiap bagian kode.</p><div class=\"row g-3\"><div class=\"col-md-7\"><pre class=\"code-ex\"><code>&lt;h1&gt;Belajar HTML&lt;/h1&gt;\r\n&lt;p&gt;Saya sedang belajar.&lt;/p&gt;\r\n&lt;p&gt;HTML itu &lt;strong&gt;penting&lt;/strong&gt;.&lt;/p&gt;\r\n&lt;p&gt;Belajar &lt;em&gt;coding&lt;/em&gt;.&lt;/p&gt;\r\n&lt;p&gt;&lt;mark&gt;Semangat!&lt;/mark&gt;&lt;/p&gt;</code></pre></div><div class=\"col-md-5\"><ol class=\"ex-list\"><li><code>h1</code> menampilkan judul utama.</li><li><code>p</code> membentuk paragraf.</li><li><code>strong</code> menunjukkan teks yang penting.</li><li><code>em</code> memberikan penekanan pada teks.</li><li><code>mark</code> menyorot teks.</li></ol></div></div><p>Tag format teks dapat digunakan di dalam paragraf untuk memberikan makna atau tampilan tambahan pada teks.</p>', NULL, 10, NULL),
(43, 9, 3, 'practice', 'Code Practice: Text & Formatting', '<p>Buat sebuah halaman HTML sederhana menggunakan tag <code>&lt;h1&gt;</code>, <code>&lt;p&gt;</code>, <code>&lt;strong&gt;</code>, <code>&lt;em&gt;</code>, dan <code>&lt;mark&gt;</code>.</p><p>Ketentuan latihan:</p><ul><li>Buat satu judul menggunakan <code>&lt;h1&gt;</code>.</li><li>Buat minimal dua paragraf menggunakan <code>&lt;p&gt;</code>.</li><li>Gunakan <code>&lt;strong&gt;</code> untuk teks penting.</li><li>Gunakan <code>&lt;em&gt;</code> untuk teks yang ingin ditekankan.</li><li>Gunakan <code>&lt;mark&gt;</code> untuk menyorot satu kata.</li></ul><p>Klik <b>Run Code</b> untuk melihat hasilnya, lalu klik <b>Complete Step</b> setelah latihan selesai.</p>', NULL, 20, NULL),
(44, 9, 4, 'minigame', 'Mini Game: Text & Formatting', '<h3>Mini Game: Text & Formatting</h3><p>Uji pemahamanmu tentang tag HTML untuk membuat judul, paragraf, serta mengatur tampilan dan makna teks.</p><p>Jawablah semua pertanyaan dengan benar untuk menyelesaikan Mini Game ini dan memperoleh XP.</p><ul><li>Kenali fungsi heading.</li><li>Bedakan tag bold dan italic.</li><li>Kenali tag untuk menandai teks penting.</li><li>Pahami penggunaan tag highlight.</li></ul><p>Selamat bermain dan semoga berhasil!</p>', NULL, 20, NULL),
(45, 9, 5, 'quiz', 'Final Quiz: Text & Formatting', '<h3>Final Quiz: Text & Formatting</h3><p>Uji pemahamanmu mengenai penggunaan tag HTML untuk mengatur teks, membuat heading, paragraf, serta memberikan penekanan dan penandaan pada teks.</p><p>Jawablah 5 pertanyaan berikut. Kamu harus mencapai nilai minimal 70 untuk menyelesaikan level ini.</p><p>Kerjakan dengan teliti dan gunakan pengetahuan yang telah kamu pelajari sebelumnya.</p><p><b>Semangat mengerjakan!</b></p>', NULL, 40, NULL),
(46, 10, 1, 'learn', 'Learn: HTML Introduction', '<h3>Apa itu HTML?</h3><p><b>HTML</b> (HyperText Markup Language) adalah bahasa untuk menyusun <b>struktur</b> halaman web: judul, paragraf, gambar, tautan, dan lainnya.</p><p>HTML ditulis dengan <b>tag</b>. Tag biasanya berpasangan: tag pembuka dan tag penutup.</p><pre class=\"code-ex\"><span>&lt;p&gt;Halo, dunia!&lt;/p&gt;</span></pre><ul><li><code>&lt;p&gt;</code> adalah tag pembuka</li><li><code>Halo, dunia!</code> adalah isi</li><li><code>&lt;/p&gt;</code> adalah tag penutup</li></ul><p>Gabungan tag pembuka, isi, dan tag penutup disebut <b>element</b>.</p>', NULL, 10, NULL),
(47, 10, 2, 'understand', 'Understand the Code: HTML Introduction', '<p>Setiap halaman HTML punya kerangka yang sama. Klik penjelasan di kanan untuk menyorot barisnya.</p><div class=\"row g-3\"><div class=\"col-md-7\"><pre class=\"code-ex\"><span data-i=\"1\">&lt;!DOCTYPE html&gt;</span><span data-i=\"2\">&lt;html lang=\"id\"&gt;</span><span data-i=\"3\">&lt;head&gt;&lt;title&gt;Halamanku&lt;/title&gt;&lt;/head&gt;</span><span data-i=\"4\">&lt;body&gt;</span><span data-i=\"5\">  &lt;h1&gt;Judul&lt;/h1&gt;&lt;p&gt;Paragraf&lt;/p&gt;</span><span data-i=\"4\">&lt;/body&gt;&lt;/html&gt;</span></pre></div><div class=\"col-md-5\"><ol class=\"ex-list\"><li data-i=\"1\">Memberi tahu browser bahwa ini dokumen HTML5.</li><li data-i=\"2\">Element akar yang membungkus seluruh halaman. <code>lang=\"id\"</code> menandakan bahasa Indonesia.</li><li data-i=\"3\">Informasi halaman. <code>title</code> tampil di tab browser.</li><li data-i=\"4\">Seluruh isi yang tampil di layar berada di dalam <code>body</code>.</li><li data-i=\"5\"><code>h1</code> adalah heading utama, <code>p</code> adalah paragraf.</li></ol></div></div>', NULL, 10, NULL),
(48, 10, 3, 'practice', 'Code Practice: HTML Introduction', '<p>Tulis satu heading <code>&lt;h1&gt;</code> berisi judul dan satu paragraf <code>&lt;p&gt;</code> berisi perkenalan singkat di dalam <code>body</code>. Klik <b>Run Code</b> untuk melihat hasilnya, lalu <b>Complete Step</b> untuk diperiksa.</p>', '<!DOCTYPE html>\r\n<html>\r\n<body>\r\n  <!-- Tulis h1 dan p di bawah ini -->\r\n\r\n</body>\r\n</html>', 20, '[{\"re\": \"<h1[^>]*>\\\\s*\\\\S.*?</h1>\", \"msg\": \"Belum ada heading. Tulis <h1>Judulmu</h1> dan pastikan ada isi serta tag penutup </h1>.\"}, {\"re\": \"<p[^>]*>\\\\s*\\\\S.*?</p>\", \"msg\": \"Belum ada paragraf. Tulis <p>Perkenalanmu</p> dan pastikan tag penutup </p> ada.\"}]'),
(49, 10, 4, 'minigame', 'Mini Game: HTML Introduction', NULL, NULL, 20, NULL),
(50, 10, 5, 'quiz', 'Final Quiz: HTML Introduction', NULL, NULL, 40, NULL),
(51, 11, 1, 'learn', 'Learn: Interactive JavaScript', NULL, NULL, 10, NULL),
(52, 11, 2, 'understand', 'Understand the Code: Interactive JavaScript', NULL, NULL, 10, NULL),
(53, 11, 3, 'practice', 'Code Practice: Interactive JavaScript', NULL, NULL, 20, NULL),
(54, 11, 4, 'minigame', 'Mini Game: Interactive JavaScript', NULL, NULL, 20, NULL),
(55, 11, 5, 'quiz', 'Final Quiz: Interactive JavaScript', NULL, NULL, 40, NULL),
(56, 12, 1, 'learn', 'Learn: Array & Object', NULL, NULL, 10, NULL),
(57, 12, 2, 'understand', 'Understand the Code: Array & Object', NULL, NULL, 10, NULL),
(58, 12, 3, 'practice', 'Code Practice: Array & Object', NULL, NULL, 20, NULL),
(59, 12, 4, 'minigame', 'Mini Game: Array & Object', NULL, NULL, 20, NULL),
(60, 12, 5, 'quiz', 'Final Quiz: Array & Object', NULL, NULL, 40, NULL),
(61, 13, 1, 'learn', 'Learn: Looping & Function', NULL, NULL, 10, NULL),
(62, 13, 2, 'understand', 'Understand the Code: Looping & Function', NULL, NULL, 10, NULL),
(63, 13, 3, 'practice', 'Code Practice: Looping & Function', NULL, NULL, 20, NULL),
(64, 13, 4, 'minigame', 'Mini Game: Looping & Function', NULL, NULL, 20, NULL),
(65, 13, 5, 'quiz', 'Final Quiz: Looping & Function', NULL, NULL, 40, NULL),
(66, 14, 1, 'learn', 'Learn: Logic & Operator', NULL, NULL, 10, NULL),
(67, 14, 2, 'understand', 'Understand the Code: Logic & Operator', NULL, NULL, 10, NULL),
(68, 14, 3, 'practice', 'Code Practice: Logic & Operator', NULL, NULL, 20, NULL),
(69, 14, 4, 'minigame', 'Mini Game: Logic & Operator', NULL, NULL, 20, NULL),
(70, 14, 5, 'quiz', 'Final Quiz: Logic & Operator', NULL, NULL, 40, NULL),
(71, 15, 1, 'learn', 'Learn: JavaScript Introduction', NULL, NULL, 10, NULL),
(72, 15, 2, 'understand', 'Understand the Code: JavaScript Introduction', NULL, NULL, 10, NULL),
(73, 15, 3, 'practice', 'Code Practice: JavaScript Introduction', NULL, NULL, 20, NULL),
(74, 15, 4, 'minigame', 'Mini Game: JavaScript Introduction', NULL, NULL, 20, NULL),
(75, 15, 5, 'quiz', 'Final Quiz: JavaScript Introduction', NULL, NULL, 40, NULL),
(76, 16, 1, 'learn', 'Learn: Web Application Project', NULL, NULL, 10, NULL),
(77, 16, 2, 'understand', 'Understand the Code: Web Application Project', NULL, NULL, 10, NULL),
(78, 16, 3, 'practice', 'Code Practice: Web Application Project', NULL, NULL, 20, NULL),
(79, 16, 4, 'minigame', 'Mini Game: Web Application Project', NULL, NULL, 20, NULL),
(80, 16, 5, 'quiz', 'Final Quiz: Web Application Project', NULL, NULL, 40, NULL),
(81, 17, 1, 'learn', 'Learn: API & Integration', NULL, NULL, 10, NULL),
(82, 17, 2, 'understand', 'Understand the Code: API & Integration', NULL, NULL, 10, NULL),
(83, 17, 3, 'practice', 'Code Practice: API & Integration', NULL, NULL, 20, NULL),
(84, 17, 4, 'minigame', 'Mini Game: API & Integration', NULL, NULL, 20, NULL),
(85, 17, 5, 'quiz', 'Final Quiz: API & Integration', NULL, NULL, 40, NULL),
(86, 18, 1, 'learn', 'Learn: Backend Development', NULL, NULL, 10, NULL),
(87, 18, 2, 'understand', 'Understand the Code: Backend Development', NULL, NULL, 10, NULL),
(88, 18, 3, 'practice', 'Code Practice: Backend Development', NULL, NULL, 20, NULL),
(89, 18, 4, 'minigame', 'Mini Game: Backend Development', NULL, NULL, 20, NULL),
(90, 18, 5, 'quiz', 'Final Quiz: Backend Development', NULL, NULL, 40, NULL),
(91, 19, 1, 'learn', 'Learn: Database Development', NULL, NULL, 10, NULL),
(92, 19, 2, 'understand', 'Understand the Code: Database Development', NULL, NULL, 10, NULL),
(93, 19, 3, 'practice', 'Code Practice: Database Development', NULL, NULL, 20, NULL),
(94, 19, 4, 'minigame', 'Mini Game: Database Development', NULL, NULL, 20, NULL),
(95, 19, 5, 'quiz', 'Final Quiz: Database Development', NULL, NULL, 40, NULL),
(96, 20, 1, 'learn', 'Learn: Advanced JavaScript', NULL, NULL, 10, NULL),
(97, 20, 2, 'understand', 'Understand the Code: Advanced JavaScript', NULL, NULL, 10, NULL),
(98, 20, 3, 'practice', 'Code Practice: Advanced JavaScript', NULL, NULL, 20, NULL),
(99, 20, 4, 'minigame', 'Mini Game: Advanced JavaScript', NULL, NULL, 20, NULL),
(100, 20, 5, 'quiz', 'Final Quiz: Advanced JavaScript', NULL, NULL, 40, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `lesson_progress`
--

CREATE TABLE `lesson_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` int(10) UNSIGNED NOT NULL,
  `status` enum('in_progress','completed') NOT NULL DEFAULT 'in_progress',
  `time_spent_sec` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `started_at` datetime DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `lesson_progress`
--

INSERT INTO `lesson_progress` (`id`, `user_id`, `lesson_id`, `status`, `time_spent_sec`, `started_at`, `completed_at`) VALUES
(1, 1, 46, 'completed', 0, '2026-12-01 22:05:51', '2026-12-01 22:06:26'),
(3, 1, 47, 'completed', 0, '2026-12-01 22:06:30', '2026-12-01 22:07:19'),
(5, 1, 48, 'completed', 0, '2026-12-01 22:07:23', '2026-12-01 22:09:11'),
(8, 1, 49, 'completed', 0, '2026-12-01 22:09:13', '2026-12-01 22:12:48'),
(10, 1, 50, 'completed', 0, '2026-12-01 22:12:54', '2026-12-01 22:14:17'),
(12, 1, 41, 'completed', 0, '2026-12-01 22:14:24', '2026-12-01 22:17:02'),
(14, 1, 42, 'completed', 0, '2026-12-01 22:17:09', '2026-12-01 22:17:37'),
(16, 1, 43, 'completed', 0, '2026-12-01 22:17:39', '2026-12-01 22:17:42'),
(18, 1, 44, 'completed', 0, '2026-12-01 22:17:44', '2026-12-01 22:17:53'),
(20, 1, 45, 'completed', 0, '2026-12-01 22:17:55', '2026-12-01 22:17:57'),
(22, 1, 36, 'completed', 0, '2026-12-01 22:17:59', '2026-12-01 22:18:01'),
(24, 1, 37, 'completed', 0, '2026-12-01 22:41:09', '2026-12-01 22:41:19'),
(26, 1, 38, 'completed', 0, '2026-12-02 00:40:57', '2026-12-02 00:41:24'),
(29, 1, 39, 'completed', 0, '2026-12-02 00:41:26', '2026-12-02 00:44:26'),
(35, 1, 96, 'in_progress', 0, '2026-12-02 01:17:43', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `levels`
--

CREATE TABLE `levels` (
  `id` int(10) UNSIGNED NOT NULL,
  `module_id` int(10) UNSIGNED NOT NULL,
  `level_no` tinyint(3) UNSIGNED NOT NULL,
  `title` varchar(120) NOT NULL,
  `summary` varchar(255) DEFAULT NULL,
  `pass_score` tinyint(3) UNSIGNED NOT NULL DEFAULT 70,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `levels`
--

INSERT INTO `levels` (`id`, `module_id`, `level_no`, `title`, `summary`, `pass_score`, `sort_order`) VALUES
(1, 2, 5, 'CSS Challenge', 'Responsive design · Media query · Navbar · Card · Proyek website', 70, 5),
(2, 2, 4, 'Layout Design', 'Display · Position · Flexbox · CSS Grid · Layout halaman', 70, 4),
(3, 2, 3, 'Box Model', 'Margin · Padding · Border · Width dan height · Box model', 70, 3),
(4, 2, 2, 'Styling Basics', 'Text color · Background · Font · Text alignment · Border', 70, 2),
(5, 2, 1, 'CSS Introduction', 'Pengenalan CSS · Inline · Internal · External · Selector', 70, 1),
(6, 1, 5, 'HTML Challenge', 'Semantic HTML · Header dan footer · Section dan article · Struktur halaman · Proyek profil', 70, 5),
(7, 1, 4, 'Table & Form', 'Tabel · Row dan data · Input · Textarea dan button · Form sederhana', 70, 4),
(8, 1, 3, 'Links & Media', 'Hyperlink · Image · Audio · Video · Menggabungkan media', 70, 3),
(9, 1, 2, 'Text & Formatting', 'Formatting teks · Bold, italic, underline · Comment · List · Special characters', 70, 2),
(10, 1, 1, 'HTML Introduction', 'Pengenalan HTML · Struktur dokumen · Tag dan element · Heading · Paragraph', 70, 1),
(11, 3, 5, 'Interactive JavaScript', 'DOM · Mengakses elemen · Event listener · Form validation · Proyek interaktif', 70, 5),
(12, 3, 4, 'Array & Object', 'Pengenalan array · Mengakses array · Array method · Object · Property object', 70, 4),
(13, 3, 3, 'Looping & Function', 'For · While · Do while · Function · Parameter dan return', 70, 3),
(14, 3, 2, 'Logic & Operator', 'Arithmetic · Comparison · Logical · If else · Switch case', 70, 2),
(15, 3, 1, 'JavaScript Introduction', 'Pengenalan · Menghubungkan JS · Variable · Data types · Console dan alert', 70, 1),
(16, 4, 5, 'Web Application Project', 'Perencanaan · Struktur database · Frontend-backend · Fitur aplikasi · Proyek aplikasi web', 70, 5),
(17, 4, 4, 'API & Integration', 'Pengenalan API · REST API · JSON · Fetch API · Validasi dan keamanan', 70, 4),
(18, 4, 3, 'Backend Development', 'Pengenalan backend · Koneksi database · Data form · Session dan autentikasi · CRUD', 70, 3),
(19, 4, 2, 'Database Development', 'Pengenalan MySQL · Database dan tabel · Primary dan foreign key · Relasi · JOIN dan CRUD', 70, 2),
(20, 4, 1, 'Advanced JavaScript', 'ES6 · Arrow function · Destructuring · Promise · Async/Await', 70, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `modules`
--

CREATE TABLE `modules` (
  `id` int(10) UNSIGNED NOT NULL,
  `path_id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(40) NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `modules`
--

INSERT INTO `modules` (`id`, `path_id`, `slug`, `name`, `description`, `sort_order`) VALUES
(1, 1, 'html', 'HTML', NULL, 1),
(2, 1, 'css', 'CSS', NULL, 2),
(3, 1, 'javascript', 'JavaScript', NULL, 3),
(4, 2, 'web-intermediate', 'Web Development Intermediate', NULL, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `placement_results`
--

CREATE TABLE `placement_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `score` tinyint(3) UNSIGNED NOT NULL,
  `recommended_path_id` int(10) UNSIGNED DEFAULT NULL,
  `answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`answers`)),
  `taken_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `project_submissions`
--

CREATE TABLE `project_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `project_id` int(10) UNSIGNED NOT NULL,
  `link_url` varchar(500) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('submitted','reviewed','revision') NOT NULL DEFAULT 'submitted',
  `score` tinyint(3) UNSIGNED DEFAULT NULL,
  `admin_feedback` text DEFAULT NULL,
  `reviewed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `project_submissions`
--

INSERT INTO `project_submissions` (`id`, `user_id`, `project_id`, `link_url`, `notes`, `status`, `score`, `admin_feedback`, `reviewed_by`, `submitted_at`, `reviewed_at`) VALUES
(1, 1, 1, 'https://github.com/', 'Testingg', 'submitted', NULL, NULL, NULL, '2026-12-01 16:43:28', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `questions`
--

CREATE TABLE `questions` (
  `id` int(10) UNSIGNED NOT NULL,
  `lesson_id` int(10) UNSIGNED NOT NULL,
  `type` enum('multiple_choice','code') NOT NULL DEFAULT 'multiple_choice',
  `prompt` text NOT NULL,
  `code_example` text DEFAULT NULL,
  `explanation` text DEFAULT NULL,
  `feedback_correct` text DEFAULT NULL,
  `feedback_wrong` text DEFAULT NULL,
  `hint` text DEFAULT NULL,
  `kind` varchar(12) NOT NULL DEFAULT 'choice',
  `payload` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `questions`
--

INSERT INTO `questions` (`id`, `lesson_id`, `type`, `prompt`, `code_example`, `explanation`, `feedback_correct`, `feedback_wrong`, `hint`, `kind`, `payload`) VALUES
(1, 49, 'multiple_choice', 'Apa tag pembuka untuk element paragraf?', NULL, 'Paragraf dibuat dengan <p> sebagai tag pembuka dan </p> sebagai tag penutup.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Huruf pertama dari kata paragraph.', 'choice', NULL),
(2, 49, 'multiple_choice', 'Berapa paragraf yang tampil di browser?', '<p>Halo</p>\r\n<p>Dunia</p>', 'Ada dua element <p>, jadi tampil dua paragraf terpisah.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Hitung pasangan <p> dan </p>.', 'choice', NULL),
(3, 49, 'multiple_choice', 'Tag mana yang membuat heading terbesar?', NULL, '<h1> adalah heading level tertinggi dan tampil paling besar.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Angka terkecil berarti paling besar.', 'choice', NULL),
(4, 49, 'code', 'Susun potongan kode menjadi sebuah paragraf yang benar.', NULL, 'Sebuah element dibuat dari tag pembuka, isi, lalu tag penutup.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Tag pembuka, lalu isi, lalu tag penutup.', 'arrange', '{\"order\": [\"<p>\", \"Halo, dunia!\", \"</p>\"]}'),
(5, 49, 'code', 'Susun potongan kode menjadi dokumen HTML minimal.', NULL, 'html membungkus body, dan body membungkus h1.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Tag yang dibuka lebih dulu ditutup paling akhir.', 'arrange', '{\"order\": [\"<!DOCTYPE html>\", \"<html>\", \"<body>\", \"<h1>Halo</h1>\", \"</body>\", \"</html>\"]}'),
(6, 49, 'code', 'Cocokkan setiap tag dengan fungsinya.', NULL, 'h1 heading utama, p paragraf, title judul tab, body isi halaman.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'title tampil di tab browser.', 'match', '{\"pairs\": [[\"<h1>\", \"Heading utama\"], [\"<p>\", \"Paragraf\"], [\"<title>\", \"Judul di tab browser\"], [\"<body>\", \"Isi yang tampil di halaman\"]]}'),
(7, 49, 'code', 'Klik baris yang mengandung kesalahan.', NULL, 'Heading harus ditutup dengan </h1>, bukan membuka <h1> lagi.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Periksa pasangan tag pembuka dan penutup.', 'findbug', '{\"lines\": [\"<!DOCTYPE html>\", \"<html>\", \"<body>\", \"<h1>Profilku<h1>\", \"<p>Halo!</p>\", \"</body>\", \"</html>\"], \"bug\": 3, \"fix\": \"<h1>Profilku</h1> (tag penutup harus </h1>)\"}'),
(8, 50, 'multiple_choice', 'HTML adalah singkatan dari...', NULL, 'HTML = HyperText Markup Language, bahasa markup untuk menyusun struktur halaman web.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Ada kata Markup di dalamnya.', 'choice', NULL),
(9, 50, 'multiple_choice', 'Fungsi tag <title> adalah...', NULL, '<title> menentukan judul halaman yang tampil di tab browser.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Lihat tab browser kamu.', 'choice', NULL),
(10, 50, 'multiple_choice', 'Tag untuk membuat paragraf adalah...', NULL, 'Paragraf dibuat dengan <p>...</p>.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Satu huruf saja.', 'choice', NULL),
(11, 50, 'multiple_choice', 'Gabungan tag pembuka, isi, dan tag penutup disebut...', NULL, 'Tag pembuka + isi + tag penutup membentuk satu element HTML.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Satu kata, dimulai huruf e.', 'choice', NULL),
(12, 50, 'multiple_choice', 'Tag yang membungkus seluruh isi yang tampil di halaman adalah...', NULL, 'Semua yang terlihat di layar ditulis di dalam <body>.', 'Mantap, jawabanmu benar!', 'Jawaban ini kurang tepat.', 'Bukan <head>.', 'choice', NULL),
(13, 44, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk membuat judul paling besar secara hierarki?', NULL, 'Tag h1 merupakan heading tingkat pertama atau judul utama dalam HTML.', NULL, NULL, NULL, 'choice', NULL),
(14, 44, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk membuat paragraf?', NULL, 'Tag p digunakan untuk membuat paragraf teks.', NULL, NULL, NULL, 'choice', NULL),
(15, 44, 'multiple_choice', 'Tag strong digunakan untuk apa?', NULL, 'Tag strong menandai teks yang memiliki tingkat kepentingan tertentu.', NULL, NULL, NULL, 'choice', NULL),
(16, 44, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk memberikan penekanan pada teks?', NULL, 'Tag em digunakan untuk memberikan penekanan pada teks.', NULL, NULL, NULL, 'choice', NULL),
(17, 44, 'multiple_choice', 'Tag mark memiliki fungsi apa?', NULL, 'Tag mark digunakan untuk menyorot atau menandai teks.', NULL, NULL, NULL, 'choice', NULL),
(18, 44, 'multiple_choice', 'Manakah tag HTML yang digunakan untuk membuat teks berukuran lebih kecil?', NULL, 'Tag small digunakan untuk menampilkan teks berukuran lebih kecil.', NULL, NULL, NULL, 'choice', NULL),
(19, 44, 'multiple_choice', 'Apa perbedaan utama strong dengan b?', NULL, 'Strong menandakan teks penting secara semantik, sedangkan b hanya memberikan tampilan tebal tanpa makna kepentingan tambahan.', NULL, NULL, NULL, 'choice', NULL),
(20, 45, 'multiple_choice', 'Tag h1 hingga h6 dalam HTML digunakan untuk apa?', NULL, 'Tag h1 hingga h6 digunakan untuk membuat heading dengan tingkat hierarki yang berbeda.', NULL, NULL, NULL, 'choice', NULL),
(21, 45, 'multiple_choice', 'Apa fungsi utama tag p dalam HTML?', NULL, 'Tag p digunakan untuk membuat paragraf teks.', NULL, NULL, NULL, 'choice', NULL),
(22, 45, 'multiple_choice', 'Apa perbedaan antara b dan strong?', NULL, 'b memberikan tampilan tebal, sedangkan strong menunjukkan bahwa teks memiliki kepentingan secara semantik.', NULL, NULL, NULL, 'choice', NULL),
(23, 45, 'multiple_choice', 'Tag em digunakan untuk apa?', NULL, 'Tag em digunakan untuk memberikan penekanan pada teks.', NULL, NULL, NULL, 'choice', NULL),
(24, 45, 'multiple_choice', 'Bagaimana cara menyorot teks menggunakan HTML?', NULL, 'Tag mark digunakan untuk menyorot atau menandai teks.', NULL, NULL, NULL, 'choice', NULL),
(25, 39, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk membuat tautan?', NULL, 'Tag a atau anchor digunakan untuk membuat tautan.', NULL, NULL, NULL, 'choice', NULL),
(26, 39, 'multiple_choice', 'Atribut href pada tag a digunakan untuk apa?', NULL, 'href menentukan alamat tujuan tautan.', NULL, NULL, NULL, 'choice', NULL),
(27, 39, 'multiple_choice', 'Apa fungsi target=\"_blank\" pada tautan?', NULL, 'target blank digunakan agar tautan dibuka di tab baru.', NULL, NULL, NULL, 'choice', NULL),
(28, 39, 'multiple_choice', 'Apa kegunaan rel=\"noopener noreferrer\" pada tautan yang menggunakan target blank?', NULL, 'noopener noreferrer membantu menjaga keamanan dan privasi ketika membuka tautan di tab baru.', NULL, NULL, NULL, 'choice', NULL),
(29, 39, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk menampilkan gambar?', NULL, 'Tag img digunakan untuk menampilkan gambar.', NULL, NULL, NULL, 'choice', NULL),
(30, 39, 'multiple_choice', 'Atribut src pada tag img berfungsi untuk apa?', NULL, 'src menentukan sumber atau lokasi gambar yang ditampilkan.', NULL, NULL, NULL, 'choice', NULL),
(31, 39, 'multiple_choice', 'Mengapa atribut alt penting pada tag img?', NULL, 'alt memberikan teks alternatif yang membantu aksesibilitas dan ditampilkan ketika gambar tidak dapat dimuat.', NULL, NULL, NULL, 'choice', NULL),
(32, 40, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk membuat tautan?', NULL, 'Tag a digunakan untuk membuat tautan pada halaman web.', NULL, NULL, NULL, 'choice', NULL),
(33, 40, 'multiple_choice', 'Apa fungsi atribut href pada tag a?', NULL, 'href menentukan alamat tujuan tautan.', NULL, NULL, NULL, 'choice', NULL),
(34, 40, 'multiple_choice', 'Apa yang terjadi ketika sebuah tautan menggunakan target=\"_blank\"?', NULL, 'target blank membuka tautan di tab baru.', NULL, NULL, NULL, 'choice', NULL),
(35, 40, 'multiple_choice', 'Tag img pada HTML digunakan untuk apa?', NULL, 'img digunakan untuk menampilkan gambar pada halaman web.', NULL, NULL, NULL, 'choice', NULL),
(36, 40, 'multiple_choice', 'Apa fungsi atribut alt pada tag img?', NULL, 'alt memberikan teks alternatif untuk gambar.', NULL, NULL, NULL, 'choice', NULL),
(37, 34, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk membuat tabel?', NULL, 'Tag table digunakan sebagai wadah untuk membuat tabel HTML.', NULL, NULL, NULL, 'choice', NULL),
(38, 34, 'multiple_choice', 'Tag tr pada HTML digunakan untuk apa?', NULL, 'tr atau table row digunakan untuk membuat baris tabel.', NULL, NULL, NULL, 'choice', NULL),
(39, 34, 'multiple_choice', 'Apa perbedaan th dan td?', NULL, 'th digunakan sebagai sel judul sedangkan td digunakan sebagai sel data biasa.', NULL, NULL, NULL, 'choice', NULL),
(40, 34, 'multiple_choice', 'Tag thead digunakan untuk apa?', NULL, 'thead digunakan untuk mengelompokkan bagian kepala atau header tabel.', NULL, NULL, NULL, 'choice', NULL),
(41, 34, 'multiple_choice', 'Tag HTML manakah yang digunakan sebagai wadah formulir?', NULL, 'Tag form digunakan sebagai wadah untuk mengumpulkan input pengguna.', NULL, NULL, NULL, 'choice', NULL),
(42, 34, 'multiple_choice', 'Apa fungsi input type=\"email\"?', NULL, 'Input type email digunakan untuk menerima input berupa alamat email.', NULL, NULL, NULL, 'choice', NULL),
(43, 34, 'multiple_choice', 'Tag select dan option digunakan untuk apa?', NULL, 'select dan option digunakan untuk membuat pilihan dropdown.', NULL, NULL, NULL, 'choice', NULL),
(44, 35, 'multiple_choice', 'Tag HTML manakah yang digunakan sebagai wadah utama tabel?', NULL, 'Tag table merupakan wadah utama untuk menyusun tabel HTML.', NULL, NULL, NULL, 'choice', NULL),
(45, 35, 'multiple_choice', 'Tag td digunakan untuk apa?', NULL, 'td atau table data digunakan untuk menampilkan data pada sel tabel.', NULL, NULL, NULL, 'choice', NULL),
(46, 35, 'multiple_choice', 'Apa fungsi tbody pada tabel HTML?', NULL, 'tbody digunakan untuk mengelompokkan bagian isi tabel.', NULL, NULL, NULL, 'choice', NULL),
(47, 35, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk menerima input teks dari pengguna?', NULL, 'input type text digunakan untuk menerima input teks.', NULL, NULL, NULL, 'choice', NULL),
(48, 35, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk membuat pilihan dropdown?', NULL, 'select digunakan untuk membuat dropdown dan option menentukan pilihan yang tersedia.', NULL, NULL, NULL, 'choice', NULL),
(49, 29, 'multiple_choice', 'Tag manakah yang menjadi elemen utama untuk menampilkan konten halaman HTML?', NULL, 'body digunakan untuk menampung konten halaman yang ditampilkan kepada pengguna.', NULL, NULL, NULL, 'choice', NULL),
(50, 29, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk membuat paragraf?', NULL, 'Tag p digunakan untuk membuat paragraf.', NULL, NULL, NULL, 'choice', NULL),
(51, 29, 'multiple_choice', 'Tag strong digunakan untuk apa?', NULL, 'strong memberikan penekanan penting pada teks.', NULL, NULL, NULL, 'choice', NULL),
(52, 29, 'multiple_choice', 'Atribut href pada tag a digunakan untuk apa?', NULL, 'href menentukan alamat tujuan tautan.', NULL, NULL, NULL, 'choice', NULL),
(53, 29, 'multiple_choice', 'Atribut alt pada tag img memiliki fungsi apa?', NULL, 'alt memberikan teks alternatif untuk gambar.', NULL, NULL, NULL, 'choice', NULL),
(54, 29, 'multiple_choice', 'Tag td pada HTML digunakan untuk apa?', NULL, 'td digunakan untuk menampilkan data pada sel tabel.', NULL, NULL, NULL, 'choice', NULL),
(55, 29, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk mengumpulkan input pengguna?', NULL, 'form digunakan sebagai wadah untuk mengumpulkan input pengguna.', NULL, NULL, NULL, 'choice', NULL),
(56, 30, 'multiple_choice', 'Tag manakah yang digunakan untuk menampung konten utama halaman HTML?', NULL, 'body menampung konten utama yang ditampilkan pada halaman.', NULL, NULL, NULL, 'choice', NULL),
(57, 30, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk memberikan penekanan penting pada teks?', NULL, 'strong digunakan untuk menandai teks yang memiliki penekanan penting.', NULL, NULL, NULL, 'choice', NULL),
(58, 30, 'multiple_choice', 'Atribut HTML manakah yang menentukan alamat tujuan tautan?', NULL, 'href menentukan alamat tujuan tautan pada tag a.', NULL, NULL, NULL, 'choice', NULL),
(59, 30, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk menampilkan data dalam bentuk tabel?', NULL, 'table digunakan sebagai wadah untuk menampilkan data dalam bentuk tabel.', NULL, NULL, NULL, 'choice', NULL),
(60, 30, 'multiple_choice', 'Tag HTML manakah yang digunakan untuk menerima input berupa teks panjang?', NULL, 'textarea digunakan untuk menerima input teks panjang atau beberapa baris.', NULL, NULL, NULL, 'choice', NULL),
(61, 24, 'multiple_choice', 'Apa fungsi utama CSS dalam sebuah website?', NULL, 'CSS digunakan untuk mengatur tampilan dan desain halaman website.', NULL, NULL, 'CSS berhubungan dengan tampilan website.', 'choice', NULL),
(62, 24, 'multiple_choice', 'Apa yang disebut selector dalam CSS?', NULL, 'Selector digunakan untuk memilih elemen HTML yang akan diberi style.', NULL, NULL, 'Selector berada sebelum tanda kurung kurawal.', 'choice', NULL),
(63, 24, 'multiple_choice', 'Property CSS apa yang digunakan untuk mengubah warna teks?', NULL, 'Property color digunakan untuk mengatur warna teks.', NULL, NULL, 'Nama property ini sama dengan bahasa Inggris untuk warna.', 'choice', NULL),
(64, 24, 'multiple_choice', 'Apa fungsi property font-size?', NULL, 'font-size digunakan untuk mengatur ukuran tulisan.', NULL, NULL, 'Property ini berkaitan dengan ukuran font.', 'choice', NULL),
(65, 24, 'multiple_choice', 'Bagaimana cara mengubah warna latar belakang menggunakan CSS?', NULL, 'background-color digunakan untuk mengatur warna latar belakang.', NULL, NULL, 'Gunakan property yang memiliki kata background.', 'choice', NULL),
(66, 24, 'multiple_choice', 'Di dalam file HTML, tag apa yang digunakan untuk menghubungkan file CSS eksternal?', NULL, 'Tag link digunakan untuk menghubungkan file CSS eksternal ke HTML.', NULL, NULL, 'Tag ini biasanya diletakkan di dalam head.', 'choice', NULL),
(67, 24, 'multiple_choice', 'Manakah penulisan CSS yang benar untuk mengubah warna h1 menjadi merah?', NULL, 'Penulisan CSS yang benar menggunakan selector, kurung kurawal, property, dan value.', NULL, NULL, 'Perhatikan tanda kurung kurawal dan titik koma.', 'choice', NULL),
(68, 25, 'multiple_choice', 'Apa kepanjangan dari CSS?', NULL, 'CSS adalah singkatan dari Cascading Style Sheets, yaitu bahasa untuk mengatur tampilan halaman website.', NULL, NULL, 'CSS digunakan untuk mengatur tampilan website.', 'choice', NULL),
(69, 25, 'multiple_choice', 'Apa fungsi selector dalam CSS?', NULL, 'Selector digunakan untuk memilih elemen HTML yang akan diberikan styling.', NULL, NULL, 'Selector menentukan elemen mana yang akan diubah.', 'choice', NULL),
(70, 25, 'multiple_choice', 'Property apa yang digunakan untuk mengatur ukuran tulisan?', NULL, 'font-size digunakan untuk mengatur ukuran tulisan.', NULL, NULL, 'Property ini berkaitan dengan ukuran font.', 'choice', NULL),
(71, 25, 'multiple_choice', 'Apa fungsi background-color dalam CSS?', NULL, 'background-color digunakan untuk mengatur warna latar belakang elemen.', NULL, NULL, 'Property ini mengatur bagian latar belakang.', 'choice', NULL),
(72, 25, 'multiple_choice', 'Bagaimana cara menghubungkan file CSS eksternal bernama style.css ke HTML?', NULL, 'File CSS eksternal dihubungkan menggunakan tag link dengan atribut rel dan href.', NULL, NULL, 'Tag ini biasanya diletakkan di dalam head HTML.', 'choice', NULL),
(73, 19, 'multiple_choice', 'Property CSS apa yang digunakan untuk mengubah warna teks?', NULL, 'Property color digunakan untuk mengubah warna teks pada elemen HTML.', NULL, NULL, 'Property ini menggunakan nama yang berkaitan dengan warna.', 'choice', NULL),
(74, 19, 'multiple_choice', 'Apa fungsi background-color pada CSS?', NULL, 'background-color digunakan untuk mengatur warna latar belakang elemen.', NULL, NULL, 'Property ini mengatur bagian belakang suatu elemen.', 'choice', NULL),
(75, 19, 'multiple_choice', 'Property apa yang digunakan untuk mengatur ukuran tulisan?', NULL, 'font-size digunakan untuk mengatur ukuran teks.', NULL, NULL, 'Property ini berkaitan dengan besar kecilnya font.', 'choice', NULL),
(76, 19, 'multiple_choice', 'Property CSS apa yang digunakan untuk menentukan jenis font?', NULL, 'font-family digunakan untuk menentukan jenis atau keluarga font.', NULL, NULL, 'Property ini menentukan font seperti Arial.', 'choice', NULL),
(77, 19, 'multiple_choice', 'Apa fungsi text-align: center?', NULL, 'text-align: center digunakan untuk membuat teks rata tengah.', NULL, NULL, 'Perhatikan kata center.', 'choice', NULL),
(78, 19, 'multiple_choice', 'Bagaimana penulisan border untuk garis hitam solid dengan ketebalan 2px?', NULL, 'Penulisan border dapat menggabungkan ketebalan, jenis garis, dan warna.', NULL, NULL, 'Urutan yang umum adalah ketebalan, jenis garis, dan warna.', 'choice', NULL),
(79, 19, 'multiple_choice', 'Property CSS apa yang digunakan untuk membuat teks menjadi rata kanan?', NULL, 'text-align: right digunakan untuk membuat teks rata kanan.', NULL, NULL, 'Gunakan property yang sama dengan pengaturan perataan teks.', 'choice', NULL),
(80, 20, 'multiple_choice', 'Property CSS apa yang digunakan untuk mengubah warna teks?', NULL, 'Property color digunakan untuk mengubah warna teks.', NULL, NULL, 'Property ini berkaitan dengan warna.', 'choice', NULL),
(81, 20, 'multiple_choice', 'Apa fungsi font-family dalam CSS?', NULL, 'font-family digunakan untuk menentukan jenis font yang digunakan pada teks.', NULL, NULL, 'Property ini menentukan jenis tulisan seperti Arial.', 'choice', NULL),
(82, 20, 'multiple_choice', 'Apa fungsi text-align: center dalam CSS?', NULL, 'text-align: center digunakan untuk membuat teks rata tengah.', NULL, NULL, 'Perhatikan value center.', 'choice', NULL),
(83, 20, 'multiple_choice', 'Manakah penulisan background berwarna kuning yang benar untuk sebuah paragraf?', NULL, 'background-color: yellow digunakan untuk memberikan latar belakang berwarna kuning.', NULL, NULL, 'Gunakan property yang mengatur warna latar belakang.', 'choice', NULL),
(84, 20, 'multiple_choice', 'Apa fungsi property border dalam CSS?', NULL, 'Border digunakan untuk memberikan garis tepi pada elemen HTML.', NULL, NULL, 'Property ini digunakan untuk membuat garis di sekitar elemen.', 'choice', NULL),
(85, 14, 'multiple_choice', 'Apa yang dimaksud dengan content dalam CSS Box Model?', NULL, 'Content adalah bagian utama elemen yang berisi teks, gambar, atau konten lainnya.', NULL, NULL, 'Content merupakan bagian paling dalam dari sebuah kotak.', 'choice', NULL),
(86, 14, 'multiple_choice', 'Property CSS apa yang digunakan untuk memberikan ruang di dalam kotak antara content dan border?', NULL, 'Padding memberikan ruang di dalam elemen antara content dan border.', NULL, NULL, 'Ruang ini berada di bagian dalam kotak.', 'choice', NULL),
(87, 14, 'multiple_choice', 'Apa fungsi border pada CSS Box Model?', NULL, 'Border merupakan garis tepi yang mengelilingi content dan padding.', NULL, NULL, 'Border adalah bagian yang terlihat seperti garis tepi.', 'choice', NULL),
(88, 14, 'multiple_choice', 'Property CSS apa yang digunakan untuk mengatur jarak di luar border?', NULL, 'Margin digunakan untuk memberikan jarak di luar border suatu elemen.', NULL, NULL, 'Jarak ini berada di luar garis tepi kotak.', 'choice', NULL),
(89, 14, 'multiple_choice', 'Jika width 200px, padding kiri dan kanan masing-masing 20px, serta border kiri dan kanan masing-masing 5px, berapa total lebar kotak dengan content-box?', NULL, 'Total lebar kotak adalah 200px + 40px padding + 10px border = 250px.', NULL, NULL, 'Jumlahkan width, padding kedua sisi, dan border kedua sisi.', 'choice', NULL),
(90, 14, 'multiple_choice', 'Apa fungsi box-sizing: border-box?', NULL, 'Border-box membuat width dan height mencakup content, padding, serta border.', NULL, NULL, 'Property ini membuat ukuran yang ditentukan mencakup padding dan border.', 'choice', NULL),
(91, 14, 'multiple_choice', 'Jika sebuah elemen memiliki margin 30px, apa yang terjadi?', NULL, 'Margin memberikan jarak di luar border elemen sebesar 30px pada setiap sisi jika menggunakan margin shorthand satu nilai.', NULL, NULL, 'Margin mengatur jarak di luar kotak.', 'choice', NULL),
(92, 15, 'multiple_choice', 'Apa saja komponen utama CSS Box Model?', NULL, 'CSS Box Model terdiri dari content, padding, border, dan margin.', NULL, NULL, 'Ada empat bagian utama yang membentuk struktur kotak.', 'choice', NULL),
(93, 15, 'multiple_choice', 'Apa perbedaan padding dan margin?', NULL, 'Padding adalah jarak di dalam border, sedangkan margin adalah jarak di luar border.', NULL, NULL, 'Perhatikan posisi jarak terhadap garis tepi kotak.', 'choice', NULL),
(94, 15, 'multiple_choice', 'Jika width 300px, padding kiri dan kanan 20px, serta border kiri dan kanan 5px, berapa total lebar elemen dengan content-box?', NULL, 'Total lebar adalah 300px + 40px padding + 10px border = 350px.', NULL, NULL, 'Jumlahkan width, padding kedua sisi, dan border kedua sisi.', 'choice', NULL),
(95, 15, 'multiple_choice', 'Property apa yang digunakan agar width mencakup content, padding, dan border?', NULL, 'box-sizing: border-box membuat ukuran width dan height mencakup content, padding, dan border.', NULL, NULL, 'Property ini membantu mengontrol ukuran kotak.', 'choice', NULL),
(96, 15, 'multiple_choice', 'Apa yang terjadi jika margin sebuah elemen diatur menjadi 20px?', NULL, 'Margin memberikan jarak di luar border sebesar 20px pada setiap sisi jika menggunakan shorthand satu nilai.', NULL, NULL, 'Margin mengatur jarak luar elemen.', 'choice', NULL),
(97, 9, 'multiple_choice', 'Apa fungsi property display dalam CSS?', NULL, 'Display digunakan untuk menentukan bagaimana sebuah elemen ditampilkan pada halaman website.', NULL, NULL, 'Property ini menentukan cara elemen ditampilkan.', 'choice', NULL),
(98, 9, 'multiple_choice', 'Apa yang terjadi ketika sebuah container menggunakan display: flex?', NULL, 'Secara default, elemen anak Flexbox disusun secara horizontal dalam satu baris.', NULL, NULL, 'Flexbox secara default menggunakan arah row.', 'choice', NULL),
(99, 9, 'multiple_choice', 'Apa fungsi property gap pada Flexbox?', NULL, 'Gap digunakan untuk memberikan jarak di antara elemen anak dalam container.', NULL, NULL, 'Gap mengatur jarak di antara item.', 'choice', NULL),
(100, 9, 'multiple_choice', 'Apa fungsi justify-content: center pada Flexbox?', NULL, 'Justify-content: center menempatkan elemen di tengah pada sumbu utama.', NULL, NULL, 'Perhatikan sumbu utama Flexbox.', 'choice', NULL),
(101, 9, 'multiple_choice', 'Apa fungsi align-items: center pada container Flexbox?', NULL, 'Align-items: center menempatkan elemen pada posisi tengah sumbu silang.', NULL, NULL, 'Property ini mengatur posisi pada sumbu silang.', 'choice', NULL),
(102, 9, 'multiple_choice', 'Apa fungsi position: fixed pada CSS?', NULL, 'Position fixed menempatkan elemen relatif terhadap viewport dan umumnya tetap berada di posisi tersebut saat halaman digulir.', NULL, NULL, 'Elemen ini tetap pada posisi tertentu di viewport.', 'choice', NULL),
(103, 9, 'multiple_choice', 'Apa fungsi flex-wrap: wrap pada Flexbox?', NULL, 'Flex-wrap: wrap memungkinkan item berpindah ke baris berikutnya ketika ruang tidak mencukupi.', NULL, NULL, 'Property ini membantu item berpindah baris.', 'choice', NULL),
(104, 10, 'multiple_choice', 'Apa perbedaan utama antara display block dan display inline?', NULL, 'Elemen block biasanya dimulai pada baris baru dan mengambil lebar yang tersedia, sedangkan inline berada dalam alur baris dan menggunakan ruang sesuai kontennya.', NULL, NULL, 'Perhatikan bagaimana kedua jenis elemen tersebut disusun dalam halaman.', 'choice', NULL),
(105, 10, 'multiple_choice', 'Apa fungsi display: flex pada sebuah container?', NULL, 'Display flex digunakan untuk menyusun dan mengatur elemen anak dalam layout Flexbox.', NULL, NULL, 'Flexbox membantu mengatur susunan elemen dalam container.', 'choice', NULL),
(106, 10, 'multiple_choice', 'Apa fungsi gap: 20px pada container Flexbox?', NULL, 'Gap memberikan jarak sebesar 20px di antara elemen anak pada container.', NULL, NULL, 'Property ini mengatur jarak antar item.', 'choice', NULL),
(107, 10, 'multiple_choice', 'Apa fungsi justify-content: center pada Flexbox?', NULL, 'Justify-content: center menempatkan item di tengah pada sumbu utama Flexbox.', NULL, NULL, 'Perhatikan sumbu utama Flexbox.', 'choice', NULL),
(108, 10, 'multiple_choice', 'Apa fungsi flex-wrap: wrap pada container Flexbox?', NULL, 'Flex-wrap: wrap memungkinkan item berpindah ke baris berikutnya ketika ruang tidak mencukupi.', NULL, NULL, 'Property ini memungkinkan item tidak harus tetap dalam satu baris.', 'choice', NULL),
(109, 4, 'multiple_choice', 'Apa fungsi utama CSS dalam pembuatan website?', NULL, 'CSS digunakan untuk mengatur tampilan dan desain halaman website, seperti warna, ukuran teks, layout, dan jarak.', NULL, NULL, 'CSS berhubungan dengan tampilan website.', 'choice', NULL),
(110, 4, 'multiple_choice', 'Apa fungsi box-sizing: border-box dalam CSS?', NULL, 'box-sizing: border-box membuat padding dan border ikut dihitung dalam ukuran total elemen.', NULL, NULL, 'Properti ini membantu mengatur ukuran kotak.', 'choice', NULL),
(111, 4, 'multiple_choice', 'Properti CSS apa yang digunakan untuk mengaktifkan Flexbox?', NULL, 'display: flex digunakan untuk mengaktifkan layout Flexbox pada sebuah elemen.', NULL, NULL, 'Perhatikan properti display.', 'choice', NULL),
(112, 4, 'multiple_choice', 'Apa fungsi gap dalam Flexbox?', NULL, 'Gap digunakan untuk mengatur jarak antara item atau elemen di dalam layout.', NULL, NULL, 'Gap mengatur jarak antar elemen.', 'choice', NULL),
(113, 4, 'multiple_choice', 'Apa fungsi pseudo-class :hover dalam CSS?', NULL, 'Hover digunakan untuk menerapkan perubahan tampilan ketika kursor diarahkan ke sebuah elemen.', NULL, NULL, 'Efek ini muncul ketika mouse berada di atas elemen.', 'choice', NULL),
(114, 4, 'multiple_choice', 'Apa fungsi Media Query dalam CSS?', NULL, 'Media Query digunakan untuk menyesuaikan tampilan website berdasarkan kondisi tertentu, seperti ukuran layar.', NULL, NULL, 'Media Query sering digunakan untuk responsive design.', 'choice', NULL),
(115, 4, 'multiple_choice', 'Mengapa flex-wrap: wrap digunakan dalam layout Flexbox?', NULL, 'flex-wrap: wrap memungkinkan item Flexbox berpindah ke baris berikutnya ketika ruang yang tersedia tidak mencukupi.', NULL, NULL, 'Properti ini membantu layout menyesuaikan ruang.', 'choice', NULL),
(116, 5, 'multiple_choice', 'Mengapa CSS penting dalam pembuatan website modern?', NULL, 'CSS membantu mengatur tampilan website agar lebih menarik, rapi, dan nyaman digunakan.', NULL, NULL, 'CSS berhubungan dengan tampilan dan desain.', 'choice', NULL),
(117, 5, 'multiple_choice', 'Apa yang terjadi ketika menggunakan box-sizing: border-box?', NULL, 'Padding dan border ikut dihitung dalam ukuran total elemen sehingga ukuran elemen lebih mudah dikontrol.', NULL, NULL, 'Properti ini berkaitan dengan perhitungan ukuran kotak.', 'choice', NULL),
(118, 5, 'multiple_choice', 'Bagaimana cara menyusun beberapa kartu secara fleksibel menggunakan CSS?', NULL, 'display: flex dapat digunakan untuk menyusun beberapa elemen dalam layout yang fleksibel.', NULL, NULL, 'Gunakan properti display yang mendukung layout fleksibel.', 'choice', NULL),
(119, 5, 'multiple_choice', 'Bagaimana cara memberikan efek perubahan warna tombol ketika kursor berada di atasnya?', NULL, 'Pseudo-class :hover digunakan untuk memberikan perubahan tampilan ketika kursor berada di atas elemen.', NULL, NULL, 'Efek ini berkaitan dengan interaksi kursor mouse.', 'choice', NULL),
(120, 5, 'multiple_choice', 'Apa tujuan penggunaan Media Query pada website?', NULL, 'Media Query memungkinkan tampilan website menyesuaikan ukuran layar perangkat sehingga website menjadi responsif.', NULL, NULL, 'Teknik ini membantu tampilan website di smartphone.', 'choice', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `quiz_results`
--

CREATE TABLE `quiz_results` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lesson_id` int(10) UNSIGNED NOT NULL,
  `score` tinyint(3) UNSIGNED NOT NULL,
  `passed` tinyint(1) NOT NULL,
  `wrong_details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`wrong_details`)),
  `taken_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `quiz_results`
--

INSERT INTO `quiz_results` (`id`, `user_id`, `lesson_id`, `score`, `passed`, `wrong_details`, `taken_at`) VALUES
(1, 1, 50, 100, 1, '[]', '2026-12-01 15:14:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `email_verified_at` datetime DEFAULT NULL,
  `active_path_id` int(10) UNSIGNED DEFAULT NULL,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `role`, `email_verified_at`, `active_path_id`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'RIZQI KOMARULLAIL', 'olengcrezy@gmail.com', '$2y$10$z8pRGukJxK5GJEjHKzrsR.bSYWcrl9URC1/Ke8ugnzgg45U8yH.k2', 'user', '2026-12-01 21:52:44', 2, '2026-12-01 22:59:01', '2026-12-01 14:41:06', '2026-12-01 18:17:37');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user_achievements`
--

CREATE TABLE `user_achievements` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `achievement_id` int(10) UNSIGNED NOT NULL,
  `earned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `user_achievements`
--

INSERT INTO `user_achievements` (`user_id`, `achievement_id`, `earned_at`) VALUES
(1, 1, '2026-12-01 15:06:26'),
(1, 5, '2026-12-01 15:14:17');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user_points`
--

CREATE TABLE `user_points` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `xp` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `level` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `user_points`
--

INSERT INTO `user_points` (`user_id`, `xp`, `level`, `updated_at`) VALUES
(1, 320, 4, '2026-12-01 17:44:26');

-- --------------------------------------------------------

--
-- Struktur dari tabel `user_streaks`
--

CREATE TABLE `user_streaks` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `current_streak` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `longest_streak` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `last_activity_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `user_streaks`
--

INSERT INTO `user_streaks` (`user_id`, `current_streak`, `longest_streak`, `last_activity_date`) VALUES
(1, 1, 1, '2026-12-01');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `achievements`
--
ALTER TABLE `achievements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indeks untuk tabel `answers`
--
ALTER TABLE `answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_id` (`question_id`);

--
-- Indeks untuk tabel `challenge_progress`
--
ALTER TABLE `challenge_progress`
  ADD PRIMARY KEY (`user_id`,`challenge_id`),
  ADD KEY `challenge_id` (`challenge_id`);

--
-- Indeks untuk tabel `daily_challenges`
--
ALTER TABLE `daily_challenges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `challenge_date` (`challenge_date`),
  ADD KEY `question_id` (`question_id`);

--
-- Indeks untuk tabel `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `final_projects`
--
ALTER TABLE `final_projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `path_id` (`path_id`);

--
-- Indeks untuk tabel `game_results`
--
ALTER TABLE `game_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `lesson_id` (`lesson_id`);

--
-- Indeks untuk tabel `learning_paths`
--
ALTER TABLE `learning_paths`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indeks untuk tabel `lessons`
--
ALTER TABLE `lessons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `level_id` (`level_id`,`step_no`);

--
-- Indeks untuk tabel `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`lesson_id`),
  ADD KEY `lesson_id` (`lesson_id`);

--
-- Indeks untuk tabel `levels`
--
ALTER TABLE `levels`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `module_id` (`module_id`,`level_no`);

--
-- Indeks untuk tabel `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `path_id` (`path_id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `user_id` (`user_id`);

--
-- Indeks untuk tabel `placement_results`
--
ALTER TABLE `placement_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `recommended_path_id` (`recommended_path_id`);

--
-- Indeks untuk tabel `project_submissions`
--
ALTER TABLE `project_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`project_id`),
  ADD KEY `project_id` (`project_id`),
  ADD KEY `reviewed_by` (`reviewed_by`);

--
-- Indeks untuk tabel `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lesson_id` (`lesson_id`);

--
-- Indeks untuk tabel `quiz_results`
--
ALTER TABLE `quiz_results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `lesson_id` (`lesson_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `active_path_id` (`active_path_id`);

--
-- Indeks untuk tabel `user_achievements`
--
ALTER TABLE `user_achievements`
  ADD PRIMARY KEY (`user_id`,`achievement_id`),
  ADD KEY `achievement_id` (`achievement_id`);

--
-- Indeks untuk tabel `user_points`
--
ALTER TABLE `user_points`
  ADD PRIMARY KEY (`user_id`);

--
-- Indeks untuk tabel `user_streaks`
--
ALTER TABLE `user_streaks`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `achievements`
--
ALTER TABLE `achievements`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `answers`
--
ALTER TABLE `answers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=622;

--
-- AUTO_INCREMENT untuk tabel `daily_challenges`
--
ALTER TABLE `daily_challenges`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `email_verifications`
--
ALTER TABLE `email_verifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `final_projects`
--
ALTER TABLE `final_projects`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `game_results`
--
ALTER TABLE `game_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `learning_paths`
--
ALTER TABLE `learning_paths`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `lessons`
--
ALTER TABLE `lessons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=128;

--
-- AUTO_INCREMENT untuk tabel `lesson_progress`
--
ALTER TABLE `lesson_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT untuk tabel `levels`
--
ALTER TABLE `levels`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT untuk tabel `modules`
--
ALTER TABLE `modules`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `placement_results`
--
ALTER TABLE `placement_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `project_submissions`
--
ALTER TABLE `project_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- AUTO_INCREMENT untuk tabel `quiz_results`
--
ALTER TABLE `quiz_results`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `answers`
--
ALTER TABLE `answers`
  ADD CONSTRAINT `answers_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `challenge_progress`
--
ALTER TABLE `challenge_progress`
  ADD CONSTRAINT `challenge_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `challenge_progress_ibfk_2` FOREIGN KEY (`challenge_id`) REFERENCES `daily_challenges` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `daily_challenges`
--
ALTER TABLE `daily_challenges`
  ADD CONSTRAINT `daily_challenges_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `email_verifications`
--
ALTER TABLE `email_verifications`
  ADD CONSTRAINT `email_verifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `final_projects`
--
ALTER TABLE `final_projects`
  ADD CONSTRAINT `final_projects_ibfk_1` FOREIGN KEY (`path_id`) REFERENCES `learning_paths` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `game_results`
--
ALTER TABLE `game_results`
  ADD CONSTRAINT `game_results_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `game_results_ibfk_2` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `lessons`
--
ALTER TABLE `lessons`
  ADD CONSTRAINT `lessons_ibfk_1` FOREIGN KEY (`level_id`) REFERENCES `levels` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `lesson_progress`
--
ALTER TABLE `lesson_progress`
  ADD CONSTRAINT `lesson_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lesson_progress_ibfk_2` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `levels`
--
ALTER TABLE `levels`
  ADD CONSTRAINT `levels_ibfk_1` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `modules`
--
ALTER TABLE `modules`
  ADD CONSTRAINT `modules_ibfk_1` FOREIGN KEY (`path_id`) REFERENCES `learning_paths` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `placement_results`
--
ALTER TABLE `placement_results`
  ADD CONSTRAINT `placement_results_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `placement_results_ibfk_2` FOREIGN KEY (`recommended_path_id`) REFERENCES `learning_paths` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `project_submissions`
--
ALTER TABLE `project_submissions`
  ADD CONSTRAINT `project_submissions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `project_submissions_ibfk_2` FOREIGN KEY (`project_id`) REFERENCES `final_projects` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `project_submissions_ibfk_3` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_ibfk_1` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `quiz_results`
--
ALTER TABLE `quiz_results`
  ADD CONSTRAINT `quiz_results_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quiz_results_ibfk_2` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`active_path_id`) REFERENCES `learning_paths` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `user_achievements`
--
ALTER TABLE `user_achievements`
  ADD CONSTRAINT `user_achievements_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_achievements_ibfk_2` FOREIGN KEY (`achievement_id`) REFERENCES `achievements` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `user_points`
--
ALTER TABLE `user_points`
  ADD CONSTRAINT `user_points_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `user_streaks`
--
ALTER TABLE `user_streaks`
  ADD CONSTRAINT `user_streaks_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
