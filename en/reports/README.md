# Ready-Made Reports

[← Home](../README.md) · [Türkçe](../../b1/raporlar/README.md)

Each report has two versions with the same result: SQL Server and SAP HANA. The links in the table open the SQL Server version; the HANA version has the same name ending in `-hana.sql`.

| Report | What it shows |
|---|---|
| [Receivables aging (by due date)](01-cari-yaslandirma.sql) | Open customer debts by days overdue in 30/60/90 day buckets |
| [Business partner balances](02-cari-bakiyeleri.sql) | Debit, credit and balance of customers and vendors up to the chosen date, compared with the balance in the master data |
| [Trial balance](03-mizan.sql) | Opening balance, period debit, period credit and balance by G/L account |
| [Stock status](04-stok-durumu.sql) | In stock, committed, ordered and available quantity with stock value by warehouse |
| [Open sales orders](05-acik-satis-siparisleri.sql) | Undelivered order quantity, amount excluding VAT and days late |
| [Open purchase orders](06-acik-satin-alma-siparisleri.sql) | Order quantity not yet received, amount excluding VAT and days late |
| [Monthly sales](07-aylik-satis.sql) | Sales, returns and net sales by month; excluding VAT and canceled documents |
| [Best-selling items](08-en-cok-satanlar.sql) | Top 50 items by net sales amount, net of returns |
| [Slow-moving stock](09-hareketsiz-stoklar.sql) | Items in stock with no sale or consumption for a long time |
| [Cash and bank balances](10-kasa-banka.sql) | Balance of the cash accounts on the chosen date, matched with the house bank accounts |
| [Checks coming due](11-vadesi-gelen-cekler.sql) | Checks received that are still in the portfolio and checks issued, due in the next 30 days |
| [Purchase order, goods receipt and invoice differences](12-satin-alma-mal-girisi-farki.sql) | Ordered, received, returned and invoiced quantities; lines with a difference |
| [Goods receipts not invoiced](13-faturasiz-mal-girisleri.sql) | Lines received but with no vendor invoice yet, and their amounts excluding VAT |
| [User-defined fields](14-kullanici-alanlari.sql) | Table, database name and options of the fields added to your system |
| [Business partner changes](15-muhatap-kart-degisiklikleri.sql) | When and by whom the name, tax number, credit limit and payment terms were changed |
| [Documents pending approval](16-onay-bekleyenler.sql) | Pending approval records, who has to approve them and how many days they have waited |
| [Batches close to expiration](17-son-kullanma-tarihi.sql) | Batches in stock that have expired or will expire within 90 days |
| [Open production orders](18-acik-uretim-emirleri.sql) | Planned, produced and remaining quantity of released orders and their delay |
| [Sales by sales employee](19-satis-elemani-satislari.sql) | Sales, returns and net sales; excluding VAT and canceled documents |
| [Item profitability](20-urun-karliligi.sql) | Net sales, cost, profit and margin by item |
| [Inventory turnover](21-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](22-satinalma-performansi.sql) | On-time delivery, delay and fill rate by vendor |
| [VAT check](23-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |

## HANA versions

- [Receivables aging (by due date)](01-cari-yaslandirma-hana.sql)
- [Business partner balances](02-cari-bakiyeleri-hana.sql)
- [Trial balance](03-mizan-hana.sql)
- [Stock status](04-stok-durumu-hana.sql)
- [Open sales orders](05-acik-satis-siparisleri-hana.sql)
- [Open purchase orders](06-acik-satin-alma-siparisleri-hana.sql)
- [Monthly sales](07-aylik-satis-hana.sql)
- [Best-selling items](08-en-cok-satanlar-hana.sql)
- [Slow-moving stock](09-hareketsiz-stoklar-hana.sql)
- [Cash and bank balances](10-kasa-banka-hana.sql)
- [Checks coming due](11-vadesi-gelen-cekler-hana.sql)
- [Purchase order, goods receipt and invoice differences](12-satin-alma-mal-girisi-farki-hana.sql)
- [Goods receipts not invoiced](13-faturasiz-mal-girisleri-hana.sql)
- [User-defined fields](14-kullanici-alanlari-hana.sql)
- [Business partner changes](15-muhatap-kart-degisiklikleri-hana.sql)
- [Documents pending approval](16-onay-bekleyenler-hana.sql)
- [Batches close to expiration](17-son-kullanma-tarihi-hana.sql)
- [Open production orders](18-acik-uretim-emirleri-hana.sql)
- [Sales by sales employee](19-satis-elemani-satislari-hana.sql)
- [Item profitability](20-urun-karliligi-hana.sql)
- [Inventory turnover](21-stok-devir-hizi-hana.sql)
- [Purchasing performance](22-satinalma-performansi-hana.sql)
- [VAT check](23-kdv-kontrolu-hana.sql)

## Before you run them

- Run the SQL Server queries in your company database. In the HANA queries, replace `SCHEMA` with the name of your company schema. The [search page](https://denizcankelle.github.io/sap.b1.tablo.rehberi/en/?g=queries) does this for you.
- Change dates, day counts and similar values in the `P` section at the top of the query.
- You can also run the queries in the Query Manager inside the program. User authorizations are not applied to the data there, so be careful who can see the query.
- The queries only read data.
- Amounts are in local currency unless stated otherwise.
- If multiple branches are enabled, add a `BPLId` condition on the document header.
- `OINM` is a view and can be slow in a large database.
- The queries were tested with made-up sample data on DuckDB, not on a real SAP Business One system; both versions gave the results calculated by hand. Do not rely on them before comparing with the program's own reports on your data: aging, trial balance, inventory status and sales analysis reports are all available in the program.
