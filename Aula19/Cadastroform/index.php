<?php

// $nome = $_POST['nome'];
// $email = $_POST['email'];
// $senha = $_POST['senha'];

// // echo "Olá, $nome, prazer em conhecê-lo, cadastro concluido com sucesso!";

// if($email && $senha) {
//     echo "Cadastro realizado com sucesso!";
// } else {
//     echo "Por favor, preencha todos os campos.";
// }


if ($_SERVER["REQUEST_METHOD"] == "POST") {

    // Recebendo os dados do formulário
    $nome = trim($_POST["nome"]);
    $email = trim($_POST["email"]);
    $senha = $_POST["senha"];

    // Validando os campos
    if (empty($nome) || empty($email) || empty($senha)) {

        echo "Preencha todos os campos!";

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

        echo "Digite um e-mail válido!";

    } elseif (strlen($senha) < 8) {

        echo "A senha precisa ter pelo menos 8 caracteres!";

    } else {

        // Protegendo a senha com hash
        $senhaHash = password_hash($senha, PASSWORD_DEFAULT);

        echo "<h2>Cadastro realizado com sucesso!</h2>";

        echo "Nome: " . htmlspecialchars($nome) . "<br>";
        echo "E-mail: " . htmlspecialchars($email) . "<br>";

        echo "Senha protegida com hash!";

    }

} else {

    echo "Acesso inválido!";

}

?>
