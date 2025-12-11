<?php
header("Content-Type: application/json; charset=UTF-8");

$json = array();
$json[] = array(
   'id' => 1,
   'title' => 'Barbecue',
   'garniture' => 'Bacon, oignons rouges, sauce BBQ',
   'image' => 'http://10.0.2.2/api/pizzas/pizza-bbq.png',
   'price' => 6.5
);
$json[] = array(
   'id' => 2,
   'title' => 'Hawaï',
   'garniture' => 'Jambon, ananas',
   'image' => 'http://10.0.2.2/api/pizzas/pizza-haw.png',
   'price' => 9.5
);
$json[] = array(
   'id' => 3,
   'title' => 'Épinards',
   'garniture' => 'Épinards, fromage de chèvre',
   'image' => 'http://10.0.2.2/api/pizzas/pizza-epi.png',
   'price' => 8.5
);
$json[] = array(
   'id' => 4,
   'title' => 'Végétarienne',
   'garniture' => 'Tomates, Mozzarella, Poivrons, Champignons, Oignons, Olives, Origan',
   'image' => 'http://10.0.2.2/api/pizzas/pizza-vegetarienne.png',
   'price' => 10.5
);

echo json_encode($json);
?>