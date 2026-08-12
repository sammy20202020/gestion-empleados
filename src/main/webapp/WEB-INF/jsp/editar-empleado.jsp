<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Editar Empleado</title>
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
                <div class="card-header bg-primary text-white"><h1 class="h4 mb-0">Editar empleado</h1></div>
                <div class="card-body">
                    <form:form action="${pageContext.request.contextPath}/empleados/guardar" method="post" modelAttribute="empleado">
                        <form:hidden path="id"/>
                        <div class="mb-3">
                            <label class="form-label" for="nombre">Nombre *</label>
                            <form:input path="nombre" id="nombre" cssClass="form-control"/>
                            <form:errors path="nombre" cssClass="text-danger small"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="apellido">Apellido *</label>
                            <form:input path="apellido" id="apellido" cssClass="form-control"/>
                            <form:errors path="apellido" cssClass="text-danger small"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="email">Email *</label>
                            <form:input path="email" id="email" type="email" cssClass="form-control"/>
                            <form:errors path="email" cssClass="text-danger small"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="telefono">Teléfono</label>
                            <form:input path="telefono" id="telefono" cssClass="form-control"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="cargo">Cargo</label>
                            <form:input path="cargo" id="cargo" cssClass="form-control"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="salario">Salario</label>
                            <form:input path="salario" id="salario" type="number" step="0.01" min="0" max="99999999.99" cssClass="form-control"/>
                            <form:errors path="salario" cssClass="text-danger small"/>
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="fechaContratacion">Fecha de contratación</label>
                            <form:input path="fechaContratacion" id="fechaContratacion" type="date" cssClass="form-control"/>
                        </div>
                        <div class="form-check mb-4">
                            <form:checkbox path="activo" id="activo" cssClass="form-check-input"/>
                            <label class="form-check-label" for="activo">Empleado activo</label>
                        </div>
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-primary">Actualizar</button>
                            <a class="btn btn-outline-secondary" href="${pageContext.request.contextPath}/empleados">Cancelar</a>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
