SELECT
    Country_Name,
    Value AS Population
FROM
    un_population
WHERE
    Year = 2014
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
    Value DESC;