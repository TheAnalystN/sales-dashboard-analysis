📌 Project Overview

This project focuses on analyzing operational efficiency, cost drivers, and supply chain risks for a multi-region business using MySQL.
The objective was to design a structured database, perform data validation, and extract actionable business insights related to suppliers, logistics, inventory, and production performance.

The project simulates a real-world consulting scenario where raw operational data is transformed into meaningful insights to support data-driven decision-making.

🎯 Objectives

Design and implement a relational database for supply chain operations

Perform data ingestion and column mapping from an Excel dataset

Validate data quality and handle inconsistencies

Analyze cost, lead time, defects, and inventory risks using SQL

Identify inefficiencies and provide optimization recommendations

🗂 Dataset Description

The dataset represents supply chain operations across multiple regions and includes information related to:

Product and sales details

Inventory and order quantities

Supplier and location data

Manufacturing and shipping timelines

Costs, defect rates, and inspection outcomes

Transportation modes and routes

The dataset was originally provided in Excel format and imported into MySQL after careful column mapping and schema design.

🛠 Tools & Technologies Used

MySQL 8.0

MySQL Workbench

Excel (source dataset)

🏗 Database Design

A dedicated database was created to store and manage supply chain data.

Database Name
supply_chain_ops

Main Table
supply_chain_data


The table includes structured fields for:

Costs (manufacturing, shipping, total)

Lead times (overall and manufacturing)

Supplier and logistics information

Inventory and demand metrics

Quality indicators (defect rates, inspection results)

Appropriate data types were used to ensure accuracy and consistency.

🔍 Data Validation & Quality Checks

Before analysis, multiple validation steps were performed:

Row count verification to confirm successful data import

Schema verification to ensure correct data types

Missing value analysis on critical fields (costs, stock levels, defect rates)

Identification of invalid values such as negative costs or unrealistic defect rates

These steps ensured the dataset was reliable for further analysis.

📊 Key SQL Analyses Performed

The following business-focused analyses were conducted:

Operational Cost Analysis

Total operational cost

Manufacturing vs shipping cost contribution

Supplier Performance Analysis

Supplier-wise cost contribution

Average lead time by supplier

Supplier cost vs defect rate comparison

Logistics & Transportation Analysis

Average shipping cost by route

Lead time and cost comparison across transport modes

Defect rates by transport mode

Operational Efficiency Analysis

Lead time vs production volume

Manufacturing lead time vs defect rates

Inventory Risk Analysis

Identification of products with low stock and high demand

Order quantity vs stock level comparison

💡 Key Insights

Some of the major insights derived from the analysis include:

A small number of suppliers contribute disproportionately to total operational cost

Certain transport modes exhibit higher defect rates despite faster delivery times

Specific routes consistently incur higher shipping costs, indicating optimization opportunities

High production or manufacturing lead times are associated with increased defect rates

Multiple products face stock-out risks due to demand exceeding available inventory

🚀 Recommendations

Based on the analysis, the following recommendations were identified:

Review high-cost suppliers with above-average defect rates for potential renegotiation or replacement

Optimize route selection to reduce shipping costs without significantly increasing lead time

Balance transport mode selection based on urgency, cost, and quality impact

Improve inventory planning for products with recurring stock shortages

Monitor manufacturing lead times closely to reduce quality risks

📁 Project Structure
Supply_Chain_Operations_SQL/
│
├── supply_chain_analysis.sql
├── database_schema.sql
└── README.md

📌 Conclusion

This project demonstrates the practical application of SQL for supply chain and operational analytics.
By combining database design, data validation, and business-focused analysis, the project highlights how SQL can be used to support strategic decisions in consulting and enterprise environments.

🔗 Author

Nihitha M Dass
Aspiring Data Analyst

