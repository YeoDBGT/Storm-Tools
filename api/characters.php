<?php
header("Access-Control-Allow-Origin: *");
header('Content-Type: application/json');

$config = json_decode(file_get_contents('config.json'), true);


// Informations de connexion à la base de données
$servername = "localhost";
$username = $config['database']['username'];
$password = $config['database']['password'];
$dbname = $config['database']['dbname'];

// https://narutostormtools.com/api/characters.php CharacterGrid.js
// http://localhost/stormtools-client/api/characters.php  CharacterGrid.js
// Créez une connexion à la base de données
$conn = new mysqli($servername, $username, $password, $dbname, $port);

// Vérifiez la connexion
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Requête SQL pour récupérer les données des personnages avec tous les outils, même s'ils sont NULL
$sql = "SELECT c.id, c.name, c.undername, 
       t1.id AS tool1_id, t1.name AS tool1_name, t1.effect AS tool1_effect, t1.cooldown AS tool1_cooldown,
       t2.id AS tool2_id, t2.name AS tool2_name, t2.effect AS tool2_effect, t2.cooldown AS tool2_cooldown,
       t3.id AS tool3_id, t3.name AS tool3_name, t3.effect AS tool3_effect, t3.cooldown AS tool3_cooldown,
       t4.id AS tool4_id, t4.name AS tool4_name, t4.effect AS tool4_effect, t4.cooldown AS tool4_cooldown,
       t5.id AS tool5_id, t5.name AS tool5_name, t5.effect AS tool5_effect, t5.cooldown AS tool5_cooldown,
       t6.id AS tool6_id, t6.name AS tool6_name, t6.effect AS tool6_effect, t6.cooldown AS tool6_cooldown,
       t7.id AS tool7_id, t7.name AS tool7_name, t7.effect AS tool7_effect, t7.cooldown AS tool7_cooldown,
       t8.id AS tool8_id, t8.name AS tool8_name, t8.effect AS tool8_effect, t8.cooldown AS tool8_cooldown
FROM characters c
LEFT JOIN tools t1 ON c.tool_1 = t1.id
LEFT JOIN tools t2 ON c.tool_2 = t2.id
LEFT JOIN tools t3 ON c.tool_3 = t3.id
LEFT JOIN tools t4 ON c.tool_4 = t4.id
LEFT JOIN tools t5 ON c.tool_5 = t5.id
LEFT JOIN tools t6 ON c.tool_6 = t6.id
LEFT JOIN tools t7 ON c.tool_7 = t7.id
LEFT JOIN tools t8 ON c.tool_8 = t8.id;";


// Exécution et récupération des résultats
$result = $conn->query($sql);

$characters = array();
if ($result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        $characters[] = $row;
    }
    echo json_encode($characters);
} else {
    echo json_encode(array("message" => "Aucun personnage trouvé."));
}