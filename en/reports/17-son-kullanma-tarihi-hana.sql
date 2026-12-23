-- Batches close to expiration: those still in stock, by warehouse
-- If DAYS_LEFT is negative, the batch has expired. Batches without an ExpDate are not listed.
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE, 90 AS DAYS FROM DUMMY
)
SELECT b."ItemCode" AS ITEM_CODE, i."ItemName" AS ITEM_NAME, b."DistNumber" AS BATCH_NO,
       q."WhsCode" AS WAREHOUSE, q."Quantity" AS QTY, b."ExpDate" AS EXPIRATION_DATE,
       DAYS_BETWEEN(p.AS_OF_DATE, b."ExpDate") AS DAYS_LEFT
FROM "SCHEMA"."OBTN" b
JOIN "SCHEMA"."OBTQ" q ON q."MdAbsEntry" = b."AbsEntry"
JOIN "SCHEMA"."OITM" i ON i."ItemCode" = b."ItemCode"
CROSS JOIN P p
WHERE q."Quantity" > 0 AND DAYS_BETWEEN(p.AS_OF_DATE, b."ExpDate") <= p.DAYS
ORDER BY DAYS_LEFT, ITEM_CODE, BATCH_NO, WAREHOUSE;
