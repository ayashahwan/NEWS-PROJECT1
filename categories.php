<?php
include 'db.php';


$categories_result = mysqli_query($conn, "SELECT * FROM categories ORDER BY name");


$category_id = isset($_GET['id']) ? (int)$_GET['id'] : 0;
$category_name = '';
$articles_result = null;

if ($category_id > 0) {

    $cat_res = mysqli_query($conn, "SELECT name FROM categories WHERE id = $category_id LIMIT 1");
    if ($cat_res && mysqli_num_rows($cat_res) > 0) {
        $row = mysqli_fetch_assoc($cat_res);
        $category_name = $row['name'];

     
        $articles_result = mysqli_query($conn, "SELECT id, title, content FROM articles WHERE category_id = $category_id ORDER BY created_at DESC");
    } else {
        $category_name = "Category Not Found";
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Categories - NEWSSPHERE</title>
  <link rel="stylesheet" href="style.css" />
</head>
<body>

<h1>Categories</h1>


<div class="category-list">
    <?php while ($cat = mysqli_fetch_assoc($categories_result)) : ?>
        <a href="Categories.php?id=<?= $cat['id'] ?>"><?= htmlspecialchars($cat['name']) ?></a>
    <?php endwhile; ?>
</div>


<?php if ($category_id > 0): ?>
    <h2>Articles in: <?= htmlspecialchars($category_name) ?></h2>
    
    <?php if ($articles_result && mysqli_num_rows($articles_result) > 0): ?>
        <?php while ($article = mysqli_fetch_assoc($articles_result)) : ?>
            <div class="article-item">
                <a href="article.php?id=<?= $article['id'] ?>">
                  <?= htmlspecialchars($article['title']) ?>
                </a>
                <p class="article-excerpt">
                  <?= nl2br(htmlspecialchars(substr($article['content'], 0, 150))) ?>...
                </p>
            </div>
        <?php endwhile; ?>
    <?php else: ?>
        <p>No articles found in this category.</p>
    <?php endif; ?>
<?php else: ?>
    <p style="text-align:center;">Please select a category above.</p>
<?php endif; ?>

</body>
</html>

