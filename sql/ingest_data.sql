--- Creating database from xlsx file
CREATE OR REPLACE TABLE edu_app AS
    SELECT * FROM read_xlsx('
        ../data/resultat-ansokningsomgang-2025.xlsx', 
        range ='A7:AB1191', 
        header = true,
        sheet = 'Tabell 3'
        );