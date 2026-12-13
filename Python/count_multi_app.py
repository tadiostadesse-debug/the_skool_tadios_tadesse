import duckdb
from IPython.display import display

### How many applications are there with multipul locations

with duckdb.connect("../database/skool.duckdb") as conn:
        
        amount_of_app = conn.sql("""
            SELECT 
                COUNT(DISTINCT Diarienummer) AS "Antal ansökningar med flera orter",
            FROM tables_combined
            WHERE
                application_county = 'Flera kommuner';
      
        """).df()

display(amount_of_app)