SELECT
    Year,
    Value AS population
FROM
    un_population
WHERE
    Country_Name = 'India'
ORDER BY
    Year;