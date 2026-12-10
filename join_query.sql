/* Q1: List the product id, product name, unit price and category name of all products.
Order by category name and within that, by product name. */
SELECT ProductID, ProductName, UnitPrice, CategoryName
FROM products INNER JOIN categories
ON products.CategoryID = categories.CategoryID
ORDER BY CategoryName AND ProductName;

/* Q2: List the product id, product name, unit price and supplier name of all products
that cost more than $75. Order by product name. */
SELECT ProductID, ProductName, UnitPrice, CompanyName AS SupplierName
FROM products INNER JOIN suppliers
ON products.SupplierID = suppliers.SupplierID
WHERE UnitPrice > 75
ORDER BY ProductName;

/* Q3: List the product id, product name, unit price, category name, and supplier name
of every product. Order by product name. */
SELECT ProductID, ProductName, UnitPrice, CategoryName, CompanyName AS SupplierName
FROM products INNER JOIN categories
ON products.CategoryID = categories.CategoryID
INNER JOIN suppliers
ON products.SupplierID = suppliers.SupplierID
ORDER BY ProductName;

/* Q4: What is the product name(s) and categories of the most expensive products?
HINT: Find the max price in a subquery and then use that in your more complex
query that joins products with categories. */
SELECT ProductName, CategoryName
FROM products INNER JOIN categories
ON products.CategoryID = categories.CategoryID
WHERE UnitPrice = (SELECT max(UnitPrice) as MaxUnitPrice FROM products);

/* Q5: List the order id, ship name, ship address, and shipping company name of every
order that shipped to Germany. */
SELECT orders.OrderID, orders.ShipName, orders.ShipAddress, shippers.CompanyName
FROM orders INNER JOIN shippers
ON orders.ShipVia = shippers.ShipperID
WHERE ShipCountry = '%Germany%';

/* Q6: List the order id, order date, ship name, ship address of all orders that ordered
"Sasquatch Ale" */
SELECT orders.OrderID, orders.OrderDate, orders.ShipName, orders.ShipAddress
FROM orders JOIN `order details`
ON orders.OrderID = `order details`.OrderID
JOIN products
ON `order details`.ProductID = products.ProductID
WHERE ProductName LIKE '%Sasquatch Ale%';