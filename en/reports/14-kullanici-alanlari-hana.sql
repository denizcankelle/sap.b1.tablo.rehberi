-- User-defined fields: which field was added to which table
-- DATABASE_NAME is the name to use in queries. For user-defined tables, the table name starts with @.
SELECT u."TableID" AS TABLE_NAME, CONCAT('U_', u."AliasID") AS DATABASE_NAME, u."Descr" AS DESCRIPTION,
       u."TypeID" AS FIELD_TYPE, u."EditSize" AS LENGTH, u."RTable" AS LINKED_TABLE,
       COUNT(v."IndexID") AS OPTION_COUNT
FROM "SCHEMA"."CUFD" u
LEFT JOIN "SCHEMA"."UFD1" v ON v."TableID" = u."TableID" AND v."FieldID" = u."FieldID"
GROUP BY u."TableID", u."AliasID", u."Descr", u."TypeID", u."EditSize", u."RTable"
ORDER BY TABLE_NAME, DATABASE_NAME;
