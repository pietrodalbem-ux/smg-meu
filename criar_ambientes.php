<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Novo Ambiente</title>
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
        </div>
    </nav>
</header>

<main class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm border-0">
                <div class="card-body p-4">
                    <h4 class="mb-4">Cadastrar Novo Ambiente</h4>
                    <form action="salvar_ambiente.php" method="POST">
                        <div class="mb-3">
                            <label for="nome" class="form-label">Nome do Ambiente</label>
                            <input type="text" class="form-control" id="nome" name="nome" required>
                        </div>
                        <div class="mb-4">
                            <label for="id_bloco" class="form-label">Bloco Vinculado (ID)</label>
                            <input type="number" class="form-control" id="id_bloco" name="id_bloco" required>
                        </div>
                        <div class="d-flex gap-2">
                            <a href="ambientes.php" class="btn btn-secondary w-50">Cancelar</a>
                            <button type="submit" class="btn btn-primary w-50">Salvar</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</main>

</body>
</html>