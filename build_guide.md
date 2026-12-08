# Connect Power BI to MySQL and Build the Dashboard (about 60 to 90 minutes)

## Before you start
- MySQL has `ecommerce_db` created and loaded (scripts 01 to 03 run successfully).
- Install **MySQL Connector/NET** (from the MySQL website, "Connector/NET", 8.0.x). Power BI Desktop needs it to talk to MySQL. Restart Power BI Desktop after installing.
- Optional but recommended: run `sql/06_powerbi_user_OPTIONAL.sql` to create a read-only user.

## Step 1: Connect to MySQL
1. Power BI Desktop > **Get data > MySQL database**.
2. Server: `localhost` (or `localhost:3306`). Database: `ecommerce_db`. Data Connectivity mode: **Import**.
3. Choose the **Database** tab and enter the username and password (`root`, or `powerbi_user`).
4. In the Navigator, tick **v_sales_fact**, **customers** and **products**, then click **Transform Data**.
5. In Power Query check the types: `order_date`, `ship_date` = Date; `revenue`, `cost`, `profit` = Fixed decimal number; `quantity` = Whole number; `discount` = Decimal number. Then **Close & Apply**.

Common problems:
| Error | Fix |
|---|---|
| "MySQL Connector/NET is required" | Install Connector/NET 8.0.x and restart Power BI |
| Authentication error on MySQL 8 | See the `mysql_native_password` note in `06_powerbi_user_OPTIONAL.sql` |
| Cannot connect | Check the MySQL service is running; try `127.0.0.1:3306` as the server |

## Step 2: Data model
- Create the `Date` table with the DAX in `dax_measures.md` and mark it as the date table.
- Relationship: `Date[Date]` (1) to `v_sales_fact[order_date]` (many), single direction.
- Optional: relate `customers` and `products` to `v_sales_fact` on `customer_id` and `product_id`.
- Create a table `_Measures` and add all measures from `dax_measures.md`.
- Apply the theme: **View > Themes > Browse for themes > `theme.json`**.

## Step 3: Dashboard pages
Design reference images are in `dashboard_mockup/` (page1, page2, page3). Build each page to look like its image, using the visual tables below. These images are mockups, not Power BI screenshots, so don't use them as your final screenshots. Replace them with real screenshots from your own dashboard.

### Page 1: Executive Overview
| Visual | Fields |
|---|---|
| 4 KPI cards | Total Revenue, Total Profit, Profit Margin %, Total Orders |
| Line chart | Axis: `Date[Year-Month]`, Values: Total Revenue and Revenue LY |
| Clustered bar | Axis: `category`, Values: Total Profit |
| Map or bar | Axis: `state`, Values: Total Revenue |
| Slicers | `Date[Year]`, `category`, `segment` |

### Page 2: Product and Discount Analysis
| Visual | Fields |
|---|---|
| Matrix | Rows: `category` > `sub_category`; Values: Total Revenue, Total Profit, Profit Margin % (conditional formatting on margin) |
| Bar chart | Top 10 `product_name` by Total Profit |
| Column chart | Axis: Discount Band, Values: Profit Margin % |
| Card | Loss-making Lines |

Discount Band (calculated column on `v_sales_fact`):
```DAX
Discount Band =
SWITCH ( TRUE (),
    v_sales_fact[discount] = 0, "0%",
    v_sales_fact[discount] <= 0.10, "1-10%",
    v_sales_fact[discount] <= 0.20, "11-20%",
    "21%+" )
```

### Page 3: Customer Insights
| Visual | Fields |
|---|---|
| Cards | Total Customers, Repeat Customer %, Avg Order Value |
| Donut | Legend: `segment`, Values: Total Revenue |
| Table | Top 10 `customer_name` by Total Revenue |
| Column chart | Axis: `ship_mode`, Values: Total Orders |

## Step 4: Check your numbers
Your first KPI cards should show about **INR 131.97M revenue, INR 33.87M profit, 25.7% margin, 2,853 orders**. If they match, the MySQL connection and measures are correct.

## Step 5: Finish and publish
1. Save as `Sales_Dashboard.pbix` in this `powerbi/` folder.
2. Export a screenshot of each page to `powerbi/screenshots/` and add them to the README.
3. Commit everything to GitHub.
