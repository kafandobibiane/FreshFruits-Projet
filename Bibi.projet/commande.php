<?php
session_start();
include 'db.php';

if (!isset($_SESSION['id'])) {
    echo "<script>alert('Merci de vous connecter pour commander'); window.location.href='connexion.php';</script>";
    exit();
}

if (isset($_SESSION['panier']) && !empty($_SESSION['panier'])) {
    $id_client = $_SESSION['id'];
    $date = date("Y-m-d"); 
    $total = 0;

    $ids = implode(',', $_SESSION['panier']);
    $requete_prix = mysqli_query($conn, "SELECT SUM(PRIX) as total_panier FROM PRODUIT WHERE ID_PRODUIT IN ($ids)");
    $row = mysqli_fetch_assoc($requete_prix);
    $total = $row['total_panier'];

    $sql_commande = "INSERT INTO COMMANDE (ID_CLIENT, DATE_COMMANDE_, TOTAL_, STATUT_COMMANDE) 
                     VALUES ('$id_client', '$date', '$total', 'En attente')";
    
    if (mysqli_query($conn, $sql_commande)) {
        $id_commande_creee = mysqli_insert_id($conn); 

       
        foreach ($_SESSION['panier'] as $id_fruit) {
            mysqli_query($conn, "INSERT INTO LIGNECOMMANDE (ID_PRODUIT, ID_COMMANDE, QUANTITE) 
                                 VALUES ('$id_fruit', '$id_commande_creee', 1)");
        }

       
        unset($_SESSION['panier']);
        echo "<script>alert('Commande validée ! Numéro : $id_commande_creee'); window.location.href='index.php';</script>";
    }
} else {
    header("Location: boutique.php");
}
?>