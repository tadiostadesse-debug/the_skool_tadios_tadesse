import duckdb


with duckdb.connect("../database/skool.duckdb") as conn:
    
    
    create_db = conn.sql("""
        
        CREATE OR REPLACE TABLE edu_app AS
            SELECT * FROM read_xlsx(
            '../data/resultat-ansokningsomgang-2025.xlsx', 
            range ='A7:AB1191', 
            header = true,
            sheet = 'Tabell 3');
    
        CREATE OR REPLACE TABLE app_multi_counties AS
            SELECT * FROM read_xlsx(
                '../data/resultat-ansokningsomgang-2025.xlsx', 
                range ='A7:I843', 
                header = true ,
                sheet = 'Tabell 4');
            
    """)
