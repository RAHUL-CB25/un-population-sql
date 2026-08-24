CREATE TABLE un_population(
    Country_Name VARCHAR(100),
    Country_Code VARCHAR(3),
    Year INT,
    Value Numeric
);

\copy un_population FROM 'data/population.csv' DELIMITER ',' CSV HEADER;