<?php
session_start();
include 'db.php';
?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Mon Panier - FreshFruits</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <nav><ul><li><a href="boutique.php">Retour Boutique</a></li></ul></nav>
    </header>

    <section class="contact">
        <h1>Mon Panier</h1>
        <div class="panier-container">
            <?php
            if (isset($_SESSION['panier']) && !empty($_SESSION['panier'])) {
                $total = 0;
                
                $liste_ids = implode(',', $_SESSION['panier']);
                
                $requete = mysqli_query($conn, "SELECT * FROM PRODUIT WHERE ID_PRODUIT IN ($liste_ids)");

                while ($item = mysqli_fetch_assoc($requete)) {
                    $total += $item['PRIX'];
                    echo "<p> " . $item['PRODUI_NOM'] . " : <strong>" . $item['PRIX'] . " FCFA</strong></p>";
                }
                echo "<hr><h2>Total : " . $total . " FCFA</h2>";
                echo '<a href="commande.php" class="btn-ajouter">Valider la commande</a>';
            } else {
                echo "<p>Votre panier est vide.</p>";
            }
            ?>
        </div>
    </section>
</body>
</html>