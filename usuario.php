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
                <span class="navbar-brand mb-0 h1">Usuario   </span>
                <div class="d-flex align-items-center">
                    <span class="me-3">Olá! Hugo solicitante</span>
                     <button> <a href="api/logout.php" class="btn bg-light">Sair</a></button>
                </div>
            </div>
             </nav>
    </header>
<div class="d-flex justify-content-center align-items-center text-center m-5">
        <form class="w-50">

        <form>
  <fieldset disabled>
    <legend>Bem vindo Usuario</legend>
    <div class="mb-3">
      <label for="disabledTextInput" class="form-label">Digite seu email</label>
      <input type="text" id="disabledTextInput" class="form-control" placeholder="Ex: Email">
    </div>
    <div class="mb-3">
      <label for="disabledSelect" class="form-label">Digite sua senha</label>
      <select id="disabledSelect" class="form-select">
        <option>Coloque sua senha</option>
      </select>
    </div>
    <div class="mb-3">
      <div class="form-check">
        <input class="form-check-input" type="checkbox" id="disabledFieldsetCheck" disabled>
        <label class="form-check-label" for="disabledFieldsetCheck">
          
        </label>
      </div>
    </div>
    <button type="submit" class="btn btn-primary">Confimar</button>
  </fieldset>
</form>
    </form>
</div>
</body>
</html>