# Insurance Claims Analytics — SQL Project

## Overview
A relational database project that models an insurance company's operations
and analyzes claim behavior across policy types, agents, and geographies.
Built entirely in SQL — covering schema design, data insertion, and 
multi-table analytical queries.

---

## Database Schema
Four interconnected tables designed with normalized relational structure:

- **PolicyHolders** — customer demographics and policy type
- **Policies** — coverage details, premiums, and validity dates
- **Agents** — regional agents and their experience
- **Claims** — claim amounts, statuses, and approval timelines

---

## Key Analyses Performed

### 1. Total Claims by Policy Type
Identifies which policy category (Health, Auto, Property) drives
the highest claim volume — useful for risk assessment.

### 2. Agent Performance Ranking
Ranks agents by approval rate using conditional aggregation.
Calculates total claims handled and % approved per agent —
highlights top performers and potential training needs.

### 3. Average Claim Amount by City
Segments claim behavior geographically to reveal regional
risk patterns across Delhi, Mumbai, Pune, and Chennai.

---

## Tech Stack
- MySQL
- Concepts used: DDL, DML, INNER JOINs, GROUP BY, 
  aggregate functions (SUM, AVG, COUNT), ROUND, conditional aggregation

---

## How to Run
1. Clone this repository
2. Open your SQL client (MySQL Workbench / DBeaver / any other)
3. Run `Insurance_Claims_Analytics.sql` — it will:
   - Create and initialize the database
   - Insert sample data
   - Execute all three analytical queries

---

## Sample Insights
- Auto and Property policies generate the highest claim amounts
- Agent Arun Mehta handled the highest claim volume across regions
- Mumbai shows the highest average claim amount among all cities

---

## Skills Demonstrated
- Relational database design with foreign key constraints
- Multi-table JOIN operations across 3–4 tables
- Business-oriented aggregation and performance metrics
- Geographic segmentation of financial data
