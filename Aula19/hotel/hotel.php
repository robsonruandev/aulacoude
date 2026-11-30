<?php

$nome = $_POST['nome'];
$idade = $_POST['idade'];
$cpf = $_POST['cpf'];

if (empty($nome) || empty($idade) || empty($cpf)) {
    echo "Preencha todos os campos!";
} elseif (!is_numeric($idade) || $idade < 0) {
    echo "Digite uma idade válida!";
} elseif (!preg_match('/^\d{3}\.\d{3}\.\d{3}-\d{2}$/', $cpf)) {
    echo "Digite um CPF válido no formato XXX.XXX.XXX-XX!";
} else {
    echo "<h2>Cadastro realizado com sucesso!</h2>";
    echo "Nome: " .($nome);
    echo "Idade: " . ($idade);
    echo "CPF: " . ($cpf); 
}