SELECT st.StoreName,SUM(s.TotalAmount) AS TotalRevenue
FROM Stores st
JOIN Sales s ON st.StoreID = s.StoreID
WHERE s.SaleDate >= '2025-07-01' AND s.SaleDate <= '2025-09-30'
GROUP BY st.StoreName
ORDER BY TotalRevenue DESC
LIMIT 3;

SELECT p.ProductID,bp.ProductName, SUM(sd.Quantity * sd.UnitPrice) AS ProductRevenue,
	(SUM(sd.Quantity * sd.UnitPrice) * 100.0 / (
            SELECT SUM(sd2.Quantity * sd2.UnitPrice)
            FROM Sales s2
            JOIN SalesDetails sd2 ON s2.SaleID = sd2.SaleID
            WHERE s2.StoreID = 5
				AND s2.SaleDate >= '2024-01-01'
				AND s2.SaleDate <= '2024-12-31'
			)
		) AS ContributionPercent
FROM Products p
JOIN SalesDetails sd ON p.ProductID = sd.ProductID
JOIN Sales s ON s.SaleID = sd.SaleID
WHERE s.StoreID = 5
	AND s.SaleDate >= '2024-01-01'
	AND s.SaleDate <= '2024-12-31'
GROUP BY p.ProductID;

SELECT c.CustomerID, c.CustomerName, COUNT(s.SaleID) AS TotalOrders,vSUM(s.TotalAmount) AS TotalSpending
FROM Customers c
JOIN Sales s ON c.CustomerID = s.CustomerID
WHERE s.SaleDate >= '2024-01-01'
	AND s.SaleDate <= '2024-12-31'
GROUP BY c.CustomerID
HAVING SUM(s.TotalAmount) > 10000
ORDER BY TotalSpending DESC;

