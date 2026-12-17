# Used Cars Analysis with SQL

Tools: SQLite, DB Browser for SQLite  

Dataset: Second Hand Car Price Prediction (Kaggle, user sujithmandala)

## Steps
- Imported 100 cars into SQLite and checked data quality (0 missing values, 0 duplicate Car_ID)
- Analyzed prices by brand, fuel type and transmission

## Key findings
- German brands (BMW, Mercedes, Audi) have the highest average prices; Maruti, Hyundai and Tata the lowest
- Fuel types are balanced: 52 petrol and 48 diesel cars
- Automatic cars average about 2.16M vs 0.80M for manual (about 2.7x)
- Part of the gap comes from brand mix (all BMW, Mercedes and Audi are automatic), but automatics are also pricier within Ford, Toyota, Volkswagen and Hyundai
- Several brand/transmission groups have only 1-2 cars, so results are indicative, not conclusive
- Prices are shown as in the dataset (currency not verified)

## Files
- requetes_voitures.sql: all queries with comments
- cars.csv: source data
