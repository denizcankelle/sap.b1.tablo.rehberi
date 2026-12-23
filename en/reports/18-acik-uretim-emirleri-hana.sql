-- Open production orders: released (R) and not yet closed
-- REMAINING_QTY = planned - completed - rejected. To include orders in planned (P) status, add 'P' to the condition.
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE FROM DUMMY
)
SELECT w."DocNum" AS ORDER_NO, w."ItemCode" AS ITEM_CODE, i."ItemName" AS ITEM_NAME, w."Warehouse" AS WAREHOUSE,
       w."PlannedQty" AS PLANNED, w."CmpltQty" AS COMPLETED, w."RjctQty" AS REJECTED,
       w."PlannedQty" - w."CmpltQty" - w."RjctQty" AS REMAINING_QTY,
       w."DueDate" AS DUE_DATE, DAYS_BETWEEN(w."DueDate", p.AS_OF_DATE) AS DAYS_LATE
FROM "SCHEMA"."OWOR" w
JOIN "SCHEMA"."OITM" i ON i."ItemCode" = w."ItemCode"
CROSS JOIN P p
WHERE w."Status" IN ('R')
ORDER BY DUE_DATE, ORDER_NO;
