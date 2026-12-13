import duckdb
from IPython.display import display

with duckdb.connect("../database/skool.duckdb") as conn:

    conn.sql("""
        CREATE OR REPLACE TABLE tables_combined AS
            SELECT
                a."Diarienummer",
                a."Utbildningsnamn",
                a."Utbildningsanordnare administrativ enhet",
                a."Beslut" AS application_decision,
                b."Beslut" AS municipality_decision,
                b."Län",
                b."Kommun"
            FROM
                edu_app AS a
            INNER JOIN
                app_multi_counties AS b
            ON
                a."Diarienummer" = b."Diarienummer";
    
        """)

    main_dataset = conn.sql("SELECT * FROM edu_app").df()
    flera_kommuner = conn.sql("SELECT * FROM app_multi_counties").df()
    combined_tables = conn.sql("SELECT * FROM tables_combined").df()

display(main_dataset)
display(flera_kommuner)
display(combined_tables)