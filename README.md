\# 🏦 Loan Application Analysis (SQL)



A MySQL project analysing loan applications, from application through sanction, disbursement and recovery.



\## 🎯 Questions Answered

\- Who applies? Gender, occupation, age and salary

\- When and how do they apply? Year, month, channel, product and branch

\- How much is applied for, sanctioned and disbursed?

\- Where is delinquency highest, and how much is recovered?



\## 🗂️ Tables

`customer`, `branch`, `channel`, `products`, `sanction\_data`, `recovery\_data`



\## 💡 Key Findings

\- 25,236 applications from 2017 to 2019

\- Online is the top channel (8,489 applications)

\- Mumbai has the most applications (1,764)

\- Amounts: 245,235 lacs applied, 212,731 sanctioned, 195,717 disbursed

\- About 66% of customers appear in the delinquency records

\- Chennai has the most delinquent accounts (1,196)



\## 🛠️ Skills Used

Joins · Aggregations · CASE · Subqueries · GROUP BY



\## 🚀 How to Run

1\. Create a database in MySQL.

2\. Import each CSV file with the table name below.

3\. Set your database name in `loan\_analysis.sql`.

4\. Run the queries one at a time.



| CSV File | Table Name |

|---|---|

| sql customer.csv | `customer` |

| sql branch.csv | `branch` |

| sql channel.csv | `channel` |

| sql products.csv | `products` |

| sql Sanction dada.csv | `sanction\_data` |

| sql Recovery data.csv | `recovery\_data` |



\## 📸 Sample Results



\### Channel Performance

!\[Channel performance](channels.png)



\### Average Amounts by Product

!\[Amounts by product](products.png)



\### Delinquency Rate by Product

!\[Delinquency rate](delinquency.png)



\## 👤 Author

\*\*Ankit Upadhyay\*\*  

📧 ankitupadh00@gmail.com

