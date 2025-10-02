<?php
header("Access-Control-Allow-Origin: *");
header('Content-Type: application/json');

// Informations de connexion à la base de données
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "stormtools";
$port = 3306;

// Créez une connexion à la base de données
$conn = new mysqli($servername, $username, $password, $dbname, $port);

// Vérifiez la connexion
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Requête SQL pour récupérer les données des personnages
$sql = "SELECT c.id, c.name, c.undername, 
       t1.id AS tool1_id, t1.name AS tool1_name, t1.effect AS tool1_effect,
       t2.id AS tool2_id, t2.name AS tool2_name, t2.effect AS tool2_effect,
       t3.id AS tool3_id, t3.name AS tool3_name, t3.effect AS tool3_effect,
       t4.id AS tool4_id, t4.name AS tool4_name, t4.effect AS tool4_effect,
       t5.id AS tool5_id, t5.name AS tool5_name, t5.effect AS tool5_effect,
       t6.id AS tool6_id, t6.name AS tool6_name, t6.effect AS tool6_effect,
       t7.id AS tool7_id, t7.name AS tool7_name, t7.effect AS tool7_effect,
       t8.id AS tool8_id, t8.name AS tool8_name, t8.effect AS tool8_effect
FROM characters c
LEFT JOIN tools t1 ON c.tool_1 = t1.id
LEFT JOIN tools t2 ON c.tool_2 = t2.id
LEFT JOIN tools t3 ON c.tool_3 = t3.id
LEFT JOIN tools t4 ON c.tool_4 = t4.id
LEFT JOIN tools t5 ON c.tool_5 = t5.id
LEFT JOIN tools t6 ON c.tool_6 = t6.id
LEFT JOIN tools t7 ON c.tool_7 = t7.id
LEFT JOIN tools t8 ON c.tool_8 = t8.id;";
$result = $conn->query($sql);

// Initialisez un tableau pour stocker les données des personnages
$characters = [];
if ($result->num_rows > 0) {
    // Parcourez chaque ligne de résultat
    while($row = $result->fetch_assoc()) {
        $characters[] = $row;
    }
} else {
    echo json_encode([]);
    $conn->close();
    exit();
}

// Fermez la connexion à la base de données
$conn->close();

// Encodez le tableau des personnages en JSON et renvoyez-le
echo json_encode($characters);
?>