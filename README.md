# Canadian Food Prices and Inflation Dashboard

## About the project
A Power BI dashboard that tracks food prices and food inflation across Canada
and its provinces from 2017 to 2026, using open Statistics Canada data. The
data is cleaned in Python, stored and queried in SQL, and presented in a
three-page Power BI report.

## Question
How have food prices and food inflation changed across Canadian provinces
since 2017, and which products and regions have risen the most?

## Key findings
- Canada's food inflation (12-month change in the food CPI) was 7.3% in
  January 2026 and 2.2% in September 2026, below all-items inflation of 3.1%.
- In September 2026, provincial food inflation ranged from 1.0% in New
  Brunswick to 2.9% in Manitoba.
- Since January 2019, the CPI for meat rose 47.1%, the most of the groups
  studied, and vegetables rose 22.6%, the least. Food overall rose 35.7% and
  all items rose 27.2%.
- Average prices differ across provinces. For example, in the latest month
  apples cost $6.89 per kilogram in Newfoundland and Labrador and $4.54 in
  Ontario.

## Dashboard

### Overview
![Overview](images/overview.png)

### Provinces
![Provinces](images/provinces.png)

### Products
![Products](images/products.png)

The report is in `powerbi/food_price_dashboard.pbix`. Open it with Power BI
Desktop (free, Windows).

## Data sources
- Statistics Canada, Table 18-10-0004-01: Consumer Price Index, monthly
  (downloaded November 14, 2026). Used to measure inflation over time.
- Statistics Canada, Table 18-10-0245-01: Monthly average retail prices for
  selected products (downloaded November 14, 2026). Used to compare provinces
  in the same month.

## Method
1. **Explore:** inspected both raw files (columns, products, regions, units, status flags).
2. **Clean (Python, pandas):** kept Canada and the 10 provinces, converted dates,
   dropped missing and non-positive values, and removed the Gasoline group
   because the project is about food.
3. **Store (SQLite):** loaded both tables and wrote six analysis queries.
4. **Model (Power BI):** built a date table and a geography table, four
   relationships, and DAX measures for 12-month inflation, the food vs
   all-items gap, latest-period values, and price change since 2019.
5. **Check:** compared the main Power BI values with the SQL results.
6. **Present:** built three report pages (Overview, Provinces, Products).

## Project structure
```
canada-food-price-dashboard/
├── data/
│   ├── raw/          original downloads, unedited
│   ├── clean/        cleaned CSV files
│   └── food.db       SQLite database
├── notebooks/        exploration, cleaning, and SQL
├── sql/queries.sql   six analysis queries
├── powerbi/          Power BI report (.pbix)
├── docs/             data dictionary
└── images/           dashboard screenshots
```

## Limitations
- Average retail prices come from a changing sample of products and retailers,
  so they are used only to compare provinces in the same month, not to measure
  inflation. Statistics Canada recommends the CPI for price change over time.
- Statistics Canada updated the average price table in January 2024 to include
  more retailers, so comparisons across that date need care.
- The CPI is a national basket measure and does not reflect what each
  household pays.
- The average price table covers 13 selected products.
- Territories are excluded.
- The data shows what changed, not why. Causes are not analyzed.

## Author
Saloni Patel