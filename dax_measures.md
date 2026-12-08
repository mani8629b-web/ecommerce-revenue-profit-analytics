# DAX Measures

Create a table called **_Measures** (Home > Enter Data, leave empty) and add these measures to it.
Source table is `v_sales_fact` (imported from the MySQL view).

## Core KPIs
```DAX
Total Revenue = SUM ( v_sales_fact[revenue] )

Total Profit = SUM ( v_sales_fact[profit] )

Profit Margin % = DIVIDE ( [Total Profit], [Total Revenue] )

Total Orders = DISTINCTCOUNT ( v_sales_fact[order_id] )

Total Customers = DISTINCTCOUNT ( v_sales_fact[customer_id] )

Avg Order Value = DIVIDE ( [Total Revenue], [Total Orders] )

Units Sold = SUM ( v_sales_fact[quantity] )
```

## Time intelligence (needs the Date table below, marked as date table)
```DAX
Revenue LY = CALCULATE ( [Total Revenue], SAMEPERIODLASTYEAR ( 'Date'[Date] ) )

Revenue YoY % = DIVIDE ( [Total Revenue] - [Revenue LY], [Revenue LY] )

Revenue YTD = TOTALYTD ( [Total Revenue], 'Date'[Date] )

Revenue MoM % =
VAR Prev = CALCULATE ( [Total Revenue], DATEADD ( 'Date'[Date], -1, MONTH ) )
RETURN DIVIDE ( [Total Revenue] - Prev, Prev )
```

## Customer and discount measures
```DAX
Repeat Customers =
COUNTROWS (
    FILTER (
        VALUES ( v_sales_fact[customer_id] ),
        CALCULATE ( DISTINCTCOUNT ( v_sales_fact[order_id] ) ) >= 2
    )
)

Repeat Customer % = DIVIDE ( [Repeat Customers], [Total Customers] )

Avg Discount % = AVERAGE ( v_sales_fact[discount] )

Loss-making Lines = CALCULATE ( COUNTROWS ( sales_fact ), v_sales_fact[profit] < 0 )
```

## Date table (Modeling > New table)
```DAX
Date =
ADDCOLUMNS (
    CALENDAR ( DATE ( 2024, 1, 1 ), DATE ( 2025, 12, 31 ) ),
    "Year", YEAR ( [Date] ),
    "Month No", MONTH ( [Date] ),
    "Month", FORMAT ( [Date], "MMM" ),
    "Year-Month", FORMAT ( [Date], "YYYY-MM" ),
    "Quarter", "Q" & QUARTER ( [Date] )
)
```
Then: select the Date table > **Mark as date table** > choose `Date`.
Sort `Month` by `Month No` (Column tools > Sort by column).

## Dynamic title (optional)
```DAX
Dashboard Title = "Sales Performance | " & MIN ( 'Date'[Year] ) & " - " & MAX ( 'Date'[Year] )
```
