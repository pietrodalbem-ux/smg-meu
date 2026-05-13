<?php
require_once "config/database.php";

// 1. Pega o ID da URL (ex: atualizar.php?id=2)
$id_ambiente = isset($_GET['id']) ? intval($_GET['id']) : 0;
$mensagem = "";

// 2. Se o formulário for enviado (quando clica em Salvar Alterações)
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $novo_nome = $_POST['nome'];
    $novo_bloco = intval($_POST['id_bloco']);

    // Atualiza no banco de dados
    $sql_update = "UPDATE ambientes SET nome = '$novo_nome', id_bloco = $novo_bloco WHERE id_ambiente = $id_ambiente";
    
    if ($conn->query($sql_update) === TRUE) {
        $mensagem = "<div class='alert alert-success mt-3'>Ambiente atualizado com sucesso!</div>";
    } else {
        $mensagem = "<div class='alert alert-danger mt-3'>Erro ao atualizar: " . $conn->error . "</div>";
    }
}

// 3. Busca os dados atuais no banco para preencher o formulário na tela
$sql_select = "SELECT nome, id_bloco FROM ambientes WHERE id_ambiente = $id_ambiente";
$result = $conn->query($sql_select);
$ambiente_atual = $result->fetch_assoc();

// Se não achar o ambiente, mostra erro
if (!$ambiente_atual) {
    die("<div class='container mt-5'><h3>Ambiente não encontrado.</h3><a href='ambientes.php' class='btn btn-primary'>Voltar</a></div>");
}
?>

<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atualizar Ambiente</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .custom-navbar { background-color: #87CEFA; }
    </style>
</head>
<body class="bg-light">

<header>
    <nav class="navbar custom-navbar shadow-sm mb-5">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h1">Gerenciar Ambientes</span>
            <div class="d-flex align-items-center">
                <span class="me-3">Olá! Hugo solicitante</span>
                <a href="api/logout.php" class="btn btn-light btn-sm">Sair</a>
            </div>
        </div>
    </nav>
</header>

<main class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            
            <div class="card shadow-sm border-0">
                <div class="card-body p-4">
                    <h4 class="mb-4 text-center">Atualizar Ambiente #<?= $id_ambiente ?></h4>
                    
                    <form action="" method="POST">
                        <div class="mb-3">
                            <label for="nome" class="form-label">Nome do Ambiente</label>
                            <input type="text" class="form-control" id="nome" name="nome" value="<?= htmlspecialchars($ambiente_atual['nome']) ?>" required>
                        </div>
                        
                        <div class="mb-4">
                            <label for="id_bloco" class="form-label">Bloco Vinculado (ID)</label>
                            <input type="number" class="form-control" id="id_bloco" name="id_bloco" value="<?= htmlspecialchars($ambiente_atual['id_bloco']) ?>" required>
                        </div>
                        
                        <div class="d-flex gap-2">
                            <a href="ambientes.php" class="btn btn-secondary w-50">Voltar</a>
                            <button type="submit" class="btn btn-success w-50">Salvar Alterações</button>
                        </div>
                    </form>

                    <?= $mensagem ?>

                </div>
            </div>
            
        </div>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>