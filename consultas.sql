--Ejercicio 1

SELECT *
FROM Customers
ORDER BY CompanyName ASC;
GO

--Ejercicio 2

SELECT *
FROM Customers
WHERE ContactName LIKE 'S%';
GO

--Ejercicio 3

SELECT *
FROM Products
WHERE UnitPrice > 50;
GO

--Ejercicio 4

SELECT COUNT(ProductID) AS TotalDiscontinuados
FROM Products
WHERE Discontinued = 1;
GO

--Ejercicio 5

SELECT MAX(UnitPrice) AS PrecioMaximo
FROM Products;
GO

--Ejercicio 6

SELECT ProductName, UnitPrice
FROM Products
WHERE UnitPrice = (
    SELECT MAX(UnitPrice)
    FROM Products
);
GO

--Ejercicio 7

SELECT
    P.ProductName,
    C.CategoryName
FROM
    Products AS P
INNER JOIN
    Categories AS C
ON
    P.CategoryID = C.CategoryID;
GO

--Ejercicio 8

SELECT
    C.CompanyName,
    C.ContactName,
    C.CustomerID,
    O.*
FROM
    Customers AS C
LEFT JOIN
    Orders AS O
ON
    C.CustomerID = O.CustomerID;
GO

--Ejercicio 9

SELECT
    CustomerID,
    COUNT(OrderID) AS TotalOrdenes
FROM
    Orders
GROUP BY
    CustomerID
ORDER BY
    TotalOrdenes DESC;
GO

--Ejercicio 10

SELECT
    SupplierID,
    COUNT(ProductID) AS TotalProductosSuministrados
FROM
    Products
GROUP BY
    SupplierID
HAVING
    COUNT(ProductID) > 3
ORDER BY
    TotalProductosSuministrados DESC;
GO

--Ejercicio 11

CREATE PROCEDURE GetCustomersByCountry
    @Country NVARCHAR(15) 
AS
BEGIN
    SELECT
        CustomerID,
        CompanyName,
        ContactName,
        Country
    FROM
        Customers
    WHERE
        Country = @Country
    ORDER BY
        CompanyName;
END
GO