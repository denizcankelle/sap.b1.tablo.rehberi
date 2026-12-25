[Türkçe](../README.md)

# SAP Business One Table Guide

A reference to the most used tables of SAP Business One, grouped by module. 1,198 tables and 22,316 fields with their keys, types, descriptions and relationships. It applies to both the SQL Server and the SAP HANA versions.

> **Note:** The descriptions were prepared with the help of AI. This project is not official SAP documentation and may contain errors. Tables change by version and country localization; check them on your own system before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/sap.b1.tablo.rehberi/en/)** (works on phones too; shows the queries in SQL Server or HANA syntax)

## Which SAP?

SAP Business One is a separate program for small and midsize companies. It does not share its tables with SAP S/4HANA or SAP R/3 (ECC). For those, see the [SAP S/4HANA Table Guide](https://github.com/denizcankelle/sap.hana.tablo.rehberi) and the [SAP R/3 Table Guide](https://github.com/denizcankelle/sap.r3.tablo.rehberi).

## Modules

| Module | Tables |
|---|---|
| [Finance and Accounting](modules/01-finans.md) | 60 |
| [Business Partners](modules/02-is-ortaklari.md) | 40 |
| [Sales](modules/03-satis.md) | 137 |
| [Purchasing](modules/04-satin-alma.md) | 147 |
| [Inventory and Warehouses](modules/05-stok.md) | 87 |
| [Inventory Documents](modules/06-stok-belgeleri.md) | 60 |
| [Pricing, Discounts and Campaigns](modules/07-fiyat.md) | 19 |
| [Banking, Cash, Checks and Bills of Exchange](modules/08-banka.md) | 71 |
| [Production and MRP](modules/09-uretim.md) | 36 |
| [Fixed Assets](modules/10-duran-varlik.md) | 47 |
| [Tax, Withholding and Dunning](modules/11-vergi.md) | 30 |
| [Imports and Landed Costs](modules/12-ithalat.md) | 7 |
| [Service](modules/13-servis.md) | 24 |
| [Opportunities and Activities (CRM)](modules/14-crm.md) | 20 |
| [Human Resources](modules/15-insan-kaynaklari.md) | 19 |
| [Project Management](modules/16-proje.md) | 26 |
| [Administration, User Fields and Approvals](modules/17-yonetim.md) | 94 |
| [Document Drafts](modules/18-taslak.md) | 16 |
| [Reports, Queries and Integration](modules/19-rapor-entegrasyon.md) | 37 |
| [History (Change Logs)](modules/20-gecmis.md) | 221 |

In the sales, purchasing, inventory document and draft modules, the child tables of every document type (such as `INV1`, `RDR1` and `POR1`) have the same structure; they are all listed separately so that you can go straight to the document you need. The tables in the history module hold previous versions of the main tables.

## Other files

- [List of all tables](https://denizcankelle.github.io/sap.b1.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start, object types (`ObjType`) and code lists](guide/tables.md)
- [Ready-made reports](reports/README.md): aging, business partner balances, trial balance, stock, open orders, monthly sales, best-selling items, slow-moving stock, cash and bank, checks, purchasing differences, master data changes, pending approvals, expiration dates, production orders, sales by sales employee, profitability, inventory turnover, purchasing performance, VAT check. Each report is written separately for SQL Server and HANA.
- How to: [SAP Business One: business partner balance query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/sap-business-one-cari-bakiye.html), [SAP Business One: sales invoice and lines query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/sap-business-one-satis-faturalari.html)
- [Table relationships](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/sap-business-one.html))
- [Common mistakes](guide/common-mistakes.md): canceled documents, `DocEntry` and `DocNum`, down payment invoices, double quotes in HANA
- [Information specific to Türkiye](guide/turkey.md)
- [Checking against your own system](../dogrulama/README.md) (in Turkish)
- [Versions and changes](CHANGELOG.md)

Search and table equivalents across all programs: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/). If you use Logo: [Tiger](https://github.com/denizcankelle/tiger.tablo.rehberi), [Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi).

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- For the main tables (`OCRD`, `OITM`, `OITW`, `OINV`, `INV1`, `ORDR`, `ODLN`, `ORIN`, `OPOR`, `OPDN`, `OPCH` and their lines, `OJDT`, `JDT1`, `OACT`, `ORCT`, `OVPM`, `OWOR`, `WOR1`, `OWHS`, `OITB`, `OCPR`, `CRD1`), every field whose meaning was found in the sources is listed (6,940 of 7,307 fields). The other tables have their keys and main fields.
- Frequently used fields come first, then the rest. Fields with a country name in parentheses belong to that country's localization and stay empty elsewhere.
- Descriptions ending in a question mark are yes/no fields. They usually hold `Y` or `N`.
- All field names were compared with an open schema source and found there. The only exceptions are three views of the old structure (`OINM`, `OIBT`, `OSRI`); the fields that could not be verified there are marked.
- Descriptions ending in `*` are the least certain ones: the meaning of the field or its codes could not be verified (61 fields). Check them on your own system before use.
- Some of the code lists without `*` were seen on the SAP Help Portal, the rest rely on common usage. Look at the values in your own data before writing a report.
- Types are for SQL Server. In HANA, text is `NVARCHAR`, dates are `TIMESTAMP`, numbers are `DECIMAL` and `INTEGER`, and long text is `NCLOB`.
- Text lengths were taken from version 9.3; a few fields seen to be longer in 10.0 were updated, and others may be longer too. If the length of a text field is empty, it is not known.
- Upper and lower case in field names differ from table to table. In HANA, use them as written here, in double quotes.
- Where the primary key ends in `*`, the key was not seen in an open source and was written based on the structure of the table (691 tables; 221 of them are history tables, whose key is that of the main table plus `LogInstanc`). For 110 tables whose key is not known at all, none is given.
- User-defined fields (`U_`) and tables (`@`) are specific to each company; you can list them with [this report](reports/14-kullanici-alanlari.sql).
- The queries only read data. Do not write to the tables with SQL.
- Most file names are in Turkish because both languages share them.

### Types

| Type | Meaning |
|---|---|
| `nvarchar`, `char` | Text |
| `int`, `smallint` | Integer |
| `numeric` | Amount, quantity, price, exchange rate and percentage (6 decimals) |
| `datetime` | Date; the time part is empty, the time is in a separate number field |
| `ntext` | Long text |
| `-` | Unknown |

## Sources

Only facts were taken: table and field names, types and object type numbers. The descriptions were written for this guide; no text or code was taken from the sources.

- [KyleLuoma/SNAILS](https://github.com/KyleLuoma/SNAILS), Apache 2.0: table and field names, types, text lengths
- [AxionCompany/sapb1-datatypes-tables](https://github.com/AxionCompany/sapb1-datatypes-tables), MIT: object type numbers and primary keys
- [heitorctm/PROJ-acme_data_pipeline](https://github.com/heitorctm/PROJ-acme_data_pipeline), MIT: `OINM` fields
- [SAP Help Portal](https://help.sap.com/docs/SAP_BUSINESS_ONE): read to verify some code values; no text was taken

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/sap.b1.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details, and do not copy text from SAP documentation. The module pages in `en/modules` are generated: English texts are in `ceviri/en.json`. After a change, run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order; the same check also runs on GitHub.

## License

[Apache 2.0](../LICENSE). Notices are in [NOTICE](../NOTICE).

SAP, SAP Business One, SAP HANA, SAP S/4HANA and SAP R/3 are trademarks of SAP SE. SQL Server is a trademark of Microsoft. This project is not affiliated with SAP SE or Microsoft.
