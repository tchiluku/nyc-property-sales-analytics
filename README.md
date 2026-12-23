# Property Sales Data Integration & Analytics

**Data Management Fundamentals · Carnegie Mellon University · Fall 2026**

This collaborative data warehouse project focused on integrating and transforming 2020–2025 property sales data for analytics and reporting. As part of the broader project, we integrated NYC real estate, tax assessment, building classification, and street tree census data into a SQLite data warehouse to support structured analysis of properties and neighborhoods.

**Tools:** Tableau Prep Builder · SQL · SQLite · Excel/CSV

## Project scope

| Warehouse table | Rows |
|---|---:|
| PropertySale | 418,600 |
| AnnualSalesByNeighborhood | 24,430 |
| TaxAssessment | 1,153,984 |
| BuildingClass | 222 |
| TreeCensus | 666,134 |
| MatView_BlockSummaries | 28,813 |
| MatView_MultipleParcelOwners | 99,009 |

Counts reflect the supplied final warehouse, not the number of unique properties across all tables.

## Property sales ETL (my primary contribution)

I built a Tableau Prep workflow to combine six years of sales data (2020–2025) and transform inconsistent source records into analysis-ready outputs.

![Property sales Tableau Prep workflow](tableau-prep-flow.png)

1. Union annual source sheets and standardize fields, borough names and neighborhoods.
2. Normalize addresses and apartment numbers, including extracting apartment information from addresses.
3. Validate selected fields such as square footage and year built; construct a ten-digit parcel identifier from borough, block and lot.
4. Rank potential duplicate transactions by sale price within groups sharing parcel, address, apartment and sale date.
5. Calculate a rule-based fair-market-value confidence score and finalize the property sales output.
6. Filter qualifying sales (confidence ≥ 0.8), then summarize sale count and average sale price by year, neighborhood and building class.

The confidence score is a project-specific price-based heuristic rather than a validated market valuation model. It may exclude genuine low-price sales.

## Additional team contributions

- Cleaned and transformed street tree census records in Tableau Prep.
- Integrated building class lookup information.
- Created SQL scripts to refresh block-level and multiple-parcel-owner summaries for 2025, including property counts, building counts, square footage and assessed values.

![Tree census Tableau Prep workflow](tree-census-flow.png)

## Review the outputs

- [Annual neighborhood sales summary](annual-sales-by-neighborhood.csv) — actual aggregate output exported from the final SQLite warehouse.
- [SQL materialized-summary scripts](materialized-summaries.sql) — team SQL for the block and owner summaries.
- Workflow diagrams above are extracted directly from our original Tableau Prep project files.

The original packaged Tableau Prep workflows are available under [Releases](https://github.com/tchiluku/nyc-property-sales-analytics/releases/tag/v1.0). The full SQLite database is omitted due to its size.

This was a team project; the property sales ETL was my primary responsibility, and the remaining components were a collaborative effort.

## What I learned

The project reinforced the importance of consistent identifiers, reproducible transformations, data validation and clearly defined metrics. I also used AI as a learning and troubleshooting resource while developing familiarity with Tableau Prep, validating suggestions against the actual data and workflow outputs.
