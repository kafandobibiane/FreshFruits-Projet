<?php include 'db.php'; ?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Inscription - FreshFruits</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <nav>
            <ul>
                <li><a href="index.php">Accueil</a></li>
            </ul>
        </nav>
    </header>

    <section class="contact">
        <h1>Créer un compte</h1>
        <form action="traitement.php" method="POST">
            <input type="text" name="nom" placeholder="Votre nom" required>
            <input type="text" name="prénom" placeholder="Votre prénom" required>
            <input type="email" name="email" placeholder="Votre Email" required>
            <input type="password" name="password" placeholder="Mot de passe" required>
            <button type="submit" name="inscription">S'inscrire</button>
        </form>
    </section>
</body>
</html>