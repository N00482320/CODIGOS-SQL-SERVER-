-- =====================================================
-- LABORATORIO TEMA 7 - SCRIPT INTEGRADO SQL SERVER
-- Base de datos: bd_citas_diresa
-- =====================================================

IF DB_ID(N'bd_citas_diresa') IS NULL
BEGIN
    CREATE DATABASE bd_citas_diresa;
END;
GO

USE bd_citas_diresa;
GO

-- 1. CREACIÓN DE TABLAS

IF OBJECT_ID(N'dbo.ESTABLECIMIENTO_SALUD', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ESTABLECIMIENTO_SALUD (
        Id_Establecimiento INT IDENTITY(1,1) PRIMARY KEY,
        Nombre_Establecimiento VARCHAR(100) NOT NULL,
        Tipo_Establecimiento VARCHAR(50) NOT NULL,
        Direccion VARCHAR(150) NOT NULL,
        Distrito VARCHAR(60) NOT NULL,
        Provincia VARCHAR(60) NOT NULL,
        Estado VARCHAR(20) DEFAULT ('Activo')
    );
END;
GO

IF OBJECT_ID(N'dbo.PACIENTE', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.PACIENTE (
        Id_Paciente INT IDENTITY(1,1) PRIMARY KEY,
        DNI CHAR(8) NOT NULL UNIQUE,
        Nombres VARCHAR(60) NOT NULL,
        Apellidos VARCHAR(60) NOT NULL,
        Fecha_Nacimiento DATE NOT NULL,
        Sexo CHAR(1) NOT NULL,
        Telefono VARCHAR(15),
        Direccion VARCHAR(150)
    );
END;
GO

IF OBJECT_ID(N'dbo.MEDICO', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.MEDICO (
        Id_Medico INT IDENTITY(1,1) PRIMARY KEY,
        DNI CHAR(8) NOT NULL UNIQUE,
        Nombres VARCHAR(60) NOT NULL,
        Apellidos VARCHAR(60) NOT NULL,
        CMP VARCHAR(10) NOT NULL UNIQUE,
        Especialidad VARCHAR(60) NOT NULL,
        Estado VARCHAR(20) DEFAULT ('Activo')
    );
END;
GO

IF OBJECT_ID(N'dbo.ASIGNACION_MEDICO', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ASIGNACION_MEDICO (
        Id_Asignacion INT IDENTITY(1,1) PRIMARY KEY,
        Id_Medico INT NOT NULL,
        Id_Establecimiento INT NOT NULL,
        Fecha_Inicio DATE NOT NULL,
        Fecha_Fin DATE,
        Estado VARCHAR(20) DEFAULT ('Vigente'),

        FOREIGN KEY (Id_Medico)
            REFERENCES dbo.MEDICO(Id_Medico),

        FOREIGN KEY (Id_Establecimiento)
            REFERENCES dbo.ESTABLECIMIENTO_SALUD(Id_Establecimiento)
    );
END;
GO

IF OBJECT_ID(N'dbo.CITA_MEDICA', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.CITA_MEDICA (
        Id_Cita INT IDENTITY(1,1) PRIMARY KEY,
        Id_Paciente INT NOT NULL,
        Id_Medico INT NOT NULL,
        Id_Establecimiento INT NOT NULL,
        Fecha_Cita DATE NOT NULL,
        Hora_Cita TIME NOT NULL,
        Motivo_Consulta VARCHAR(200) NOT NULL,
        Estado_Cita VARCHAR(20) DEFAULT ('Programada'),

        FOREIGN KEY (Id_Paciente)
            REFERENCES dbo.PACIENTE(Id_Paciente),

        FOREIGN KEY (Id_Medico)
            REFERENCES dbo.MEDICO(Id_Medico),

        FOREIGN KEY (Id_Establecimiento)
            REFERENCES dbo.ESTABLECIMIENTO_SALUD(Id_Establecimiento)
    );
END;
GO

-- 2. INSERCIÓN DE DATOS DE PRUEBA

IF NOT EXISTS (
    SELECT 1 FROM dbo.ESTABLECIMIENTO_SALUD
    WHERE Nombre_Establecimiento = 'Centro de Salud Trujillo'
)
BEGIN
    INSERT INTO dbo.ESTABLECIMIENTO_SALUD
    VALUES (
        'Centro de Salud Trujillo',
        'Centro de Salud',
        'Av. España 123',
        'Trujillo',
        'Trujillo',
        'Activo'
    );
END;

IF NOT EXISTS (
    SELECT 1 FROM dbo.ESTABLECIMIENTO_SALUD
    WHERE Nombre_Establecimiento = 'Hospital Regional Docente'
)
BEGIN
    INSERT INTO dbo.ESTABLECIMIENTO_SALUD
    VALUES (
        'Hospital Regional Docente',
        'Hospital',
        'Av. Mansiche 123',
        'Trujillo',
        'Trujillo',
        'Activo'
    );
END;

IF NOT EXISTS (SELECT 1 FROM dbo.PACIENTE WHERE DNI = '40123456')
    INSERT INTO dbo.PACIENTE
    VALUES ('40123456','Ana','Torres Ruiz','1995-04-12','F','987654321','Jr. Pizarro 456');

IF NOT EXISTS (SELECT 1 FROM dbo.PACIENTE WHERE DNI = '40234567')
    INSERT INTO dbo.PACIENTE
    VALUES ('40234567','Luis','Mendoza Castro','1988-09-20','M','976543210','Av. Larco 789');

IF NOT EXISTS (SELECT 1 FROM dbo.PACIENTE WHERE DNI = '40345678')
    INSERT INTO dbo.PACIENTE
    VALUES ('40345678','Maria','Rojas Vega','2000-01-15','F','965432109','Calle Bolívar 321');

IF NOT EXISTS (SELECT 1 FROM dbo.MEDICO WHERE DNI = '30123456')
    INSERT INTO dbo.MEDICO
    VALUES ('30123456','Carlos','Pérez Salas','45892','Medicina General','Activo');

IF NOT EXISTS (SELECT 1 FROM dbo.MEDICO WHERE DNI = '30234567')
    INSERT INTO dbo.MEDICO
    VALUES ('30234567','Lucía','Gómez Díaz','45893','Pediatría','Activo');
GO

-- 3. ASIGNACIONES MÉDICAS

IF NOT EXISTS (
    SELECT 1
    FROM dbo.ASIGNACION_MEDICO a
    INNER JOIN dbo.MEDICO m ON a.Id_Medico = m.Id_Medico
    INNER JOIN dbo.ESTABLECIMIENTO_SALUD e
        ON a.Id_Establecimiento = e.Id_Establecimiento
    WHERE m.DNI = '30123456'
      AND e.Nombre_Establecimiento = 'Centro de Salud Trujillo'
)
BEGIN
    INSERT INTO dbo.ASIGNACION_MEDICO
        (Id_Medico, Id_Establecimiento, Fecha_Inicio, Fecha_Fin, Estado)
    SELECT
        m.Id_Medico,
        e.Id_Establecimiento,
        '2026-01-05',
        NULL,
        'Vigente'
    FROM dbo.MEDICO m
    CROSS JOIN dbo.ESTABLECIMIENTO_SALUD e
    WHERE m.DNI = '30123456'
      AND e.Nombre_Establecimiento = 'Centro de Salud Trujillo';
END;

IF NOT EXISTS (
    SELECT 1
    FROM dbo.ASIGNACION_MEDICO a
    INNER JOIN dbo.MEDICO m ON a.Id_Medico = m.Id_Medico
    INNER JOIN dbo.ESTABLECIMIENTO_SALUD e
        ON a.Id_Establecimiento = e.Id_Establecimiento
    WHERE m.DNI = '30234567'
      AND e.Nombre_Establecimiento = 'Hospital Regional Docente'
)
BEGIN
    INSERT INTO dbo.ASIGNACION_MEDICO
        (Id_Medico, Id_Establecimiento, Fecha_Inicio, Fecha_Fin, Estado)
    SELECT
        m.Id_Medico,
        e.Id_Establecimiento,
        '2026-01-05',
        NULL,
        'Vigente'
    FROM dbo.MEDICO m
    CROSS JOIN dbo.ESTABLECIMIENTO_SALUD e
    WHERE m.DNI = '30234567'
      AND e.Nombre_Establecimiento = 'Hospital Regional Docente';
END;
GO

-- 4. REGISTRO DE CITAS MÉDICAS

IF NOT EXISTS (
    SELECT 1 FROM dbo.CITA_MEDICA
    WHERE Id_Paciente = (
        SELECT Id_Paciente FROM dbo.PACIENTE WHERE DNI = '40123456'
    )
    AND Fecha_Cita = '2026-11-20'
    AND Hora_Cita = '09:00:00'
)
BEGIN
    INSERT INTO dbo.CITA_MEDICA
        (Id_Paciente, Id_Medico, Id_Establecimiento,
         Fecha_Cita, Hora_Cita, Motivo_Consulta, Estado_Cita)
    SELECT
        p.Id_Paciente,
        m.Id_Medico,
        e.Id_Establecimiento,
        '2026-11-20',
        '09:00:00',
        'Control general',
        'Programada'
    FROM dbo.PACIENTE p
    CROSS JOIN dbo.MEDICO m
    CROSS JOIN dbo.ESTABLECIMIENTO_SALUD e
    WHERE p.DNI = '40123456'
      AND m.DNI = '30123456'
      AND e.Nombre_Establecimiento = 'Centro de Salud Trujillo';
END;

IF NOT EXISTS (
    SELECT 1 FROM dbo.CITA_MEDICA
    WHERE Id_Paciente = (
        SELECT Id_Paciente FROM dbo.PACIENTE WHERE DNI = '40234567'
    )
    AND Fecha_Cita = '2026-11-20'
    AND Hora_Cita = '10:00:00'
)
BEGIN
    INSERT INTO dbo.CITA_MEDICA
        (Id_Paciente, Id_Medico, Id_Establecimiento,
         Fecha_Cita, Hora_Cita, Motivo_Consulta, Estado_Cita)
    SELECT
        p.Id_Paciente,
        m.Id_Medico,
        e.Id_Establecimiento,
        '2026-11-20',
        '10:00:00',
        'Dolor de cabeza',
        'Programada'
    FROM dbo.PACIENTE p
    CROSS JOIN dbo.MEDICO m
    CROSS JOIN dbo.ESTABLECIMIENTO_SALUD e
    WHERE p.DNI = '40234567'
      AND m.DNI = '30123456'
      AND e.Nombre_Establecimiento = 'Centro de Salud Trujillo';
END;

IF NOT EXISTS (
    SELECT 1 FROM dbo.CITA_MEDICA
    WHERE Id_Paciente = (
        SELECT Id_Paciente FROM dbo.PACIENTE WHERE DNI = '40345678'
    )
    AND Fecha_Cita = '2026-11-21'
    AND Hora_Cita = '11:30:00'
)
BEGIN
    INSERT INTO dbo.CITA_MEDICA
        (Id_Paciente, Id_Medico, Id_Establecimiento,
         Fecha_Cita, Hora_Cita, Motivo_Consulta, Estado_Cita)
    SELECT
        p.Id_Paciente,
        m.Id_Medico,
        e.Id_Establecimiento,
        '2026-11-21',
        '11:30:00',
        'Control pediátrico',
        'Programada'
    FROM dbo.PACIENTE p
    CROSS JOIN dbo.MEDICO m
    CROSS JOIN dbo.ESTABLECIMIENTO_SALUD e
    WHERE p.DNI = '40345678'
      AND m.DNI = '30234567'
      AND e.Nombre_Establecimiento = 'Hospital Regional Docente';
END;
GO