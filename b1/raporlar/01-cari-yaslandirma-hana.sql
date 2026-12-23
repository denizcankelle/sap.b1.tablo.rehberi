-- Cari yaşlandırma: kapanmamış kalemler vadeye göre
-- Kaynak: muhasebe satırlarının açık tutarı (BalDueDeb, BalDueCred). Taksitler ayrı satırdır, kapatılmamış tahsilatlar eksi görünür.
-- CARI_TURU: C müşteri, S satıcı (satıcıda borcunuz eksi görünür).
-- TARIH yalnızca gecikmeyi hesaplar. Geçmiş bir tarihteki açık kalemleri vermez.
WITH P AS (
    SELECT CURRENT_DATE AS TARIH, 'C' AS CARI_TURU FROM DUMMY
), KALEM AS (
    SELECT c."CardCode", c."CardName",
           j."BalDueDeb" - j."BalDueCred" AS ACIK,
           DAYS_BETWEEN(j."DueDate", p.TARIH) AS GECIKME
    FROM "SEMA"."JDT1" j
    JOIN "SEMA"."OCRD" c ON c."CardCode" = j."ShortName"
    JOIN P p ON p.CARI_TURU = c."CardType"
    WHERE j."BalDueDeb" <> j."BalDueCred"
)
SELECT k."CardCode" AS CARI_KODU, k."CardName" AS CARI_ADI,
       SUM(k.ACIK) AS TOPLAM,
       SUM(CASE WHEN k.GECIKME <= 0 THEN k.ACIK ELSE 0 END) AS VADESI_GELMEYEN,
       SUM(CASE WHEN k.GECIKME BETWEEN 1 AND 30 THEN k.ACIK ELSE 0 END) AS GUN_1_30,
       SUM(CASE WHEN k.GECIKME BETWEEN 31 AND 60 THEN k.ACIK ELSE 0 END) AS GUN_31_60,
       SUM(CASE WHEN k.GECIKME BETWEEN 61 AND 90 THEN k.ACIK ELSE 0 END) AS GUN_61_90,
       SUM(CASE WHEN k.GECIKME > 90 THEN k.ACIK ELSE 0 END) AS GUN_90_USTU
FROM KALEM k
GROUP BY k."CardCode", k."CardName"
ORDER BY TOPLAM DESC, CARI_KODU;
