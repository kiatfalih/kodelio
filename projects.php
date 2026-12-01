<?php
declare(strict_types=1);

require __DIR__.'/includes/bootstrap.php';

$u = require_login();
$uid = (int)$u['id'];

$q = db()->prepare("
    SELECT
        fp.id,
        fp.title,
        fp.description,
        fp.requirements,
        fp.instructions,
        lp.name AS path_name,
        lp.slug,
        ps.status AS submission_status,
        ps.score,
        ps.submitted_at,
        ps.reviewed_at
    FROM final_projects fp
    JOIN learning_paths lp ON lp.id = fp.path_id
    LEFT JOIN project_submissions ps
        ON ps.project_id = fp.id AND ps.user_id = ?
    ORDER BY lp.sort_order ASC
");
$q->execute([$uid]);
$projects = $q->fetchAll();
?>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Proyek Pembelajaran - Kodelio</title>
    <style>
        * { box-sizing: border-box; }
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
        .header h1 {
            margin-bottom: 10px;
        }
        .header p {
            color: #666;
            line-height: 1.6;
        }
        .card {
            background: white;
            padding: 24px;
            border-radius: 12px;
            margin-bottom: 20px;
            border: 1px solid #e5e7eb;
        }
        .card h2 {
            margin-top: 0;
        }
        .path {
            display: inline-block;
            background: #eef2ff;
            color: #374151;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            margin-bottom: 12px;
        }
        .description {
            color: #555;
            line-height: 1.7;
        }
        .status {
            margin: 15px 0;
            padding: 10px;
            background: #f3f4f6;
            border-radius: 8px;
        }
        .btn {
            display: inline-block;
            padding: 10px 16px;
            border-radius: 8px;
            background: #2563eb;
            color: white;
            text-decoration: none;
        }
        .btn:hover {
            background: #1d4ed8;
        }
        .empty {
            background: white;
            padding: 24px;
            border-radius: 12px;
            color: #666;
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
        <h1>Proyek Pembelajaran</h1>
        <p>
            Terapkan pengetahuan yang telah kamu pelajari
            dengan menyelesaikan proyek berikut.
        </p>
    </div>

    <?php if (!$projects): ?>
        <div class="empty">
            Belum ada proyek pembelajaran yang tersedia.
        </div>
    <?php else: ?>

        <?php foreach ($projects as $p): ?>
            <div class="card">

                <span class="path">
                    <?= e($p['path_name']) ?>
                </span>

                <h2><?= e($p['title']) ?></h2>

                <p class="description">
                    <?= e($p['description']) ?>
                </p>

                <div class="status">
                    <strong>Status:</strong>

                    <?php if (!$p['submission_status']): ?>
                        Belum dikumpulkan
                    <?php elseif ($p['submission_status'] === 'submitted'): ?>
                        Menunggu review
                    <?php elseif ($p['submission_status'] === 'reviewed'): ?>
                        Sudah direview
                    <?php elseif ($p['submission_status'] === 'revision'): ?>
                        Perlu revisi
                    <?php else: ?>
                        <?= e($p['submission_status']) ?>
                    <?php endif; ?>

                    <?php if ($p['score'] !== null): ?>
                        <br>
                        <strong>Nilai:</strong>
                        <?= (int)$p['score'] ?>/100
                    <?php endif; ?>
                </div>

                <a
                    class="btn"
                    href="project_detail.php?id=<?= (int)$p['id'] ?>"
                >
                    Lihat Detail Proyek
                </a>

            </div>
        <?php endforeach; ?>

    <?php endif; ?>

</div>
</body>
</html>
