-- Q1: General overview
SELECT COUNT(*) AS total_lignes,
   ROUND(SUM(Price), 2) AS total_prix,
   ROUND(AVG(Price), 2) AS prix_moyen
FROM voitures;

-- Q2: Missing values
SELECT COUNT(*) AS valeurs_vides
FROM voitures
WHERE "Brand" IS NULL OR "Brand" = ''
   OR Price IS NULL OR Price = '';

-- Q3: Duplicate check (rows vs distinct Car_ID)
SELECT COUNT(*) AS total_lignes,
   COUNT(DISTINCT Car_ID) AS total_cars
FROM voitures;

-- Q4: Average price by brand
SELECT Brand,
   COUNT(*) AS n_cars,
   ROUND(AVG(Price), 2) AS prix_moyen
FROM voitures
GROUP BY Brand
ORDER BY prix_moyen DESC;

-- Q5: Number of cars by fuel type
SELECT Fuel_Type,
   COUNT(*) AS n_cars
FROM voitures
GROUP BY Fuel_Type;

-- Q6: Average price by transmission
SELECT Transmission,
   COUNT(*) AS n_cars,
   ROUND(AVG(Price), 2) AS prix_moyen
FROM voitures
GROUP BY Transmission;

-- Q7: Brand and transmission together
SELECT Transmission, Brand,
   COUNT(*) AS n_cars,
   ROUND(AVG(Price), 2) AS prix_moyen
FROM voitures
GROUP BY Brand, Transmission
ORDER BY prix_moyen DESC