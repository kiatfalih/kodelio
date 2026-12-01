<?php
declare(strict_types=1);

require __DIR__.'/includes/bootstrap.php';

$u = require_login();
$uid = (int)$u['id'];

// Ambil ID proyek dari URL
$projectId = (int)($_GET['id'] ?? 0);

if ($projectId <= 0) {
    http_response_code(400);
    exit('ID proyek tidak valid.');
}

// Ambil detail proyek dan jalur pembelajaran
$q = db()->prepare("
    SELECT
        fp.id,
        fp.title,
        fp.description,
        fp.requirements,
        fp.instructions,
        lp.name AS path_name,
        lp.slug
    FROM final_projects fp
    JOIN learning_paths lp ON lp.id = fp.path_id
    WHERE fp.id = ?
");

$q->execute([$projectId]);
$project = $q->fetch();

if (!$project) {
    http_response_code(404);
    exit('Proyek tidak ditemukan.');
}

// Ambil data pengumpulan sebelumnya jika ada
$q = db()->prepare("
    SELECT link_url, notes, status, score, admin_feedback
    FROM project_submissions
    WHERE user_id = ? AND project_id = ?
");

$q->execute([$uid, $projectId]);
$submission = $q->fetch();
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title><?= e($project['title']) ?> - Kodelio</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            color: #222;
        }

        .container {
            max-width: 900px;
            margin: 40px auto;
            padding: 20px;
        }

        .card {
            background: white;
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
        }

        .path {
            display: inline-block;
            background: #eef2ff;
            color: #374151;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 13px;
            margin-bottom: 15px;
        }

        h1 {
            margin-top: 5px;
        }

        h2 {
            margin-top: 0;
            color: #2563eb;
        }

        p {
            line-height: 1.8;
        }

        .content {
            line-height: 1.8;
            color: #444;
        }

        .btn {
            display: inline-block;
            padding: 11px 17px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .btn-back {
            background: #6b7280;
        }

        .btn-back:hover {
            background: #4b5563;
        }

        input, textarea {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            margin-bottom: 18px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 15px;
        }

        textarea {
            min-height: 120px;
            resize: vertical;
        }

        label {
            font-weight: bold;
        }

        .status {
            padding: 12px;
            background: #f3f4f6;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .feedback {
            padding: 15px;
            background: #fff7ed;
            border: 1px solid #fed7aa;
            border-radius: 8px;
            margin-top: 15px;
        }

        .notice {
            color: #6b7280;
            font-size: 14px;
        }

        @media(max-width:600px) {
            .container {
                margin: 20px auto;
                padding: 15px;
            }

            .card {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

<div class="container">

    <div class="card">

        <a href="projects.php" class="btn btn-back">
            &larr; Kembali ke Daftar Proyek
        </a>

        <br><br>

        <span class="path">
            <?= e($project['path_name']) ?>
        </span>

        <h1><?= e($project['title']) ?></h1>

        <h2>Deskripsi Proyek</h2>

        <div class="content">
            <?= nl2br(e($project['description'])) ?>
        </div>

    </div>

    <div class="card">

        <h2>Persyaratan Proyek</h2>

        <div class="content">
            <?= nl2br(e($project['requirements'])) ?>
        </div>

    </div>

    <div class="card">

        <h2>Instruksi Pengerjaan</h2>

        <div class="content">
            <?= nl2br(e($project['instructions'])) ?>
        </div>

    </div>

    <div class="card">

        <h2>Pengumpulan Proyek</h2>

        <?php if ($submission): ?>

            <div class="status">
                <strong>Status pengumpulan:</strong>

                <?php if ($submission['status'] === 'submitted'): ?>
                    Menunggu review
                <?php elseif ($submission['status'] === 'reviewed'): ?>
                    Sudah direview
                <?php elseif ($submission['status'] === 'revision'): ?>
                    Perlu revisi
                <?php else: ?>
                    <?= e($submission['status']) ?>
                <?php endif; ?>

                <?php if ($submission['score'] !== null): ?>
                    <br><br>
                    <strong>Nilai:</strong>
                    <?= (int)$submission['score'] ?>
                <?php endif; ?>
            </div>

            <?php if (!empty($submission['admin_feedback'])): ?>
                <div class="feedback">
                    <strong>Feedback Admin:</strong>

                    <p>
                        <?= nl2br(e($submission['admin_feedback'])) ?>
                    </p>
                </div>
            <?php endif; ?>

        <?php else: ?>

            <p class="notice">
                Proyek ini belum pernah kamu kumpulkan.
            </p>

        <?php endif; ?>

        <p>
            Jika proyek sudah selesai, masukkan link website
            atau aplikasi yang telah kamu buat.
        </p>

        <form action="project_submit.php" method="POST">

            <?= csrf_field() ?>

            <input
                type="hidden"
                name="project_id"
                value="<?= (int)$project['id'] ?>"
            >

            <label for="link_url">
                Link Proyek
            </label>

            <input
                type="url"
                id="link_url"
                name="link_url"
                placeholder="https://contoh.com atau https://github.com/..."
                value="<?= e($submission['link_url'] ?? '') ?>"
                required
            >

            <label for="notes">
                Catatan Proyek
            </label>

            <textarea
                id="notes"
                name="notes"
                placeholder="Ceritakan secara singkat tentang proyek yang kamu buat..."
            ><?= e($submission['notes'] ?? '') ?></textarea>

            <button type="submit" class="btn">
                <?= $submission ? 'Perbarui Pengumpulan' : 'Kumpulkan Proyek' ?>
            </button>

        </form>

        <p class="notice">
            Pastikan link proyek dapat diakses oleh admin
            sebelum dikumpulkan.
        </p>

    </div>

</div>

</body>
</html>
