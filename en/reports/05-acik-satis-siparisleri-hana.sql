-- Open sales orders: item lines not yet delivered
-- REMAINING_AMOUNT is in local currency, excludes VAT, and is net of line and document discounts. Service orders are left out.
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE FROM DUMMY
)
SELECT b."DocNum" AS ORDER_NO, b."DocDate" AS ORDER_DATE, b."CardCode" AS CUSTOMER_CODE, b."CardName" AS CUSTOMER_NAME,
       s."LineNum" AS LINE_NO, s."ItemCode" AS ITEM_CODE, s."Dscription" AS DESCRIPTION,
       s."Quantity" AS ORDERED_QTY, s."OpenQty" AS REMAINING_QTY,
       CASE WHEN s."Quantity" = 0 THEN 0
            ELSE s."LineTotal" * s."OpenQty" / s."Quantity" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) END AS REMAINING_AMOUNT,
       COALESCE(s."ShipDate", b."DocDueDate") AS DELIVERY_DATE,
       DAYS_BETWEEN(COALESCE(s."ShipDate", b."DocDueDate"), p.AS_OF_DATE) AS DAYS_LATE
FROM "SCHEMA"."ORDR" b
JOIN "SCHEMA"."RDR1" s ON s."DocEntry" = b."DocEntry"
CROSS JOIN P p
WHERE b."CANCELED" = 'N' AND b."DocStatus" = 'O' AND s."LineStatus" = 'O'
  AND b."DocType" = 'I'
ORDER BY DELIVERY_DATE, ORDER_NO, LINE_NO;
