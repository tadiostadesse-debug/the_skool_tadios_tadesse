import duckdb
from IPython.display import display

# Check if any specific application has diffrent Beslut in diffrent counties

with duckdb.connect("../database/skool.duckdb") as conn:
        
        olika_beslut = conn.sql("""

           SELECT
                "Diarienummer",
                COUNT(DISTINCT "Kommun") AS antal_kommuner,
                COUNT(DISTINCT municipality_decision) AS antal_olika_beslut
            FROM tables_combined
            GROUP BY "Diarienummer"
            HAVING COUNT(DISTINCT "Kommun") > 1
            AND COUNT(DISTINCT municipality_decision) > 1;
        """).df()

display(olika_beslut)

print(f"Antal ansökningar med olika kommunbeslut: {len(olika_beslut)}")