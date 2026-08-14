
CREATE DATABASE CLINICA_NEWAGE
go
use CLINICA_NEWAGE
set dateformat DMY
go
-- Tabla Paciente
CREATE TABLE Paciente (
    PacienteID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    FechaNacimiento DATE,
    Genero CHAR(1),
    ObraSocial NVARCHAR(100),
    Email NVARCHAR(100),
    Telefono NVARCHAR(30)
);
go
-- Tabla Profesional
CREATE TABLE Profesional (
    ProfesionalID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    Especialidad NVARCHAR(100),
    Matricula NVARCHAR(20),
    Honorarios DECIMAL(10,2),
    Activo BIT
);
go
-- Tabla Turno
CREATE TABLE Turno (
    TurnoID INT IDENTITY(1,1) PRIMARY KEY,
    FechaHora DATETIME,
    PacienteID INT FOREIGN KEY REFERENCES Paciente(PacienteID),
    ProfesionalID INT FOREIGN KEY REFERENCES Profesional(ProfesionalID),
    Estado NVARCHAR(20) CHECK (Estado IN ('Agendado', 'Cancelado', 'Realizado'))
);
Go

-- Tabla Consulta
CREATE TABLE Consulta (
    ConsultaID INT IDENTITY(1,1) PRIMARY KEY,
    TurnoID INT FOREIGN KEY REFERENCES Turno(TurnoID),
    Diagnostico NVARCHAR(255),
    Recomendaciones NVARCHAR(255),
    Receta TEXT,
    Fecha DATE
);
Go

-- Tabla Producto
CREATE TABLE Producto (
    ProductoID INT IDENTITY(1,1) PRIMARY KEY,
    Nombre NVARCHAR(100),
    Tipo NVARCHAR(50) CHECK (Tipo IN ('Farmac utico', 'Natural', 'Suplemento')),
    Stock INT,
    Precio DECIMAL(10,2),
    Activo BIT
);
Go

-- Tabla Venta
CREATE TABLE Venta (
    VentaID INT IDENTITY(1,1) PRIMARY KEY,
    FechaVenta DATE,
    PacienteID INT FOREIGN KEY REFERENCES Paciente(PacienteID),
    Total DECIMAL(10,2)
);
go
-- Tabla DetalleVenta
CREATE TABLE DetalleVenta (
    DetalleID INT IDENTITY(1,1) PRIMARY KEY,
    VentaID INT FOREIGN KEY REFERENCES Venta(VentaID),
    ProductoID INT FOREIGN KEY REFERENCES Producto(ProductoID),
    Cantidad INT,
    PrecioUnitario DECIMAL(10,2)
);
Go





-- Tabla TerapiasAlternativas
CREATE TABLE TerapiasAlternativas (
    TerapiaID INT IDENTITY(1,1) PRIMARY KEY,
    TipoTerapia NVARCHAR(50),
    Nombre NVARCHAR(100),
    Descripcion TEXT,
    Costo DECIMAL(10,2)
);
go
-- Tabla TerapiasAlternasAplicadas
CREATE TABLE TerapiasAlternasAplicadas (
    TerapiaAplicadaID INT IDENTITY(1,1) PRIMARY KEY,
    TerapiaID INT FOREIGN KEY REFERENCES TerapiasAlternativas(TerapiaID),
    PacienteID INT FOREIGN KEY REFERENCES Paciente(PacienteID),
    ProfesionalID INT FOREIGN KEY REFERENCES Profesional(ProfesionalID),
    FechaInicio DATE,
    Frecuencia NVARCHAR(30),
    DescripcionTratamientoEspecifico TEXT,
    Costo DECIMAL(10,2)
);
go

CREATE TABLE AuditoriaTurnosCancelados (
    AuditoriaID INT IDENTITY(1,1) PRIMARY KEY,
    TurnoID INT NOT NULL,
    PacienteID INT,
    ProfesionalID INT,
    FechaIntento DATETIME DEFAULT GETDATE(),
    UsuarioSistema NVARCHAR(100) DEFAULT SYSTEM_USER,
    Motivo NVARCHAR(255)
);
Go


