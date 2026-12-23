# india-china-trade-analysis-2019-2025
End-to-end India–China bilateral goods trade analysis (2019–2025) using UN Comtrade, SQLite and Power BI Desktop.
# India–China Bilateral Trade Analysis (2019–2025)

End-to-end goods trade project covering 2019–2025 bilateral trade between India and China using UN Comtrade data, SQLite, DAX, and Power BI Desktop.

## Headline Findings (2019–2025)
- **Cumulative Imports:** $715.41B (peak: $149.49B in 2025)
- **Cumulative Exports:** $123.64B ($18.09B in 2025)
- **Cumulative Trade Deficit:** $591.77B (annual deficit widened from $51.12B in 2019 to $131.4B in 2025)
- **Top 2025 Import Drivers:** Electrical machinery (HS 85, $56.98B) and mechanical appliances (HS 84, $31.51B)

## Dashboard Preview
![India–China Bilateral Trade Dashboard](08_powerbi_dashboard_final.png)

## Repository Contents
- `India_China_Trade_Dashboard.pbix` — Interactive Power BI report with DAX measures and year tile slicer
- `india_china_trade.db` & `03_yoy_import_growth.sql` — SQLite database and YoY growth query
- `India_China_Trade_Project_Log_Polished.docx` — 8-day project log
- `01_sql_import_check.png` – `08_powerbi_dashboard_final.png` — Chronological build captures
- `india_china_clean.csv`, `india_china_working.xlsx`, `top_commodities_2025.csv`, `trade_data.csv`, `yearly_trade_summary.csv`, and the UN Comtrade export

## Data Lineage & Scope Note
- SQLite analysis ran on the cleaned Comtrade dataset (`india_china_clean.csv`).
- Power BI uses `trade_data` from the yearly summary table (`yearly_trade_summary.csv`) with dynamic DAX measures for Imports ($B), Exports ($B), and Trade Deficit ($B).
