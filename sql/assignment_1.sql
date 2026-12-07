--- a) Antal ansökningar per utbildningsområde, sorterat på flest ansökningar.

SELECT 
  "Utbildningsområde",
  SUM("Sökta platser totalt") AS "Totalt sökta platser" 
FROM 
  edu_app
GROUP BY
  "Utbildningsområde"
ORDER BY
  "Totalt sökta platser" DESC;


--- b) Antal BEVILJADE ansökningar per utbildningsområde.

SELECT 
  "Utbildningsområde",
  SUM("Beviljade platser totalt") AS "Totalt antalet beviljade platser"
FROM 
  edu_app
GROUP BY
  "Utbildningsområde"
ORDER BY
  "Totalt antalet beviljade platser" DESC;


--- c) Antal AVSLAGNA ansökningar per utbildningsområde.

SELECT 
  "Utbildningsområde",
  (SUM("Sökta platser totalt") - SUM("Beviljade platser totalt")) AS "Antalet avslagna ansökningar per område" 
FROM 
  edu_app
GROUP BY
  "Utbildningsområde"
ORDER BY
  "Antalet avslagna ansökningar per område" DESC;


--- d) Antal BEVILJADE ansökningar per utbildningsnamn inom Data/IT

SELECT 
  "Utbildningsområde",
  SUM("Beviljade platser totalt") AS "Antal beviljade platser"
FROM 
  edu_app
GROUP BY
  "Utbildningsområde"
HAVING
  "Utbildningsområde" IN ('Data/IT')


-- e) Antal AVSLAGNA ansökningar per utbildningsnamn inom Data/IT

SELECT 
  "Utbildningsområde",
  (SUM("Sökta platser totalt") - SUM("Beviljade platser totalt")) AS "Antalet avslagna ansökningar i området"
FROM 
  edu_app
GROUP BY
  "Utbildningsområde"
HAVING
  "Utbildningsområde" IN ('Data/IT')


--- f) Antal BEVILJADE ansökningar per utbildningsanordnare administrativ enhet & utbildningsnamn, inom Data/IT

SELECT 
  "Utbildningsanordnare administrativ enhet",
  "Utbildningsnamn",
  SUM("Beviljade platser totalt") AS "Summan av beviljade platser",
FROM 
  edu_app
WHERE
  "Utbildningsområde" = 'Data/IT'
GROUP BY 
  "Utbildningsanordnare administrativ enhet",
  Utbildningsnamn;
 