WITH yearly_imports AS (
    SELECT
        year,
        ROUND(SUM(trade_value_usd) / 1e9, 2) AS imports_bn_usd
    FROM trade_data
    WHERE trade_flow = 'Import'
    GROUP BY year
)
SELECT
    year,
    imports_bn_usd,
    LAG(imports_bn_usd) OVER (ORDER BY year) AS prev_year_imports,
    ROUND(imports_bn_usd - LAG(imports_bn_usd) OVER (ORDER BY year), 2) AS yoy_change_bn_usd,
    ROUND(
        (imports_bn_usd - LAG(imports_bn_usd) OVER (ORDER BY year))
        / LAG(imports_bn_usd) OVER (ORDER BY year) * 100,
    2) AS yoy_growth_pct
FROM yearly_imports
ORDER BY year;