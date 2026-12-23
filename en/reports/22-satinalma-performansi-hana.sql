-- Purchasing performance: on-time delivery and fill rate by vendor
-- Uses order lines whose due date is in the selected range. A line is on time if the full quantity arrived on or before the due date.
-- Receipts are goods receipt POs based on the order (BaseType 22). Goods received directly with an A/P invoice are not counted.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS PERIOD_START, CURRENT_DATE AS PERIOD_END FROM DUMMY
), ORDER_LINE AS (
    SELECT b."CardCode" AS VENDOR, s."DocEntry" * 100000 + s."LineNum" AS ID, s."ShipDate" AS DUE, s."InvQty" AS QTY
    FROM "SCHEMA"."OPOR" b
    JOIN "SCHEMA"."POR1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON s."ShipDate" BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I'
), RECEIPTS AS (
    SELECT s."BaseEntry" * 100000 + s."BaseLine" AS ID, b."DocDate" AS DOC_DATE, s."InvQty" AS QTY
    FROM "SCHEMA"."OPDN" b
    JOIN "SCHEMA"."PDN1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND s."BaseType" = 22
), SUMMARY AS (
    SELECT s.VENDOR, s.ID, s.DUE, s.QTY,
           COALESCE(SUM(t.QTY), 0) AS RECEIVED_QTY,
           COALESCE(SUM(CASE WHEN t.DOC_DATE <= s.DUE THEN t.QTY END), 0) AS ON_TIME,
           MAX(t.DOC_DATE) AS LAST_RECEIPT
    FROM ORDER_LINE s
    LEFT JOIN RECEIPTS t ON t.ID = s.ID
    GROUP BY s.VENDOR, s.ID, s.DUE, s.QTY
)
SELECT o.VENDOR AS VENDOR_CODE, c."CardName" AS VENDOR_NAME,
       COUNT(*) AS ORDER_LINES,
       ROUND(100.0 * SUM(CASE WHEN o.ON_TIME >= o.QTY THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN o.ON_TIME < o.QTY THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN o.ON_TIME < o.QTY AND o.LAST_RECEIPT > o.DUE THEN 1.0 * DAYS_BETWEEN(o.DUE, o.LAST_RECEIPT) END), 1) AS AVG_DELAY_DAYS,
       SUM(o.QTY) AS ORDERED, SUM(o.RECEIVED_QTY) AS RECEIVED,
       ROUND(100.0 * SUM(o.RECEIVED_QTY) / NULLIF(SUM(o.QTY), 0), 1) AS FILL_RATE_PCT
FROM SUMMARY o
JOIN "SCHEMA"."OCRD" c ON c."CardCode" = o.VENDOR
GROUP BY o.VENDOR, c."CardName"
ORDER BY ON_TIME_PCT, VENDOR_CODE;
