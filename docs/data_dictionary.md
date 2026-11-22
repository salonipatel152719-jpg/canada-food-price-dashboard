# Data Dictionary

## avg_prices
Source: Statistics Canada, Table 18-10-0245-01 (monthly average retail prices).
Used to compare price levels across provinces in the same month, not to measure inflation.

| Column | Description |
|---|---|
| date | First day of the reference month |
| geo | Canada or one of the 10 provinces |
| product | Product and package size, as named by Statistics Canada |
| price | Average retail price in dollars |

Products (13): Apples (per kg), Bananas (per kg), Block cheese (500 g), Brown rice (900 g),
Butter (454 g), Eggs (1 dozen), Ground beef (per kg), Milk (2 litres), Potatoes (per kg),
White bread (675 g), White rice (2 kg), Whole chicken (per kg), Yogurt (500 g).

## cpi
Source: Statistics Canada, Table 18-10-0004-01 (Consumer Price Index, monthly).
Used to measure inflation over time.

| Column | Description |
|---|---|
| date | First day of the reference month |
| geo | Canada or one of the 10 provinces |
| category | CPI product group (for example Food, All-items) |
| cpi | Consumer Price Index value (2002 = 100) |

## Cleaning rules
- Kept Canada and the 10 provinces. Removed territory cities and other urban centres.
- Dropped rows with no reported value (flagged `..`) and zero or negative values.
- Removed the Gasoline group, because the project is about food.
- Dates converted to the first day of each month.

## Database
The cleaned tables are loaded into `data/food.db` (SQLite) as `avg_prices` and `cpi`.
`sql/queries.sql` contains six analysis queries: latest prices by province, cheapest
and most expensive province per product, 12-month food inflation by province and
month, latest food inflation ranking, the food vs all-items inflation gap, and price
change by category since January 2019.

## Power BI measures
| Measure | Definition |
|---|---|
| Food Inflation % | 12-month change in the Food CPI |
| All-items Inflation % | 12-month change in the All-items CPI |
| Food vs All-items Gap | Food Inflation % minus All-items Inflation % |
| Latest Food Inflation % | Food Inflation % in the latest month in the data |
| Latest All-items Inflation % | All-items Inflation % in the latest month |
| Latest Gap | Latest Food Inflation % minus Latest All-items Inflation % |
| Latest Avg Price | Average price in the latest month |
| CPI Change Since Jan 2019 | Percent change in the CPI from January 2019 to the latest month |