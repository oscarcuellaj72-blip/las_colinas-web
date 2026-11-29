<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose>
            <c:when test="${lote.idLoteProductivo > 0}">Editar Lote Productivo</c:when>
            <c:otherwise>Nuevo Lote Productivo</c:otherwise>
        </c:choose>
    </title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-7">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">
                    <h4 class="mb-0">
                        <c:choose>
                            <c:when test="${lote.idLoteProductivo > 0}">
                                Editar Lote Productivo
                            </c:when>
                            <c:otherwise>
                                Registrar Lote Productivo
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

                    <form action="${pageContext.request.contextPath}/lotes-productivos" method="post">
                        <c:if test="${lote.idLoteProductivo > 0}">
                            <input type="hidden" name="idLoteProductivo"
                                   value="${lote.idLoteProductivo}">
                        </c:if>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label for="codigoLote" class="form-label">
                                    Código de Lote <span class="text-danger">*</span>
                                </label>
                                <input type="text" id="codigoLote" name="codigoLote"
                                       class="form-control"
                                       value="<c:out value='${lote.codigoLote}'/>"
                                       maxlength="50" required>
                            </div>

                            <div class="col-md-6">
                                <label for="especie" class="form-label">
                                    Especie <span class="text-danger">*</span>
                                </label>
                                <input type="text" id="especie" name="especie"
                                       class="form-control"
                                       value="<c:out value='${lote.especie}'/>"
                                       maxlength="80" required>
                            </div>

                            <div class="col-md-4">
                                <label for="cantidadInicial" class="form-label">
                                    Cantidad Inicial <span class="text-danger">*</span>
                                </label>
                                <input type="number" id="cantidadInicial" name="cantidadInicial"
                                       class="form-control" min="1"
                                       value="${lote.cantidadInicial > 0 ? lote.cantidadInicial : ''}"
                                       required>
                            </div>

                            <div class="col-md-4">
                                <label for="fechaIngreso" class="form-label">
                                    Fecha de Ingreso <span class="text-danger">*</span>
                                </label>
                                <input type="date" id="fechaIngreso" name="fechaIngreso"
                                       class="form-control"
                                       value="${lote.fechaIngreso}"
                                       required>
                            </div>

                            <div class="col-md-4">
                                <label for="idUnidadProductiva" class="form-label">
                                    ID Unidad Productiva <span class="text-danger">*</span>
                                </label>
                                <input type="number" id="idUnidadProductiva" name="idUnidadProductiva"
                                       class="form-control" min="1"
                                       value="${lote.idUnidadProductiva > 0 ? lote.idUnidadProductiva : ''}"
                                       required>
                            </div>
                        </div>

                        <div class="d-flex justify-content-end gap-2 mt-4">
                            <a href="${pageContext.request.contextPath}/lotes-productivos"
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
