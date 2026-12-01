USE bd_citas_diresa;
GO

-- ==========================================
-- 1. RETIRAR PERMISOS GENERALES
-- ==========================================

REVOKE SELECT ON OBJECT::dbo.PACIENTE
FROM rol_personal_medico;

REVOKE SELECT ON OBJECT::dbo.MEDICO
FROM rol_personal_medico;

REVOKE SELECT ON OBJECT::dbo.ESTABLECIMIENTO_SALUD
FROM rol_personal_medico;

REVOKE SELECT ON OBJECT::dbo.ASIGNACION_MEDICO
FROM rol_personal_medico;

REVOKE SELECT ON OBJECT::dbo.CITA_MEDICA
FROM rol_personal_medico;


REVOKE SELECT ON OBJECT::dbo.PACIENTE
FROM rol_consultor_reportes;

REVOKE SELECT ON OBJECT::dbo.MEDICO
FROM rol_consultor_reportes;

REVOKE SELECT ON OBJECT::dbo.ESTABLECIMIENTO_SALUD
FROM rol_consultor_reportes;

REVOKE SELECT ON OBJECT::dbo.ASIGNACION_MEDICO
FROM rol_consultor_reportes;

REVOKE SELECT ON OBJECT::dbo.CITA_MEDICA
FROM rol_consultor_reportes;
GO

-- ==========================================
-- 2. PERMISOS DEL PERSONAL MÉDICO
-- ==========================================

GRANT SELECT
ON OBJECT::dbo.PACIENTE
(DNI, Nombres, Apellidos, Fecha_Nacimiento, Sexo)
TO rol_personal_medico;

GRANT SELECT
ON OBJECT::dbo.CITA_MEDICA
(Id_Cita, Id_Paciente, Id_Medico, Fecha_Cita,
 Hora_Cita, Motivo_Consulta, Estado_Cita)
TO rol_personal_medico;

GRANT SELECT
ON OBJECT::dbo.MEDICO
(Id_Medico, Nombres, Apellidos, Especialidad)
TO rol_personal_medico;

GRANT UPDATE (Motivo_Consulta, Estado_Cita)
ON OBJECT::dbo.CITA_MEDICA
TO rol_personal_medico;
GO

-- ==========================================
-- 3. VISTAS PARA CONSULTOR DE REPORTES
-- ==========================================

CREATE OR ALTER VIEW dbo.vw_Reporte_Citas_Establecimiento
AS
SELECT
    e.Nombre_Establecimiento,
    COUNT(c.Id_Cita) AS Total_Citas
FROM dbo.ESTABLECIMIENTO_SALUD e
LEFT JOIN dbo.CITA_MEDICA c
    ON e.Id_Establecimiento = c.Id_Establecimiento
GROUP BY e.Nombre_Establecimiento;
GO

CREATE OR ALTER VIEW dbo.vw_Reporte_Citas_Estado
AS
SELECT
    Estado_Cita,
    COUNT(*) AS Total_Citas
FROM dbo.CITA_MEDICA
GROUP BY Estado_Cita;
GO

CREATE OR ALTER VIEW dbo.vw_Reporte_Citas_Medico
AS
SELECT
    m.Especialidad,
    COUNT(c.Id_Cita) AS Total_Citas
FROM dbo.MEDICO m
LEFT JOIN dbo.CITA_MEDICA c
    ON m.Id_Medico = c.Id_Medico
GROUP BY m.Especialidad;
GO

-- ==========================================
-- 4. PERMISOS DEL CONSULTOR
-- ==========================================

GRANT SELECT ON dbo.vw_Reporte_Citas_Establecimiento
TO rol_consultor_reportes;

GRANT SELECT ON dbo.vw_Reporte_Citas_Estado
TO rol_consultor_reportes;

GRANT SELECT ON dbo.vw_Reporte_Citas_Medico
TO rol_consultor_reportes;
GO