--- a) Antal ansökningar per utbildningsområde, sorterat på flest ansökningar.
SELECT 
  "Utbildningsområde",
  COUNT(*) AS "Utbildningar" 
FROM 
  edu_app
GROUP BY
  "Utbildningsområde"
ORDER BY
  "Utbildningar" DESC;


--- b) Antal BEVILJADE ansökningar per utbildningsområde.
SELECT 
  "Utbildningsområde",
  COUNT(*) AS "Antal beviljade utbildningar" 
FROM 
  edu_app
WHERE
  "Beslut" = 'Beviljad'
GROUP BY
  "Utbildningsområde"
ORDER BY
  "Antal beviljade utbildningar" DESC;



--- c) Antal AVSLAGNA ansökningar per utbildningsområde.
SELECT 
  "Utbildningsområde",
  COUNT(*) AS "Antal avslaga Utbildningar" 
FROM 
  edu_app
WHERE
  "Beslut" = 'Avslag'
GROUP BY
  "Utbildningsområde"
ORDER BY
  "Antal avslaga Utbildningar" DESC;


--- d) Antal BEVILJADE ansökningar per utbildningsnamn inom Data/IT
SELECT 
  Utbildningsnamn,
  COUNT(*) AS "Antal beviljad utbildningar" 
FROM 
  edu_app
WHERE
  "Beslut" = 'Beviljad'
AND 
  "Utbildningsområde" = 'Data/IT'
GROUP BY
  Utbildningsnamn
ORDER BY
  "Antal beviljad utbildningar" DESC;




--- e) Antal AVSLAGNA ansökningar per utbildningsnamn inom Data/IT
SELECT 
  Utbildningsnamn,
  COUNT(*) AS "Antal avslagna utbildningar" 
FROM 
  edu_app
WHERE
  "Beslut" = 'Avslag'
AND 
  "Utbildningsområde" = 'Data/IT'
GROUP BY
  Utbildningsnamn
ORDER BY
  "Antal avslagna utbildningar" DESC;


--- f) Antal BEVILJADE ansökningar per utbildningsanordnare administrativ enhet & utbildningsnamn, inom Data/IT
SELECT 
  "Utbildningsanordnare administrativ enhet",
  "Utbildningsnamn",
  COUNT(*) AS "Summan av beviljade ansökningar",
FROM 
  edu_app
WHERE
  "Utbildningsområde" = 'Data/IT'
  AND Beslut = 'Beviljad'
GROUP BY 
  "Utbildningsanordnare administrativ enhet",
  Utbildningsnamn
ORDER BY 
  "Summan av beviljade ansökningar";


 
 --- g) Topp 5 län efter antal beviljade ansökningar
SELECT 
  "Län",
  COUNT(*) AS "Summan av beviljade ansökningar",
FROM 
  edu_app
WHERE NOT
  "Län" = 'Flera kommuner'
  AND 
  Beslut = 'Beviljad'
GROUP BY 
  "Län"
ORDER BY 
  "Summan av beviljade ansökningar" DESC,
  LIMIT (5);
 

--h) Andel distans och andel bundna utbildningar inom respektive utbildingsområde
SELECT 
  *
  EXCLUDE (Bunden, Distans)
FROM (

  SELECT
    "Utbildningsområde",
    COUNT(*) FILTER (Studieform = 'Bunden') AS Bunden,
    COUNT(*) FILTER (Studieform = 'Distans') AS Distans,
    ROUND(Bunden/(Bunden+Distans)*100) AS "Andel procent Bundna utbildningar",
    (100-("Andel procent Bundna utbildningar")) AS "Andel procent Distans utbildningar",
  FROM
    edu_app
  GROUP BY
    "Utbildningsområde"
)
ORDER BY 
  "Utbildningsområde";


--i) Antal utbildningar som innehåller ordet AI
SELECT 
  Utbildningsnamn,
  COUNT(*) AS "Antal utbildningar"
FROM 
  edu_app
WHERE
  'AI' IN Utbildningsnamn
GROUP BY
  Utbildningsnamn
  ;