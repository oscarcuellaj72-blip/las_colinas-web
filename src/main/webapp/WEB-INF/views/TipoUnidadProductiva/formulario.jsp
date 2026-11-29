<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose>
            <c:when test="${tipo.idTipoUnidadProductiva > 0}">Editar Tipo de Unidad Productiva</c:when>
            <c:otherwise>Nuevo Tipo de Unidad Productiva</c:otherwise>
        </c:choose>
    </title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-7 col-lg-6">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    <h4 class="mb-0">
                        <c:choose>
                            <c:when test="${tipo.idTipoUnidadProductiva > 0}">
                                Editar Tipo de Unidad Productiva
                            </c:when>
                            <c:otherwise>
                                Registrar Tipo de Unidad Productiva
                            </c:otherwise>
                        </c:choose>
                    </h4>
                </div>
                <div class="card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger" role="alert">
                            <c:out value="${error}"/>
                        </div>
                    </c:if>

                    <form action="${pageContext.request.contextPath}/tipos-unidad-productiva" method="post">
                        <c:if test="${tipo.idTipoUnidadProductiva > 0}">
                            <input type="hidden" name="idTipoUnidadProductiva"
                                   value="${tipo.idTipoUnidadProductiva}">
                        </c:if>

                        <div class="mb-3">
                            <label for="nombreTipoUnidadProductiva" class="form-label">
                                Nombre del Tipo de Unidad Productiva <span class="text-danger">*</span>
                            </label>
                            <input type="text"
                                   id="nombreTipoUnidadProductiva"
                                   name="nombreTipoUnidadProductiva"
                                   class="form-control"
                                   value="<c:out value='${tipo.nombreTipoUnidadProductiva}'/>"
                                   maxlength="100"
                                   required>
                        </div>

                        <div class="d-flex justify-content-end gap-2">
                            <a href="${pageContext.request.contextPath}/tipos-unidad-productiva"
                               class="btn btn-secondary">Cancelar</a>
                            <button type="submit" class="btn btn-success">Guardar</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
