#  1) What is the product name(s) of the most expensive products? HINT: Find
# the max price in a subquery and then use that value to find products whose
# price equals that value.
SELECT 
	ProductName,
    UnitPrice
FROM 
	products
WHERE 
	UnitPrice =(SELECT 
					MAX(UnitPrice)
				FROM
					products);
SELECT
	ProductName,
	MAX(UnitPrice)
FROM
	products; 
    # NOTE: This query would give us an error because we are SELECTING multiple rows
    # by using ProductName, meanwhile MAX(UnitPrice) only returns one row. As a result, we
    # have to use the nested query above in order to get the expensive item

# 2) What is the order id, shipping name and shipping address of all orders
# shipped via "Federal Shipping"? HINT: Find the shipper id of "Federal
# Shipping" in a subquery and then use that value to find the orders that
# used that shipper.
SELECT 
	OrderID,
    ShipName,
    ShipAddress,
    ShipVia
FROM 
	orders
WHERE
	ShipVia = (SELECT 
						ShipperID
					FROM
						shippers
					WHERE 
						ShipperID = 3);

# 3)  What are the order ids of the orders that ordered "Sasquatch Ale"? HINT:
# Find the product id of "Sasquatch Ale" in a subquery and then use that
# value to find the matching orders from the `order details` table. Because
# the `order details` table has a space in its name, you will need to surround
# it with back ticks in the FROM clause.
SELECT 
	OrderID 
FROM 
	northwind.`order details`
WHERE
	ProductID =(SELECT
					ProductID
				FROM
					products
				WHERE
					ProductID = 34);
                    
# 4) What is the name of the employee that sold order 10266?
SELECT 
	EmployeeID,
    FirstName
FROM 
	employees
WHERE
	EmployeeID =(SELECT
					EmployeeID # NOTE: Remember to select the columns we are looking for, I made the mistake of selecting orderID
				FROM
					orders
				WHERE
					OrderID = 10266);

# 5) What is the name of the customer that bought order 10266?
SELECT
	ContactName,
    CustomerID
FROM
	customers
WHERE
	CustomerID = (SELECT
					CustomerID
					FROM
						orders
					WHERE
						OrderID = 10266);

	