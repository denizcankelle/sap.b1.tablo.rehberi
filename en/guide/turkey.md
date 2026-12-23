# Information Specific to Türkiye

[← Home](../README.md) · [Türkçe](../../b1/turkiye.md)

This page contains only information that could be verified in open sources. What could not be verified is listed at the end.

## Turkish localization

- SAP Business One has a localization for Türkiye, and its predefined chart of accounts template is called `CATR`. If you want segmented account codes, you have to define your own chart of accounts instead of the predefined one ([SAP note 3729497](https://userapps.support.sap.com/sap/support/knowledge/en/3729497)).
- The country localization with which your company was created is in the `LawsSet` field of [`CINF`](../modules/17-yonetim.md#cinf):

```sql
SELECT CompnyName, LawsSet FROM CINF
```

```sql
SELECT "CompnyName", "LawsSet" FROM "SCHEMA"."CINF"
```

The country localization is chosen when the company is created. Some fields in this guide are meant for other countries and can stay empty in Türkiye.

## e-Fatura, e-Arşiv and e-İrsaliye

These are the Turkish electronic documents: e-Fatura is the e-invoice sent to registered taxpayers, e-Arşiv the e-archive invoice for everyone else, and e-İrsaliye the e-delivery note. They go through GİB, the Turkish Revenue Administration.

In Türkiye this work is mostly done with partner add-ons; for example, one SAP partner states [in its profile](https://www.sap.com/partners/profile/be1-bilisim-teknolojileri-as) that it develops add-ons for e-invoices, e-archive invoices, e-delivery notes, banking and checks. Add-ons usually keep their data in user-defined fields (starting with `U_`) and user-defined tables (starting with `@`). Field names differ by add-on, so they are not in this guide.

To find the names on your own system:

1. Run the [user-defined fields](../reports/14-kullanici-alanlari.sql) report.
2. Look at the rows for `OINV`, `ODLN` and `OCRD`. The ETTN (the UUID of the e-document), the GİB document number, the scenario and the status fields are usually here.
3. List the user-defined tables from [`OUTB`](../modules/17-yonetim.md#outb).

Standard electronic document fields such as `EDocNum` and `EDocStatus` exist, but it could not be verified whether Turkish add-ons use them.

## Where to find frequently needed data

These are not country-specific; they are listed with what they correspond to in Türkiye.

| Looking for | Table and field |
|---|---|
| Tax number (VKN) or national ID (TCKN) of the business partner | [`OCRD`](../modules/02-is-ortaklari.md#ocrd)`.LicTradNum` |
| Tax number at the time of the document | [`OINV`](../modules/03-satis.md#oinv)`.LicTradNum` |
| Tax number and tax office of the company | [`OADM`](../modules/17-yonetim.md#oadm)`.TaxIdNum`, `RevOffice` |
| Province (il) and district (ilçe) | [`CRD1`](../modules/02-is-ortaklari.md#crd1)`.City`, `County`, `State` |
| VAT (KDV) groups and rates | [`OVTG`](../modules/11-vergi.md#ovtg), rate history [`VTG1`](../modules/11-vergi.md#vtg1) |
| Withholding tax (stopaj) codes | [`OWHT`](../modules/11-vergi.md#owht); amounts in the document [`INV5`](../modules/03-satis.md#inv5), [`PCH5`](../modules/04-satin-alma.md#pch5) |
| Checks received and issued | [`OCHH`](../modules/08-banka.md#ochh), [`OCHO`](../modules/08-banka.md#ocho) |
| Promissory notes (senet) | [`OBOE`](../modules/08-banka.md#oboe) |
| Exchange rates | [`ORTT`](../modules/01-finans.md#ortt) |
| Document series and number | [`NNM1`](../modules/17-yonetim.md#nnm1) |

Whether the province is entered in `City` or `State` depends on how the company uses the program. Look at sample records before writing a report.

## What could not be verified

No open and reliable source was found for the following, so no information is given:

- Whether VAT withholding (KDV tevkifatı) is tracked with a tax group, a withholding tax code or an add-on
- Which tables the e-Defter file (the electronic ledger submitted to the tax authority) is generated from
- Where the tax office of the business partner is entered in Turkish installations. The address table has a `CRD1.TaxOffice` field, but its use can differ by company
- A list of tables added specifically for the Turkish localization

If you have verified something on your own installation, [let us know](https://github.com/denizcankelle/sap.b1.tablo.rehberi/issues/new?template=fix-description.yml).
