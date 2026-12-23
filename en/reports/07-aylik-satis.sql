-- Monthly sales: invoices minus credit memos, excluding VAT and net of the document discount
-- CANCELED = 'N' leaves out both the canceled (Y) and the cancellation (C) document.
-- Down payment invoices (ODPI) do not count as sales; for the same reason, credit memo lines that reverse a down payment (BaseType = 203) are left out.
-- Freight added to the document is not included.
WITH P AS (
    SELECT CAST('20260101' AS date) AS DATE_FROM, CAST('20261231' AS date) AS DATE_TO
), MOVEMENTS AS (
    SELECT b.DocDate, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100) AS SALES, 0 AS RETURN_AMOUNT
    FROM [OINV] b
    JOIN [INV1] s ON s.DocEntry = b.DocEntry
    WHERE b.CANCELED = 'N'
    UNION ALL
    SELECT b.DocDate, 0, s.LineTotal * (1 - COALESCE(b.DiscPrcnt, 0) / 100)
    FROM [ORIN] b
    JOIN [RIN1] s ON s.DocEntry = b.DocEntry
    WHERE b.CANCELED = 'N' AND COALESCE(s.BaseType, -1) <> 203
)
SELECT CONVERT(char(7), h.DocDate, 120) AS SALES_MONTH,
       SUM(h.SALES) AS SALES, SUM(h.RETURN_AMOUNT) AS RETURN_AMOUNT, SUM(h.SALES - h.RETURN_AMOUNT) AS NET_SALES
FROM MOVEMENTS h
JOIN P p ON h.DocDate BETWEEN p.DATE_FROM AND p.DATE_TO
GROUP BY CONVERT(char(7), h.DocDate, 120)
ORDER BY SALES_MONTH;
