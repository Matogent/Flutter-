<?php
// Définit le type de contenu de la réponse comme JSON
header('Content-Type: application/json');

// Ajout des headers pour permettre l'accès (CORS)
header('Access-Control-Allow-Origin: *'); 
header('Access-Control-Allow-Methods: GET'); 

// Tableau des données des 4 pizzas que vous souhaitez afficher
$pizzas = [
    [
        "id" => 1, 
        "title" => "Végétarienne",
        "image" => "vegetarienne.png",
        "garniture" => "Tomates, Mozzarella, Poivrons, Champignons, Oignons, Olives, Origan",
        "price" => 8.50 
    ],
    [
        "id" => 2,
        "title" => "barbecue",
        "image" => "pizza-bbq.png", 
        "garniture" => "Sauce bbq, Poulet, Frites, Fromage",
        "price" => 12.50
    ],
    [
        "id" => 3,
        "title" => "épinard",
        "image" => "pizza-epi.png", 
        "garniture" => "Sauce classique, Mozzarella, epinard, Oignons, Poivrons",
        "price" => 10.00
    ],
    [
        "id" => 4,
        "title" => "Hawaïenne",
        "image" => "pizza-haw.png", // 🚨 CORRECTION : Ajout du .png
        "garniture" => "Tomates, Mozzarella, Jambon, Ananas",
        "price" => 9.50
    ]
];

// Encode le tableau en JSON et l'affiche
echo json_encode($pizzas);
?>