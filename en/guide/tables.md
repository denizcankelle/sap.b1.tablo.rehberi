# Most Used Tables and Codes

[← Home](../README.md) · [Türkçe](../../b1/tablolar.md)

Code meanings marked `*` could not be verified in an open source; check them on your own system. Some of the unmarked ones were seen on the SAP Help Portal, the rest rely on common usage.

## How to read table names

- Names starting with `O` are main tables: `OINV` is the invoice header, `OCRD` the business partner record.
- The same abbreviation followed by a number is a child table: `INV1` holds invoice lines, `CRD1` business partner addresses.
- Names starting with `A` are mostly history (change log) tables: `ACRD` keeps previous versions of `OCRD` records. They are all in [a separate module](../modules/20-gecmis.md).
- Names starting with `@` are user-defined tables, those starting with `U_` are user-defined fields.

## Where to start

| Looking for | Table |
|---|---|
| Customer and vendor master data | [`OCRD`](../modules/02-is-ortaklari.md#ocrd), [`CRD1`](../modules/02-is-ortaklari.md#crd1), [`OCPR`](../modules/02-is-ortaklari.md#ocpr) |
| Business partner transactions and balance | [`JDT1`](../modules/01-finans.md#jdt1), [`OCRD`](../modules/02-is-ortaklari.md#ocrd) |
| Clearing (internal reconciliation) | [`OITR`](../modules/01-finans.md#oitr), [`ITR1`](../modules/01-finans.md#itr1) |
| Sales employee | [`OSLP`](../modules/02-is-ortaklari.md#oslp) |
| Payment terms | [`OCTG`](../modules/02-is-ortaklari.md#octg), [`CTG1`](../modules/02-is-ortaklari.md#ctg1) |
| Sales quotation | [`OQUT`](../modules/03-satis.md#oqut), [`QUT1`](../modules/03-satis.md#qut1) |
| Sales order | [`ORDR`](../modules/03-satis.md#ordr), [`RDR1`](../modules/03-satis.md#rdr1) |
| Delivery | [`ODLN`](../modules/03-satis.md#odln), [`DLN1`](../modules/03-satis.md#dln1) |
| A/R invoice and its installments | [`OINV`](../modules/03-satis.md#oinv), [`INV1`](../modules/03-satis.md#inv1), [`INV6`](../modules/03-satis.md#inv6) |
| Return and A/R credit memo | [`ORDN`](../modules/03-satis.md#ordn), [`ORIN`](../modules/03-satis.md#orin), [`RIN1`](../modules/03-satis.md#rin1) |
| Purchase request and order | [`OPRQ`](../modules/04-satin-alma.md#oprq), [`OPOR`](../modules/04-satin-alma.md#opor), [`POR1`](../modules/04-satin-alma.md#por1) |
| Goods receipt PO | [`OPDN`](../modules/04-satin-alma.md#opdn), [`PDN1`](../modules/04-satin-alma.md#pdn1) |
| A/P invoice | [`OPCH`](../modules/04-satin-alma.md#opch), [`PCH1`](../modules/04-satin-alma.md#pch1) |
| Document drafts | [`ODRF`](../modules/18-taslak.md#odrf), [`DRF1`](../modules/18-taslak.md#drf1) |
| Item master data | [`OITM`](../modules/05-stok.md#oitm), [`OITB`](../modules/05-stok.md#oitb) |
| Warehouse stock | [`OITW`](../modules/05-stok.md#oitw), [`OWHS`](../modules/05-stok.md#owhs) |
| Inventory transactions | [`OINM`](../modules/05-stok.md#oinm), [`OIVL`](../modules/05-stok.md#oivl) |
| Batch and serial numbers | [`OBTN`](../modules/05-stok.md#obtn), [`OSRN`](../modules/05-stok.md#osrn), [`OITL`](../modules/05-stok.md#oitl), [`ITL1`](../modules/05-stok.md#itl1) |
| Bin stock | [`OBIN`](../modules/05-stok.md#obin), [`OIBQ`](../modules/05-stok.md#oibq) |
| Bar code | [`OBCD`](../modules/05-stok.md#obcd) |
| Price | [`OPLN`](../modules/07-fiyat.md#opln), [`ITM1`](../modules/07-fiyat.md#itm1), [`OSPP`](../modules/07-fiyat.md#ospp) |
| Inventory counting | [`OINC`](../modules/05-stok.md#oinc), [`INC1`](../modules/05-stok.md#inc1) |
| BOM and production order | [`OITT`](../modules/09-uretim.md#oitt), [`ITT1`](../modules/09-uretim.md#itt1), [`OWOR`](../modules/09-uretim.md#owor), [`WOR1`](../modules/09-uretim.md#wor1) |
| Chart of accounts | [`OACT`](../modules/01-finans.md#oact) |
| Journal entry | [`OJDT`](../modules/01-finans.md#ojdt), [`JDT1`](../modules/01-finans.md#jdt1) |
| Cost center and distribution rule | [`OPRC`](../modules/01-finans.md#oprc), [`OOCR`](../modules/01-finans.md#oocr) |
| Exchange rate | [`ORTT`](../modules/01-finans.md#ortt) |
| Incoming and outgoing payments | [`ORCT`](../modules/08-banka.md#orct), [`RCT2`](../modules/08-banka.md#rct2), [`OVPM`](../modules/08-banka.md#ovpm), [`VPM2`](../modules/08-banka.md#vpm2) |
| Checks and bills of exchange | [`OCHH`](../modules/08-banka.md#ochh), [`OCHO`](../modules/08-banka.md#ocho), [`OBOE`](../modules/08-banka.md#oboe) |
| House bank accounts | [`DSC1`](../modules/08-banka.md#dsc1) |
| Fixed asset | [`OITM`](../modules/05-stok.md#oitm), [`ITM7`](../modules/10-duran-varlik.md#itm7), [`ITM8`](../modules/10-duran-varlik.md#itm8), [`ODPV`](../modules/10-duran-varlik.md#odpv) |
| VAT and withholding tax | [`OVTG`](../modules/11-vergi.md#ovtg), [`OWHT`](../modules/11-vergi.md#owht) |
| Service call | [`OSCL`](../modules/13-servis.md#oscl), [`OINS`](../modules/13-servis.md#oins) |
| Opportunities and activities | [`OOPR`](../modules/14-crm.md#oopr), [`OCLG`](../modules/14-crm.md#oclg) |
| Employee | [`OHEM`](../modules/15-insan-kaynaklari.md#ohem) |
| Users and authorizations | [`OUSR`](../modules/17-yonetim.md#ousr), [`USR3`](../modules/17-yonetim.md#usr3) |
| Approval process | [`OWDD`](../modules/17-yonetim.md#owdd), [`WDD1`](../modules/17-yonetim.md#wdd1) |
| User-defined fields | [`CUFD`](../modules/17-yonetim.md#cufd), [`OUTB`](../modules/17-yonetim.md#outb) |
| Numbering series | [`NNM1`](../modules/17-yonetim.md#nnm1) |
| Landed costs | [`OIPF`](../modules/12-ithalat.md#oipf), [`IPF1`](../modules/12-ithalat.md#ipf1) |
| Change log of master data and documents | [`ACRD`](../modules/20-gecmis.md#acrd), [`AITM`](../modules/20-gecmis.md#aitm), [`ADOC`](../modules/20-gecmis.md#adoc) |
| Bin transactions | [`OBTL`](../modules/05-stok.md#obtl) |
| Exchange rate difference revaluation | [`ORTM`](../modules/01-finans.md#ortm), [`RTM1`](../modules/01-finans.md#rtm1) |
| Approver substitutes | [`OAAR`](../modules/17-yonetim.md#oaar) |
| Scheduled reports | [`OSRA`](../modules/19-rapor-entegrasyon.md#osra) |
| Electronic document transmissions | [`ECM2`](../modules/17-yonetim.md#ecm2), [`ECM3`](../modules/19-rapor-entegrasyon.md#ecm3) |

## How documents are linked

- Header and lines are linked by `DocEntry`. `DocNum` is the number shown on screen and can repeat across series; do not use it in joins.
- On the line, `BaseType`, `BaseEntry` and `BaseLine` show the document from which the line was copied; `TargetType` and `TrgetEntry` show the document to which it was copied.
- A line can be split across several documents. `TrgetEntry` holds a single value, so follow the flow backwards from the target with `BaseEntry`.
- The journal entry of the document is in `TransId` on the header. To get from the entry back to the document, use `OJDT.TransType` (object type) and `OJDT.CreatedBy` (`DocEntry`).
- In incoming (`RCT2`) and outgoing payments (`VPM2`), `DocNum` is the internal number of the payment and `DocEntry` that of the cleared document.

## Child tables of documents

The numbers have the same meaning in all marketing documents. Some of those from 13 up are listed only for the documents that use them. Replace `INV` with the abbreviation of the document.

| Number | Content | Example |
|---|---|---|
| 1 | item and service lines | [`INV1`](../modules/03-satis.md#inv1) |
| 2 | freight distributed to the lines | [`INV2`](../modules/03-satis.md#inv2) |
| 3 | document-level freight charges (such as transport and insurance) | [`INV3`](../modules/03-satis.md#inv3) |
| 4 | tax details (amounts per tax code and tax jurisdiction) | [`INV4`](../modules/03-satis.md#inv4) |
| 5 | withholding tax lines | [`INV5`](../modules/03-satis.md#inv5) |
| 6 | installments | [`INV6`](../modules/03-satis.md#inv6) |
| 7 | shipment packages | [`INV7`](../modules/03-satis.md#inv7) |
| 8 | items in the packages | [`INV8`](../modules/03-satis.md#inv8) |
| 9 | down payment invoices drawn on the document | [`INV9`](../modules/03-satis.md#inv9) |
| 10 | text and subtotal lines | [`INV10`](../modules/03-satis.md#inv10) |
| 11 | drawn down payments broken down by tax group | [`INV11`](../modules/03-satis.md#inv11) |
| 12 | tax extension and structured address data | [`INV12`](../modules/03-satis.md#inv12) |
| 19 | bin location allocation of the lines | [`INV19`](../modules/03-satis.md#inv19) |
| 21 | referenced documents | [`INV21`](../modules/03-satis.md#inv21) |
| 13 | freight as distributed to the lines (with tax and payment data) | [`INV13`](../modules/03-satis.md#inv13) |
| 14 | components of the assembly BOM | [`INV14`](../modules/03-satis.md#inv14) |
| 15 | tax details of the drawn down payment | [`INV15`](../modules/03-satis.md#inv15) |
| 16 | serial and batch numbers selected in the draft | [`DRF16`](../modules/18-taslak.md#drf16) |
| 25 | taxable amount and tax total per tax group | [`INV25`](../modules/03-satis.md#inv25) |

## Code lists

### `ObjType`, `BaseType`, `TransType`: object types

Documents and transactions:

| Code | Document | Header | Lines |
|---|---|---|---|
| 23 | Sales quotation | [`OQUT`](../modules/03-satis.md#oqut) | [`QUT1`](../modules/03-satis.md#qut1) |
| 17 | Sales order | [`ORDR`](../modules/03-satis.md#ordr) | [`RDR1`](../modules/03-satis.md#rdr1) |
| 15 | Delivery | [`ODLN`](../modules/03-satis.md#odln) | [`DLN1`](../modules/03-satis.md#dln1) |
| 234000031 | Return request | [`ORRR`](../modules/03-satis.md#orrr) | [`RRR1`](../modules/03-satis.md#rrr1) |
| 16 | Return | [`ORDN`](../modules/03-satis.md#ordn) | [`RDN1`](../modules/03-satis.md#rdn1) |
| 203 | A/R down payment invoice | [`ODPI`](../modules/03-satis.md#odpi) | [`DPI1`](../modules/03-satis.md#dpi1) |
| 13 | A/R invoice | [`OINV`](../modules/03-satis.md#oinv) | [`INV1`](../modules/03-satis.md#inv1) |
| 14 | A/R credit memo | [`ORIN`](../modules/03-satis.md#orin) | [`RIN1`](../modules/03-satis.md#rin1) |
| 165 | A/R correction invoice | [`OCSI`](../modules/03-satis.md#ocsi) | [`CSI1`](../modules/03-satis.md#csi1) |
| 166 | A/R correction invoice reversal | [`OCSV`](../modules/03-satis.md#ocsv) | [`CSV1`](../modules/03-satis.md#csv1) |
| 1470000113 | Purchase request | [`OPRQ`](../modules/04-satin-alma.md#oprq) | [`PRQ1`](../modules/04-satin-alma.md#prq1) |
| 540000006 | Purchase quotation | [`OPQT`](../modules/04-satin-alma.md#opqt) | [`PQT1`](../modules/04-satin-alma.md#pqt1) |
| 22 | Purchase order | [`OPOR`](../modules/04-satin-alma.md#opor) | [`POR1`](../modules/04-satin-alma.md#por1) |
| 20 | Goods receipt PO | [`OPDN`](../modules/04-satin-alma.md#opdn) | [`PDN1`](../modules/04-satin-alma.md#pdn1) |
| 234000032 | Goods return request | [`OPRR`](../modules/04-satin-alma.md#oprr) | [`PRR1`](../modules/04-satin-alma.md#prr1) |
| 21 | Goods return | [`ORPD`](../modules/04-satin-alma.md#orpd) | [`RPD1`](../modules/04-satin-alma.md#rpd1) |
| 204 | A/P down payment invoice | [`ODPO`](../modules/04-satin-alma.md#odpo) | [`DPO1`](../modules/04-satin-alma.md#dpo1) |
| 18 | A/P invoice | [`OPCH`](../modules/04-satin-alma.md#opch) | [`PCH1`](../modules/04-satin-alma.md#pch1) |
| 19 | A/P credit memo | [`ORPC`](../modules/04-satin-alma.md#orpc) | [`RPC1`](../modules/04-satin-alma.md#rpc1) |
| 163 | A/P correction invoice | [`OCPI`](../modules/04-satin-alma.md#ocpi) | [`CPI1`](../modules/04-satin-alma.md#cpi1) |
| 164 | A/P correction invoice reversal | [`OCPV`](../modules/04-satin-alma.md#ocpv) | [`CPV1`](../modules/04-satin-alma.md#cpv1) |
| 59 | Goods receipt | [`OIGN`](../modules/06-stok-belgeleri.md#oign) | [`IGN1`](../modules/06-stok-belgeleri.md#ign1) |
| 60 | Goods issue | [`OIGE`](../modules/06-stok-belgeleri.md#oige) | [`IGE1`](../modules/06-stok-belgeleri.md#ige1) |
| 1250000001 | Inventory transfer request | [`OWTQ`](../modules/06-stok-belgeleri.md#owtq) | [`WTQ1`](../modules/06-stok-belgeleri.md#wtq1) |
| 67 | Inventory transfer | [`OWTR`](../modules/06-stok-belgeleri.md#owtr) | [`WTR1`](../modules/06-stok-belgeleri.md#wtr1) |
| 1470000065 | Inventory counting document | [`OINC`](../modules/05-stok.md#oinc) | [`INC1`](../modules/05-stok.md#inc1) |
| 10000071 | Inventory posting | [`OIQR`](../modules/05-stok.md#oiqr) | [`IQR1`](../modules/05-stok.md#iqr1) |
| 162 | Inventory revaluation | [`OMRV`](../modules/05-stok.md#omrv) | [`MRV1`](../modules/05-stok.md#mrv1) |
| 69 | Landed costs | [`OIPF`](../modules/12-ithalat.md#oipf) | [`IPF1`](../modules/12-ithalat.md#ipf1) |
| 202 | Production order | [`OWOR`](../modules/09-uretim.md#owor) | [`WOR1`](../modules/09-uretim.md#wor1) |
| 24 | Incoming payment | [`ORCT`](../modules/08-banka.md#orct) | [`RCT2`](../modules/08-banka.md#rct2) |
| 46 | Outgoing payment | [`OVPM`](../modules/08-banka.md#ovpm) | [`VPM2`](../modules/08-banka.md#vpm2) |
| 25 | Deposit | [`ODPS`](../modules/08-banka.md#odps) | [`DPS1`](../modules/08-banka.md#dps1) |
| 57 | Check for payment | [`OCHO`](../modules/08-banka.md#ocho) | [`CHO1`](../modules/08-banka.md#cho1) |
| 181 | Bill of exchange | [`OBOE`](../modules/08-banka.md#oboe) |  |
| 182 | Bill of exchange status change | [`OBOT`](../modules/08-banka.md#obot) | [`BOT1`](../modules/08-banka.md#bot1) |
| 30 | Journal entry | [`OJDT`](../modules/01-finans.md#ojdt) | [`JDT1`](../modules/01-finans.md#jdt1) |
| 28 | Journal voucher | [`OBTF`](../modules/01-finans.md#obtf) | [`BTF1`](../modules/01-finans.md#btf1) |
| 112 | Document draft | [`ODRF`](../modules/18-taslak.md#odrf) | [`DRF1`](../modules/18-taslak.md#drf1) |
| 140 | Payment draft | [`OPDF`](../modules/08-banka.md#opdf) | [`PDF2`](../modules/08-banka.md#pdf2) |
| 156 | Pick list | [`OPKL`](../modules/05-stok.md#opkl) | [`PKL1`](../modules/05-stok.md#pkl1) |
| 1470000049 | Capitalization | [`OACQ`](../modules/10-duran-varlik.md#oacq) | [`ACQ1`](../modules/10-duran-varlik.md#acq1) |
| 1470000071 | Depreciation run | [`ODRN`](../modules/10-duran-varlik.md#odrn) | [`DRN1`](../modules/10-duran-varlik.md#drn1) |

In `TransType`, `-2` also means opening balance * and `-3` period-end closing *. `BaseType = -1` shows that the line was not copied from a document.

Master data and definitions:

| Code | Table | Record |
|---|---|---|
| 1 | [`OACT`](../modules/01-finans.md#oact) | Chart of accounts |
| 2 | [`OCRD`](../modules/02-is-ortaklari.md#ocrd) | Business partner master data |
| 3 | [`ODSC`](../modules/08-banka.md#odsc) | Bank definitions |
| 4 | [`OITM`](../modules/05-stok.md#oitm) | Item master data |
| 5 | [`OVTG`](../modules/11-vergi.md#ovtg) | Tax groups |
| 6 | [`OPLN`](../modules/07-fiyat.md#opln) | Price lists |
| 7 | [`OSPP`](../modules/07-fiyat.md#ospp) | Special prices for business partners |
| 8 | [`OITG`](../modules/05-stok.md#oitg) | Names of the item properties |
| 9 | [`ORTM`](../modules/01-finans.md#ortm) | Exchange rate difference revaluation |
| 10 | [`OCRG`](../modules/02-is-ortaklari.md#ocrg) | Customer and vendor groups |
| 11 | [`OCPR`](../modules/02-is-ortaklari.md#ocpr) | Contact persons |
| 12 | [`OUSR`](../modules/17-yonetim.md#ousr) | Program users |
| 26 | [`OMTH`](../modules/01-finans.md#omth) | External reconciliation history (bank matching) |
| 27 | [`OCHH`](../modules/08-banka.md#ochh) | Register of checks received (check portfolio) |
| 29 | [`OBTD`](../modules/01-finans.md#obtd) | List of journal vouchers |
| 31 | [`OITW`](../modules/05-stok.md#oitw) | Quantities and accounts of the item per warehouse (warehouse balance) |
| 32 | [`OADP`](../modules/17-yonetim.md#oadp) | Print settings |
| 33 | [`OCLG`](../modules/14-crm.md#oclg) | Activities |
| 34 | [`ORCR`](../modules/01-finans.md#orcr) | Recurring postings |
| 35 | [`ONNM`](../modules/17-yonetim.md#onnm) | Document numbering header |
| 36 | [`OCRC`](../modules/08-banka.md#ocrc) | Credit card types |
| 37 | [`OCRN`](../modules/01-finans.md#ocrn) | Currencies |
| 38 | [`OIDX`](../modules/01-finans.md#oidx) | Indexes (for inflation adjustment) |
| 39 | [`OADM`](../modules/17-yonetim.md#oadm) | Company settings |
| 40 | [`OCTG`](../modules/02-is-ortaklari.md#octg) | Payment terms |
| 42 | [`OBNK`](../modules/08-banka.md#obnk) | Bank statement lines |
| 43 | [`OMRC`](../modules/05-stok.md#omrc) | Manufacturers |
| 44 | [`OCQG`](../modules/02-is-ortaklari.md#ocqg) | Names of the business partner properties |
| 45 | [`OTRC`](../modules/01-finans.md#otrc) | Accounting transaction codes |
| 48 | [`OALC`](../modules/12-ithalat.md#oalc) | Landed cost types |
| 49 | [`OSHP`](../modules/02-is-ortaklari.md#oshp) | Shipping types |
| 50 | [`OLGT`](../modules/05-stok.md#olgt) | Units of length |
| 51 | [`OWGT`](../modules/05-stok.md#owgt) | Units of weight |
| 52 | [`OITB`](../modules/05-stok.md#oitb) | Item groups |
| 53 | [`OSLP`](../modules/02-is-ortaklari.md#oslp) | Sales employees and buyers |
| 54 | [`OFLT`](../modules/19-rapor-entegrasyon.md#oflt) | Report selection criteria of the users |
| 55 | [`OTRT`](../modules/01-finans.md#otrt) | Posting templates |
| 56 | [`OARG`](../modules/12-ithalat.md#oarg) | Customs groups |
| 58 | [`OINM`](../modules/05-stok.md#oinm) | Inventory transactions view (stock ledger) |
| 61 | [`OPRC`](../modules/01-finans.md#oprc) | Cost centers |
| 62 | [`OOCR`](../modules/01-finans.md#oocr) | Distribution rules |
| 63 | [`OPRJ`](../modules/01-finans.md#oprj) | Project codes (accounting project) |
| 64 | [`OWHS`](../modules/05-stok.md#owhs) | Warehouses |
| 65 | [`OCOG`](../modules/02-is-ortaklari.md#ocog) | Commission groups |
| 66 | [`OITT`](../modules/09-uretim.md#oitt) | Bill of materials (BOM) header |
| 68 | [`OWKO`](../modules/09-uretim.md#owko) | Work instructions (old production structure) |
| 70 | [`OCRP`](../modules/08-banka.md#ocrp) | Credit card payment methods |
| 71 | [`OCDT`](../modules/08-banka.md#ocdt) | Credit card payment due dates |
| 72 | [`OCRH`](../modules/08-banka.md#ocrh) | Credit card vouchers |
| 73 | [`OSCN`](../modules/05-stok.md#oscn) | Business partner catalog numbers |
| 74 | [`OCRV`](../modules/08-banka.md#ocrv) | Installments of the credit card vouchers |
| 75 | [`ORTT`](../modules/01-finans.md#ortt) | Daily exchange rates |
| 76 | [`ODPT`](../modules/08-banka.md#odpt) | Postdated check deposits |
| 77 | [`OBGT`](../modules/01-finans.md#obgt) | Annual budget per account |
| 78 | [`OBGD`](../modules/01-finans.md#obgd) | Budget distribution methods |
| 80 | [`OALT`](../modules/17-yonetim.md#oalt) | Alert definitions |
| 81 | [`OALR`](../modules/17-yonetim.md#oalr) | Internal messages and alerts sent |
| 82 | [`OAIB`](../modules/17-yonetim.md#oaib) | Inbox of the users |
| 83 | [`OAOB`](../modules/17-yonetim.md#oaob) | Outbox of the users |
| 84 | [`OCLS`](../modules/14-crm.md#ocls) | Activity subjects |
| 85 | [`OSPG`](../modules/07-fiyat.md#ospg) | Group discounts for a specific business partner (old structure) |
| 87 | [`OMLS`](../modules/17-yonetim.md#omls) | Distribution lists |
| 91 | [`OBGS`](../modules/01-finans.md#obgs) | Budget scenarios |
| 93 | [`OUDG`](../modules/17-yonetim.md#oudg) | User default groups |
| 94 | [`OSRI`](../modules/05-stok.md#osri) | Serial numbers (old structure) |
| 95 | [`OFRT`](../modules/01-finans.md#ofrt) | Financial report templates |
| 96 | [`OFRC`](../modules/01-finans.md#ofrc) | Lines (categories) of a financial report template |
| 97 | [`OOPR`](../modules/14-crm.md#oopr) | Sales opportunities |
| 98 | [`OOIN`](../modules/14-crm.md#ooin) | Area of interest definitions |
| 99 | [`OOIR`](../modules/14-crm.md#ooir) | Level of interest definitions |
| 100 | [`OOSR`](../modules/14-crm.md#oosr) | Information source definitions |
| 101 | [`OOST`](../modules/14-crm.md#oost) | Opportunity stage definitions |
| 102 | [`OOFR`](../modules/14-crm.md#oofr) | Opportunity closing reason definitions |
| 103 | [`OCLT`](../modules/14-crm.md#oclt) | Activity types |
| 104 | [`OCLO`](../modules/14-crm.md#oclo) | Meeting locations |
| 106 | [`OIBT`](../modules/05-stok.md#oibt) | Batch quantities per warehouse (old structure) |
| 107 | [`OALI`](../modules/05-stok.md#oali) | Alternative items |
| 108 | [`OPRT`](../modules/14-crm.md#oprt) | Partner definitions |
| 109 | [`OCMT`](../modules/14-crm.md#ocmt) | Competitor definitions |
| 111 | [`OFPR`](../modules/01-finans.md#ofpr) | Posting periods |
| 118 | [`OUBR`](../modules/15-insan-kaynaklari.md#oubr) | Branches of employees and users |
| 119 | [`OUDP`](../modules/15-insan-kaynaklari.md#oudp) | Departments |
| 120 | [`OWST`](../modules/17-yonetim.md#owst) | Approval stages |
| 121 | [`OWTM`](../modules/17-yonetim.md#owtm) | Approval templates |
| 122 | [`OWDD`](../modules/17-yonetim.md#owdd) | Documents pending approval or approved |
| 123 | [`OCHD`](../modules/08-banka.md#ochd) | Check for payment drafts |
| 124 | [`CINF`](../modules/17-yonetim.md#cinf) | Version and localization of the company database |
| 125 | [`OEXD`](../modules/12-ithalat.md#oexd) | Freight types used in documents (such as transport and packaging) |
| 126 | [`OSTA`](../modules/11-vergi.md#osta) | Tax components (tax jurisdictions) |
| 127 | [`OSTT`](../modules/11-vergi.md#ostt) | Tax component types |
| 128 | [`OSTC`](../modules/11-vergi.md#ostc) | Tax codes (localizations that use tax codes) |
| 129 | [`OCRY`](../modules/02-is-ortaklari.md#ocry) | Countries |
| 130 | [`OCST`](../modules/02-is-ortaklari.md#ocst) | States or provinces |
| 131 | [`OADF`](../modules/02-is-ortaklari.md#oadf) | Address formats |
| 133 | [`OCDC`](../modules/02-is-ortaklari.md#ocdc) | Cash discount definitions |
| 134 | [`OQCN`](../modules/17-yonetim.md#oqcn) | Query categories |
| 136 | [`ODMW`](../modules/19-rapor-entegrasyon.md#odmw) | Data transfer (export) packages |
| 138 | [`OIDC`](../modules/02-is-ortaklari.md#oidc) | Document indicators |
| 141 | [`OQWZ`](../modules/19-rapor-entegrasyon.md#oqwz) | Queries created with the query wizard |
| 142 | [`OASG`](../modules/01-finans.md#oasg) | Account segment definitions (segmented chart of accounts) |
| 143 | [`OASC`](../modules/01-finans.md#oasc) | Values of the account segments |
| 144 | [`OLCT`](../modules/05-stok.md#olct) | Locations |
| 146 | [`OCYC`](../modules/05-stok.md#ocyc) | Recurrence cycles (such as counting and MRP) |
| 147 | [`OPYM`](../modules/08-banka.md#opym) | Payment methods (for bulk payments) |
| 149 | [`ORIT`](../modules/11-vergi.md#orit) | Dunning interest rates |
| 150 | [`OBPP`](../modules/02-is-ortaklari.md#obpp) | Business partner priorities |
| 151 | [`ODUN`](../modules/02-is-ortaklari.md#odun) | Dunning levels |
| 152 | [`CUFD`](../modules/17-yonetim.md#cufd) | User-defined fields (UDF) |
| 153 | [`OUTB`](../modules/17-yonetim.md#outb) | User-defined tables (UDT) |
| 155 | [`OPYD`](../modules/08-banka.md#opyd) | Payment run defaults |
| 157 | [`OPWZ`](../modules/08-banka.md#opwz) | Payment wizard runs |
| 158 | [`OPEX`](../modules/08-banka.md#opex) | Payments exported to the payment file |
| 159 | [`OPYB`](../modules/02-is-ortaklari.md#opyb) | Payment block reasons |
| 160 | [`OUQR`](../modules/17-yonetim.md#ouqr) | Saved user queries |
| 161 | [`OCBI`](../modules/01-finans.md#ocbi) | Central bank indicators |
| 167 | [`OSCS`](../modules/13-servis.md#oscs) | Service call statuses |
| 168 | [`OSCT`](../modules/13-servis.md#osct) | Service call types |
| 169 | [`OSCP`](../modules/13-servis.md#oscp) | Service problem types |
| 170 | [`OCTT`](../modules/13-servis.md#octt) | Service contract templates |
| 171 | [`OHEM`](../modules/15-insan-kaynaklari.md#ohem) | Employee master data |
| 172 | [`OHTY`](../modules/15-insan-kaynaklari.md#ohty) | Employee types (roles) |
| 173 | [`OHST`](../modules/15-insan-kaynaklari.md#ohst) | Employee statuses |
| 174 | [`OHTR`](../modules/15-insan-kaynaklari.md#ohtr) | Termination reasons |
| 175 | [`OHED`](../modules/15-insan-kaynaklari.md#ohed) | Education types |
| 176 | [`OINS`](../modules/13-servis.md#oins) | Customer equipment cards (serialized products sold) |
| 177 | [`OAGP`](../modules/02-is-ortaklari.md#oagp) | Agents |
| 178 | [`OWHT`](../modules/11-vergi.md#owht) | Withholding tax codes |
| 180 | [`OVTR`](../modules/11-vergi.md#ovtr) | Saved tax reports |
| 183 | [`OFRM`](../modules/19-rapor-entegrasyon.md#ofrm) | Electronic file formats (bank and e-document files) |
| 184 | [`OPID`](../modules/01-finans.md#opid) | Period indicators |
| 186 | [`OHLD`](../modules/02-is-ortaklari.md#ohld) | Holiday calendars |
| 187 | [`OCRB`](../modules/02-is-ortaklari.md#ocrb) | Bank accounts of the business partner |
| 188 | [`OSST`](../modules/13-servis.md#osst) | Solution statuses |
| 189 | [`OSLT`](../modules/13-servis.md#oslt) | Solutions knowledge base |
| 190 | [`OCTR`](../modules/13-servis.md#octr) | Service contracts |
| 191 | [`OSCL`](../modules/13-servis.md#oscl) | Service calls |
| 192 | [`OSCO`](../modules/13-servis.md#osco) | Service call origins (such as phone and email) |
| 193 | [`OUKD`](../modules/17-yonetim.md#oukd) | Indexes added to user-defined tables |
| 194 | [`OQUE`](../modules/13-servis.md#oque) | Service queues |
| 196 | [`ODUT`](../modules/02-is-ortaklari.md#odut) | Dunning terms |
| 197 | [`ODWZ`](../modules/11-vergi.md#odwz) | Dunning wizard runs |
| 198 | [`OFCT`](../modules/09-uretim.md#ofct) | Sales forecast header |
| 199 | [`OMSN`](../modules/09-uretim.md#omsn) | MRP scenarios |
| 200 | [`OTER`](../modules/02-is-ortaklari.md#oter) | Sales territories |
| 201 | [`OOND`](../modules/02-is-ortaklari.md#oond) | Industries |
| 205 | [`OPKG`](../modules/05-stok.md#opkg) | Package types |
| 206 | [`OUDO`](../modules/17-yonetim.md#oudo) | User-defined objects (UDO) |
| 207 | [`ODOW`](../modules/17-yonetim.md#odow) | Data ownership |
| 208 | [`ODOX`](../modules/17-yonetim.md#odox) | Data ownership exceptions |
| 210 | [`OHPS`](../modules/15-insan-kaynaklari.md#ohps) | Positions |
| 211 | [`OHTM`](../modules/15-insan-kaynaklari.md#ohtm) | Teams |
| 212 | [`OORL`](../modules/14-crm.md#oorl) | Partner relationship types |
| 213 | [`ORCM`](../modules/09-uretim.md#orcm) | MRP order recommendations |
| 214 | [`OUPT`](../modules/17-yonetim.md#oupt) | Authorization tree |
| 215 | [`OPDT`](../modules/17-yonetim.md#opdt) | Predefined texts added to documents |
| 216 | [`OBOX`](../modules/11-vergi.md#obox) | Tax return box definitions |
| 217 | [`OCLA`](../modules/14-crm.md#ocla) | Task statuses |
| 220 | [`OACP`](../modules/01-finans.md#oacp) | Period categories |
| 221 | [`OATC`](../modules/17-yonetim.md#oatc) | Attachment record header |
| 222 | [`OGFL`](../modules/19-rapor-entegrasyon.md#ogfl) | Grid filters of the users |
| 223 | [`OLNG`](../modules/17-yonetim.md#olng) | Languages |
| 224 | [`OMLT`](../modules/17-yonetim.md#omlt) | Multi-language field translations header |
| 230 | [`OSVR`](../modules/08-banka.md#osvr) | Saved manual bank reconciliations |
| 231 | [`DSC1`](../modules/08-banka.md#dsc1) | House bank accounts |
| 232 | [`RDOC`](../modules/17-yonetim.md#rdoc) | Print layouts (PLD and Crystal Reports) |
| 233 | [`ODGP`](../modules/17-yonetim.md#odgp) | Parameter sets of the document generation wizard |
| 238 | [`OACG`](../modules/01-finans.md#oacg) | G/L account categories (reporting classes) |
| 239 | [`OBCA`](../modules/08-banka.md#obca) | Codes showing who bears the bank charge |
| 241 | [`OCFT`](../modules/01-finans.md#ocft) | Cash flow transactions |
| 242 | [`OCFW`](../modules/01-finans.md#ocfw) | Cash flow line items |
| 247 | [`OBPL`](../modules/17-yonetim.md#obpl) | Branches (places of business) |
| 251 | [`ODIM`](../modules/01-finans.md#odim) | Cost accounting dimensions |
| 265 | [`OCNT`](../modules/02-is-ortaklari.md#ocnt) | County definitions |
| 267 | [`ODTY`](../modules/08-banka.md#odty) | Bill of exchange document types |
| 268 | [`OPTF`](../modules/08-banka.md#optf) | Bill of exchange portfolios |
| 269 | [`OIST`](../modules/08-banka.md#oist) | Bill of exchange instructions |
| 290 | [`ORSC`](../modules/09-uretim.md#orsc) | Resources |
| 291 | [`ORSG`](../modules/09-uretim.md#orsg) | Names of the resource properties |
| 292 | [`ORSB`](../modules/09-uretim.md#orsb) | Resource groups |
| 321 | [`OITR`](../modules/01-finans.md#oitr) | Internal reconciliation header |
| 1179 | [`ODRF`](../modules/18-taslak.md#odrf) | Inventory transfer draft |
| 10000044 | [`OBTN`](../modules/05-stok.md#obtn) | Batch (lot) records |
| 10000045 | [`OSRN`](../modules/05-stok.md#osrn) | Serial number records |
| 10000062 | [`OIVK`](../modules/05-stok.md#oivk) | Sequence numbers of the valuation layers |
| 10000196 | [`RTYP`](../modules/17-yonetim.md#rtyp) | Document types of the print layouts |
| 10000197 | [`OUGP`](../modules/05-stok.md#ougp) | Unit of measure groups |
| 10000199 | [`OUOM`](../modules/05-stok.md#ouom) | Units of measure |
| 10000203 | [`OBFC`](../modules/05-stok.md#obfc) | Bin location field settings (sublevel and attribute names) |
| 10000204 | [`OBAT`](../modules/05-stok.md#obat) | Values of the bin location attributes |
| 10000205 | [`OBSL`](../modules/05-stok.md#obsl) | Values of the bin sublevels |
| 10000206 | [`OBIN`](../modules/05-stok.md#obin) | Warehouse bin locations |
| 231000000 | [`OUGR`](../modules/17-yonetim.md#ougr) | Authorization groups |
| 234000004 | [`OEGP`](../modules/02-is-ortaklari.md#oegp) | Email groups |
| 234000021 | [`OPMG`](../modules/16-proje.md#opmg) | Project records (project management module) |
| 310000001 | [`OIQI`](../modules/05-stok.md#oiqi) | Inventory opening balance document header |
| 310000008 | [`OBTW`](../modules/05-stok.md#obtw) | Additional attributes of the batch in the warehouse |
| 540000040 | [`ORCP`](../modules/17-yonetim.md#orcp) | Recurring transaction templates (such as subscription invoices) |
| 540000042 | [`OCCT`](../modules/01-finans.md#occt) | Cost center types |
| 540000048 | [`OACR`](../modules/01-finans.md#oacr) | Accrual types |
| 1210000000 | [`OCPT`](../modules/07-fiyat.md#ocpt) | Campaign types |
| 1250000025 | [`OOAT`](../modules/07-fiyat.md#ooat) | Blanket agreements |
| 1320000000 | [`OKPI`](../modules/19-rapor-entegrasyon.md#okpi) | Key performance indicators (KPI) |
| 1320000002 | [`OTGG`](../modules/07-fiyat.md#otgg) | Target groups |
| 1320000012 | [`OCPN`](../modules/07-fiyat.md#ocpn) | Marketing campaigns |
| 1470000000 | [`ODTP`](../modules/10-duran-varlik.md#odtp) | Depreciation types |
| 1470000002 | [`OADT`](../modules/10-duran-varlik.md#oadt) | Asset account determination |
| 1470000003 | [`ODPA`](../modules/10-duran-varlik.md#odpa) | Depreciation areas (separate valuation views such as statutory and IFRS) |
| 1470000004 | [`ODPP`](../modules/10-duran-varlik.md#odpp) | Depreciation type pools |
| 1470000032 | [`OACS`](../modules/10-duran-varlik.md#oacs) | Asset classes |
| 1470000046 | [`OAGS`](../modules/10-duran-varlik.md#oags) | Asset groups |
| 1470000048 | [`ODMC`](../modules/05-stok.md#odmc) | Criteria used in advanced G/L account determination (inventory) |
| 1470000057 | [`OGAR`](../modules/01-finans.md#ogar) | Advanced G/L account determination rules |
| 1470000060 | [`OACD`](../modules/10-duran-varlik.md#oacd) | Capitalization credit memo |
| 1470000062 | [`OBCD`](../modules/05-stok.md#obcd) | Bar codes |
| 1470000077 | [`OEDG`](../modules/07-fiyat.md#oedg) | Discount groups |
| 1470000092 | [`OCCS`](../modules/05-stok.md#occs) | Warehouse counting cycle settings |

### `CANCELED`: cancellation status of the document

| Code | Meaning |
|---|---|
| `N` | Valid document |
| `Y` | Canceled document |
| `C` | Document that cancels another document |

A canceled document is not deleted: the old one becomes `Y` and a reversing document marked `C` is added. `CANCELED = 'N'` leaves out both. With `CANCELED <> 'Y'` the reversing document stays in the report. In incoming and outgoing payments the field is spelled `Canceled` and holds only `N` and `Y`.

### `DocStatus`, `LineStatus`: document and line status

| Code | Meaning |
|---|---|
| `O` | Open |
| `C` | Closed |

Closed means the work is finished; it does not mean canceled. An invoice closes when it is fully paid.

### `DocType`: document type

In marketing documents:

| Code | Meaning |
|---|---|
| `I` | Item document |
| `S` | Service document (no item code on the lines) |

In incoming and outgoing payments (`ORCT`, `OVPM`) the field with the same name shows the counterparty: `C` customer, `S` vendor, `A` G/L account.

### `CardType`: business partner type

| Code | Meaning |
|---|---|
| `C` | Customer |
| `S` | Vendor |
| `L` | Lead |

### `ItemType`: item type

| Code | Meaning |
|---|---|
| `I` | Item |
| `L` | Labor |
| `T` | Travel |
| `F` | Fixed asset |

### `EvalSystem`: valuation method

| Code | Meaning |
|---|---|
| `A` | Moving average |
| `F` | FIFO |
| `S` | Standard cost |
| `B` | Serial/batch |

### `TreeType`: BOM type

| Code | Meaning |
|---|---|
| `N` | No BOM |
| `P` | Production |
| `S` | Sales |
| `A` | Assembly |
| `T` | Template |

### `OWOR.Status`: production order status

| Code | Meaning |
|---|---|
| `P` | Planned |
| `R` | Released (open for production) |
| `L` | Closed |
| `C` | Canceled |

### `WddStatus`: approval status

| Code | Meaning |
|---|---|
| `-` | No approval process |
| `W` | Pending |
| `Y` | Approved |
| `N` | Rejected |
| `P` | Document generated |
| `A` | Generated by the approver |
| `C` | Canceled |

### `OFPR.PeriodStat`: period status

| Code | Meaning |
|---|---|
| `N` | Unlocked |
| `S` | Unlocked except sales |
| `C` | Closing period |
| `Y` | Locked |
| `A` | Archived |

### `OBOE.BoeStatus`: bill of exchange status

| Code | Meaning |
|---|---|
| `G` | Generated |
| `S` | Sent |
| `D` | Deposited |
| `P` | Paid |
| `C` | Canceled |
| `L` | Closed |
| `F` | Failed |
| `V` | Given to a vendor |

### `OPKL.Status`: pick list status

| Code | Meaning |
|---|---|
| `R` | Released for picking |
| `P` | Partially picked |
| `Y` | Picked |
| `D` | Partially delivered |
| `C` | Closed |

### `OSCL.status`: service call status

| Code | Meaning |
|---|---|
| `-3` | Open |
| `-2` | Pending * |
| `-1` | Closed * |

Statuses you define yourself get positive numbers; all of them are in [`OSCS`](../modules/13-servis.md#oscs).

### `OCLG.Action`: activity kind

| Code | Meaning |
|---|---|
| `C` | Phone call |
| `M` | Meeting |
| `T` | Task |
| `E` | Note |
| `P` | Campaign |
| `N` | Other |

### `OOPR.Status`: opportunity status

| Code | Meaning |
|---|---|
| `O` | Open |
| `W` | Won |
| `L` | Lost |

## How to read the change log

- Previous versions of master data and documents are in tables starting with `A`: `ACRD` (business partner), `AITM` (item), `ADOC` and `ADO1` (all documents).
- Versions of the same record are ordered by `LogInstanc`. `UserSign2` and `UpdateDate` tell who made the change and when.
- The current version is in the main table. For a comparison, use the [business partner changes](../reports/15-muhatap-kart-degisiklikleri.sql) report as an example.
- History records may have been cleaned up; cleanup runs are listed in [`OCLC`](../modules/17-yonetim.md#oclc).

## Amount, currency and time fields

- An amount without a suffix is in local currency (`DocTotal`). `FC` is foreign currency, `Sy` or `SC` system currency (`DocTotalFC`, `DocTotalSy`). On the line, the foreign currency amount is in `TotalFrgn`.
- The local currency is in `OADM.MainCurncy`, the system currency in `OADM.SysCurrncy`.
- Times are stored as numbers: `DocTime = 930` means 09:30, `CreateTS = 93015` means 09:30:15.
- `Y`/`N` fields are single-character text, not bits.
