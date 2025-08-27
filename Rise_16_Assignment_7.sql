USE AdventureWorks2012

--# WHERE CLAUSE :-
--1) Return the FirstName and LastName columns from Person.Person where the FirstName column is equal to “Mark”
SELECT firstname, lastname
FROM Person.person
where firstname = 'mark'

--2) Find the top 100 rows from Production.Product where the ListPrice is not equal to 0.00
SELECT top 100 *
FROM Production.Product
WHERE ListPrice <> 0

--3) Return all rows and columns from the view HumanResources.vEmployee where the 
--employee’s last name starts with a letter less than “D”
SELECT * FROM HumanResources.vEmployee
WHERE LastName like '[a-c]%' 

--4) Return all rows and columns from Person.StateProvince where the CountryRegionCode 
--column is equal to “CA”
SELECT * FROM Person.StateProvince
WHERE CountryRegionCode = 'CA'

--5) Return the FirstName and LastName columns from the view Sales.vIndividualCustomer
--where the LastName is equal to “Smith”. Give the column alias “Customer First Name” and
--“Customer Last Name” to the FirstName and LastName columns respectively.
SELECT FirstName AS Cutomer_First_Name, LastName AS Customer_Last_Name
FROM Sales.vIndividualCustomer
WHERE LastName = 'Smith'

--6) Using the Sales.vIndividualCustomer view, find all customers with a CountryRegionName 
--equal to “Australia” or all customers who have a PhoneNumberType equal to “Cell” and 
--an EmailPromotion column value equal to 0.
SELECT *
FROM Sales.vIndividualCustomer
WHERE CountryRegionName = 'Australia' OR (PhoneNumberType = 'cell' AND EmailPromotion = 0)


--7)Find all employees from the view HumanResources.vEmployeeDepartment who have a 
--Department column value in the list of: “Executive”, “Tool Design”, and “Engineering”. 
--Complete this query twice – once using the IN operator in the WHERE clause and 
--a second time using multiple OR operators. 
SELECT * FROM HumanResources.vEmployeeDepartment
WHERE Department IN ('Executive', 'Tool Design', 'Engineering')

SELECT * FROM HumanResources.vEmployeeDepartment
WHERE Department = 'Executive' OR Department = 'Tool Design'OR Department = 'Engineering'

--8) Using HumanResources.vEmployeeDepartment, find all employees who have a StartDate 
--between July 1, 2000 and June 30, 2002. Complete this query twice – once using the 
--BETWEEN operator and then by using a combination of the “greater than or equal to” 
--and “less than or equal to” operators.
SELECT * FROM HumanResources.vEmployeeDepartment
WHERE StartDate BETWEEN '2000-07-01' AND '2002-06-30'

SELECT * FROM HumanResources.vEmployeeDepartment
WHERE StartDate <= '2002-06-30' AND StartDate >= '2000-07-01'

--9) Find all customers from the view Sales.vIndividualCustomer whose LastName starts 
--with the letter “R”. 
SELECT * FROM Sales.vIndividualCustomer
WHERE LastName LIKE 'R%'

--10) Find all customers from the view Sales.vIndividualCustomer whose LastName ends 
--with the letter “r”.
SELECT * FROM Sales.vIndividualCustomer
WHERE LastName LIKE '%r'

--11) Return all columns from the Sales.SalesOrderHeader table for all sales that 
--are associated with a sales person. That is, return all rows where the SalesPersonID 
--column does not contain a NULL value.
SELECT * FROM Sales.SalesOrderHeader
WHERE SalesPersonID IS NOT NULL

--12) Return the SalesPersonID and TotalDue columns from Sales.SalesOrderHeader for all 
--sales that do not have a NULL value in the SalesPersonID column and whose TotalDue value 
--exceeds $70,000.
SELECT SalesPersonID, TotalDue
FROM Sales.SalesOrderHeader
WHERE SalesPersonID IS NOT NULL AND TotalDue > 70000


--#Aggregate Function
--1) How many rows are in the Person.Person table? Use an aggregate function NOT “SELECT *”.
SELECT COUNT(BusinessEntityID) AS TotalNoOfRows
FROM Person.Person

--2) How many rows in the Person.Person table do not have a NULL value in the MiddleName column?
SELECT COUNT(MiddleName) AS RowsMiddleNameNotNull
FROM Person.Person
WHERE MiddleName IS NOT NULL

--3) What is the average StandardCost (located in Production.Product) for each product 
--where the StandardCost is greater than $0.00?
SELECT AVG(StandardCost) AS AvgStandardCost
FROM Production.Product
GROUP BY StandardCost
HAVING StandardCost > 0

--4) What is the average Freight amount for each sale (found in Sales.SalesOrderHeader) 
--where the sale took place in TerritoryID 4?
SELECT AVG(Freight) AS AvgFreightAmount
FROM Sales.SalesOrderHeader
WHERE TerritoryID = 4

--5) How expensive is the most expensive product, by ListPrice, in the table 
--Production.Product?
SELECT MAX(ListPrice) AS MostExpensiveProduct
FROM Production.Product

--6) Join the Production.Product table and the Production.ProductInventory table for 
--only the products that appear in both table. Use the ProductID as the joining column. 
--Production.ProductInventory contains the quantity of each product (several rows can 
--appear for each product to indicate the product appears in multiple locations). 
--Your goal is to determine how much money we would earn if we sold every product for 
--its list price for each product with a ListPrice greater than $0. That is, if you 
--summed the product of each product’s inventory by its list price, what would that 
--value be?
SELECT SUM(p1.ListPrice) AS TotInventoryValue
FROM Production.Product p1
join Production.ProductInventory p2
ON p1.ProductID = p2.ProductID
WHERE p1.ListPrice > 0

--#GROUP BY
--1) In the Person.Person table, how many people are associated with each PersonType?
SELECT PersonType, COUNT(PersonType) AS PeopleAssWithPerosnType
FROM Person.Person
GROUP BY PersonType

--2) Using only one query, find out how many products in Production.Product are the color 
--“red” and how many are “black”.
SELECT Color, COUNT(Color) AS TotalNoColor
FROM Production.Product
GROUP BY Color
HAVING Color = 'red' OR Color = 'black'

--3) Using Sales.SalesOrderHeader, how many sales occurred in each territory between 
--July 1, 2005 and December 31, 2006? Order the results by the sale count in descending order.
SELECT TerritoryID, COUNT(*) AS SaleCount
FROM Sales.SalesOrderHeader
WHERE OrderDate >='2005-07-01' AND OrderDate <= '2006-12-31'
GROUP BY TerritoryID
ORDER BY SaleCount DESC

--4) Expanding on the previous example, group the results not by the 
--TerritoryID but by the name of the territory (found in the Sales.SalesTerritory table).
SELECT s2.name, COUNT(*) AS SaleCount
FROM Sales.SalesOrderHeader s1
join Sales.SalesTerritory s2
ON s1.TerritoryID = s2.TerritoryID
WHERE OrderDate >='2012-07-01' AND OrderDate <= '2014-12-31'
GROUP BY s2.name
ORDER BY SaleCount DESC


--5) Using the Book, BookAuthor, Author and/or Publisher tables, identify 
--how many books each author either wrote or co-‐authored.

--(TABLES NOT FOUND IN THIS DATABASE)



--# HAVING CLAUSE
--1) Find the total sales by territory for all rows in the Sales.SalesOrderHeader
--table. Return only those territories that have exceeded $10 million in 
--historical sales. Return the total sales and the TerritoryID column.
SELECT TerritoryID, SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY TerritoryID
HAVING SUM(TotalDue) > 10000000

--2) Using the query from the previous question, join to the Sales.SalesTerritory
--table and replace the TerritoryID column with the territory’s name.
SELECT s2.name, SUM(s1.TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader s1
join Sales.SalesTerritory s2
ON s1.TerritoryID = s2.TerritoryID
GROUP BY s2.name
HAVING SUM(s1.TotalDue) > 10000000

--3) Using the Production.Product table, find how many products are associated 
--with each color. Ignore all rows where the color has a NULL value. 
--Once grouped, return to the results only those colors that had at least 20 
--products with that color.
SELECT Color, COUNT(name) AS NoOfProduct
FROM Production.Product 
WHERE Color IS NOT NULL 
GROUP BY Color
HAVING COUNT(name) > 20


--# INNER JOIN
--1) Using the Person.Person and Person.Password tables, INNER JOIN the two 
--tables using the BusinessEntityID column and return the FirstName and LastName 
--columns from Person.Person and then PasswordHash column from Person.Password
SELECT p1.FirstName, p1.LastName, p2.PasswordHash
FROM Person.Person p1
INNER JOIN Person.Password p2
ON p1.BusinessEntityID = p2.BusinessEntityID

--2) Join the HumanResources.Employee and the HumanResources.EmployeeDepartmentHistory 
--tables together via an INNER JOIN using the BusinessEntityID column. 
--Return the BusinessEntityID, NationalIDNumber and JobTitle columns from 
--HumanResources.Employee and the DepartmentID, StartDate, and EndDate columns 
--from HumanResources.EmployeeDepartmentHistory. Notice the number of rows 
--returned. Why is the row count what it is?
SELECT h1.BusinessEntityID, h1.NationalIDNumber, h1.JobTitle, h2.DepartmentID, h2.StartDate, h2.EndDate
FROM HumanResources.Employee h1
INNER JOIN HumanResources.EmployeeDepartmentHistory h2
ON h1.BusinessEntityID = h2.BusinessEntityID

--3) Expand upon the query used in question 1. Using the existing query, 
--add another INNER JOIN to the Person.EmailAddress table and include 
--the EmailAddress column in your select statement.
SELECT p1.FirstName, p1.LastName, p2.PasswordHash, p3.EmailAddress
FROM Person.Person p1
INNER JOIN Person.Password p2
ON p1.BusinessEntityID = p2.BusinessEntityID
INNER JOIN Person.EmailAddress p3
ON p1.BusinessEntityID = p3.BusinessEntityID


--4) Using the Book, BookAuthor and Author tables, join them together so that you
--return the Title and ISBN columns from Book and the AuthorName column from Author.

--(TABLES NOT FOUND IN THIS DATABASE, ALTHOUGH QUERY WRITTEN FOR TEST PURPOSE)
SELECT b1.title, b1.isbn, b3.AuthorName
FROM Book b1
inner join BookAuthor b2
on b1.bookid = b2.bookid
inner join Author b3
on b1.bookid = b3.bookid



--5) Using the query from example 4, add another INNER JOIN that joins the 
--Publisher table with your query. Return the PublisherName column from this 
--table. So, you should return the Title and ISBN columns from Book, 
--the AuthorName column from Author, and the PublisherName column from Publisher.

--(TABLES NOT FOUND IN THIS DATABASE, ALTHOUGH QUERY WRITTEN FOR TEST PURPOSE)
SELECT b1.title, b1.isbn, b3.AuthorName, b4.PublisherName
FROM Book b1
inner join BookAuthor b2
on b1.bookid = b2.bookid
inner join Author b3
on b1.bookid = b3.bookid
inner join Publisher b4
on b1.bookid = b4.bookid

