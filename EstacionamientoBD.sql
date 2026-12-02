
--Creacion de la base de datos 
CREATE DATABASE EstacionamientoDB;
GO
USE EstacionamientoDB;
GO

-- Tabla 1: Tarifas por tipo de vehículo
CREATE TABLE Tarifas (
    TarifaId INT IDENTITY(1,1) PRIMARY KEY,
    TipoVehiculo VARCHAR(50) NOT NULL,
    PrecioHora DECIMAL(10,2) NOT NULL
);

-- Tabla 2: Usuarios con monedero recargable en la app
CREATE TABLE UsuariosApp (
    UsuarioId INT IDENTITY(1,1) PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    PlacaVinculada VARCHAR(15) NOT NULL UNIQUE,
    SaldoApp DECIMAL(10,2) NOT NULL DEFAULT 0.00
);

-- Tabla 3: Tickets de estacionamiento (relacionada con Tarifas y UsuariosApp)
CREATE TABLE TicketsEstacionamiento (
    TicketId INT IDENTITY(1,1) PRIMARY KEY,
    Placa VARCHAR(15) NOT NULL,
    TarifaId INT NOT NULL,
    UsuarioId INT NULL, -- NULL siempre y cuando el pago sea en efectivo
    FechaEntrada DATETIME NOT NULL DEFAULT GETDATE(),
    FechaSalida DATETIME NULL,
    MetodoPago VARCHAR(30) NULL, -- Solo puede ser 'Efectivo' | 'AppRecargable'
    MontoPagado DECIMAL(10,2) NULL,
    Estado VARCHAR(20) NOT NULL DEFAULT 'Activo', -- Solo puede ser 'Activo' | 'Pagado'
    CONSTRAINT FK_Tickets_Tarifas FOREIGN KEY (TarifaId) REFERENCES Tarifas(TarifaId),
    CONSTRAINT FK_Tickets_Usuarios FOREIGN KEY (UsuarioId) REFERENCES UsuariosApp(UsuarioId)
);

-- Datos de prueba para la apliacion
INSERT INTO Tarifas (TipoVehiculo, PrecioHora) VALUES 
('Automovil', 20.00),
('Motocicleta', 10.00),
('CamionetaCarga', 35.00);

INSERT INTO UsuariosApp (Nombre, PlacaVinculada, SaldoApp) VALUES 
('Carlos Méndez', 'PUE-101-A', 150.00),
('Ana Torres', 'PUE-202-B', 5.00); -- Saldo bajo para probar rechazo y recarga

INSERT INTO TicketsEstacionamiento (Placa, TarifaId, UsuarioId, FechaEntrada, Estado) VALUES
('PUE-101-A', 1, 1, DATEADD(HOUR, -2, GETDATE()), 'Activo'),
('PUE-999-Z', 2, NULL, DATEADD(HOUR, -1, GETDATE()), 'Activo');
GO
Select * from UsuariosAPP
Select * from Tarifas
Select * from TicketsEstacionamiento