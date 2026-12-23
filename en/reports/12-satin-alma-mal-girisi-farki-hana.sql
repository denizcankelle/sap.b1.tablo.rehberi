-- Differences between purchase order, goods receipt and invoice: by order line
-- Received quantity comes from goods receipts based on the order; invoiced quantity from invoices based on the goods receipt or directly on the order.
-- An invoice based directly on the order also receives the goods, so it is added to RECEIVED too (except for reserve invoices).
-- Goods receipts based on a reserve invoice (OPCH.isIns) and A/P credit memos are not taken into account. Remove the WHERE condition at the end to see all lines.
WITH RECEIVED AS (
    SELECT g."DocEntry", g."LineNum", g."BaseEntry", g."BaseLine", g."InvQty"
    FROM "SCHEMA"."PDN1" g
    JOIN "SCHEMA"."OPDN" b ON b."DocEntry" = g."DocEntry"
    WHERE b."CANCELED" = 'N' AND g."BaseType" = 22
), RECEIVED_T AS (
    SELECT "BaseEntry", "BaseLine", SUM("InvQty") AS QTY FROM RECEIVED GROUP BY "BaseEntry", "BaseLine"
), RETURNED_T AS (
    SELECT g."BaseEntry", g."BaseLine", SUM(i."InvQty") AS QTY
    FROM "SCHEMA"."RPD1" i
    JOIN "SCHEMA"."ORPD" b ON b."DocEntry" = i."DocEntry"
    JOIN RECEIVED g ON i."BaseType" = 20 AND g."DocEntry" = i."BaseEntry" AND g."LineNum" = i."BaseLine"
    WHERE b."CANCELED" = 'N'
    GROUP BY g."BaseEntry", g."BaseLine"
), INVOICES AS (
    SELECT f."BaseEntry", f."BaseLine", f."InvQty",
           CASE WHEN COALESCE(b."isIns", 'N') = 'Y' THEN 0 ELSE f."InvQty" END AS DIRECT_RECEIPT
    FROM "SCHEMA"."PCH1" f
    JOIN "SCHEMA"."OPCH" b ON b."DocEntry" = f."DocEntry"
    WHERE b."CANCELED" = 'N' AND f."BaseType" = 22
    UNION ALL
    SELECT g."BaseEntry", g."BaseLine", f."InvQty", 0
    FROM "SCHEMA"."PCH1" f
    JOIN "SCHEMA"."OPCH" b ON b."DocEntry" = f."DocEntry"
    JOIN RECEIVED g ON f."BaseType" = 20 AND g."DocEntry" = f."BaseEntry" AND g."LineNum" = f."BaseLine"
    WHERE b."CANCELED" = 'N'
), INVOICED_T AS (
    SELECT "BaseEntry", "BaseLine", SUM("InvQty") AS QTY, SUM(DIRECT_RECEIPT) AS RECEIVED
    FROM INVOICES GROUP BY "BaseEntry", "BaseLine"
), RESULTS AS (
    SELECT o."DocNum" AS ORDER_NO, o."DocDate" AS ORDER_DATE, o."CardCode" AS VENDOR_CODE, o."CardName" AS VENDOR_NAME,
           s."LineNum" AS LINE_NO, s."ItemCode" AS ITEM_CODE, s."InvQty" AS ORDERED,
           COALESCE(g.QTY, 0) + COALESCE(f.RECEIVED, 0) AS RECEIVED,
           COALESCE(i.QTY, 0) AS RETURNED, COALESCE(f.QTY, 0) AS INVOICED
    FROM "SCHEMA"."POR1" s
    JOIN "SCHEMA"."OPOR" o ON o."DocEntry" = s."DocEntry"
    LEFT JOIN RECEIVED_T g ON g."BaseEntry" = s."DocEntry" AND g."BaseLine" = s."LineNum"
    LEFT JOIN RETURNED_T i ON i."BaseEntry" = s."DocEntry" AND i."BaseLine" = s."LineNum"
    LEFT JOIN INVOICED_T f ON f."BaseEntry" = s."DocEntry" AND f."BaseLine" = s."LineNum"
    WHERE o."CANCELED" = 'N' AND o."DocType" = 'I'
)
SELECT ORDER_NO, ORDER_DATE, VENDOR_CODE, VENDOR_NAME, LINE_NO, ITEM_CODE,
       ORDERED, RECEIVED, RETURNED, INVOICED,
       ORDERED - (RECEIVED - RETURNED) AS NOT_RECEIVED,
       (RECEIVED - RETURNED) - INVOICED AS NOT_INVOICED
FROM RESULTS
WHERE ORDERED <> RECEIVED - RETURNED OR RECEIVED - RETURNED <> INVOICED
ORDER BY ORDER_NO, LINE_NO;
