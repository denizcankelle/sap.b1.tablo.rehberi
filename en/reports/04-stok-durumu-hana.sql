-- Stock status: by item and warehouse
-- AVAILABLE = in stock - committed + ordered. STOCK_VALUE stays empty if perpetual inventory is off.
SELECT i."ItemCode" AS ITEM_CODE, i."ItemName" AS ITEM_NAME, i."InvntryUom" AS UOM,
       w."WhsCode" AS WAREHOUSE, w."WhsName" AS WAREHOUSE_NAME,
       s."OnHand" AS IN_STOCK, s."IsCommited" AS COMMITTED, s."OnOrder" AS ON_ORDER,
       s."OnHand" - s."IsCommited" + s."OnOrder" AS AVAILABLE,
       s."StockValue" AS STOCK_VALUE
FROM "SCHEMA"."OITW" s
JOIN "SCHEMA"."OITM" i ON i."ItemCode" = s."ItemCode"
JOIN "SCHEMA"."OWHS" w ON w."WhsCode" = s."WhsCode"
WHERE i."InvntItem" = 'Y'
  AND (s."OnHand" <> 0 OR s."IsCommited" <> 0 OR s."OnOrder" <> 0)
ORDER BY ITEM_CODE, WAREHOUSE;
