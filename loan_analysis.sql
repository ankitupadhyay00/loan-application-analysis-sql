CREATE DATABASE ankit;
show databases;
use ankit;
show tables;



select * from customer;
select * from branch;
select * from channel;
select * from products;
select * from recovery_data;
select * from sanction_data;
select * from home_loans;



-- •	What is the distribution of customers by gender, occupation, age group, and salary bracket.
select gender,count(*) as customer_count from home_loans group by gender;-- by gender

select occupation,count(*) as customer_count from home_loans group by occupation;-- by occupation

SELECT
    CASE
        WHEN age < 18 THEN 'Below 18'
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,
    COUNT(*) AS customer_count
FROM customer
GROUP BY age_group;-- age group

select salary,count(*) as total_customer from home_loans group by salary;-- salary bracket

-- •	What is the average applied loan amount for each occupation?
select occupation, avg(`applied loan amount in lacs`) as avg_applied_loan from home_loans group by occupation;-- in coloumn name u have to put back ticks

-- •	Is there a correlation between the age group of a customer and the salary bracket they fall into
select 
case 
 WHEN age < 18 THEN 'Below 18'
        WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 55 THEN '46-55'
        ELSE '56+'
    END AS age_group,SALARY,COUNT(*) AS CUSTOMER_COUNT FROM HOME_LOANS GROUP BY SALARY,AGE_GROUP;
    
-- Because THIS question is asking about the relationship between two categories: age_group and salary_bracket.
-- COUNT(*) TELLS  you how many customers are in each combination THATS WHY 


-- •	Which gender applies for higher loan amounts on average?
select gender ,avg(`applied loan amount in lacs`) as avg_loan from home_loans group by gender order by avg_loan desc;

-- •	What is the distribution of the applied loan amounts
select gender ,`applied loan amount in lacs`,occupation,count(*) as customer_count from home_loans group by gender ,`applied loan amount in lacs`,occupation;
select `applied loan amount in lacs`,count(*) as customer_count from home_loans group by `applied loan amount in lacs`;-- this one is best acc to ques.

-- •	What is the distribution of the applied loan amounts?
select `Applied Loan Amount in Lacs`,count(`Customer number`) as customer_applied
from customer
group by `Applied Loan Amount in Lacs`
order by customer_applied desc;

-- •	What is the total number of loan applications received each year and month?
select `fin year`,month,count(`customer number`) as total_applications 
from customer
group by `fin year`,month order by `fin year` asc,month asc;

-- •	Which channel is the most popular for loan applications?
select ch.channels as channel_name,count(c.`customer number`) as total_applications 
from customer c
join channel ch on c.`channel id`=ch.`channel id`
group by ch.channels 
order by total_applications desc;

-- •	Which product has the highest number of applications?
select p.products as product_name, count(`customer number`) as higest_application
from customer c
join products p
on c.`product id`=p.`product id`
group by p.products
order by higest_application desc;

-- •	What is the overall sanction rate (percentage of sanctioned applications out of total applications)?
SELECT count(`Sanction Amt in Lacs`) * 100.0 / count(`Customer Number`)AS sanction_rate
FROM sanction_data;

-- •	What is the average difference between the applied loan amount and the sanctioned amount?
select avg(`Applied Loan Amount in Lacs`)/avg(`Sanction Amt in Lacs`) as avg_diffrence_in_applied_and_sanctioned from sanction_data;

-- •	What is the average disbursed amount for each product?
select products,avg(`Disb Amt in Lacs`)as avg_disbursed_amount
from customer c
join sanction_data s on c.`customer number`=s.`customer number`
join products p on c.`Product Id`=p.`Product Id`
group by products;

-- •	Which branch has the highest total disbursed loan amount?
select b.`branch name`,sum(s.`Disb Amt in Lacs`)as highest_disbursed_amount from sanction_data s
join branch b on s.`SDF Branch`=b.`Branch Name` group by `branch name`order by highest_disbursed_amount desc limit 1;

-- •	What is the distribution of delinquency months?
select `Delinquency Months`,count(`customer number`) as total_customers from recovery_data
where `Delinquency Months`is not null
 group by `Delinquency Months`
 order by `Delinquency Months` desc;
 
 -- •	What is the total recovery amount for each branch?
 select `Recovery Branch`,sum(`Recovery Amount`) as total_recovery from recovery_data
group by `Recovery Branch` order by total_recovery desc;

-- •	Is there a relationship between the sanctioned amount and the recovery amount?
select s.`Customer Number`,MAX(s.`Sanction Amt in Lacs`) as Sanctioned_Amount_Lacs,SUM(r.`Recovery Amount`) as Total_Recovery_Amount
from Sanction_Data s
left join 
Recovery_data r 
on s.`Customer Number` = r.`Customer Number`
where `Recovery Amount` is not null
group by s.`Customer Number`
order by Sanctioned_Amount_Lacs desc;

-- •	What is the average recovery amount for customers with different delinquency months?
select `Delinquency Months`,avg(`Recovery Amount`) as average_recovery_amount from recovery_data
group by `delinquency months` order by average_recovery_amount desc;

-- •	Which branch has the highest number of loan applications?
select `branch name`,count(`customer number`)as highest_number_of_loan_applications from customer c
join branch b
on c.`Branch Code`=b.`Branch Code`
group by `branch name` order by highest_number_of_loan_applications desc limit 1;

-- •	What is the performance of each channel in terms of the number of applications, sanctioned amounts, and recovery amounts?
select channels,count(c.`Customer Number`) as number_of_applications
,sum(s.`Sanction Amt in Lacs`)as sanctioned_amounts
,sum(r.`Recovery Amount`) as recovery_amount
from customer c
join sanction_data s
on c.`Customer Number`=s.`Customer Number`
join recovery_data r
on s.`Customer Number`=r.`Customer Number`
join channel ch
on c.`Channel Id`=ch.`Channel Id`
group by channels;

-- •	Which branch has the highest number of delinquent accounts?
select `Branch Name`,count(`Delinquency Months`) as highest_delinquency_amount
from branch b
join recovery_data r
on b.`Branch Name`=r.`Recovery Branch`
group by `branch name` order by highest_delinquency_amount desc limit 1;

-- •	What is the geographical distribution of the branches? You can use the latitude and longitude to visualize this.
SELECT `Branch Name`, `Branch Latitute`, `Branch Longitude`
FROM branch
ORDER BY `Branch Latitute` DESC;


-- •	Which product is the most profitable in terms of sanctioned loan amounts?
select  products,sum(`Sanction Amt in Lacs`)as most_profitable_product
from sanction_data s
join customer c
on s.`customer number`=c.`customer number`
join products p 
on c.`product id`=p.`product id`
group by products order by most_profitable_product desc limit 1;

-- •	What is the average applied, sanctioned, and disbursed amount for each product?
SELECT p.Products,
       ROUND(AVG(s.`Applied Loan Amount in Lacs`), 2) AS avg_applied_amount,
       ROUND(AVG(s.`Sanction Amt in Lacs`), 2) AS avg_sanctioned_amount,
       ROUND(AVG(s.`Disb Amt in Lacs`), 2) AS avg_disbursed_amount
FROM sanction_data s
JOIN customer c ON s.`Customer Number` = c.`Customer Number`
JOIN products p ON c.`Product Id` = p.`Product Id`
GROUP BY p.Products
ORDER BY avg_disbursed_amount DESC;

-- •	Which product has the highest delinquency rate?
SELECT p.Products,
COUNT(DISTINCT c.`Customer Number`) AS Total_Customers,
COUNT(DISTINCT r.`Customer Number`) AS Delinquent_Customers,
(COUNT(DISTINCT r.`Customer Number`) * 100.0) / COUNT(DISTINCT c.`Customer Number`) AS Delinquency_Rate_Percentage
FROM Products p JOIN Customer c 
ON p.`Product Id` = c.`Product Id`
LEFT JOIN Recovery_data r ON c.`Customer Number` = r.`Customer Number` AND r.`Delinquency Months` IS NOT NULL
GROUP BY p.Products
ORDER BY Delinquency_Rate_Percentage DESC;

-- •	How has the number of loan applications changed over the years?
select `Fin Year`as years,count(`customer number`) as loan_applications from customer
group by `fin year` order by loan_applications desc;

-- •	Is there any seasonality in loan applications (e.g., more applications in certain months)?
select `month` as months_season,count(`customer number`)as loan_applications from customer
group by `month`order by loan_applications desc;



