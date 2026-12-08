# E-commerce Sales Analysis: MySQL + Power BI

A full analytics workflow: build a relational database in **MySQL**, analyse it with SQL, connect **Power BI** directly to MySQL, and present the results in an interactive dashboard.

> **Dataset:** synthetic sample data (3,000 orders, 1,500 customers, 26 products, 2024 to 2025, amounts in INR), generated for practice. It is not real company data.

## Business Questions
1. How are revenue and profit trending, and which categories and states drive them?
2. Which products or sub-categories have weak margins?
3. Does discounting hurt profitability?
4. How valuable and loyal are the customers?

## Database Design
```mermaid
erDiagram
    customers ||--o{ orders : places
    orders ||--|{ order_items : contains
    products ||--o{ order_items : "sold as"
    customers { int customer_id PK
                varchar customer_name
                varchar city
                varchar state
                varchar segment
                date signup_date }
    products { int product_id PK
               varchar product_name
               varchar category
               varchar sub_category
               decimal unit_cost
               decimal unit_price }
    orders { int order_id PK
             int customer_id FK
             date order_date
             date ship_date
             varchar ship_mode
             varchar status }
    order_items { int order_item_id PK
                  int order_id FK
                  int product_id FK
                  int quantity
                  decimal discount }
```

## Key Findings
| Metric | Result |
|---|---|
| Total revenue | INR 131.97M |
| Total profit | INR 33.87M (25.7% margin) |
| Orders / customers | 2,853 / 1,263 |
| Highest-revenue category | Electronics (INR 106.7M, 25.8% margin) |
| Weakest margin | Furniture (14.3%), driven by Tables (1.3%) and Storage (6.0%) |
| Repeat customers | 66.7% |
| Margin by discount band | 0%: 33.0%, 1-10%: 27.5%, 11-20%: 16.9%, 21%+: **-3.0%** |

**Insight:** Electronics drives profit, led by laptops. Discounts above 20% make sales unprofitable, and about 80% of loss-making order lines (251 of 317) are in Furniture. **Recommendation:** cap discounts at about 20%, especially on Tables and Storage.

## How to Run
Requires **MySQL 8.0+** (window functions and CTEs).

In MySQL Workbench use **File > Open SQL Script** and run the scripts in this order, or from the command line:
```bash
mysql -u root -p < sql/01_create_database.sql
mysql -u root -p < sql/02_insert_data.sql
mysql -u root -p < sql/03_views.sql
mysql -u root -p < sql/04_data_quality_checks.sql
mysql -u root -p < sql/05_analysis_queries.sql
```
Then follow `powerbi/build_guide.md` to connect Power BI to the `ecommerce_db` database.

## Project Structure
| Path | Description |
|---|---|
| `sql/01_create_database.sql` | Creates `ecommerce_db`, tables, primary/foreign keys, indexes |
| `sql/02_insert_data.sql` | Loads the sample data (alternative: `02b_load_data_infile_OPTIONAL.sql`) |
| `sql/03_views.sql` | `v_sales_fact` view (revenue, cost, profit per order line) used by Power BI |
| `sql/04_data_quality_checks.sql` | Duplicates, orphan rows, invalid values and dates |
| `sql/05_analysis_queries.sql` | 14 analysis queries (joins, CTEs, window functions) |
| `sql/06_powerbi_user_OPTIONAL.sql` | Read-only MySQL user for Power BI |
| `expected_results.md` | What each query should return |
| `data/*.csv` | Source data files |
| `powerbi/` | Build guide, DAX measures, theme, dashboard file and screenshots |

## Skills Demonstrated
**MySQL:** schema design, keys and indexes, views, joins, `GROUP BY` / `HAVING`, CTEs, window functions (`LAG`, `RANK`, `NTILE`, running totals), data-quality checks.
**Power BI:** MySQL connection, data modelling, DAX (YoY, YTD, MoM), slicers, conditional formatting, 3-page dashboard.

## Dashboard Screenshots
_Add screenshots here after building the dashboard in Power BI._
