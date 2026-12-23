-- Net sales by sales employee: based on the sales employee on the document line
-- Cancellations, down payments and discounts are handled as in the monthly sales report.
WITH P AS (
    SELECT CAST('20260101' AS date) AS DATE_FROM, CAST('20261231' AS date) AS DATE_TO
), MOVEMENTS AS (
    SELECT b.DocDate, s.SlpCode, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100) AS SALES, 0 AS RETURN_AMOUNT
    FROM [OINV] b
    JOIN [INV1] s ON s.DocEntry = b.DocEntry
    WHERE b.CANCELED = 'N'
    UNION ALL
    SELECT b.DocDate, s.SlpCode, 0, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100)
    FROM [ORIN] b
    JOIN [RIN1] s ON s.DocEntry = b.DocEntry
    WHERE b.CANCELED = 'N' AND COALESCE(s.BaseType, -1) <> 203
)
SELECT h.SlpCode AS SALES_EMPLOYEE_NO, e.SlpName AS SALES_EMPLOYEE,
       SUM(h.SALES) AS SALES, SUM(h.RETURN_AMOUNT) AS RETURN_AMOUNT, SUM(h.SALES - h.RETURN_AMOUNT) AS NET_SALES
FROM MOVEMENTS h
JOIN P p ON h.DocDate BETWEEN p.DATE_FROM AND p.DATE_TO
LEFT JOIN [OSLP] e ON e.SlpCode = h.SlpCode
GROUP BY h.SlpCode, e.SlpName
ORDER BY NET_SALES DESC, SALES_EMPLOYEE_NO;
