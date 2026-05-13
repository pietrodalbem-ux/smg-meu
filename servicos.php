<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atualizar</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .custom-navbar {
            background-color: #87CEFA; 
        }
        .table td, .table th {
            vertical-align: middle;
        }
    </style>
</head>
<body>
    <header>
        <nav class="navbar custom-navbar shadow-sm">
            <div class="container-fluid">
                <span class="navbar-brand mb-0 h1">Gerenciar Serviço    </span>
                <div class="d-flex align-items-center">
                    <span class="me-3">Olá! Hugo solicitante</span>
                     <button> <a href="api/logout.php" class="btn bg-light">Sair</a></button>
                </div>
            </div>
             </nav>
    </header>
<div class="d-flex justify-content-center align-items-center text-center m-5">
        <form class="w-50">
        <div class="mb-4">
            <label for="exampleFormControlInput1" class="form-label"><h2>Gerenciar os Serviços</h2></label>
            <input type="email" class="form-control border-success" id="exampleFormControlInput1" placeholder="Ex: Nome do Serviço">
        </div>

        <select class="form-select form-select-sm" aria-label="Small select example">
            <option selected>Selecione o Serviço</option>
            <option value="1">Elétrica</option>
            <option value="2">Hidráulica</option>
            <option value="3">Ar Condicionado</option>
              <option value="2">Civil/Predial</option>
            <option value="3">Marcenaria</option>
            <option value="2">Pintura</option>
            <option value="3">Redes/TI</option>
        </select>
        <button type="button" class="btn btn-success shadow-sm m-5">
             Confimar seu Serviço
        </button> 
        
    </form>
</div>
</body>
</html>