<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Lista de Empleados</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/empleados">Gestión de Empleados</a>
    </div>
</nav>
<div class="container">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h1 class="h3 mb-0">Lista de empleados</h1>
        <a class="btn btn-success" href="${pageContext.request.contextPath}/empleados/nuevo">+ Nuevo empleado</a>
    </div>
    <c:if test="${not empty mensaje}"><div class="alert alert-success">${mensaje}</div></c:if>
    <c:if test="${not empty error}"><div class="alert alert-danger">${error}</div></c:if>
    <div class="table-responsive bg-white shadow-sm rounded">
        <table class="table table-striped table-hover mb-0">
            <thead class="table-primary">
            <tr>
                <th>ID</th><th>Nombre</th><th>Email</th><th>Cargo</th><th>Salario</th><th>Activo</th>
                <th class="text-center">Acciones</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
                <c:when test="${empty empleados}">
                    <tr><td colspan="7" class="text-center text-muted py-4">No hay empleados registrados.</td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="empleado" items="${empleados}">
                        <tr>
                            <td>${empleado.id}</td>
                            <td>${empleado.nombreCompleto}</td>
                            <td>${empleado.email}</td>
                            <td>${empleado.cargo}</td>
                            <td><c:choose><c:when test="${empleado.salario != null}">$${empleado.salario}</c:when><c:otherwise>-</c:otherwise></c:choose></td>
                            <td>
                                <c:choose>
                                    <c:when test="${empleado.activo}"><span class="badge text-bg-success">Sí</span></c:when>
                                    <c:otherwise><span class="badge text-bg-secondary">No</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-center">
                                <a class="btn btn-sm btn-outline-info" href="${pageContext.request.contextPath}/empleados/ver/${empleado.id}">Ver</a>
                                <a class="btn btn-sm btn-outline-primary" href="${pageContext.request.contextPath}/empleados/editar/${empleado.id}">Editar</a>
                                <a class="btn btn-sm btn-outline-danger" href="${pageContext.request.contextPath}/empleados/eliminar/${empleado.id}"
                                   onclick="return confirm('¿Eliminar este empleado?');">Eliminar</a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
            </tbody>
        </table>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
