
-- ==========================================
-- CREACION DE BASE DE DATOS
-- ==========================================

IF DB_ID('bd_citas_diresa') IS NULL
BEGIN
    CREATE DATABASE bd_citas_diresa;
END;
GO

USE bd_citas_diresa;
GO

-- ==========================================
-- 1. TABLA ESTABLECIMIENTO_SALUD
-- ==========================================

CREATE TABLE ESTABLECIMIENTO_SALUD (
    Id_Establecimiento INT IDENTITY(1,1) PRIMARY KEY,
    Nombre_Establecimiento VARCHAR(100) NOT NULL,
    Tipo_Establecimiento VARCHAR(50) NOT NULL,
    Direccion VARCHAR(150) NOT NULL,
    Distrito VARCHAR(60) NOT NULL,
    Provincia VARCHAR(60) NOT NULL,
    Estado VARCHAR(20) DEFAULT 'Activo'
);
GO

-- ==========================================
-- 2. TABLA PACIENTE
-- ==========================================

CREATE TABLE PACIENTE (
    Id_Paciente INT IDENTITY(1,1) PRIMARY KEY,
    DNI CHAR(8) NOT NULL UNIQUE,
    Nombres VARCHAR(60) NOT NULL,
    Apellidos VARCHAR(60) NOT NULL,
    Fecha_Nacimiento DATE NOT NULL,
    Sexo CHAR(1) NOT NULL,
    Telefono VARCHAR(15),
    Direccion VARCHAR(150)
);
GO

-- ==========================================
-- 3. TABLA MEDICO
-- ==========================================

CREATE TABLE MEDICO (
    Id_Medico INT IDENTITY(1,1) PRIMARY KEY,
    DNI CHAR(8) NOT NULL UNIQUE,
    Nombres VARCHAR(60) NOT NULL,
    Apellidos VARCHAR(60) NOT NULL,
    CMP VARCHAR(10) NOT NULL UNIQUE,
    Especialidad VARCHAR(60) NOT NULL,
    Estado VARCHAR(20) DEFAULT 'Activo'
);
GO

-- ==========================================
-- 4. TABLA ASIGNACION_MEDICO
-- ==========================================

CREATE TABLE ASIGNACION_MEDICO (
    Id_Asignacion INT IDENTITY(1,1) PRIMARY KEY,
    Id_Medico INT NOT NULL,
    Id_Establecimiento INT NOT NULL,
    Fecha_Inicio DATE NOT NULL,
    Fecha_Fin DATE,
    Estado VARCHAR(20) DEFAULT 'Vigente',

    FOREIGN KEY (Id_Medico)
        REFERENCES MEDICO(Id_Medico),

    FOREIGN KEY (Id_Establecimiento)
        REFERENCES ESTABLECIMIENTO_SALUD(Id_Establecimiento)
);
GO

-- ==========================================
-- 5. TABLA CITA_MEDICA
-- ==========================================

CREATE TABLE CITA_MEDICA (
    Id_Cita INT IDENTITY(1,1) PRIMARY KEY,
    Id_Paciente INT NOT NULL,
    Id_Medico INT NOT NULL,
    Id_Establecimiento INT NOT NULL,
    Fecha_Cita DATE NOT NULL,
    Hora_Cita TIME NOT NULL,
    Motivo_Consulta VARCHAR(200) NOT NULL,
    Estado_Cita VARCHAR(20) DEFAULT 'Programada',

    FOREIGN KEY (Id_Paciente)
        REFERENCES PACIENTE(Id_Paciente),

    FOREIGN KEY (Id_Medico)
        REFERENCES MEDICO(Id_Medico),

    FOREIGN KEY (Id_Establecimiento)
        REFERENCES ESTABLECIMIENTO_SALUD(Id_Establecimiento)
);
GO

-- ==========================================
-- VERIFICAR LAS TABLAS CREADAS
-- ==========================================

SELECT name AS Nombre_Tabla
FROM sys.tables
ORDER BY name;
GO
