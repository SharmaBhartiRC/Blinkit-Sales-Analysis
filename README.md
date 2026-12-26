# 🛒 Blinkit Sales Analysis

End-to-end retail sales analysis using **Python**, **PostgreSQL** and **Power BI**.

**Workflow:** Data cleaning (Pandas) → Load to PostgreSQL → Business queries (SQL) → Interactive dashboard (Power BI)

📄 [Read the PDF report](Blinkit_Sales_Report.pdf)

## 📌 Key Metrics

| Total Sales | Avg. Sale | Records | Unique Items | Outlets | Avg. Rating |
|:-:|:-:|:-:|:-:|:-:|:-:|
| 1.20M | 141.0 | 8,523 | 1,559 | 10 | 3.97 |

## 🧹 Data Cleaning
- Standardised `Item Fat Content` (`LF`, `low fat`, `reg` → `Low Fat` / `Regular`)
- Filled 1,463 missing `Item Weight` values with the median of each item type
- Checked for duplicate rows (none found)

## 📊 Key Insights

![Sales by outlet type](images/sales_by_outlet_type.png)

- **Supermarket Type1** brings in **65.5%** of sales, across 6 of the 10 outlets.
- **Fruits & Vegetables (14.8%)** and **Snack Foods (14.6%)** are the top categories.
- **Low Fat** products contribute **64.6%** of sales.
- **Tier 3** leads in total sales (39.3%), but **Tier 2** leads in sales per outlet (131K).

![Sales by item type](images/sales_by_item_type.png)

## 🗄️ SQL Highlights

### Top outlet type in each location tier
Supermarket Type1 ranks first in all three tiers.

![Top outlet type by tier](images/q6_tier_top_outlet.png)

### Sales by outlet size
Medium outlets have the highest total (507.9K).

![Outlet size ranking](images/q5_outlet_size.png)

### High sales, below-average rating
Fruits & Vegetables, Snack Foods and Dairy sell above average but rate slightly below average.

![Improvement opportunities](images/q9_opportunity.png)

## 💡 Business Strategies

| Strategy | Why | How to measure |
|---|---|---|
| Protect stock of top categories | Fruits & Vegetables + Snacks = 29% of sales | Stock-out rate, weekly sales |
| Pilot more Supermarket Type1 outlets, starting in Tier 2 | About 131K sales per outlet (similar to other supermarket types) | Sales and profit per new outlet |
| Review Grocery Store range and visibility | About 76K sales per outlet vs 130K+ for supermarkets | Items sold per outlet |
| Bundle slow categories with popular ones | Seafood and Breakfast are each under 1.5% | Basket size, bundle uptake |
| Collect feedback on high-selling categories | Ratings slightly below average | Rating trend, complaints |

## ⚠️ Limitations
- Rating gaps between categories are very small (3.88 to 4.02), so treat them as weak signals.
- Some outlets appear with more than one `outlet_size`, so size-based results need data verification.
- The data has no cost, profit or order-date fields, so these strategies are ideas to test, not proven results.

## 📁 Files
| File | Description |
|---|---|
| `Blinkit.ipynb` | Cleaning, EDA and database load |
| `blinkit_analysis.sql` | 9 business questions |
| `blinkit_analysis.pbix` | Power BI dashboard (sales, product, outlet and customer views) |

## ▶️ How to Run
1. Place `blinkit_data.csv` next to the notebook.
2. Create a PostgreSQL database `blinkit_analysis`.
3. Set `DATABASE_URL` (`postgresql+psycopg2://USER:PASSWORD@localhost:5432/blinkit_analysis`).
4. Run the notebook, then the SQL file. Open the `.pbix` in Power BI Desktop.
