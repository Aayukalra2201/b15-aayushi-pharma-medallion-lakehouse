-- Each block is one dataset in a Databricks AI/BI dashboard (Data tab > Create from SQL)

-- 1. KPI cards (six Counter widgets)
SELECT SUM(gross_sales_amt) AS total_gross_sales, SUM(discount_amt) AS total_discounts,
       SUM(net_sales_amt) AS total_net_sales, SUM(trx_qty) AS total_trx, SUM(nrx_qty) AS total_nrx,
       ROUND(SUM(nrx_qty) * 100.0 / NULLIF(SUM(trx_qty), 0), 2) AS overall_nrx_share_pct
FROM biovanguard_pharma.gold.vw_commercial_rx_analytics;

-- 2. Brand and therapeutic area (Bar: X brand_name; Y net_sales and rebate_accrual, grouped)
SELECT therapeutic_area, brand_name, SUM(net_sales_amt) AS net_sales, SUM(expected_rebate_amt) AS rebate_accrual
FROM biovanguard_pharma.gold.vw_commercial_rx_analytics
GROUP BY therapeutic_area, brand_name ORDER BY net_sales DESC;

-- 3. Territory and tier (Stacked bar: X territory_code; Y net_sales; Color tier)
SELECT territory_code, tier, SUM(net_sales_amt) AS net_sales, SUM(trx_qty) AS trx
FROM biovanguard_pharma.gold.vw_commercial_rx_analytics
GROUP BY territory_code, tier;

-- 4. Channel and payer mix (Pie/donut on channel; grouped bar on payer_type)
SELECT channel, payer_type, SUM(net_sales_amt) AS net_sales
FROM biovanguard_pharma.gold.vw_commercial_rx_analytics
GROUP BY channel, payer_type;

-- 5. Daily trend (Line, dual axis: net_sales and trx by rx_date). Includes 9 Dec once Day 2 is loaded.
SELECT rx_date, SUM(net_sales_amt) AS net_sales, SUM(trx_qty) AS trx
FROM biovanguard_pharma.gold.vw_commercial_rx_analytics
GROUP BY rx_date ORDER BY rx_date;

-- 6. Exception panel (Table)
SELECT hcp_id, source_hcp_id, full_name, email, email_raw, rx_id, net_sales_amt, is_email_valid, is_orphan_hcp
FROM biovanguard_pharma.gold.vw_commercial_rx_analytics
WHERE is_email_valid = FALSE OR is_orphan_hcp = TRUE
ORDER BY is_orphan_hcp DESC, net_sales_amt DESC;
