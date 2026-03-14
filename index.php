<?php

$host = 'localhost';
$user = 'root';
$pass = '';
$dbname = 'newsphere_db';

$conn = new mysqli($host, $user, $pass, $dbname);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}


$categories = ['Breaking News', 'Latest News', 'Trending'];
$articlesByCategory = [];

foreach ($categories as $catName) {
    $catNameEscaped = $conn->real_escape_string($catName);
    $sqlCat = "
        SELECT a.id, a.title, a.content, a.image_url, a.created_at 
        FROM articles a
        JOIN categories c ON a.category_id = c.id
        WHERE c.name = '$catNameEscaped'
        ORDER BY a.created_at DESC
        LIMIT 5
    ";
    $resCat = $conn->query($sqlCat);
    $articles = [];
    if ($resCat) {
        while ($row = $resCat->fetch_assoc()) {
            $articles[] = $row;
        }
    }
    $articlesByCategory[$catName] = $articles;
}

$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>NEWSWAVE</title>
  <link rel="stylesheet" href="style.css">
</head>
<body>
  <header>
    <h1>NEWSWAVE</h1>
    <p class="tagline">Your Trusted Source for Daily News</p>
  </header>

  <div class="search-bar-wrapper">
    <form method="GET" action="search.php" role="search">
      <input type="text" name="search" placeholder="Search articles..." required />
      <button type="submit">Search</button>
    </form>
  </div>

  <nav>
    <ul>
      <li><a href="index.php">Home</a></li>
      <li><a href="categories.php">Categories</a></li>
      <li><a href="contact.php">Contact Us</a></li>
      <li><a href="about.php">About</a></li>
    </ul>
  </nav>

  <main>
    <?php foreach ($articlesByCategory as $categoryName => $articles): ?>
      <section class="category">
        <h2><?= htmlspecialchars($categoryName) ?></h2>
        <?php if (count($articles) > 0): ?>
          <ul>
            <?php foreach ($articles as $article): ?>
              <li>
                <a href="article.php?id=<?= $article['id'] ?>"><?= htmlspecialchars($article['title']) ?></a>
              </li>
            <?php endforeach; ?>
          </ul>
        <?php else: ?>
          <p style="padding-left: 12px; color: #888;">No articles available in this category.</p>
        <?php endif; ?>
      </section>
    <?php endforeach; ?>
  </main>

  <div class="ads-section">
    إعلان: اشترك الآن في نشرتنا الإخبارية للحصول على آخر الأخبار والتحديثات مباشرة إلى بريدك الإلكتروني!
  </div>

  <footer>
    &copy; <?= date("Y") ?> NEWSWAVE. All rights reserved.
  </footer>
</body>
</html>
