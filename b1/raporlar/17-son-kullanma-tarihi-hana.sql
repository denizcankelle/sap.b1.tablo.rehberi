-- Son kullanma tarihi yaklaşan partiler: stokta kalanlar, depo bazında
-- KALAN_GUN eksiyse süre geçmiştir. ExpDate girilmemiş partiler listelenmez.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH, 90 AS GUN FROM DUMMY
)
SELECT b."ItemCode" AS KALEM_KODU, i."ItemName" AS KALEM_ADI, b."DistNumber" AS PARTI_NO,
       q."WhsCode" AS DEPO, q."Quantity" AS MIKTAR, b."ExpDate" AS SON_KULLANMA,
       DAYS_BETWEEN(p.TARIH, b."ExpDate") AS KALAN_GUN
FROM "SEMA"."OBTN" b
JOIN "SEMA"."OBTQ" q ON q."MdAbsEntry" = b."AbsEntry"
JOIN "SEMA"."OITM" i ON i."ItemCode" = b."ItemCode"
CROSS JOIN P p
WHERE q."Quantity" > 0 AND DAYS_BETWEEN(p.TARIH, b."ExpDate") <= p.GUN
ORDER BY KALAN_GUN, KALEM_KODU, PARTI_NO, DEPO;
