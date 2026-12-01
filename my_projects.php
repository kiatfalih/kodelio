<?php
declare(strict_types=1);

require __DIR__.'/includes/bootstrap.php';

// Pastikan pengguna sudah login
$u = require_login();
$uid = (int)$u['id'];

// Ambil seluruh proyek yang pernah dikumpulkan pengguna
$q = db()->prepare("
    SELECT
        ps.id,
        ps.link_url,
        ps.notes,
        ps.status,
        ps.score,
        ps.admin_feedback,
        ps.submitted_at,
        ps.reviewed_at,
        fp.id AS project_id,
        fp.title AS project_title,
        lp.name AS path_name
    FROM project_submissions ps
    JOIN final_projects fp ON fp.id = ps.project_id
    JOIN learning_paths lp ON lp.id = fp.path_id
    WHERE ps.user_id = ?
    ORDER BY ps.submitted_at DESC
");

$q->execute([$uid]);
$projects = $q->fetchAll();
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Proyek Saya - Kodelio</title>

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
            max-width: 1000px;
            margin: 40px auto;
            padding: 20px;
        }

        .header {
            margin-bottom: 30px;
        }

        .header p {
            color: #666;
            line-height: 1.7;
        }

        .card {
            background: white;
            padding: 25px;
            margin-bottom: 20px;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
        }

        .card h2 {
            margin-top: 0;
        }

        .path {
            display: inline-block;
            background: #eef2ff;
            color: #374151;
            padding: 7px 12px;
            border-radius: 20px;
            font-size: 13px;
            margin-bottom: 12px;
        }

        .status {
            display: inline-block;
            padding: 8px 12px;
            background: #f3f4f6;
            border-radius: 8px;
            margin: 10px 0;
        }

        .feedback {
            background: #fff7ed;
            border: 1px solid #fed7aa;
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .score {
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .info {
            line-height: 1.8;
            color: #444;
            overflow-wrap: anywhere;
        }

        .btn {
            display: inline-block;
            padding: 10px 15px;
            border-radius: 8px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            margin-top: 10px;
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

        .empty {
            background: white;
            padding: 25px;
            border-radius: 12px;
            border: 1px solid #e5e7eb;
            line-height: 1.7;
        }

        .small {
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

    <div class="header">

        <a href="projects.php" class="btn btn-back">
            &larr; Kembali ke Daftar Proyek
        </a>

        <br><br>

        <h1>Proyek Saya</h1>

        <p>
            Halaman ini menampilkan proyek yang telah kamu kumpulkan,
            status review, nilai, dan feedback dari admin.
        </p>

    </div>

    <?php if (!$projects): ?>

        <div class="empty">

            <h2>Belum Ada Proyek</h2>

            <p>
                Kamu belum mengumpulkan proyek pembelajaran.
                Silakan pilih proyek dan mulai kerjakan.
            </p>

            <a href="projects.php" class="btn">
                Lihat Daftar Proyek
            </a>

        </div>

    <?php else: ?>

        <?php foreach ($projects as $p): ?>

            <div class="card">

                <span class="path">
                    <?= e($p['path_name']) ?>
                </span>

                <h2>
                    <?= e($p['project_title']) ?>
                </h2>

                <div class="info">

                    <strong>Status:</strong>

                    <div class="status">

                        <?php if ($p['status'] === 'submitted'): ?>
                            Menunggu review
                        <?php elseif ($p['status'] === 'reviewed'): ?>
                            Sudah direview
                        <?php elseif ($p['status'] === 'revision'): ?>
                            Perlu revisi
                        <?php else: ?>
                            <?= e($p['status']) ?>
                        <?php endif; ?>

                    </div>

                    <p>
                        <strong>Tanggal pengumpulan:</strong><br>
                        <?= e($p['submitted_at']) ?>
                    </p>

                    <?php if (!empty($p['reviewed_at'])): ?>

                        <p>
                            <strong>Tanggal review:</strong><br>
                            <?= e($p['reviewed_at']) ?>
                        </p>

                    <?php endif; ?>

                    <p>
                        <strong>Link proyek:</strong><br>

                        <a
                            href="<?= e($p['link_url']) ?>"
                            target="_blank"
                            rel="noopener noreferrer"
                        >
                            <?= e($p['link_url']) ?>
                        </a>
                    </p>

                    <p>
                        <strong>Catatan pengumpulan:</strong><br>

                        <?php if ($p['notes'] !== null && $p['notes'] !== ''): ?>
                            <?= nl2br(e($p['notes'])) ?>
                        <?php else: ?>
                            <span class="small">
                                Tidak ada catatan.
                            </span>
                        <?php endif; ?>

                    </p>

                </div>

                <?php if ($p['score'] !== null): ?>

                    <div class="score">

                        <strong>Nilai Proyek:</strong>

                        <h2>
                            <?= (int)$p['score'] ?>
                        </h2>

                    </div>

                <?php endif; ?>

                <?php if (!empty($p['admin_feedback'])): ?>

                    <div class="feedback">

                        <strong>Feedback Admin:</strong>

                        <p>
                            <?= nl2br(e($p['admin_feedback'])) ?>
                        </p>

                    </div>

                <?php endif; ?>

                <?php if ($p['status'] === 'revision'): ?>

                    <a
                        href="project_detail.php?id=<?= (int)$p['project_id'] ?>"
                        class="btn"
                    >
                        Perbaiki dan Kumpulkan Ulang
                    </a>

                <?php else: ?>

                    <a
                        href="project_detail.php?id=<?= (int)$p['project_id'] ?>"
                        class="btn"
                    >
                        Lihat Detail Proyek
                    </a>

                <?php endif; ?>

            </div>

        <?php endforeach; ?>

    <?php endif; ?>

</div>

</body>
</html>
