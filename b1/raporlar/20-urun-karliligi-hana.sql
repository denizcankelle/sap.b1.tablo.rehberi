-- Ürün kârlılığı: net satış, maliyet, kâr ve kâr yüzdesi
-- Maliyet, belge satırındaki stok maliyetidir (StockPrice). Stok hareketi yapmayan dekontlar yalnızca tutarı azaltır.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS BAS, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS BIT FROM DUMMY
), HAREKET AS (
    SELECT s."ItemCode" AS STOK, s."InvQty" AS MIKTAR, s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) AS TUTAR, s."InvQty" * s."StockPrice" AS MALIYET
    FROM "SEMA"."OINV" b
    JOIN "SEMA"."INV1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON b."DocDate" BETWEEN P.BAS AND P.BIT
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I'
    UNION ALL
    SELECT s."ItemCode", CASE WHEN s."NoInvtryMv" = 'Y' THEN 0 ELSE -s."InvQty" END, -s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100),
           CASE WHEN s."NoInvtryMv" = 'Y' THEN 0 ELSE -s."InvQty" * s."StockPrice" END
    FROM "SEMA"."ORIN" b
    JOIN "SEMA"."RIN1" s ON s."DocEntry" = b."DocEntry"
    JOIN P ON b."DocDate" BETWEEN P.BAS AND P.BIT
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I' AND COALESCE(s."BaseType", -1) <> 203
), KARLILIK AS (
    SELECT STOK, SUM(MIKTAR) AS MIKTAR, SUM(TUTAR) AS SATIS, SUM(MALIYET) AS MALIYET
    FROM HAREKET
    GROUP BY STOK
)
SELECT k.STOK AS STOK_KODU, i."ItemName" AS STOK_ADI,
       k.MIKTAR AS NET_MIKTAR, k.SATIS AS NET_SATIS, k.MALIYET AS MALIYET,
       k.SATIS - k.MALIYET AS KAR,
       ROUND(100.0 * (k.SATIS - k.MALIYET) / NULLIF(k.SATIS, 0), 1) AS KAR_YUZDESI
FROM KARLILIK k
JOIN "SEMA"."OITM" i ON i."ItemCode" = k.STOK
ORDER BY KAR DESC, STOK_KODU;
