USE bd_citas_diresa;
GO

CREATE USER usuario_dba_admin WITHOUT LOGIN;
CREATE USER usuario_operador WITHOUT LOGIN;
CREATE USER usuario_personal_medico WITHOUT LOGIN;
CREATE USER usuario_consultor WITHOUT LOGIN;
GO

USE bd_citas_diresa;
GO

ALTER ROLE rol_dba_admin
ADD MEMBER usuario_dba_admin;

ALTER ROLE rol_operador_admision
ADD MEMBER usuario_operador;

ALTER ROLE rol_personal_medico
ADD MEMBER usuario_personal_medico;

ALTER ROLE rol_consultor_reportes
ADD MEMBER usuario_consultor;
GO

USE bd_citas_diresa;
GO

SELECT
    USER_NAME(rm.member_principal_id) AS Usuario,
    USER_NAME(rm.role_principal_id) AS Rol
FROM sys.database_role_members rm
ORDER BY Rol, Usuario;
GO

USE bd_citas_diresa;
GO

SELECT
    USER_NAME(dp.grantee_principal_id) AS Rol,
    dp.permission_name AS Permiso,
    dp.state_desc AS Estado,
    CASE
        WHEN dp.class = 0 THEN 'BASE DE DATOS'
        WHEN dp.class = 1 THEN OBJECT_NAME(dp.major_id)
        ELSE 'OTRO'
    END AS Objeto
FROM sys.database_permissions dp
WHERE USER_NAME(dp.grantee_principal_id) IN (
    'rol_dba_admin',
    'rol_operador_admision',
    'rol_personal_medico',
    'rol_consultor_reportes'
)
ORDER BY Rol, Objeto, Permiso;
GO

USE bd_citas_diresa;
GO

SELECT
    OBJECT_NAME(major_id) AS Tabla,
    COL_NAME(major_id, minor_id) AS Columna,
    permission_name AS Permiso,
    state_desc AS Estado
FROM sys.database_permissions
WHERE grantee_principal_id =
    DATABASE_PRINCIPAL_ID('rol_personal_medico')
ORDER BY Tabla, Permiso, Columna;
GO

USE bd_citas_diresa;
GO

EXECUTE AS USER = 'usuario_personal_medico';

SELECT
    HAS_PERMS_BY_NAME(
        'dbo.CITA_MEDICA',
        'OBJECT',
        'SELECT'
    ) AS Puede_Consultar_Citas,
    HAS_PERMS_BY_NAME(
        'dbo.CITA_MEDICA',
        'OBJECT',
        'UPDATE'
    ) AS Puede_Actualizar_Citas,
    HAS_PERMS_BY_NAME(
        'dbo.ESTABLECIMIENTO_SALUD',
        'OBJECT',
        'SELECT'
    ) AS Puede_Consultar_Establecimientos;

REVERT;
GO

USE bd_citas_diresa;
GO

EXECUTE AS USER = 'usuario_personal_medico';

SELECT
    HAS_PERMS_BY_NAME(
        'dbo.CITA_MEDICA',
        'OBJECT',
        'SELECT',
        'Motivo_Consulta',
        'COLUMN'
    ) AS Puede_Leer_Motivo,

    HAS_PERMS_BY_NAME(
        'dbo.CITA_MEDICA',
        'OBJECT',
        'UPDATE',
        'Estado_Cita',
        'COLUMN'
    ) AS Puede_Actualizar_Estado,

    HAS_PERMS_BY_NAME(
        'dbo.CITA_MEDICA',
        'OBJECT',
        'UPDATE',
        'Fecha_Cita',
        'COLUMN'
    ) AS Puede_Actualizar_Fecha;

REVERT;
GO

USE bd_citas_diresa;
GO

EXECUTE AS USER = 'usuario_consultor';

SELECT
    HAS_PERMS_BY_NAME(
        'dbo.vw_Reporte_Citas_Establecimiento',
        'OBJECT',
        'SELECT'
    ) AS Puede_Consultar_Reporte_Establecimiento,

    HAS_PERMS_BY_NAME(
        'dbo.vw_Reporte_Citas_Estado',
        'OBJECT',
        'SELECT'
    ) AS Puede_Consultar_Reporte_Estado,

    HAS_PERMS_BY_NAME(
        'dbo.vw_Reporte_Citas_Medico',
        'OBJECT',
        'SELECT'
    ) AS Puede_Consultar_Reporte_Medico,

    HAS_PERMS_BY_NAME(
        'dbo.PACIENTE',
        'OBJECT',
        'SELECT'
    ) AS Puede_Consultar_Pacientes;

REVERT;
GO

USE bd_citas_diresa;
GO

EXECUTE AS USER = 'usuario_operador';

SELECT
    HAS_PERMS_BY_NAME('dbo.PACIENTE', 'OBJECT', 'SELECT')
        AS Puede_Consultar_Pacientes,
    HAS_PERMS_BY_NAME('dbo.PACIENTE', 'OBJECT', 'INSERT')
        AS Puede_Registrar_Pacientes,
    HAS_PERMS_BY_NAME('dbo.CITA_MEDICA', 'OBJECT', 'UPDATE')
        AS Puede_Actualizar_Citas,
    HAS_PERMS_BY_NAME('dbo.MEDICO', 'OBJECT', 'UPDATE')
        AS Puede_Actualizar_Medicos;

REVERT;
GO

USE bd_citas_diresa;
GO

EXECUTE AS USER = 'usuario_dba_admin';

SELECT
    HAS_PERMS_BY_NAME(
        DB_NAME(), 'DATABASE', 'CONTROL'
    ) AS Control_Total_Base_Datos,

    HAS_PERMS_BY_NAME(
        DB_NAME(), 'DATABASE', 'ALTER ANY ROLE'
    ) AS Puede_Administrar_Roles,

    HAS_PERMS_BY_NAME(
        DB_NAME(), 'DATABASE', 'ALTER ANY USER'
    ) AS Puede_Administrar_Usuarios;

REVERT;
GO