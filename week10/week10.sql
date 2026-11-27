1) Shows the customer locations.

CREATE VİEW view_customer_locations AS
SELECT CustomerNam, Coutry FROM Customeres;


SELECT * FROM 	view_customer_locations;

2) Total quantity ordered for each product.

CREATE VİEW 	view_product_sales AS
SELECT P.ProductName,
	SUM(OD.Quantity AS TotalQuantity)
FROM OrderDetails OD
JOIN Products P ON OD.ProductId = P.ProductID
group by P.ProductName;

SELECT * FROM view_product_sales;
WHERE TotalQuantity < 159;

3) Countries With the Most Customers.

CREATE VIEW view_customer_country_count AS
SELECT
	Country,
    COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country
    
    
SELECT * FROM view_customer_country_count;



4) Orders with Shipper Information.
CREATE VIEW view_order_shipper AS

SELECT
	O.OrderID,
    O.OrderDate,
    C.CustomerName,
    S.ShipperName
FROM Orders O
JOIN Customers C ON O.CustomerId = C.CustomerId
JOIN Shippers S ON O.ShipperId = S.ShipperID;
SELECT ShipperName, COUNT(*) AS OrderCount
FROM view_order_shipper
GROUP BY ShipperName
ORDER BY OrderCount DESC;

SELECT * FROM view_order_shipper;