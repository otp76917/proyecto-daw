<?php
    $prueba = "Hola";
   
 
    function connect() : PDO{
        $dsn = "mysql:host=localhost;dbname=insulinapp;charset=utf8mb4";
 
        $pdo = new PDO($dsn, "root", "");
        return $pdo;
    }
 
    // Usuarios
    function getAllUsuarios() : array{
        $pdo = connect();
        $sql = 'SELECT idUsuario, nomUsuario, nombre, fechaNacimiento, sexo, tipoUsuario
            FROM usuario
            ORDER BY idUsuario';
 
        $stmt = $pdo->query($sql);
 
        return $stmt->fetchAll(PDO::FETCH_OBJ);
 
    }
 
?>
