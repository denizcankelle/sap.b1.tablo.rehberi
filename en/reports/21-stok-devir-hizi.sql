-- Inventory turnover: issues divided by average stock, and days on hand
-- Average stock = (opening + closing) / 2, in quantity. DAYS is the number of days in the period.
-- Issues: A/R invoices (13), deliveries (15) and goods issues (60) minus returns (16) and credit memos (14).
WITH P AS (
    SELECT CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 365 AS DAYS
), STOCK_SUMMARY AS (
    SELECT n.ItemCode AS ITEM,
           SUM(CASE WHEN n.DocDate < P.PERIOD_START THEN n.InQty - n.OutQty ELSE 0 END) AS OPENING_QTY,
           SUM(n.InQty - n.OutQty) AS CLOSING_QTY,
           SUM(CASE WHEN n.DocDate >= P.PERIOD_START AND n.TransType IN (13, 14, 15, 16, 60) THEN n.OutQty - n.InQty ELSE 0 END) AS ISSUED_QTY
    FROM [OINM] n
    CROSS JOIN P
    WHERE n.DocDate < DATEADD(day, 1, P.PERIOD_END)
    GROUP BY n.ItemCode
)
SELECT k.ITEM AS ITEM_CODE, i.ItemName AS ITEM_NAME,
       k.OPENING_QTY AS OPENING, k.CLOSING_QTY AS CLOSING, k.ISSUED_QTY AS ISSUED,
       ROUND(k.ISSUED_QTY / NULLIF((k.OPENING_QTY + k.CLOSING_QTY) / 2.0, 0), 2) AS TURNOVER,
       ROUND(P.DAYS * (k.OPENING_QTY + k.CLOSING_QTY) / 2.0 / NULLIF(k.ISSUED_QTY, 0), 0) AS DAYS_ON_HAND
FROM STOCK_SUMMARY k
CROSS JOIN P
JOIN [OITM] i ON i.ItemCode = k.ITEM
WHERE k.ISSUED_QTY <> 0 OR k.OPENING_QTY <> 0 OR k.CLOSING_QTY <> 0
ORDER BY TURNOVER DESC, ITEM_CODE;
