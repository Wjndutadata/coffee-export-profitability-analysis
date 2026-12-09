# Coffee Export Profitability Analysis

## Project Overview
This project analyses the profitability of a coffee export business using SQL and Power BI. The aim was to understand how coffee grades and suppliers contributed to export quantity and gross profit, and to identify opportunities for improving business performance.

## Business Questions
- Which coffee grades generate the highest gross profit?
- Which grades contribute the most export quantity?
- Which suppliers contribute most to total gross profit?
- Which suppliers achieve the highest gross profit per kilogram?
- What areas should the business investigate to improve profitability?

## Tools Used
- **PostgreSQL:** Data querying, joining, aggregation and validation.
- **SQL:** Data analysis and business calculations.
- **DBeaver / pgAdmin 4:** Database management.
- **Power BI Desktop:** Dashboard development and data visualisation.
- **DAX:** Creation of key performance measures.

## Key Findings
- Grade AB generated the highest total gross profit at approximately $81,082.34.
- Grade AA achieved the highest gross profit per kilogram at approximately $0.93.
- Grade C accounted for the largest export quantity (165,038 kg) but generated a gross loss of approximately $14,094.60.
- Eastern Star recorded the highest total supplier gross profit in the practice dataset.
- Kifaru recorded the highest supplier gross profit per kilogram.

## Recommendations
- Investigate the factors contributing to Grade C losses, including purchasing, processing and transportation costs.
- Explore quality improvement and cost-reduction opportunities.
- Evaluate supplier performance using both total contribution and gross profit per kilogram.
- Conduct further cost-benefit analysis before making significant sourcing changes.

## Data Limitations
This project uses a synthetic 80-row practice dataset. The supplier assignments for 72 of the 80 lots were generated for training purposes. Therefore, supplier-level findings are illustrative and should not be treated as verified real-world supplier performance.

The dataset does not include detailed purchasing, processing, production or transportation costs. Further data would be required to establish the causes of losses.

## Project Structure
- `SQL/` — SQL queries used in the analysis.
- `PowerBI/` — Power BI report.
- `Documentation/` — Detailed project case study.
- `Data/` — Practice datasets.

## Conclusion
The analysis demonstrates how SQL and Power BI can be used together to investigate business profitability, identify performance patterns and support evidence-based recommendations.
