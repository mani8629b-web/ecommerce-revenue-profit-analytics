# Expected Results

These are the results the queries should give in MySQL. Compare your MySQL output with this file after running `sql/05_analysis_queries.sql`. Small rounding differences are possible.

## File: 03_data_quality_checks.sql

### Q: Duplicate order IDs (expect 0)

| order_id | n |
|---|---|
| (no rows) |

### Q: Orders with no customer (orphans, expect 0)

| order_id |
|---|
| (no rows) |

### Q: Order items with no product (orphans, expect 0)

| order_item_id |
|---|
| (no rows) |

### Q: NULL / invalid values (expect 0)

| bad_rows |
|---|
| 0 |

### Q: Ship date before order date (expect 0)

| bad_dates |
|---|
| 0 |

### Q: Products priced below cost (expect 0)

| product_id | product_name |
|---|---|
| (no rows) |

## File: 04_analysis_queries.sql

### Q1: Headline KPIs

| total_revenue | total_profit | profit_margin_pct | orders | customers | avg_order_value |
|---|---|---|---|---|---|
| 131972480.0 | 33869660.0 | 25.7 | 2853 | 1263 | 46257.0 |

### Q2: Revenue and profit by category

| category | revenue | profit | margin_pct |
|---|---|---|---|
| Electronics | 106653436.0 | 27502036.0 | 25.8 |
| Fashion | 5427344.0 | 3074894.0 | 56.7 |
| Furniture | 18507234.0 | 2639034.0 | 14.3 |
| Office Supplies | 1384466.0 | 653696.0 | 47.2 |

### Q3: Lowest-margin sub-categories

| category | sub_category | revenue | profit | margin_pct |
|---|---|---|---|---|
| Furniture | Tables | 7001278.0 | 94078.0 | 1.3 |
| Furniture | Storage | 5343895.0 | 318395.0 | 6.0 |
| Electronics | Laptops | 75003687.0 | 16665687.0 | 22.2 |
| Electronics | Phones | 22640882.0 | 5648882.0 | 24.9 |
| Furniture | Chairs | 6162061.0 | 2226561.0 | 36.1 |

### Q4: Top 10 products by profit

| product_name | category | profit | units_sold |
|---|---|---|---|
| Laptop Pro 14 | Electronics | 10544853.0 | 869 |
| Laptop Air 13 | Electronics | 6120834.0 | 728 |
| Smartphone X | Electronics | 3711254.0 | 800 |
| Smart Watch | Electronics | 2130651.0 | 704 |
| Smartphone Lite | Electronics | 1937628.0 | 724 |
| Bluetooth Speaker | Electronics | 1350355.0 | 803 |
| Gaming Chair | Furniture | 1216887.0 | 454 |
| Wireless Earbuds | Electronics | 1049562.0 | 745 |
| Office Chair Ergo | Furniture | 1009673.0 | 411 |
| Running Shoes | Fashion | 864255.0 | 592 |

### Q5: Monthly revenue with month-over-month growth (CTE + LAG window function)

| month | revenue | mom_growth_pct |
|---|---|---|
| 2024-01 | 5001142.0 | None |
| 2024-02 | 5421578.0 | 8.4 |
| 2024-03 | 6538369.0 | 20.6 |
| 2024-04 | 5007552.0 | -23.4 |
| 2024-05 | 5000713.0 | -0.1 |
| 2024-06 | 5504850.0 | 10.1 |
| 2024-07 | 5997470.0 | 8.9 |
| 2024-08 | 5828236.0 | -2.8 |
| 2024-09 | 6061572.0 | 4.0 |
| 2024-10 | 5862033.0 | -3.3 |
| 2024-11 | 5247902.0 | -10.5 |
| 2024-12 | 5822806.0 | 11.0 |
| 2025-01 | 4877057.0 | -16.2 |
| 2025-02 | 5314081.0 | 9.0 |
| 2025-03 | 4538150.0 | -14.6 |
| 2025-04 | 6001693.0 | 32.2 |
| 2025-05 | 5522604.0 | -8.0 |
| 2025-06 | 5449277.0 | -1.3 |
| 2025-07 | 5140409.0 | -5.7 |
| 2025-08 | 7656530.0 | 48.9 |
| 2025-09 | 4783818.0 | -37.5 |
| 2025-10 | 4958699.0 | 3.7 |
| 2025-11 | 5539784.0 | 11.7 |
| 2025-12 | 4896155.0 | -11.6 |

### Q6: Running (cumulative) revenue by month

| month | revenue | cumulative_revenue |
|---|---|---|
| 2024-01 | 5001142.0 | 5001142.0 |
| 2024-02 | 5421578.0 | 10422720.0 |
| 2024-03 | 6538369.0 | 16961089.0 |
| 2024-04 | 5007552.0 | 21968641.0 |
| 2024-05 | 5000713.0 | 26969354.0 |
| 2024-06 | 5504850.0 | 32474204.0 |
| 2024-07 | 5997470.0 | 38471674.0 |
| 2024-08 | 5828236.0 | 44299910.0 |
| 2024-09 | 6061572.0 | 50361482.0 |
| 2024-10 | 5862033.0 | 56223515.0 |
| 2024-11 | 5247902.0 | 61471417.0 |
| 2024-12 | 5822806.0 | 67294222.0 |
| 2025-01 | 4877057.0 | 72171279.0 |
| 2025-02 | 5314081.0 | 77485361.0 |
| 2025-03 | 4538150.0 | 82023511.0 |
| 2025-04 | 6001693.0 | 88025203.0 |
| 2025-05 | 5522604.0 | 93547807.0 |
| 2025-06 | 5449277.0 | 98997084.0 |
| 2025-07 | 5140409.0 | 104137493.0 |
| 2025-08 | 7656530.0 | 111794024.0 |
| 2025-09 | 4783818.0 | 116577842.0 |
| 2025-10 | 4958699.0 | 121536541.0 |
| 2025-11 | 5539784.0 | 127076325.0 |
| 2025-12 | 4896155.0 | 131972480.0 |

### Q7: Revenue by state, ranked

| state | revenue | profit | revenue_rank |
|---|---|---|---|
| Delhi | 26216959.0 | 6584929.0 | 1 |
| Andhra Pradesh | 23707492.0 | 6163042.0 | 2 |
| Karnataka | 23251197.0 | 6125787.0 | 3 |
| Maharashtra | 19963178.0 | 5166458.0 | 4 |
| Tamil Nadu | 19856037.0 | 4938787.0 | 5 |
| Telangana | 18977618.0 | 4890658.0 | 6 |

### Q8: Top 3 products in each category (RANK partitioned)

| category | product_name | profit | rnk |
|---|---|---|---|
| Electronics | Laptop Pro 14 | 10544853.0 | 1 |
| Electronics | Laptop Air 13 | 6120834.0 | 2 |
| Electronics | Smartphone X | 3711254.0 | 3 |
| Fashion | Running Shoes | 864255.0 | 1 |
| Fashion | Casual Sneakers | 677872.0 | 2 |
| Fashion | Backpack 30L | 528283.0 | 3 |
| Furniture | Gaming Chair | 1216887.0 | 1 |
| Furniture | Office Chair Ergo | 1009673.0 | 2 |
| Furniture | Wardrobe 3-Door | 253749.0 | 3 |
| Office Supplies | Desk Organizer | 221653.0 | 1 |
| Office Supplies | File Folders 10pk | 99679.0 | 2 |
| Office Supplies | Notebook Pack | 96090.0 | 3 |

### Q9: Does discounting hurt profit? Margin by discount band

| discount_band | order_lines | revenue | margin_pct |
|---|---|---|---|
| 0% | 2707 | 54744912.0 | 33.0 |
| 1-10% | 2389 | 43805840.0 | 27.5 |
| 11-20% | 1468 | 24079237.0 | 16.9 |
| 21%+ | 524 | 9342491.0 | -3.0 |

### Q10: Customer value tiers (total spend) using NTILE

| tier | customers | revenue |
|---|---|---|
| Top 25% | 316 | 85379517.0 |
| Upper-mid | 316 | 32437135.0 |
| Lower-mid | 316 | 11693663.0 |
| Bottom 25% | 315 | 2462165.0 |

### Q11: Repeat-customer rate

| repeat_customer_pct |
|---|
| 66.7 |

### Q12: Return rate by category (uses base tables, returned orders)

| category | return_rate_pct |
|---|---|
| Furniture | 7.5 |
| Electronics | 7.4 |
| Fashion | 6.8 |
| Office Supplies | 6.6 |

### Q13: Average delivery time (days) by ship mode

| ship_mode | avg_days_to_ship |
|---|---|
| Same Day | 0.0 |
| Express | 2.0 |
| Standard | 5.1 |

### Q14: Loss-making order lines by category (sold below cost after discount)

| category | loss_lines | total_loss |
|---|---|---|
| Furniture | 251 | -526848.0 |
| Electronics | 66 | -86416.0 |

