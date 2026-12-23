-- Stok durumu: kalem ve depo bazında
-- KULLANILABILIR = eldeki - ayrılan + beklenen. STOK_DEGERI sürekli envanter kapalıysa boş kalır.
SELECT i."ItemCode" AS KALEM_KODU, i."ItemName" AS KALEM_ADI, i."InvntryUom" AS BIRIM,
       w."WhsCode" AS DEPO, w."WhsName" AS DEPO_ADI,
       s."OnHand" AS ELDEKI, s."IsCommited" AS AYRILAN, s."OnOrder" AS BEKLENEN,
       s."OnHand" - s."IsCommited" + s."OnOrder" AS KULLANILABILIR,
       s."StockValue" AS STOK_DEGERI
FROM "SEMA"."OITW" s
JOIN "SEMA"."OITM" i ON i."ItemCode" = s."ItemCode"
JOIN "SEMA"."OWHS" w ON w."WhsCode" = s."WhsCode"
WHERE i."InvntItem" = 'Y'
  AND (s."OnHand" <> 0 OR s."IsCommited" <> 0 OR s."OnOrder" <> 0)
ORDER BY KALEM_KODU, DEPO;
