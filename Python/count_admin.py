import duckdb
from IPython.display import display

### Wich administrator has the most applications in multipul counties.

with duckdb.connect("../database/skool.duckdb") as conn:
        
        top_admin = conn.sql("""
            SELECT
                "Utbildningsanordnare administrativ enhet",
                COUNT("Utbildningsanordnare administrativ enhet") AS "Antal ansökningar ",
            FROM tables_combined
            WHERE application_county = 'Flera kommuner'
            GROUP BY "Utbildningsanordnare administrativ enhet"
            ORDER BY "Antal ansökningar " DESC, LIMIT 1 ;
        """).df()

display(top_admin)