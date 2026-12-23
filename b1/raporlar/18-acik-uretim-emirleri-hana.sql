-- Açık üretim emirleri: onaylanmış (R) ve henüz kapatılmamış emirler
-- KALAN_MIKTAR = planlanan - tamamlanan - fire. Planlandı (P) durumundakileri de görmek için koşula 'P' ekleyin.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH FROM DUMMY
)
SELECT w."DocNum" AS EMIR_NO, w."ItemCode" AS KALEM_KODU, i."ItemName" AS KALEM_ADI, w."Warehouse" AS DEPO,
       w."PlannedQty" AS PLANLANAN, w."CmpltQty" AS TAMAMLANAN, w."RjctQty" AS FIRE,
       w."PlannedQty" - w."CmpltQty" - w."RjctQty" AS KALAN_MIKTAR,
       w."DueDate" AS TERMIN, DAYS_BETWEEN(w."DueDate", p.TARIH) AS GECIKME_GUNU
FROM "SEMA"."OWOR" w
JOIN "SEMA"."OITM" i ON i."ItemCode" = w."ItemCode"
CROSS JOIN P p
WHERE w."Status" IN ('R')
ORDER BY TERMIN, EMIR_NO;
