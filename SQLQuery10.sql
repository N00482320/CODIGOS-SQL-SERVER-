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
    name AS Nombre,
    type_desc AS Tipo
FROM sys.database_principals
WHERE type IN ('S', 'U', 'R')
ORDER BY type_desc, name;
GO

USE bd_citas_diresa;
GO

SELECT
    name AS Usuario,
    type_desc AS Tipo
FROM sys.database_principals
WHERE type IN ('S', 'U')
ORDER BY name;
GO