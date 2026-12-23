-- Kullanıcı tanımlı alanlar: hangi tabloya hangi alan eklenmiş
-- VERITABANI_ADI sorguda kullanacağınız addır. Kullanıcı tablolarında tablo adı @ ile başlar.
SELECT u."TableID" AS TABLO, CONCAT('U_', u."AliasID") AS VERITABANI_ADI, u."Descr" AS ACIKLAMA,
       u."TypeID" AS TIP, u."EditSize" AS UZUNLUK, u."RTable" AS BAGLI_TABLO,
       COUNT(v."IndexID") AS SECENEK_SAYISI
FROM "SEMA"."CUFD" u
LEFT JOIN "SEMA"."UFD1" v ON v."TableID" = u."TableID" AND v."FieldID" = u."FieldID"
GROUP BY u."TableID", u."AliasID", u."Descr", u."TypeID", u."EditSize", u."RTable"
ORDER BY TABLO, VERITABANI_ADI;
