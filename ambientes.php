<?php
require_once "config/database.php";

$sql = "
SELECT 
    id_ambiente AS id,
    nome,
    id_bloco
FROM ambientes
";
$result = $conn->query($sql);
?>

<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gerenciar Ambientes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.13.1/font/bootstrap-icons.min.css">
    <style>
        .custom-navbar {
            background-color: #87CEFA;
        }
        .table td, .table th {
            vertical-align: middle;
        }
    </style>
</head>

<body class="bg-light">

<header>
    <nav class="navbar custom-navbar shadow-sm">
        <div class="container-fluid">
            <span class="navbar-brand mb-0 h1">Gerenciar Ambientes</span>
            <div class="d-flex align-items-center">
                <span class="me-3">Olá! Hugo solicitante</span>
                <a href="api/logout.php" class="btn btn-light btn-sm">Sair</a>
            </div>
        </div>
    </nav>
</header>

<main class="container mt-5">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="mb-0">Gerenciar Ambientes</h3>
        <div class="d-flex gap-2">
            <button class="btn btn-dark"><i class="bi bi-brush"></i></button>
            <a href="criar_ambiente.php" class="btn btn-secondary">+ Novo Ambiente</a>
        </div>
    </div>

    <div class="table-responsive bg-white shadow-sm rounded border">
        <table class="table mb-0">
            <thead class="table-light">
                <tr>
                    <th class="ps-4">ID</th>
                    <th>Nome do Ambiente</th>
                    <th>Bloco Vinculado</th>
                    <th class="text-end pe-4">Ações</th>
                </tr>
            </thead>
            <tbody>
            <?php if ($result && $result->num_rows > 0): ?>
                <?php while ($row = $result->fetch_assoc()): ?>
                    <tr>
                        <td class="ps-4 text-secondary">#<?= $row['id'] ?></td>
                        <td><?= htmlspecialchars($row['nome']) ?></td>
                        <td><?= htmlspecialchars($row['id_bloco']) ?></td>
                        <td class="text-end pe-4">
                            <a href="atualizar.php?id=<?= $row['id'] ?>" class="btn btn-success btn-sm">Atualizar</a>
                            <button class="btn btn-danger btn-sm" data-bs-toggle="modal" data-bs-target="#modalDeletar<?= $row['id'] ?>">Deletar</button>
                        </td>
                    </tr>

                    <div class="modal fade" id="modalDeletar<?= $row['id'] ?>" tabindex="-1">
                        <div class="modal-dialog">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title">Confirmar Exclusão</h5>
                                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                </div>
                                <div class="modal-body">
                                    <p>Você realmente deseja deletar o ambiente <strong><?= htmlspecialchars($row['nome']) ?></strong>?</p>
                                </div>
                                <div class="modal-footer">
                                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                                    <a href="deletar.php?id=<?= $row['id'] ?>" class="btn btn-danger">Sim, Deletar</a>
                                </div>
                            </div>
                        </div>
                    </div>
                <?php endwhile; ?>
            <?php else: ?>
                <tr>
                    <td colspan="4" class="text-center p-4">Nenhum ambiente cadastrado.</td>
                </tr>
            <?php endif; ?>
            </tbody>
        </table>
    </div>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>