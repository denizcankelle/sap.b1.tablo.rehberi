-- Açık satış siparişleri: teslim edilmemiş kalem satırları
-- KALAN_TUTAR KDV hariç, satır ve belge indirimi düşülmüş yerel para tutarıdır. Hizmet siparişleri dışarıdadır.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH FROM DUMMY
)
SELECT b."DocNum" AS SIPARIS_NO, b."DocDate" AS SIPARIS_TARIHI, b."CardCode" AS MUSTERI_KODU, b."CardName" AS MUSTERI_ADI,
       s."LineNum" AS SATIR, s."ItemCode" AS KALEM_KODU, s."Dscription" AS ACIKLAMA,
       s."Quantity" AS SIPARIS_MIKTARI, s."OpenQty" AS KALAN_MIKTAR,
       CASE WHEN s."Quantity" = 0 THEN 0
            ELSE s."LineTotal" * s."OpenQty" / s."Quantity" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) END AS KALAN_TUTAR,
       COALESCE(s."ShipDate", b."DocDueDate") AS TESLIM_TARIHI,
       DAYS_BETWEEN(COALESCE(s."ShipDate", b."DocDueDate"), p.TARIH) AS GECIKME_GUNU
FROM "SEMA"."ORDR" b
JOIN "SEMA"."RDR1" s ON s."DocEntry" = b."DocEntry"
CROSS JOIN P p
WHERE b."CANCELED" = 'N' AND b."DocStatus" = 'O' AND s."LineStatus" = 'O'
  AND b."DocType" = 'I'
ORDER BY TESLIM_TARIHI, SIPARIS_NO, SATIR;
