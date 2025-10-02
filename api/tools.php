<?php
header("Access-Control-Allow-Origin: *");
header('Content-Type: application/json');

$config = json_decode(file_get_contents('config.json'), true);


// Informations de connexion à la base de données
$servername = "localhost";
$username = $config['database']['username'];
$password = $config['database']['password'];
$dbname = $config['database']['dbname'];
// https://narutostormtools.com/api/tools.php FiterMenu.js
// http://localhost/stormtools-client/api/tools.php
// Créez une connexion à la base de données
$conn = new mysqli($servername, $username, $password, $dbname, $port);

// Vérifiez la connexion
if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

// Requête SQL pour récupérer les outils
$sql = "SELECT * FROM tools";
$result = $conn->query($sql);

// Initialisez un tableau pour stocker les données des outils
$tools = [];
if ($result->num_rows > 0) {
    // Parcourez chaque ligne de résultat
    while($row = $result->fetch_assoc()) {
        $tools[] = $row;
    }
} else {
    echo json_encode([]);
    $conn->close();
    exit();
}

// Fermez la connexion à la base de données
$conn->close();

// Encodez le tableau des outils en JSON et renvoyez-le
echo json_encode($tools);
?>