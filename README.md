# BioVanguard Pharma — Commercial Rx & HCP Lakehouse

End-to-end Medallion Architecture (Bronze → Silver → Gold) implemented on Databricks Unity Catalog (`biovanguard_pharma`) for Agilisium Batch 15 Data Engineering.

## Repository Structure
- `notebooks/` — `00_setup.ipynb`, `01_bronze_ingestion.ipynb`, `02_silver_cleansing.ipynb`, `03_gold_modeling.ipynb`, `04_dashboard_queries.sql`
- `docs/` — `B15_Aayushi_Pharma_Medallion_Doc_v1.0.pdf`
- `evidence/` — Unity Catalog, Day 1/Day 2 watermarks, SCD Type 2, BI Dashboard, and Genie Space screenshots

## Key Highlights
- **Incremental ETL & SCD2:** Watermark-driven Day 1 → Day 2 loads (`etl_control_table`) and SCD Type 2 tracking on `gld_dim_hcp`.
- **Data Quality:** Quarantined negative `trx_qty` (`RX-5015`) into `slv_rx_quarantine` instead of applying `ABS()`.
- **Published Metrics:** `$887,494` Gross Sales | `$90,206` Discounts | `$797,288` Net Sales | `32.7%` NRx Share.

## Links
- **Published Databricks BI Dashboard:** <https://dbc-541aadfe-974c.cloud.databricks.com/dashboardsv3/01f1ff84041816ca86eb972fbb4c1aa6/published?o=7474648779084849>
