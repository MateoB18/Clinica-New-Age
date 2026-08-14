USE CLINICA_NEWAGE;
set dateformat DMY;
GO

-- ==========================================
-- SECCIÓN 1: ÍNDICES
-- ==========================================

--Paciente
create index idx_Paciente_Email on Paciente(Email);
create index idx_Paciente_Nombre on Paciente(Nombre);

--Profesional
create index idx_Profesional_Especialidad on Profesional(Especialidad);
create index idx_Profesional_Matricula on Profesional(Matricula);

--Turno
create index idx_Turno_Fecha on Turno(FechaHora);
create index idx_Turno_PacienteID on Turno(PacienteID);
create index idx_Turno_ProfesionalID on Turno(ProfesionalID);
create index idx_Turno_Estado on Turno(Estado);

--Consulta
create index idx_Consulta_TurnoID on Consulta(TurnoID);
create index idx_Consulta_Fecha on Consulta(Fecha);
create index idx_Consulta_Diagnostico on Consulta(Diagnostico);

--Producto
create index idx_Producto_Nombre on Producto(Nombre);
create index idx_Producto_Tipo on Producto(Tipo);

--Venta
create index idx_Venta_FechaVenta on Venta(FechaVenta);
create index idx_Venta_PacienteID on Venta(PacienteID);

--DetalleVenta
create index idx_DetalleVenta_VentaID on DetalleVenta(VentaID);
create index idx_DetalleVenta_ProductoID on DetalleVenta(ProductoID);

--TerapiasAlternativas
create index idx_TerapiasAlternativas_TipoTerapia on TerapiasAlternativas(TipoTerapia);
create index idx_TerapiasAlternativas_Nombre on TerapiasAlternativas(Nombre);

--TerapiasAplicadas
create index idx_TerapiasAplicadas_PacienteID on TerapiasAlternasAplicadas(PacienteID);
create index idx_TerapiasAplicadas_ProfesionalID on TerapiasAlternasAplicadas(ProfesionalID);
create index idx_TerapiasAplicadas_TerapiaID on TerapiasAlternasAplicadas(TerapiaID);
create index idx_TerapiasAplicadas_FechaInicio on TerapiasAlternasAplicadas(FechaInicio);

--AuditoriaTurmosCancelados
create index idx_AuditoriaTurnosCancelados_TurnoID on AuditoriaTurnosCancelados(TurnoID);
create index idx_AuditoriaTurnosCancelados_FechaIntento on AuditoriaTurnosCancelados(FechaIntento);
create index idx_AuditoriaTurnosCancelados_UsuarioSistema on AuditoriaTurnosCancelados(UsuarioSistema);


-- ==========================================
-- SECCIÓN 2: CARGA DE DATOS
-- ==========================================

--Paciente
insert into Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) values ('Mateo Bragunde', '18/10/2004', 'M', 'Medica Sana', 'mateobragunde@gmail.com', '099559968');
insert into Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) values ('Bruno Diaz', '11/08/1992', 'M', 'Medica Max', 'brunodiaz5@gmail.com', '099259748');
insert into Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) values ('Laura Pérez', '23/03/1988', 'F', 'Salud Total', 'lauraperez@gmail.com', '099784512');
insert into Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) values ('Clark Kent', '10/01/1975', 'M', 'Medica Max', 'ck@gmail.com', '098563245');
insert into Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) values ('Ana Gómez', '05/05/1995', 'F', 'Vida Salud', 'anagomez@gmail.com', '099888777');
insert into Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) values ('Barry Allen', '02/09/1985', 'M', 'Integral Plus', 'barryallen@gmail.com', '099654321');
insert into Paciente (Nombre, FechaNacimiento, Genero, ObraSocial, Email, Telefono) values ('Sofía López', '14/07/1999', 'F', 'Medica Sana', 'sofialopez@gmail.com', '098745632');


--Profesional
insert into Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) values ('Gregory House', 'Cardiologia', 'GRH0001', 2000.45, 1);
insert into Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) values ('James Ray', 'Kinesiologia', 'JAR0002', 1450.66, 0);
insert into Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) values ('Ana Torres', 'Fisioterapia', 'ANT0003', 1300.00, 1);
insert into Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) values ('María López', 'Nutrición', 'MAL0004', 1600.00, 1);
insert into Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) values ('Clark Hudson', 'Cardiologia', 'CLH0005', 2500.00, 1);
insert into Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) values ('Laura Díaz', 'Kinesiologia', 'LAD0006', 1300.00, 1);
insert into Profesional (Nombre, Especialidad, Matricula, Honorarios, Activo) values ('Santiago Vega', 'Nutrición', 'SAV0007', 1900.00, 1);

--Producto
insert into Producto (Nombre, Tipo, Stock, Precio, Activo) values ('Perifar', 'Farmac utico', 355, 120.00, 1);
insert into Producto (Nombre, Tipo, Stock, Precio, Activo) values ('Zolben', 'Farmac utico', 288, 110.00, 1);
insert into Producto (Nombre, Tipo, Stock, Precio, Activo) values ('Omeprazol', 'Farmac utico', 500, 95.00, 1);
insert into Producto (Nombre, Tipo, Stock, Precio, Activo) values ('Colágeno Natural', 'Natural', 180, 250.00, 1);
insert into Producto (Nombre, Tipo, Stock, Precio, Activo) values ('Aceite de Lavanda', 'Natural', 220, 300.00, 1);
insert into Producto (Nombre, Tipo, Stock, Precio, Activo) values ('Proteína Whey', 'Suplemento', 150, 950.00, 1);
insert into Producto (Nombre, Tipo, Stock, Precio, Activo) values ('Vitaminas Max', 'Suplemento', 200, 850.00, 1);

--Turno
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('06/11/2025 10:30', 1, 1, 'Agendado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('06/11/2025 12:30', 2, 2, 'Agendado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('08/11/2025 09:00', 3, 3, 'Agendado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('08/11/2025 11:00', 4, 4, 'Realizado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('10/11/2025 15:00', 5, 5, 'Realizado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('12/11/2025 17:00', 6, 1, 'Cancelado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('14/11/2024 09:30', 7, 2, 'Realizado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('20/11/2024 11:00', 3, 3, 'Cancelado');
insert into Turno (FechaHora, PacienteID, ProfesionalID, Estado) values ('22/11/2025 16:00', 2, 4, 'Agendado');

--Consulta
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (1, 'Dolor de pecho leve', 'Evitar esfuerzos físicos, control en 1 semana', 'Ibuprofeno 400mg cada 8 horas', '06/11/2025');
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (2, 'Dolor abdominal moderado', 'Evitar esfuerzos físicos y contracciones, control en 2 días', 'Mantener reposo y perifar si es necesario', '06/11/2025');
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (3, 'Dolor lumbar leve', 'Realizar ejercicios suaves y aplicar calor local', 'Paracetamol 500mg si dolor', '08/11/2025');
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (4, 'Estrés y ansiedad generalizada', 'Practicar respiración y ejercicios de relajación', 'Diazepam 5mg cada 12 horas', '08/11/2025');
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (5, 'Fatiga y angustia leve', 'Descanso, caminatas y buena alimentación', 'Complejo B una vez al día', '10/11/2025');
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (7, 'Control de fisioterapia', 'Continuar ejercicios posturales y estiramientos', 'N/A', '14/11/2024');
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (8, 'Dolor muscular y estrés laboral', 'Masajes descontracturantes y descanso activo', 'N/A', '20/11/2024');
insert into Consulta (TurnoID, Diagnostico, Recomendaciones, Receta, Fecha) values (9, 'Stress post laboral', 'Realizar técnicas de mindfulness y descanso activo', 'N/A', '22/11/2025');
																						
--Venta
insert into Venta (FechaVenta, PacienteID, Total) values ('06/11/2025', 1, 230.50);
insert into Venta (FechaVenta, PacienteID, Total) values ('06/11/2025', 2, 180.00);
insert into Venta (FechaVenta, PacienteID, Total) values ('08/11/2025', 3, 190.00);
insert into Venta (FechaVenta, PacienteID, Total) values ('08/11/2025', 4, 345.00);
insert into Venta (FechaVenta, PacienteID, Total) values ('09/11/2025', 5, 1250.00);
insert into Venta (FechaVenta, PacienteID, Total) values ('10/11/2025', 6, 850.00);
insert into Venta (FechaVenta, PacienteID, Total) values ('12/11/2025', 7, 275.00);
insert into Venta (FechaVenta, PacienteID, Total) values ('15/11/2024', 3, 680.00);
insert into Venta (FechaVenta, PacienteID, Total) values ('16/11/2024', 2, 950.00);

--DetalleVenta
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (1, 1, 2, 120.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (2, 2, 1, 110.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (3, 3, 2, 95.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (4, 4, 1, 250.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (5, 4, 10, 250.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (5, 6, 3, 950.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (6, 7, 2, 850.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (7, 5, 5, 300.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (8, 1, 4, 120.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (9, 6, 5, 950.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (2, 1, 40, 120.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (2, 3, 10, 95.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (3, 4, 20, 250.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (3, 5, 5, 300.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (4, 6, 4, 950.00);
insert into DetalleVenta (VentaID, ProductoID, Cantidad, PrecioUnitario) values (4, 7, 3, 850.00);


--TerapiasAlternativas
insert into TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo) values ('Reiki', 'Reiki Energético', 'Sesión de armonización energética', 600.00);
insert into TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo) values ('Masajes', 'Masaje Descontracturante', 'Terapia manual para aliviar tensión muscular', 850.00);
insert into TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo) values ('Meditación', 'Meditación Guiada', 'Sesión de respiración y relajación profunda', 500.00);
insert into TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo) values ('Aromaterapia', 'Terapia con aceites esenciales', 'Uso de aceites esenciales para reducir estrés y ansiedad', 700.00);
insert into TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo) values ('Acupuntura', 'Sesión de Acupuntura Tradicional', 'Estimulación de puntos energéticos con agujas finas', 900.00);
insert into TerapiasAlternativas (TipoTerapia, Nombre, Descripcion, Costo) values ('Reflexología', 'Reflexología Podal', 'Masaje en puntos reflejos del pie para equilibrar el cuerpo', 650.00);

--TerapiasAplicadas
insert into TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) values (1, 1, 1, '06/11/2025', 'Semanal', 'Reiki enfocado en relajación y equilibrio energético', 600.00);
insert into TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) values (2, 2, 2, '07/11/2025', 'Cada 3 días', 'Masajes descontracturantes para aliviar tensión lumbar', 850.00);
insert into TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) values (3, 3, 3, '08/11/2025', 'Semanal', 'Meditación guiada enfocada en respiración y concentración', 500.00);
insert into TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) values (4, 4, 4, '09/11/2025', 'Cada 15 días', 'Aromaterapia para reducción de estrés y mejor descanso', 700.00);
insert into TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) values (5, 5, 5, '10/11/2025', 'Semanal', 'Sesiones de acupuntura para manejo de ansiedad', 900.00);
insert into TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) values (6, 6, 1, '12/11/2025', 'Mensual', 'Reflexología podal para estimular puntos energéticos', 650.00);
insert into TerapiasAlternasAplicadas (TerapiaID, PacienteID, ProfesionalID, FechaInicio, Frecuencia, DescripcionTratamientoEspecifico, Costo) values (1, 7, 2, '14/11/2024', 'Semanal', 'Reiki para reducción de estrés y mejora del sueño', 600.00);

--AuditoriaTurnosCancelados
insert into AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, UsuarioSistema, Motivo) values (1, 1, 1, 'Bruno Diaz', 'Paciente informó que no podrá asistir por motivos personales.');
insert into AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, Motivo) values (2, 2, 2, 'Profesional reprogramó la consulta por inconvenientes de agenda.');
insert into AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, UsuarioSistema, Motivo) values (3, 3, 3, 'Laura Pérez', 'Paciente canceló por motivos laborales.');
insert into AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, Motivo) values (4, 4, 4, 'Profesional reprogramó la cita por actividad externa.');
insert into AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, UsuarioSistema, Motivo) values (6, 6, 1, 'AdminSistema', 'Turno cancelado por duplicado.');
insert into AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, Motivo) values (8, 3, 3, 'Paciente no asistió al turno y fue marcado como cancelado automáticamente.');
insert into AuditoriaTurnosCancelados (TurnoID, PacienteID, ProfesionalID, UsuarioSistema, Motivo) values (9, 2, 4, 'SoporteSistema', 'Cancelación solicitada por el paciente por razones médicas.');
