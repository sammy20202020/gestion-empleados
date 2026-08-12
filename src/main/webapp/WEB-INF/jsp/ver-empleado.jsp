<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Detalle del Empleado</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/empleados">Gestión de Empleados</a>
    </div>
</nav>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-lg-7">
            <div class="card shadow-sm">
                <div class="card-header bg-info text-white"><h1 class="h4 mb-0">Información del empleado</h1></div>
                <div class="card-body">
                    <dl class="row mb-0">
                        <dt class="col-sm-4">ID</dt><dd class="col-sm-8">${empleado.id}</dd>
                        <dt class="col-sm-4">Nombre</dt><dd class="col-sm-8">${empleado.nombreCompleto}</dd>
                        <dt class="col-sm-4">Email</dt><dd class="col-sm-8">${empleado.email}</dd>
                        <dt class="col-sm-4">Teléfono</dt><dd class="col-sm-8"><c:out value="${empleado.telefono}" default="-"/></dd>
                        <dt class="col-sm-4">Cargo</dt><dd class="col-sm-8"><c:out value="${empleado.cargo}" default="-"/></dd>
                        <dt class="col-sm-4">Salario</dt>
                        <dd class="col-sm-8">
                            <c:choose>
                                <c:when test="${empleado.salario != null}">$${empleado.salario}</c:when>
                                <c:otherwise>-</c:otherwise>
                            </c:choose>
                        </dd>
                        <dt class="col-sm-4">Fecha de contratación</dt>
                        <dd class="col-sm-8"><c:out value="${empleado.fechaContratacion}" default="-"/></dd>
                        <dt class="col-sm-4">Activo</dt>
                        <dd class="col-sm-8">
                            <c:choose>
                                <c:when test="${empleado.activo}"><span class="badge text-bg-success">Sí</span></c:when>
                                <c:otherwise><span class="badge text-bg-secondary">No</span></c:otherwise>
                            </c:choose>
                        </dd>
                    </dl>
                </div>
                <div class="card-footer d-flex gap-2">
                    <a class="btn btn-primary" href="${pageContext.request.contextPath}/empleados/editar/${empleado.id}">Editar</a>
                    <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/empleados">Volver</a>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
