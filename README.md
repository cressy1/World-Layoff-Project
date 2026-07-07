 Global Layoffs Data Analysis Using SQL

 Project Overview

This project presents an exploratory data analysis (EDA) of a global layoffs dataset using SQL to uncover meaningful business insights and workforce trends across companies, industries, countries, and funding stages. The objective was to transform raw layoff data into actionable insights by applying advanced SQL techniques to answer real-world business questions.

The analysis investigates how layoffs have evolved over time, which organizations and industries were most affected, the geographic distribution of workforce reductions, and the relationship between company funding stages and layoffs. Through a combination of data cleaning, aggregation, ranking, and time-series analysis, this project demonstrates how SQL can be used as a powerful tool for business intelligence and decision-making.



Project Objectives

* Analyze the overall impact of layoffs across different companies, industries, and countries.
* Identify companies with the largest workforce reductions.
* Examine yearly and monthly layoff trends.
* Determine which industries experienced the highest number of layoffs.
* Compare layoffs across different funding stages.
* Identify companies that laid off 100% of their workforce.
* Generate cumulative (rolling) layoff totals over time.
* Rank the top companies by layoffs within each year.
* Extract business insights that can support workforce planning and strategic decision-making.



Dataset

The dataset contains layoff information from companies around the world and includes attributes such as:

* Company
* Industry
* Country
* Location
* Total Employees Laid Off
* Percentage of Employees Laid Off
* Date of Layoff
* Company Funding Raised
* Funding Stage

---

SQL Concepts Demonstrated

This project showcases a wide range of SQL skills, including:

* Data exploration and profiling
* Aggregate Functions (`SUM`, `AVG`, `MAX`, `MIN`, `COUNT`)
* Filtering and sorting data
* Grouping with `GROUP BY`
* Multi-column ordering
* Date formatting and extraction (`YEAR()`, `MONTH()`)
* Common Table Expressions (CTEs)
* Window Functions

  * `DENSE_RANK()`
  * Rolling/Cumulative Totals using `SUM() OVER()`
* Ranking and Top-N Analysis
* NULL value handling
* Conditional filtering
* Business performance reporting



Business Questions Answered

The analysis addresses questions such as:

* Which companies laid off the most employees?
* Which industries were most affected?
* Which countries experienced the highest layoffs?
* Which year recorded the largest number of layoffs?
* How have layoffs changed over time?
* Which companies completely shut down by laying off 100% of their workforce?
* Which funding stages were associated with the highest layoffs?
* What are the top five companies with the highest layoffs each year?
* How do cumulative layoffs evolve month by month?

---

Key Insights

Some of the insights generated include:

* Identification of the companies responsible for the largest workforce reductions.
* Discovery of industries experiencing significant economic pressure.
* Comparison of layoff trends across different countries.
* Monthly and yearly trend analysis showing periods of increased layoffs.
* Rolling cumulative layoff analysis to visualize the growth of workforce reductions over time.
* Yearly ranking of companies using `DENSE_RANK()` to identify the most affected organizations.
* Identification of companies that laid off their entire workforce.
* Analysis of funding stages to understand how company maturity relates to layoffs.



Technologies Used

* SQL
* PostgreSQL (or MySQL, depending on your implementation)
* Window Functions
* Common Table Expressions (CTEs)
* Git & GitHub



Skills Demonstrated

This project highlights proficiency in:

* SQL Query Writing
* Exploratory Data Analysis (EDA)
* Business Intelligence
* Data Cleaning
* Trend Analysis
* Time-Series Analysis
* Ranking and Segmentation
* Analytical Thinking
* Data Storytelling
* Problem Solving
* Real-World Business Analytics


Conclusion

This project demonstrates how SQL can be leveraged beyond simple querying to perform comprehensive exploratory data analysis on real-world datasets. By combining advanced SQL features such as Common Table Expressions, window functions, ranking techniques, rolling aggregations, and date-based analysis, the project transforms raw workforce data into meaningful business insights. It serves as a practical example of using SQL for data analytics, reporting, and decision support, while showcasing skills that are directly applicable to data analyst, business intelligence, and analytics engineering roles.
