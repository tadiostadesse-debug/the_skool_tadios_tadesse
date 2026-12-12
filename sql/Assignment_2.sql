--- 1. Rank all educational field after the the percentage of approved applications.
WITH andel AS (
  SELECT 
    "Utbildningsområde",
    COUNT(*) FILTER (WHERE "Beslut" = 'Beviljad') AS antal_beviljad,
    COUNT(*) FILTER (WHERE "Beslut" = 'Avslag' OR "Beslut" = 'Beviljad') AS totalt_antal,
    ROUND(antal_beviljad * 100 / totalt_antal) AS andel_beviljad
  FROM edu_app
  GROUP BY 
    "Utbildningsområde"
  ORDER BY 
    andel_beviljad DESC
)
SELECT  
  "Utbildningsområde",
  andel_beviljad AS "Andel procent beviljade",
  DENSE_RANK() OVER(ORDER BY andel_beviljad DESC) AS Placering,
  antal_beviljad AS "Antal beviljade",
  totalt_antal AS "Totalt antal sökta"
FROM andel
WHERE totalt_antal > 0
ORDER BY placering, "Utbildningsområde"
;



---2.Which education names within Teknik och tillverkning were among approved applications, 
---  both distance and in bound form?

SELECT 
  Utbildningsnamn
FROM edu_app
WHERE
  "Utbildningsområde" = 'Teknik och tillverkning' 
  AND
  Beslut = 'Beviljad'
  AND
  Studieform = 'Distans'

INTERSECT 

SELECT 
  Utbildningsnamn
FROM edu_app
WHERE
  "Utbildningsområde" = 'Teknik och tillverkning' 
  AND
    Beslut = 'Beviljad'
  AND
  Studieform = 'Bunden'


--- 3.Which counties received at least one application approved in Teknik och tillverkning for 
---   distance learning, but none for studies in a bound form?

SELECT "Län"
FROM edu_app
WHERE "Utbildningsområde" = 'Teknik och tillverkning'
  AND Beslut = 'Beviljad'
  AND Studieform = 'Distans'
  AND NOT "Län" = 'Flera kommuner'

EXCEPT

SELECT "Län"
FROM edu_app
WHERE "Utbildningsområde" = 'Teknik och tillverkning'
  AND Beslut = 'Beviljad'
  AND Studieform = 'Bunden'
  AND NOT "Län" = 'Flera kommuner';