# the_skool_tadios_tadesse
Database management assignment.

# The Skool: Analysis of MYH Application Decisions

This database management project uses DuckDB and SQL to analyze applications to run higher education programs in Sweden. The goal is to help The Skool compare fields of study and study formats, and decide which ones to investigate further.

## Data

The data comes from the [Swedish National Agency for Higher Vocational Education (MYH), application round 2025, with decisions issued in 2026](https://www.myh.se/yrkeshogskolan/resultat-ansokningsomgangar/resultat-for-program). The project uses two sheets from the [Excel workbook](data/resultat-ansokningsomgang-2025.xlsx):

- ** Table 3:** 1,184 applications. Of these, 462 were approved, 721 were rejected, and one was withdrawn. The approval rate was calculated by dividing approvals by the sum of approvals and rejections.
- ** Table 4:** 836 municipality-level rows covering 295 applications that span multiple municipalities. The two tables can be joined using the application reference number (`Diarienummer`).

## Analysis and results

[Assignment 1](sql/assignment_1.sql) explores applications and decisions by field of study, program, and county, as well as the split between distance and on-campus study.

[Assignment 2](sql/Assignment_2.sql) answers three follow-up questions:

1. **Which fields of study had the highest approval rates?** I used `DENSE_RANK()` to rank the fields. Engineering and Manufacturing (`Teknik och tillverkning`) had the most approvals, **117 out of 220 decisions**, and ranked fourth by approval rate at about **53%**.
2. **Which program names in Engineering and Manufacturing appeared among approved applications in both study formats?** Using `INTERSECT`, I found **six names** that appeared among approvals for both distance and on-campus study, including `Elkraftsingenjör` and `Underhållstekniker`.
3. **Which counties had approvals for distance study but none for on-campus study?** Using `EXCEPT`, I found **Jämtland and Södermanland** for Engineering and Manufacturing. This does not show whether on-campus applications were rejected or whether none were submitted.

![Approval rates by field of study](images/approval_rate.png)

## Bonus: Python and DuckDB

In the [Jupyter notebook](jupyter_notebook/Assignment.ipynb), I load both Excel sheets and use a `LEFT JOIN` on the application reference number. This keeps all **1,184 applications**, but produces **1,725 rows** because one application can cover several municipalities. I found **295 applications** that covered multiple municipalities and **none** with different decisions across municipalities under the same application reference number.

![Approval rates by field of study](images/table_combined.png)

## How to run the project

1. Run `uv sync` from the repository root to install the dependencies defined in `pyproject.toml` and `uv.lock`. The project specifies Python 3.14.
2. Open [Assignment.ipynb](jupyter_notebook/Assignment.ipynb) in VS Code and select the project's `.venv` as the kernel. Run the data-loading cell first. The notebook's relative paths assume `jupyter_notebook/` is the working directory.
3. The notebook creates the tables in `database/skool2.duckdb`. Connect to that database in DuckDB and run the queries in [Assignment 1](sql/assignment_1.sql) and [Assignment 2](sql/Assignment_2.sql) individually. For the bonus analysis, continue with the remaining notebook cells.

## Use of AI

I used ChatGPT to brainstorm analysis questions, understand and troubleshoot SQL and Jupyter, and structure this README.