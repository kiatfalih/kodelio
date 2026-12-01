<?php
declare(strict_types=1);

require __DIR__.'/includes/bootstrap.php';

// Pastikan pengguna sudah login
$u = require_login();
$uid = (int)$u['id'];

// Pastikan request menggunakan POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    exit('Metode request tidak diizinkan.');
}

// Validasi CSRF
csrf_check();

// Ambil data dari form
$projectId = (int)($_POST['project_id'] ?? 0);
$linkUrl = trim((string)($_POST['link_url'] ?? ''));
$notes = trim((string)($_POST['notes'] ?? ''));

// Validasi ID proyek
if ($projectId <= 0) {
    exit('ID proyek tidak valid.');
}

// Validasi link
if (
    !filter_var($linkUrl, FILTER_VALIDATE_URL) ||
    !in_array(strtolower((string)parse_url($linkUrl, PHP_URL_SCHEME)), ['http', 'https'], true)
) {
    exit('Link proyek tidak valid. Gunakan URL yang diawali http:// atau https://.');
}

// Pastikan proyek tersedia
$q = db()->prepare("SELECT id FROM final_projects WHERE id = ?");
$q->execute([$projectId]);
$project = $q->fetch();

if (!$project) {
    http_response_code(404);
    exit('Proyek tidak ditemukan.');
}

// Periksa pengumpulan sebelumnya
$q = db()->prepare("
    SELECT id, status
    FROM project_submissions
    WHERE user_id = ? AND project_id = ?
");

$q->execute([$uid, $projectId]);
$existing = $q->fetch();

// Jika belum pernah mengumpulkan, simpan data baru
if (!$existing) {

    $q = db()->prepare("
        INSERT INTO project_submissions
            (user_id, project_id, link_url, notes, status)
        VALUES
            (?, ?, ?, ?, 'submitted')
    ");

    $q->execute([$uid, $projectId, $linkUrl, $notes]);

// Jika sebelumnya diminta revisi, izinkan pengumpulan ulang
} elseif ($existing['status'] === 'revision') {

    $q = db()->prepare("
        UPDATE project_submissions
        SET
            link_url = ?,
            notes = ?,
            status = 'submitted',
            score = NULL,
            admin_feedback = NULL,
            reviewed_by = NULL,
            reviewed_at = NULL,
            submitted_at = NOW()
        WHERE user_id = ? AND project_id = ?
    ");

    $q->execute([$linkUrl, $notes, $uid, $projectId]);

// Jika sudah dikumpulkan dan belum diminta revisi, jangan menimpa
} else {

    exit(
        'Proyek ini sudah dikumpulkan dan belum mendapatkan permintaan revisi. ' .
        'Kamu tidak dapat mengubah pengumpulan saat ini.'
    );
}

// Kembali ke halaman detail proyek
redirect('project_detail.php?id='.$projectId);
