-- Muhatap kartı değişiklikleri: birbirini izleyen iki kayıt hâlinin karşılaştırması
-- Eski hâller ACRD, güncel hâl OCRD tablosundadır. Yalnızca seçilen dört alandan biri değişen satırlar listelenir.
-- Geçmiş kayıtları temizlendiyse (OCLC) eski değişiklikler görünmez.
WITH P AS (
    SELECT TO_DATE('2026-01-01', 'YYYY-MM-DD') AS BASLANGIC FROM DUMMY
), HAL AS (
    SELECT "CardCode", "LogInstanc" AS SIRA, "CardName", "LicTradNum", "CreditLine", "GroupNum", "UserSign2", "UpdateDate" FROM "SEMA"."ACRD"
    UNION ALL
    SELECT "CardCode", 999999999, "CardName", "LicTradNum", "CreditLine", "GroupNum", "UserSign2", "UpdateDate" FROM "SEMA"."OCRD"
), KARSI AS (
    SELECT h."CardCode", h.SIRA, h."CardName", h."LicTradNum", h."CreditLine", h."GroupNum", h."UserSign2", h."UpdateDate",
           ROW_NUMBER() OVER (PARTITION BY h."CardCode" ORDER BY h.SIRA) AS SATIR_NO,
           LAG(h."CardName") OVER (PARTITION BY h."CardCode" ORDER BY h.SIRA) AS ESKI_AD,
           LAG(h."LicTradNum") OVER (PARTITION BY h."CardCode" ORDER BY h.SIRA) AS ESKI_VERGI_NO,
           LAG(h."CreditLine") OVER (PARTITION BY h."CardCode" ORDER BY h.SIRA) AS ESKI_LIMIT,
           LAG(h."GroupNum") OVER (PARTITION BY h."CardCode" ORDER BY h.SIRA) AS ESKI_KOSUL
    FROM HAL h
)
SELECT k."CardCode" AS CARI_KODU, k."UpdateDate" AS DEGISIKLIK_TARIHI, u."U_NAME" AS DEGISTIREN,
       k.ESKI_AD, k."CardName" AS YENI_AD, k.ESKI_VERGI_NO, k."LicTradNum" AS YENI_VERGI_NO,
       k.ESKI_LIMIT, k."CreditLine" AS YENI_LIMIT, eo."PymntGroup" AS ESKI_ODEME_KOSULU, yo."PymntGroup" AS YENI_ODEME_KOSULU
FROM KARSI k
JOIN P p ON k."UpdateDate" >= p.BASLANGIC
LEFT JOIN "SEMA"."OUSR" u ON u."USERID" = k."UserSign2"
LEFT JOIN "SEMA"."OCTG" eo ON eo."GroupNum" = k.ESKI_KOSUL
LEFT JOIN "SEMA"."OCTG" yo ON yo."GroupNum" = k."GroupNum"
WHERE k.SATIR_NO > 1
  AND (COALESCE(k.ESKI_AD, '') <> COALESCE(k."CardName", '')
    OR COALESCE(k.ESKI_VERGI_NO, '') <> COALESCE(k."LicTradNum", '')
    OR COALESCE(k.ESKI_LIMIT, 0) <> COALESCE(k."CreditLine", 0)
    OR k.ESKI_KOSUL <> k."GroupNum")
ORDER BY CARI_KODU, k.SIRA;
