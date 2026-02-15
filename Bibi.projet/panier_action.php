<?php
session_start();
include 'db.php';

if (isset($_GET['id'])) {
    $id_produit = $_GET['id'];

   
    if (!isset($_SESSION['panier'])) {
        $_SESSION['panier'] = array();
    }

  
    $_SESSION['panier'][] = $id_produit;

   
    header("Location: boutique.php?statut=succes");
    exit();
}
?>