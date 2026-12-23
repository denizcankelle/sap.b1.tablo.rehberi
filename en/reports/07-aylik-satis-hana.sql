-- Monthly sales: invoices minus credit memos, excluding VAT and net of the document discount
-- CANCELED = 'N' leaves out both the canceled (Y) and the cancellation (C) document.
-- Down payment invoices (ODPI) do not count as sales; for the same reason, credit memo lines that reverse a down payment (BaseType = 203) are left out.
-- Freight added to the document is not included.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS DATE_FROM, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS DATE_TO FROM DUMMY
), MOVEMENTS AS (
    SELECT b."DocDate", s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) AS SALES, 0 AS RETURN_AMOUNT
    FROM "SCHEMA"."OINV" b
    JOIN "SCHEMA"."INV1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N'
    UNION ALL
    SELECT b."DocDate", 0, s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100)
    FROM "SCHEMA"."ORIN" b
    JOIN "SCHEMA"."RIN1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND COALESCE(s."BaseType", -1) <> 203
)
SELECT TO_VARCHAR(h."DocDate", 'YYYY-MM') AS SALES_MONTH,
       SUM(h.SALES) AS SALES, SUM(h.RETURN_AMOUNT) AS RETURN_AMOUNT, SUM(h.SALES - h.RETURN_AMOUNT) AS NET_SALES
FROM MOVEMENTS h
JOIN P p ON h."DocDate" BETWEEN p.DATE_FROM AND p.DATE_TO
GROUP BY TO_VARCHAR(h."DocDate", 'YYYY-MM')
ORDER BY SALES_MONTH;
