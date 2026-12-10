
--- 1. Search for which educational field has the most approved courses. 
---    This will give you more information about where the need is in the 
---    labor market in the state's view. The field must contain atlest 20 applications.

WITH beslut_per_omrade AS (
    SELECT
        "Utbildningsområde",
        COUNT(*) FILTER (WHERE "Beslut" = 'Beviljad') AS "Antal beviljade",
        COUNT(*) FILTER (WHERE "Beslut" = 'Avslag') AS "Antal avslag"
    FROM skool.main.edu_app
    WHERE "Utbildningsområde" IS NOT NULL
    GROUP BY "Utbildningsområde"
),
andelar AS (
    SELECT
        *,
        "Antal beviljade" + "Antal avslag" AS antal_totalt,
        100.0 * "Antal beviljade" /
        ("Antal beviljade" + "Antal avslag") AS beviljandegrad
    FROM beslut_per_omrade
)
SELECT
    "Utbildningsområde",
    ROUND(beviljandegrad) AS "Beviljandegrad i procent",
    "Antal beviljade",
    "Antal avslag",
    antal_totalt AS "Totalt antal sökta"
FROM andelar
WHERE antal_totalt >= 20
QUALIFY ROW_NUMBER() OVER (
    ORDER BY beviljandegrad DESC, "Utbildningsområde"
) <= 10
ORDER BY beviljandegrad DESC, "Utbildningsområde";