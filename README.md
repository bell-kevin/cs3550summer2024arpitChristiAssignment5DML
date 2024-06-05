<a name="readme-top"></a>

# 

Assignment 5 - DML
Due: Sun Jun 9, 2024 11:59pm6/9/2024
Ungraded, 120 Possible Points
120 Points Possible
Attempt
Attempt 1

In Progress
NEXT UP: Submit Assignment

Unlimited Attempts Allowed
Available: May 13, 2024 12:00am until Jun 13, 2024 11:59pm5/13/2024 to 6/13/2024
Note: We assume that the region column in the Employee table mentions the region where the employee lives and not the region where employee serves. 

All queries are for Northwind database. 

(80 points) Write the following queries:
Find the company name and contact name of all the customers who ordered products with the name "Chai" or "Chang" ordered by the company name in ascending order. (10 pints)
Find the country and number of customers per each country. (10 points)
List countries that have more than five customers. (10 points)
List first name, last name, and the number of orders for each employee that are associated with more than 50 orders. (10 points)
List first name, last name, title, address, city, and zip code of all the employees who work in the western region order by the first name. (10 points)
List unique product names of all the products who are part of orders that were served by the employee whose last name starts with L and also served by the shipping company Federal Shipping. (10 points)
List product name and supplier company name of all the products of category type Beverages.  (10 points)
List last name and first name of all the employees supervised by Vice President Sales, sorted by the last name of the employee. (10 points)
(40 points) Before doing the remaining queries, please create a backup of your database. Once you are done and submit the assignment, restore the backup. For (1) - (4), Submit (1) Queries that you performed to modify table contents. (2) Results containing modifications. 
Add two new products into the products table. Place four orders for these new products. (10 points)
For any ordered item within an order (order detail item) worth more than 20$, add an additional 10% discount. (10 points)
Delete the two new products that you added. You may need to delete the corresponding orders first. (10 points)
We are closing down the Eastern region. We decided to move all the employees to the western region. Implement the move by modifying the tables. Please consider the note at the beginning. You need to consider Employee, EmployeeTerritories, Territories and Region tables. (10 points)
 

Submission:

A5_firstname_lastname_select.sql. Provide select queries for problem 1 here. 
A5_firstname_lastname_select.docx/txt/pdf. Provide results of select queries here. 
A5_firstname_lastname_update.sql. Provide modification queries for problem 2 here. 
A5_firstname_lastname_update.docx/txt/pdf. Provide results of modifications here. 
Assignment 5 DML Rubric
Assignment 5 DML Rubric
Criteria	Ratings	Pts
1.1.1 Join Customer, order, order details and product table.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.1.2 Filtering by Chai and Chang, Ordering in ASC order.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.2.1 Group by country
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.2.2 select statement has country and count (*) or count by customer id.
view longer description
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.3.1 group by country, select contains count
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.3.2 having count(*) > 5
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.4.1 join employee and orders, group by FName, LName
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.4.2 having count(*) > 50
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.5.1 join between employee, employee-territories, territories, and region.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.5.2 filtering by 'Western', ordering by FirstName
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.6.1 join between employee, order, order details, product and shipper
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.6.2 Use of Like operator for Lastname and filtering by Federal Shipping shipping company name. Select by product name, use of distinct.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.7.1 join between products, categories, suppliers.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.7.2 filtering by beverages, select by product name and supplier company name.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.8.1 self join with employee table, with the correct use of join
view longer description
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
1.8.2 Filtering by 'Vice President, Sales' and ordering by employee last name.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.1.1 Added 2 products, insert into
3 to >0 pts
Full Marks
0 pts
No Marks
/ 3 pts
2.1.2 Added 4 orders insert into
4 to >0 pts
Full Marks
0 pts
No Marks
/ 4 pts
2.1.3 Added rows to order details, insert into, as orders need order detail items
3 to >0 pts
Full Marks
0 pts
No Marks
/ 3 pts
2.2.1 update discount column in order details, increase it by 10%
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.2.2 Use unit price * quantity to calculate total item value and use it to filter the updating rows.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.3.1 Use delete to delete rows from products, orders and order details table.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.3.2 Delete in correct orders to avoid constraint violations.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.4.1 Use update query to update the Territories table such that all the eastern region rows are converted to western region rows. Use region description and not ids directly.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts
2.4.2 delete the eastern region from the region table. Use region description and not IDs directly.
5 to >0 pts
Full Marks
0 pts
No Marks
/ 5 pts


you can restore your database backup in SQL Server Management Studio (SSMS) by following these steps:

Open SQL Server Management Studio (SSMS) and connect to your server.
In the Object Explorer panel, right-click on Databases and select Restore Database…
In the Restore Database dialog box, under the Source section, select Device and click the Browse button.
In the Select backup devices dialog box, click Add to specify the location of your backup file (.bak).
After adding the backup file, click OK to close the dialog box.
Back in the Restore Database dialog box, under the Destination section, specify the Database name.
In the Select a page panel on the left, click on Options. Under Restore options, check the Overwrite the existing database (WITH REPLACE) option if you want to overwrite the existing database.
Finally, click OK to start the restore process.
Please make sure you have the necessary permissions to restore databases in SSMS.

--------------------------------------------------------------------------------------------------------------------------
== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
