-- Goods receipts not invoiced: open goods receipt PO lines
-- For partially invoiced lines, only the remaining quantity and amount are shown.
WITH P AS (
    SELECT CURRENT_DATE AS AS_OF_DATE FROM DUMMY
)
SELECT b."DocNum" AS RECEIPT_NO, b."DocDate" AS RECEIPT_DATE, b."NumAtCard" AS VENDOR_REF_NO,
       b."CardCode" AS VENDOR_CODE, b."CardName" AS VENDOR_NAME,
       s."ItemCode" AS ITEM_CODE, s."Dscription" AS DESCRIPTION,
       s."Quantity" AS RECEIVED_QTY, s."OpenQty" AS UNINVOICED_QTY,
       CASE WHEN s."Quantity" = 0 THEN 0
            ELSE s."LineTotal" * s."OpenQty" / s."Quantity" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) END AS UNINVOICED_AMOUNT,
       DAYS_BETWEEN(b."DocDate", p.AS_OF_DATE) AS DAYS_WAITING
FROM "SCHEMA"."OPDN" b
JOIN "SCHEMA"."PDN1" s ON s."DocEntry" = b."DocEntry"
CROSS JOIN P p
WHERE b."CANCELED" = 'N' AND b."DocStatus" = 'O' AND s."LineStatus" = 'O' AND s."OpenQty" > 0
ORDER BY RECEIPT_DATE, RECEIPT_NO, s."LineNum";
