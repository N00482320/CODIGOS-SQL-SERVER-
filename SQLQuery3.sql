
USE bd_citas_diresa;
GO

-- ==========================================
-- 1. INSERTAR ESTABLECIMIENTOS
-- ==========================================

INSERT INTO ESTABLECIMIENTO_SALUD
(Nombre_Establecimiento, Tipo_Establecimiento,
 Direccion, Distrito, Provincia, Estado)
VALUES
('Centro de Salud Trujillo','Centro de Salud',
 'Av. España 123','Trujillo','Trujillo','Activo'),

('Hospital Regional Docente','Hospital',
 'Av. Mansiche 123','Trujillo','Trujillo','Activo');
GO

-- ==========================================
-- 2. INSERTAR PACIENTES
-- ==========================================

INSERT INTO PACIENTE
(DNI, Nombres, Apellidos, Fecha_Nacimiento,
 Sexo, Telefono, Direccion)
VALUES
('40123456','Ana','Torres Ruiz','1995-04-12',
 'F','987654321','Jr. Pizarro 456'),

('40234567','Luis','Mendoza Castro','1988-09-20',
 'M','976543210','Av. Larco 789'),

('40345678','Maria','Rojas Vega','2000-01-15',
 'F','965432109','Calle Bolívar 321');
GO

-- ==========================================
-- 3. INSERTAR MEDICOS
-- ==========================================

INSERT INTO MEDICO
(DNI, Nombres, Apellidos, CMP, Especialidad, Estado)
VALUES
('30123456','Carlos','Pérez Salas','45892',
 'Medicina General','Activo'),

('30234567','Lucía','Gómez Díaz','45893',
 'Pediatría','Activo');
GO

-- ==========================================
-- 4. INSERTAR ASIGNACIONES MEDICAS
-- ==========================================

INSERT INTO ASIGNACION_MEDICO
(Id_Medico, Id_Establecimiento, Fecha_Inicio,
 Fecha_Fin, Estado)
VALUES
(1,1,'2026-01-05',NULL,'Vigente'),

(2,2,'2026-01-05',NULL,'Vigente');
GO

-- ==========================================
-- 5. INSERTAR CITAS MEDICAS
-- ==========================================

INSERT INTO CITA_MEDICA
(Id_Paciente, Id_Medico, Id_Establecimiento,
 Fecha_Cita, Hora_Cita, Motivo_Consulta, Estado_Cita)
VALUES
(1,1,1,'2026-11-20','09:00:00',
 'Control general','Programada'),

(2,1,1,'2026-11-20','10:00:00',
 'Dolor de cabeza','Programada'),

(3,2,2,'2026-11-21','11:30:00',
 'Control pediátrico','Programada');
GO

-- ==========================================
-- 6. VERIFICAR LOS REGISTROS INSERTADOS
-- ==========================================

SELECT * FROM ESTABLECIMIENTO_SALUD;
SELECT * FROM PACIENTE;
SELECT * FROM MEDICO;
SELECT * FROM ASIGNACION_MEDICO;
SELECT * FROM CITA_MEDICA;
GO
