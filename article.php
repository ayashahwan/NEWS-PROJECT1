<?php
include 'db.php';

if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
    die("Invalid article ID.");
}

$id = (int)$_GET['id'];

$sql = "SELECT a.title, a.content, a.image_url, c.name AS category_name, a.created_at
        FROM articles a
        LEFT JOIN categories c ON a.category_id = c.id
        WHERE a.id = ?";
$stmt = $conn->prepare($sql);
$stmt->bind_param("i", $id);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows === 0) {
    die("Article not found.");
}

$article = $result->fetch_assoc();

$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title><?= htmlspecialchars($article['title']) ?></title>
  <link rel="stylesheet" href="style1.css" />
</head>
<body>
  <a href="index.php">← Back to Home</a>

  <article class="full-article">
    <h1><?= htmlspecialchars($article['title']) ?></h1>
    <small>Category: <?= htmlspecialchars($article['category_name']) ?> | Published: <?= htmlspecialchars($article['created_at']) ?></small>

    <?php if (!empty($article['image_url'])): ?>
      <img src="<?= htmlspecialchars($article['image_url']) ?>" alt="<?= htmlspecialchars($article['title']) ?>" />
    <?php endif; ?>

    <p><?= nl2br(htmlspecialchars($article['content'])) ?></p>
  </article>
</body>
</html>
