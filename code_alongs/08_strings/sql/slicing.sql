SELECT
    'I stand on the shoulders of GIANTS - Newton' AS quote,
    42 AS cool_number;

-- Subquery
SELECT
    quote,
    quote[: 5] AS sliced,
    SUBSTR(quote, 1, 5), -- in other SQL dialects
    quote[-1] AS sliced_last,
    quote[-6:]
FROM
    (
        SELECT
            'I stand on the shoulders of GIANTS - Newton' AS quote
    );