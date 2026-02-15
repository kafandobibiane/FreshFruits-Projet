<?php include 'db.php'; ?>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion - FreshFruits</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

    <div class="contact">
        <h1>Se connecter</h1>
        <form action="traitement.php" method="POST">
            <input type="email" name="email_login" placeholder="Votre Email" required>
            <input type="password" name="password_login" placeholder="Mot de passe" required>
            <button type="submit" name="connexion">Connexion</button>
        </form>
        <p>Pas encore de compte ? <a href="inscription.php">S'inscrire ici</a></p>
    
    </div>
</body>
</html>