<?php 
session_start();
include 'db.php'; 
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>FreshFruits - Boutique</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<header>
    <nav>
        <ul>
            <li><a href="index.php">Accueil</a></li>
            <li><a href="boutique.php">Boutique</a></li>
            <li><a href="propos.php">À propos</a></li>
            <li><a href="contact.php">Contact</a></li>
            <li><a href="panier.php">Mon Panier</a></li>
        <li><a href="connexion.php">Connexion</a></li>
        </ul>
    </nav>
</header>

<section class="products">
    <h1>Nos Fruits</h1>

    <div class="product-grid">
        <?php
        
        $resultat = mysqli_query($conn, "SELECT * FROM PRODUIT");

        while ($fruit = mysqli_fetch_assoc($resultat)) {
        ?>
            <div class="product">
                <img src="<?php echo $fruit['IMAGE_']; ?>" alt="<?php echo $fruit['PRODUI_NOM']; ?>">
                
                <h2><?php echo $fruit['PRODUI_NOM']; ?></h2>
                
                <p><?php echo $fruit['PRIX']; ?> FCFA / kg</p>
                
                <a href="panier_action.php?id=<?php echo $fruit['ID_PRODUIT']; ?>">
                    <button class="btn-ajouter">Ajouter au panier</button>
                </a>
            </div>
        <?php 
        } 
        ?>
    </div>
</section>

<footer>
    <p>&copy; 2026 FreshFruits</p>
</footer>

</body>
</html>