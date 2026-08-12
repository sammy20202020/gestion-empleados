# Gestión de Empleados

Proyecto Spring Boot educativo: CRUD de empleados con JSP + SQL Server.

## Cómo ejecutar

1. Ejecuta `sql/schema.sql` en SQL Server.
2. Revisa la contraseña en `src/main/resources/application.properties`.
3. Desde esta carpeta:

```bash
mvn spring-boot:run
```

Abre: http://localhost:8080/empleados

## Arquitectura

```
Controller → Service → Repository → Entity → SQL Server
```
