<?php
include 'db.php';

if (isset($_POST['inscription'])) {
    $email = mysqli_real_escape_string($conn, $_POST['email']);
    $password = $_POST['password'];


    $hashed_password = password_hash($password, PASSWORD_DEFAULT);


    $sql = "INSERT INTO users (EMAIL, PASSWORD, ROLE) VALUES ('$email', '$hashed_password', 'client')";

    if (mysqli_query($conn, $sql)) {
        echo "<script>alert('Inscription réussie !'); window.location.href='index.php';</script>";
    } else {
        echo "Erreur : " . mysqli_error($conn);
    }
}

if (isset($_POST['valider_connexion'])) {
    session_start(); 

    $email = $_POST['email'];
    $mdp = $_POST['mdp'];

    
    $recherche = mysqli_query($conn, "SELECT * FROM users WHERE EMAIL = '$email'");
    $utilisateur = mysqli_fetch_assoc($recherche);

   
    if ($utilisateur && password_verify($mdp, $utilisateur['PASSWORD'])) {
        
        $_SESSION['id'] = $utilisateur['ID_USER'];
        $_SESSION['prenom'] = $utilisateur['PRENOM'];
        
        header("Location: index.php"); 
    } else {
    
        echo "Email ou mot de passe incorrect.";
    }
}
?>