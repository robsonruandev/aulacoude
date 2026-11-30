<?php

$nome = $_POST['nome'];
$email = $_POST['email'];
$idade = $_POST['idade'];

// var_dump($nome);
// var_dump($email);
// var_dump($idade);


if($idade >=17) {
    echo "Olá, $nome, prazer em conhecê-lo, você é maior de idade";
} else {
    echo "Olá, $nome, prazer em conhecê-lo, você é menor de idade";
}