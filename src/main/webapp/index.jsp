<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Las Colinas - Sistema de Gestión</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">Las Colinas</a>
        <div class="navbar-nav">
            <a class="nav-link" href="${pageContext.request.contextPath}/tipos-unidad-productiva">Tipos de Unidad</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/lotes-productivos">Lotes Productivos</a>
        </div>
    </div>
</nav>

<div class="container py-5">
    <div class="text-center mb-4">
        <h1>Sistema de Gestión Productiva - Las Colinas</h1>
        <p class="text-muted">Selecciona el módulo que deseas administrar</p>
    </div>

    <div class="row justify-content-center g-4">
        <div class="col-md-5">
            <div class="card shadow-sm h-100">
                <div class="card-body d-flex flex-column justify-content-between">
                    <div>
                        <h4 class="card-title">Tipos de Unidad Productiva</h4>
                        <p class="card-text text-muted">
                            Consulta, registra, edita y elimina los tipos de unidades productivas.
                        </p>
                    </div>
                    <a href="${pageContext.request.contextPath}/tipos-unidad-productiva" class="btn btn-primary mt-3">
                        Ir a Tipos de Unidad
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-5">
            <div class="card shadow-sm h-100">
                <div class="card-body d-flex flex-column justify-content-between">
                    <div>
                        <h4 class="card-title">Lotes Productivos</h4>
                        <p class="card-text text-muted">
                            Gestiona los lotes productivos, especies, cantidades iniciales y fechas de ingreso.
                        </p>
                    </div>
                    <a href="${pageContext.request.contextPath}/lotes-productivos" class="btn btn-success mt-3">
                        Ir a Lotes Productivos
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
