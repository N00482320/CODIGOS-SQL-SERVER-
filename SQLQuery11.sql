SELECT
    st.text AS Codigo_Ejecutado
FROM sys.dm_exec_query_stats qs
CROSS APPLY sys.dm_exec_sql_text(qs.sql_handle) st
WHERE st.text LIKE '%CREATE USER%'
   OR st.text LIKE '%ALTER ROLE%'
ORDER BY qs.last_execution_time DESC;


SELECT
    name,
    type_desc,
    create_date
FROM sys.database_principals
WHERE name NOT IN (
    'dbo',
    'guest',
    'INFORMATION_SCHEMA',
    'sys',
    'public'
)
ORDER BY create_date DESC;

SELECT
    name AS Base_Datos,
    containment_desc AS Tipo_Contencion
FROM sys.databases
WHERE name = 'bd_citas_diresa';
GO

SELECT
    name AS Login,
    type_desc AS Tipo,
    is_disabled AS Deshabilitado
FROM sys.server_principals
WHERE type IN ('S', 'U')
ORDER BY name;
GO

SELECT
    SERVERPROPERTY('IsIntegratedSecurityOnly')
    AS Solo_Autenticacion_Windows;
GO