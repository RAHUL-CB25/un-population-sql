SELECT
    Year,
    Country_Name,
    Value AS population
FROM
    un_population
WHERE
    Year BETWEEN 2004
    AND 2014
    AND Country_Name IN (
        'Brunei Darussalam',
        'Cambodia',
        'Singapore',
        'Indonesia',
        'Laos',
        'Malaysia',
        'Myanmar',
        'Philippines',
        'Thailand',
        'Viet Nam'
    )
ORDER BY
    Year,
    Country_Name;