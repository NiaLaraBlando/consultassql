--Ejercicio 1

INSERT INTO Cuentas (Descripción, Saldo, Nombre)
VALUES ('Cuenta de ahorros principal', 15000.00, 'Ahorros');
GO

INSERT INTO Cuentas (Descripción, Saldo, Nombre)
VALUES ('Cuenta corriente de gastos diarios', 500.50, 'Diaria');
GO

INSERT INTO Cuentas (Descripción, Saldo, Nombre)
VALUES ('Fondo para vacaciones', 2500.75, 'Vacaciones');
GO

--Ejercicio 2

UPDATE Cuentas
SET Descripción = 'Cuenta de ahorros principal actualizada'
WHERE ID = 1;
GO

--Ejercicio 3
DELETE FROM Cuentas
WHERE ID = 3;
GO