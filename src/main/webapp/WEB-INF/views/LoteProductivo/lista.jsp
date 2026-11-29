<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lotes Productivos - Las Colinas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
        <h2 class="mb-0">Lotes Productivos</h2>
        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/index.html" class="btn btn-outline-secondary">Inicio</a>
            <a href="${pageContext.request.contextPath}/lotes-productivos?action=nuevo" class="btn btn-primary">
                + Nuevo Lote
            </a>
        </div>
    </div>

    <c:if test="${not empty param.mensaje}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <c:out value="${param.mensaje}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
        </div>
    </c:if>

    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <c:out value="${param.error}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
        </div>
    </c:if>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <c:out value="${error}"/>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Cerrar"></button>
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/lotes-productivos" method="get" class="row g-2 mb-3">
        <input type="hidden" name="action" value="listar">
        <div class="col-sm-8 col-md-6">
            <input type="text" name="buscar" class="form-control"
                   placeholder="Buscar por código de lote..." value="<c:out value='${buscar}'/>">
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-outline-primary">Buscar</button>
            <c:if test="${not empty buscar}">
                <a href="${pageContext.request.contextPath}/lotes-productivos" class="btn btn-outline-secondary">
                    Limpiar
                </a>
            </c:if>
        </div>
    </form>

    <div class="card shadow-sm">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-striped table-hover align-middle mb-0">
                    <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Código Lote</th>
                        <th>Especie</th>
                        <th>Cantidad Inicial</th>
                        <th>Fecha Ingreso</th>
                        <th>ID Unidad Productiva</th>
                        <th class="text-end">Acciones</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty lotes}">
                            <c:forEach var="lote" items="${lotes}">
                                <tr>
                                    <td><c:out value="${lote.idLoteProductivo}"/></td>
                                    <td><c:out value="${lote.codigoLote}"/></td>
                                    <td><c:out value="${lote.especie}"/></td>
                                    <td><c:out value="${lote.cantidadInicial}"/></td>
                                    <td><c:out value="${lote.fechaIngreso}"/></td>
                                    <td><c:out value="${lote.idUnidadProductiva}"/></td>
                                    <td class="text-end">
                                        <a href="${pageContext.request.contextPath}/lotes-productivos?action=editar&id=${lote.idLoteProductivo}"
                                           class="btn btn-sm btn-warning">Editar</a>
                                        <a href="${pageContext.request.contextPath}/lotes-productivos?action=eliminar&id=${lote.idLoteProductivo}"
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('¿Seguro que deseas eliminar este lote productivo?');">
                                            Eliminar
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="7" class="text-center py-4 text-muted">
                                    No hay lotes productivos registrados.
                                </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
