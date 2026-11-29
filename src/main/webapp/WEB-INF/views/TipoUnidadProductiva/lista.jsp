<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tipos de Unidad Productiva - Las Colinas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-4">
        <h2 class="mb-0">Tipos de Unidad Productiva</h2>
        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/index.html" class="btn btn-outline-secondary">Inicio</a>
            <a href="${pageContext.request.contextPath}/tipos-unidad-productiva?action=nuevo" class="btn btn-primary">
                + Nuevo Tipo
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

    <form action="${pageContext.request.contextPath}/tipos-unidad-productiva" method="get" class="row g-2 mb-3">
        <input type="hidden" name="action" value="listar">
        <div class="col-sm-8 col-md-6">
            <input type="text" name="buscar" class="form-control"
                   placeholder="Buscar por nombre..." value="<c:out value='${buscar}'/>">
        </div>
        <div class="col-auto">
            <button type="submit" class="btn btn-outline-primary">Buscar</button>
            <c:if test="${not empty buscar}">
                <a href="${pageContext.request.contextPath}/tipos-unidad-productiva" class="btn btn-outline-secondary">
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
                        <th style="width: 100px;">ID</th>
                        <th>Nombre del Tipo de Unidad Productiva</th>
                        <th style="width: 200px;" class="text-end">Acciones</th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:choose>
                        <c:when test="${not empty tipos}">
                            <c:forEach var="tipo" items="${tipos}">
                                <tr>
                                    <td><c:out value="${tipo.idTipoUnidadProductiva}"/></td>
                                    <td><c:out value="${tipo.nombreTipoUnidadProductiva}"/></td>
                                    <td class="text-end">
                                        <a href="${pageContext.request.contextPath}/tipos-unidad-productiva?action=editar&id=${tipo.idTipoUnidadProductiva}"
                                           class="btn btn-sm btn-warning">Editar</a>
                                        <a href="${pageContext.request.contextPath}/tipos-unidad-productiva?action=eliminar&id=${tipo.idTipoUnidadProductiva}"
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('¿Seguro que deseas eliminar este registro?');">
                                            Eliminar
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="3" class="text-center py-4 text-muted">
                                    No hay tipos de unidad productiva registrados.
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
</html
