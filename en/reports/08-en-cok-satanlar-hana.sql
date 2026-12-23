-- Best-selling items: top 50 by net sales amount
-- Quantity is in the inventory unit of measure. Credit memos without an inventory posting (such as price differences) reduce only the amount, not the quantity.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS DATE_FROM, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS DATE_TO FROM DUMMY
), MOVEMENTS AS (
    SELECT b."DocDate", s."ItemCode", s."InvQty" AS QTY,
           s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) AS AMOUNT
    FROM "SCHEMA"."OINV" b
    JOIN "SCHEMA"."INV1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I'
    UNION ALL
    SELECT b."DocDate", s."ItemCode", CASE WHEN s."NoInvtryMv" = 'Y' THEN 0 ELSE -s."InvQty" END,
           -s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100)
    FROM "SCHEMA"."ORIN" b
    JOIN "SCHEMA"."RIN1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I' AND COALESCE(s."BaseType", -1) <> 203
)
SELECT TOP 50 h."ItemCode" AS ITEM_CODE, i."ItemName" AS ITEM_NAME, i."InvntryUom" AS UOM,
       SUM(h.QTY) AS NET_QTY, SUM(h.AMOUNT) AS NET_AMOUNT
FROM MOVEMENTS h
JOIN P p ON h."DocDate" BETWEEN p.DATE_FROM AND p.DATE_TO
JOIN "SCHEMA"."OITM" i ON i."ItemCode" = h."ItemCode"
GROUP BY h."ItemCode", i."ItemName", i."InvntryUom"
ORDER BY NET_AMOUNT DESC, ITEM_CODE;
