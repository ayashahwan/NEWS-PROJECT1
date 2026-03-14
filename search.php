<?php

$host = 'localhost';
$user = 'root';
$pass = '';
$dbname = 'newsphere_db';

$conn = new mysqli($host, $user, $pass, $dbname);
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}


$searchTerm = '';
$searchResults = [];

if (isset($_GET['search']) && trim($_GET['search']) !== '') {
    $searchTerm = $conn->real_escape_string(trim($_GET['search']));
    $sqlSearch = "
        SELECT id, title, content 
        FROM articles 
        WHERE title LIKE '%$searchTerm%' OR content LIKE '%$searchTerm%'
        ORDER BY created_at DESC
    ";
    $resSearch = $conn->query($sqlSearch);
    if ($resSearch && $resSearch->num_rows > 0) {
        while ($row = $resSearch->fetch_assoc()) {
            $searchResults[] = $row;
        }
    }
}

$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Search Results - NEWSWAVE</title>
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
    <section class="search-results">
      <h2>Search results for: "<?= htmlspecialchars($searchTerm) ?>"</h2>
      <?php if (count($searchResults) > 0): ?>
        <ul>
          <?php foreach ($searchResults as $article): ?>
            <li>
              <a href="article.php?id=<?= $article['id'] ?>">
                <?= htmlspecialchars($article['title']) ?>
              </a>
            </li>
          <?php endforeach; ?>
        </ul>
      <?php else: ?>
        <p style="padding: 12px; color: #aaa;">No articles found matching your search.</p>
      <?php endif; ?>
    </section>
  </main>

  <footer>
    &copy; <?= date("Y") ?> NEWSWAVE. All rights reserved.
  </footer>
</body>
</html>
