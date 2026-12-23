-- Item profitability: net sales, cost, profit and margin
-- Cost is the stock cost on the document line (StockPrice). Credit memos without an inventory posting reduce only the amount.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS PERIOD_START, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS PERIOD_END FROM DUMMY
), MOVEMENTS AS (
    SELECT s."ItemCode" AS ITEM, s."InvQty" AS QTY, s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) AS AMOUNT, s."InvQty" * s."StockPrice" AS COST
    FROM "SCHEMA"."OINV" b
    JOIN "SCHEMA"."INV1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON b."DocDate" BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I'
    UNION ALL
    SELECT s."ItemCode", CASE WHEN s."NoInvtryMv" = 'Y' THEN 0 ELSE -s."InvQty" END, -s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100),
           CASE WHEN s."NoInvtryMv" = 'Y' THEN 0 ELSE -s."InvQty" * s."StockPrice" END
    FROM "SCHEMA"."ORIN" b
    JOIN "SCHEMA"."RIN1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON b."DocDate" BETWEEN P.PERIOD_START AND P.PERIOD_END
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I' AND COALESCE(s."BaseType", -1) <> 203
), PROFITABILITY AS (
    SELECT ITEM, SUM(QTY) AS QTY, SUM(AMOUNT) AS SALES, SUM(COST) AS COST
    FROM MOVEMENTS
    GROUP BY ITEM
)
SELECT k.ITEM AS ITEM_CODE, i."ItemName" AS ITEM_NAME,
       k.QTY AS NET_QUANTITY, k.SALES AS NET_SALES, k.COST AS COST,
       k.SALES - k.COST AS PROFIT,
       ROUND(100.0 * (k.SALES - k.COST) / NULLIF(k.SALES, 0), 1) AS MARGIN_PCT
FROM PROFITABILITY k
JOIN "SCHEMA"."OITM" i ON i."ItemCode" = k.ITEM
ORDER BY PROFIT DESC, ITEM_CODE;
