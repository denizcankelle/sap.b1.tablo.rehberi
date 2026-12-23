-- Faturası gelmemiş mal girişleri: açık mal girişi satırları
-- Kısmen faturalanan satırda yalnızca kalan miktar ve tutar gösterilir.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH FROM DUMMY
)
SELECT b."DocNum" AS GIRIS_NO, b."DocDate" AS GIRIS_TARIHI, b."NumAtCard" AS SATICI_BELGE_NO,
       b."CardCode" AS SATICI_KODU, b."CardName" AS SATICI_ADI,
       s."ItemCode" AS KALEM_KODU, s."Dscription" AS ACIKLAMA,
       s."Quantity" AS GELEN_MIKTAR, s."OpenQty" AS FATURASIZ_MIKTAR,
       CASE WHEN s."Quantity" = 0 THEN 0
            ELSE s."LineTotal" * s."OpenQty" / s."Quantity" * (1 - COALESCE(b."DiscPrcnt", 0) / 100) END AS FATURASIZ_TUTAR,
       DAYS_BETWEEN(b."DocDate", p.TARIH) AS BEKLEME_GUNU
FROM "SEMA"."OPDN" b
JOIN "SEMA"."PDN1" s ON s."DocEntry" = b."DocEntry"
CROSS JOIN P p
WHERE b."CANCELED" = 'N' AND b."DocStatus" = 'O' AND s."LineStatus" = 'O' AND s."OpenQty" > 0
ORDER BY GIRIS_TARIHI, GIRIS_NO, s."LineNum";
