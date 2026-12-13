-- Creating database from xlsx file from sheet 3
CREATE OR REPLACE TABLE edu_app AS
    SELECT * FROM read_xlsx('
        ../data/resultat-ansokningsomgang-2025.xlsx', -- Path to xlsx file
        range ='A7:AB1191',                           -- The cells containing
        header = true,                                -- Cells contains header for columns
        sheet = 'Tabell 3'                            -- Read only sheet 3
        );

---  Creating tabel from same xlsx file from  sheet 4
CREATE OR REPLACE TABLE app_multi_counties AS
    SELECT * FROM read_xlsx('
    ../data/resultat-ansokningsomgang-2025.xlsx', 
    range ='A7:I843', 
    header = true ,
    sheet = 'Tabell 4'                               -- Read only sheet 4
    );
            