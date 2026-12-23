-- Stok devir hızı: dönem çıkışının ortalama stoka oranı ve stokta kalma günü
-- Ortalama stok = (dönem başı + dönem sonu) / 2. Miktar bazındadır. GUN, seçilen dönemin gün sayısıdır.
-- Çıkış: fatura (13), teslimat (15) ve mal çıkışı (60) eksi iade (16) ve alacak dekontu (14).
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS BAS, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS BIT, 365 AS GUN FROM DUMMY
), STOK_OZET AS (
    SELECT n."ItemCode" AS STOK,
           SUM(CASE WHEN n."DocDate" < P.BAS THEN n."InQty" - n."OutQty" ELSE 0 END) AS DONEM_BASI,
           SUM(n."InQty" - n."OutQty") AS DONEM_SONU,
           SUM(CASE WHEN n."DocDate" >= P.BAS AND n."TransType" IN (13, 14, 15, 16, 60) THEN n."OutQty" - n."InQty" ELSE 0 END) AS CIKIS
    FROM "SEMA"."OINM" n
    CROSS JOIN P
    WHERE n."DocDate" < ADD_DAYS(P.BIT, 1)
    GROUP BY n."ItemCode"
)
SELECT k.STOK AS STOK_KODU, i."ItemName" AS STOK_ADI,
       k.DONEM_BASI AS DONEM_BASI, k.DONEM_SONU AS DONEM_SONU, k.CIKIS AS CIKIS,
       ROUND(k.CIKIS / NULLIF((k.DONEM_BASI + k.DONEM_SONU) / 2.0, 0), 2) AS DEVIR_HIZI,
       ROUND(P.GUN * (k.DONEM_BASI + k.DONEM_SONU) / 2.0 / NULLIF(k.CIKIS, 0), 0) AS STOKTA_KALMA_GUNU
FROM STOK_OZET k
CROSS JOIN P
JOIN "SEMA"."OITM" i ON i."ItemCode" = k.STOK
WHERE k.CIKIS <> 0 OR k.DONEM_BASI <> 0 OR k.DONEM_SONU <> 0
ORDER BY DEVIR_HIZI DESC, STOK_KODU;
