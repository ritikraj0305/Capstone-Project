#Top 5 Funds by AUM

SELECT
    f.scheme_name,
    SUM(a.aum) AS total_aum
FROM fact_aum a
JOIN dim_fund f
ON a.fund_id=f.fund_id
GROUP BY f.scheme_name
ORDER BY total_aum DESC
LIMIT 5;

#Average NAV Per Month
SELECT
    d.month_name,
    AVG(n.nav) avg_nav
FROM fact_nav n
JOIN dim_date d
ON n.date_id=d.date_id
GROUP BY d.month_name;

#SIP YoY Growth
SELECT
    d.year,
    SUM(amount) total_sip
FROM fact_transactions t
JOIN dim_date d
ON t.date_id=d.date_id
WHERE transaction_type='SIP'
GROUP BY d.year;

#Transactions By State
SELECT
    state,
    COUNT(*) transactions
FROM fact_transactions
GROUP BY state
ORDER BY transactions DESC;

#Expense Ratio Less Than 1%
SELECT *
FROM dim_fund
WHERE expense_ratio < 1;

#Best 5 Year Returns
SELECT
    f.scheme_name,
    p.returns_5yr
FROM fact_performance p
JOIN dim_fund f
ON p.fund_id=f.fund_id
ORDER BY p.returns_5yr DESC
LIMIT 10;

#Highest Sharpe Ratio
SELECT
    f.scheme_name,
    p.sharpe_ratio
FROM fact_performance p
JOIN dim_fund f
ON p.fund_id=f.fund_id
ORDER BY sharpe_ratio DESC
LIMIT 10;

#Lowest Beta Funds
SELECT
    f.scheme_name,
    p.beta
FROM fact_performance p
JOIN dim_fund f
ON p.fund_id=f.fund_id
ORDER BY beta ASC
LIMIT 10;

#Average AUM By Category
SELECT
    category,
    AVG(aum)
FROM fact_aum a
JOIN dim_fund f
ON a.fund_id=f.fund_id
GROUP BY category;

#Risk Level Distribution
SELECT
    risk_level,
    COUNT(*) total_funds
FROM dim_fund
GROUP BY risk_level;
