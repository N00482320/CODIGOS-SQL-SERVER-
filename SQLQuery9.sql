USE bd_citas_diresa;
GO

-- Permitir consultar únicamente los reportes creados

GRANT SELECT ON dbo.vw_Reporte_Citas_Establecimiento
TO rol_consultor_reportes;

GRANT SELECT ON dbo.vw_Reporte_Citas_Estado
TO rol_consultor_reportes;

GRANT SELECT ON dbo.vw_Reporte_Citas_Medico
TO rol_consultor_reportes;
GO

USE bd_citas_diresa;
GO

SELECT
    USER_NAME(grantee_principal_id) AS Rol,
    OBJECT_NAME(major_id) AS Objeto,
    permission_name AS Permiso
FROM sys.database_permissions
WHERE USER_NAME(grantee_principal_id) = 'rol_consultor_reportes';
GO