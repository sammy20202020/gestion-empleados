-- ============================================================
-- Gestión de Empleados - Microsoft SQL Server 2022
-- ============================================================

IF DB_ID(N'gestion_empleados') IS NULL
BEGIN
    CREATE DATABASE gestion_empleados;
END
GO

USE gestion_empleados;
GO

IF OBJECT_ID(N'dbo.empleados', N'U') IS NULL
BEGIN
    CREATE TABLE empleados (
        id INT IDENTITY(1,1) PRIMARY KEY,
        nombre VARCHAR(50) NOT NULL,
        apellido VARCHAR(50) NOT NULL,
        email VARCHAR(100) NOT NULL UNIQUE,
        telefono VARCHAR(20) NULL,
        cargo VARCHAR(50) NULL,
        salario DECIMAL(10,2) NULL,
        fecha_contratacion DATE NULL,
        activo BIT NOT NULL DEFAULT 1
    );
END
GO

IF NOT EXISTS (SELECT 1 FROM empleados WHERE email = 'ana.lopez@ejemplo.com')
BEGIN
    INSERT INTO empleados (nombre, apellido, email, telefono, cargo, salario, fecha_contratacion, activo)
    VALUES
        ('Ana', 'López', 'ana.lopez@ejemplo.com', '555-1001', 'Analista', 2500.00, '2023-01-15', 1),
        ('Carlos', 'Ruiz', 'carlos.ruiz@ejemplo.com', '555-1002', 'Desarrollador', 3200.50, '2022-06-01', 1),
        ('María', 'Pérez', 'maria.perez@ejemplo.com', '555-1003', 'RRHH', 2800.00, '2024-03-10', 0);
END
GO
