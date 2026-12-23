-- En çok satan kalemler: net satış tutarına göre ilk 50
-- Miktar stok ölçü birimiyledir. Stok hareketi yapmayan dekontlar (fiyat farkı gibi) miktarı değil, yalnızca tutarı azaltır.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS BASLANGIC, TO_DATE('2026-12-31', 'YYYY-MM-DD') AS BITIS FROM DUMMY
), HAREKET AS (
    SELECT b."DocDate", s."ItemCode", s."InvQty" AS MIKTAR,
           s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) AS TUTAR
    FROM "SEMA"."OINV" b
    JOIN "SEMA"."INV1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I'
    UNION ALL
    SELECT b."DocDate", s."ItemCode", CASE WHEN s."NoInvtryMv" = 'Y' THEN 0 ELSE -s."InvQty" END,
           -s."LineTotal" * (1 - COALESCE(b."DiscPrcnt", 0) / 100)
    FROM "SEMA"."ORIN" b
    JOIN "SEMA"."RIN1" s ON s."DocEntry" = b."DocEntry"
    WHERE b."CANCELED" = 'N' AND b."DocType" = 'I' AND COALESCE(s."BaseType", -1) <> 203
)
SELECT TOP 50 h."ItemCode" AS KALEM_KODU, i."ItemName" AS KALEM_ADI, i."InvntryUom" AS BIRIM,
       SUM(h.MIKTAR) AS NET_MIKTAR, SUM(h.TUTAR) AS NET_TUTAR
FROM HAREKET h
JOIN P p ON h."DocDate" BETWEEN p.BASLANGIC AND p.BITIS
JOIN "SEMA"."OITM" i ON i."ItemCode" = h."ItemCode"
GROUP BY h."ItemCode", i."ItemName", i."InvntryUom"
ORDER BY NET_TUTAR DESC, KALEM_KODU;
