SELECT
    Year,
    SUM(Value) AS total_population
FROM
    un_population
WHERE
    Country_Name IN (
        'Afghanistan',
        'Bangladesh',
        'Bhutan',
        'India',
        'Maldives',
        'Nepal',
        'Pakistan',
        'Sri Lanka'
    )
GROUP BY
    Year
ORDER BY
    Year;