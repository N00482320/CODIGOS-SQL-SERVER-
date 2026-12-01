USE bd_citas_diresa;
GO

SELECT
    e.Nombre_Establecimiento,
    COUNT(c.Id_Cita) AS Total_Citas
FROM dbo.ESTABLECIMIENTO_SALUD AS e
LEFT JOIN dbo.CITA_MEDICA AS c
    ON e.Id_Establecimiento = c.Id_Establecimiento
GROUP BY e.Nombre_Establecimiento;
GO

USE bd_citas_diresa;
GO

SELECT
    m.Nombres,
    m.Apellidos,
    p.Nombres AS Paciente,
    c.Fecha_Cita,
    c.Hora_Cita
FROM dbo.CITA_MEDICA AS c
INNER JOIN dbo.MEDICO AS m
    ON c.Id_Medico = m.Id_Medico
INNER JOIN dbo.PACIENTE AS p
    ON c.Id_Paciente = p.Id_Paciente
WHERE m.Id_Medico = 1;
GO

USE bd_citas_diresa;
GO

SELECT
    p.Nombres,
    p.Apellidos,
    c.Fecha_Cita,
    m.Especialidad,
    e.Nombre_Establecimiento
FROM dbo.CITA_MEDICA AS c
INNER JOIN dbo.PACIENTE AS p
    ON c.Id_Paciente = p.Id_Paciente
INNER JOIN dbo.MEDICO AS m
    ON c.Id_Medico = m.Id_Medico
INNER JOIN dbo.ESTABLECIMIENTO_SALUD AS e
    ON c.Id_Establecimiento = e.Id_Establecimiento
WHERE p.Id_Paciente = 1;
GO

USE bd_citas_diresa;
GO

SELECT
    e.Nombre_Establecimiento,
    m.Nombres,
    m.Apellidos,
    m.Especialidad
FROM dbo.ASIGNACION_MEDICO AS a
INNER JOIN dbo.MEDICO AS m
    ON a.Id_Medico = m.Id_Medico
INNER JOIN dbo.ESTABLECIMIENTO_SALUD AS e
    ON a.Id_Establecimiento = e.Id_Establecimiento;
GO