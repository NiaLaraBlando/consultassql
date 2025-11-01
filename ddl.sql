-- Ejercicio 1
CREATE DATABASE MiPrimerBD;
GO

--Ejercicio 2

--a
CREATE TABLE Cuentas(
	ID INT IDENTITY(1, 1) NOT NULL PRIMARY KEY,
	Descripción VARCHAR(50) NOT NULL,
	Saldo DECIMAL(18, 2) NOT NULL
);
GO

--b
USE MiPrimerBD; 
GO
CREATE TABLE Transacciones (
    ID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    CuentaID INT NOT NULL,                     
    Monto DECIMAL(18, 2) NOT NULL,
    Fecha DATETIME NOT NULL,
    DescripcionMotivo VARCHAR(100),            
    
    CONSTRAINT FK_Transacciones_Cuentas FOREIGN KEY (CuentaID) REFERENCES Cuentas (ID)
);
GO

--Ejercicio 3

ALTER TABLE Cuentas
ADD Nombre VARCHAR(50);
GO

--Ejercicio 4

ALTER TABLE Cuentas
ALTER COLUMN Descripción VARCHAR(70) NOT NULL;
ALTER TABLE Cuentas
ALTER COLUMN Nombre VARCHAR(70) NOT NULL;
GO

--Ejercicio 5

ALTER TABLE Transacciones
DROP COLUMN DescripcionMotivo;
GO
