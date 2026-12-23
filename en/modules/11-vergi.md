# Tax, Withholding and Dunning

[← Home](../README.md) · [Türkçe](../../moduller/11-vergi.md) · 30 tables

| Table | Description |
|---|---|
| [`OVTG`](#ovtg) | Tax groups |
| [`VTG1`](#vtg1) | Rates of the tax groups by date |
| [`OWHT`](#owht) | Withholding tax codes |
| [`WHT1`](#wht1) | Rates of the withholding tax codes by date |
| [`OSTC`](#ostc) | Tax codes (localizations that use tax codes) |
| [`STC1`](#stc1) | Tax jurisdictions that make up the tax code |
| [`OSTA`](#osta) | Tax components (tax jurisdictions) |
| [`OSTT`](#ostt) | Tax component types |
| [`OTAX`](#otax) | Tax transaction header: which document it came from |
| [`TAX1`](#tax1) | Tax transaction lines: taxable amount and tax |
| [`OWTX`](#owtx) | Withholding tax transaction header: which document it came from |
| [`WTX1`](#wtx1) | Withholding tax transaction lines: taxable amount and withheld tax |
| [`ODWZ`](#odwz) | Dunning wizard runs: overdue receivable letters |
| [`DWZ1`](#dwz1) | Business partners selected in the dunning wizard |
| [`DWZ3`](#dwz3) | Interest and fees proposed by the dunning wizard |
| [`ORIT`](#orit) | Dunning interest rates |
| [`OWTD`](#owtd) | Withholding tax definitions (date-based rate structure) |
| [`WTD1`](#wtd1) | Rates of the withholding tax definition by date |
| [`OVTR`](#ovtr) | Saved tax reports |
| [`VTR1`](#vtr1) | Documents included in the tax report |
| [`VTR2`](#vtr2) | Document type filter of the tax report |
| [`VTR3`](#vtr3) | Series filter of the tax report |
| [`OBOS`](#obos) | Tax return box sets |
| [`OBOX`](#obox) | Tax return box definitions |
| [`BOX1`](#box1) | Tax groups and boxes that feed the tax return box |
| [`BOX2`](#box2) | G/L accounts that feed the tax return box |
| [`DUT1`](#dut1) | Levels of the dunning term: days, fee and interest |
| [`DWZ2`](#dwz2) | Invoices selected by the dunning wizard, with interest calculation |
| [`DWZ5`](#dwz5) | Branches selected in the dunning wizard |
| [`RIT1`](#rit1) | Day ranges of the dunning interest |

## OVTG

Tax groups

> The rate history by date is in `VTG1`. `VatPrcnt` on the document line keeps the rate at the time of posting.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Tax group code |
| `Name` | nvarchar | 50 | Tax group name |
| `Category` | char | 1 | Direction (O: Output tax, I: Input tax) |
| `Rate` | numeric | 19,6 | Current rate (%) |
| `EffecDate` | datetime |  | Start of validity of the rate |
| `Account` | nvarchar | 15 | Tax account |
| `DeferrAcc` | nvarchar | 15 | Deferred tax account |
| `NonDedct` | numeric | 19,6 | Rate of the non-deductible part (%) |
| `NonDedAcc` | nvarchar | 15 | Non-deductible tax account |
| `AcqstnRvrs` | char | 1 | Intra-EU acquisition or reverse charge? |
| `AcqsTax` | nvarchar | 15 | EU acquisition tax account |
| `DpmTaxOAcc` | nvarchar | 15 | Down payment tax offset account |
| `IsEC` | char | 1 | EU transaction? (Y: Yes, N: No) |
| `CalcMethod` | char | 1 | Calculation method |
| `TaxType` | char | 1 | Tax type (VAT or stamp tax) |
| `FixedAmnt` | numeric | 19,6 | Fixed amount |
| `ReportCode` | nvarchar | 100 | Group description |
| `ExtCode` | nvarchar | 10 | External code |
| `SplitPaymt` | char | 1 | Tax paid separately (split payment)? |
| `Inactive` | char | 1 | Inactive? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |
| `DeferrAcc` | [`OACT`](01-finans.md#oact) | DeferrAcc = AcctCode |
| `NonDedAcc` | [`OACT`](01-finans.md#oact) | NonDedAcc = AcctCode |

## VTG1

Rates of the tax groups by date

**Primary key:** `Code, EffecDate *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Tax group code |
| `EffecDate` | datetime |  | Start of validity |
| `Rate` | numeric | 19,6 | Percentage (%) |
| `TaxType` | char | 1 | Tax type (VAT or stamp tax) |
| `MinAmount` | numeric | 19,6 | Minimum stamp tax amount |
| `FixedAmout` | numeric | 19,6 | Fixed stamp tax amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OVTG`](#ovtg) | Code = Code |

## OWHT

Withholding tax codes

**Primary key:** `WTCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `WTName` | nvarchar | 50 | Withholding tax name |
| `Rate` | numeric | 19,6 | Current rate (%) |
| `EffecDate` | datetime |  | Start of validity |
| `Category` | char | 1 | When it is applied (I: Invoice, P: Payment) |
| `BaseType` | char | 1 | Base type (N: Net, V: VAT, G: Gross, U: Unit of measure) |
| `PrctBsAmnt` | numeric | 19,6 | Percentage of the base amount that is taxed |
| `OffclCode` | nvarchar | 15 | Official code |
| `Account` | nvarchar | 15 | Withholding tax account |
| `MinTaxAmt` | numeric | 19,6 | Minimum taxable amount |
| `Type` | char | 1 | Withholding type (V: VAT withholding, I: Income tax withholding) |
| `RoundType` | char | 1 | Rounding type |
| `WTCurrency` | nvarchar | 3 | Currency |
| `Inactive` | char | 1 | Inactive? (Y: Yes, N: No) |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## WHT1

Rates of the withholding tax codes by date

**Primary key:** `WTCode, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `LineNum` | int |  | Line number |
| `EffecDate` | datetime |  | Start of validity |
| `Rate` | numeric | 19,6 | Percentage (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WTCode` | [`OWHT`](#owht) | WTCode = WTCode |

## OSTC

Tax codes (localizations that use tax codes)

> Empty in localizations that use tax groups (`OVTG`). To see which one your system uses, check which field is filled on the document line: `VatGroup` or `TaxCode`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Tax code |
| `Name` | nvarchar | 100 | Tax code name |
| `Rate` | numeric | 19,6 | Total rate (%) |
| `Freight` | char | 1 | Apply to freight? |
| `ValidForAR` | char | 1 | Valid for sales? (Y: Yes, N: No) |
| `ValidForAP` | char | 1 | Valid for purchasing? (Y: Yes, N: No) |
| `Lock` | char | 1 | Inactive? (Y: Yes, N: No) |
| `UpdateDate` | datetime |  | Date of the last change |

## STC1

Tax jurisdictions that make up the tax code

**Primary key:** `STCCode, Line_ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `STCCode` | nvarchar | 8 | Tax code |
| `Line_ID` | int |  | Line number |
| `STACode` | nvarchar | 8 | Tax jurisdiction code |
| `STAType` | int |  | Tax jurisdiction type |
| `EfctivRate` | numeric | 19,6 | Effective rate (%) |
| `FmlId` | int |  | Tax formula number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `STCCode` | [`OSTC`](#ostc) | STCCode = Code |
| `STACode` | [`OSTA`](#osta) | STACode = Code |

## OSTA

Tax components (tax jurisdictions)

**Primary key:** `Code, Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Tax jurisdiction code |
| `Type` | int |  | Tax jurisdiction type |
| `Name` | nvarchar | 100 | Name |
| `Rate` | numeric | 19,6 | Percentage (%) |
| `EfctDate` | datetime |  | Start of validity |
| `SalesTax` | nvarchar | 15 | Sales tax account |
| `PurchTax` | nvarchar | 15 | Purchase tax account |
| `UseTax` | nvarchar | 15 | Use tax account |
| `deferrAcct` | nvarchar | 15 | Deferred tax account |
| `NonDdctPrc` | numeric | 19,6 | Non-deductible rate (%) |
| `NonDdctAct` | nvarchar | 15 | Non-deductible tax account |
| `TaxInPrice` | char | 1 | Included in the price? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Type` | [`OSTT`](#ostt) | Type = AbsId |
| `SalesTax` | [`OACT`](01-finans.md#oact) | SalesTax = AcctCode |
| `PurchTax` | [`OACT`](01-finans.md#oact) | PurchTax = AcctCode |

## OSTT

Tax component types

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Type number |
| `Name` | nvarchar | 40 | Type name |
| `IsVat` | char | 1 | VAT? |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `UpdateDate` | datetime |  | Date of the last change |

## OTAX

Tax transaction header: which document it came from

> The source for tax reports such as the VAT return. Find the document with `SrcObjType` and `SrcObjAbs`.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `SrcObjType` | nvarchar | 20 | Object type of the source document |
| `SrcObjAbs` | int |  | Internal number of the base document |
| `Cancelled` | char | 1 | Canceled? |

## TAX1

Tax transaction lines: taxable amount and tax

**Primary key:** `AbsEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `LineSeq` | int |  | Line order |
| `SrcLineNum` | int |  | Line number of the base document |
| `TaxCode` | nvarchar | 8 | Tax group or tax code |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `VatPercent` | numeric | 19,6 | Tax rate (%) |
| `NdPercent` | numeric | 19,6 | Non-deductible rate (%) |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFc` | numeric | 19,6 | Taxable amount (foreign currency) |
| `BaseSumSc` | numeric | 19,6 | Taxable amount (system currency) |
| `VatSum` | numeric | 19,6 | Tax amount (local currency) |
| `VatSumFc` | numeric | 19,6 | Tax amount (foreign currency) |
| `VatSumSc` | numeric | 19,6 | Tax amount (system currency) |
| `DeductSum` | numeric | 19,6 | Deductible tax |
| `TaxAcct` | nvarchar | 15 | Tax account |
| `CrditDebit` | char | 1 | Debit or credit |
| `PostingTyp` | char | 1 | Sales or purchasing |
| `Isdeferred` | char | 1 | Deferred tax? |
| `ValueDate` | datetime |  | Tax date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OTAX`](#otax) | AbsEntry = AbsEntry |
| `TaxAcct` | [`OACT`](01-finans.md#oact) | TaxAcct = AcctCode |

## OWTX

Withholding tax transaction header: which document it came from

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `SrcObjType` | nvarchar | 20 | Object type of the source document |
| `SrcObjAbs` | int |  | Internal number of the base document |
| `Cancelled` | char | 1 | Canceled? |

## WTX1

Withholding tax transaction lines: taxable amount and withheld tax

**Primary key:** `AbsEntry, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `LineSeq` | int |  | Line order |
| `SrcLineNum` | int |  | Line number of the base document |
| `WTaxAbsId` | nvarchar | 8 | Number of the withholding tax code |
| `Account` | nvarchar | 15 | Withholding tax account |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `BaseNetSum` | numeric | 19,6 | Net taxable amount |
| `BaseVatSum` | numeric | 19,6 | VAT base amount |
| `TxblSum` | numeric | 19,6 | Base amount subject to withholding tax |
| `WTaxSum` | numeric | 19,6 | Withholding tax amount (local currency) |
| `WTaxSumFc` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `ApplSum` | numeric | 19,6 | Applied amount |
| `Category` | char | 1 | When it is applied (I: Invoice, P: Payment) |
| `PostingTyp` | char | 1 | Sales or purchasing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OWTX`](#owtx) | AbsEntry = AbsEntry |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## ODWZ

Dunning wizard runs: overdue receivable letters

> Dunning terms are in `ODUT`, letter texts in `ODUN`.

**Primary key:** `WizardId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WizardId` | int |  | Run number |
| `WizardName` | nvarchar | 100 | Run name |
| `CreateDate` | datetime |  | Creation date |
| `Status` | char | 1 | Status of the wizard |
| `ToPayDate` | datetime |  | Payment deadline |
| `DunLevel` | nvarchar | 3 | Dunning level |
| `DunTerm` | nvarchar | 25 | Dunning terms |
| `FromDate` | datetime |  | Start date |
| `ToDate` | datetime |  | End date |
| `FrmDueDate` | datetime |  | Due date filter from |
| `ToDueDate` | datetime |  | Due date filter to |
| `ManualJEs` | char | 1 | Include manual journal entries? |
| `Remarks` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DunTerm` | [`ODUT`](02-is-ortaklari.md#odut) | DunTerm = TermCode |

## DWZ1

Business partners selected in the dunning wizard

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WizardId` | int |  | Run number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CheckedBP` | char | 1 | Business partner selected? |
| `DunAddr` | nvarchar | 254 | Dunning address |
| `Email` | nvarchar | 100 | Email |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | WizardId = WizardId |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## DWZ3

Interest and fees proposed by the dunning wizard

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WizardId` | int |  | Run number |
| `LetterNum` | int |  | Letter number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `IntrAmt` | numeric | 19,6 | Interest amount (local currency) |
| `IntrAmtFC` | numeric | 19,6 | Interest amount (foreign currency) |
| `FeeAmt` | numeric | 19,6 | Fee amount (local currency) |
| `FeeAmtFC` | numeric | 19,6 | Fee amount (foreign currency) |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `DocAbs` | int |  | Internal number of the document created |
| `DocNum` | int |  | Number of the document created |
| `DocCur` | nvarchar | 3 | Document currency |
| `Executed` | char | 1 | Executed? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | WizardId = WizardId |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | DocCur = CurrCode |

## ORIT

Dunning interest rates

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Interest code |
| `Name` | nvarchar | 50 | Interest name |
| `IncPartPay` | char | 1 | Include partially paid invoices? |
| `DayInMonth` | int |  | Days in the month |
| `OrigRate` | char | 1 | Use the document exchange rate? |

## OWTD

Withholding tax definitions (date-based rate structure)

> Used instead of `OWHT` in some localizations.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `WTName` | nvarchar | 50 | Withholding tax name |
| `Rate` | numeric | 19,6 | Percentage (%) |
| `EffecDate` | datetime |  | Start of validity |
| `Category` | char | 1 | When it is applied (I: Invoice, P: Payment) |
| `BaseType` | char | 1 | Base type (N: Net, V: VAT, G: Gross) |
| `BaseMin` | numeric | 19,6 | Minimum taxable amount |
| `PrctBsAmnt` | numeric | 19,6 | Percentage of the base amount that is taxed |
| `OffclCode` | nvarchar | 15 | Official code |
| `Account` | nvarchar | 15 | Withholding tax account |
| `Inactive` | char | 1 | Inactive? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WTCode` | [`OWHT`](#owht) | WTCode = WTCode |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## WTD1

Rates of the withholding tax definition by date

**Primary key:** `AbsEntry, LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `LineNum` | int |  | Line number |
| `DateFrom` | datetime |  | Start of validity |
| `Rate` | numeric | 19,6 | Percentage (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OWTD`](#owtd) | AbsEntry = AbsEntry |

## OVTR

Saved tax reports

> Documents included in a finalized tax report are not included again in the next one.

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ReportName` | nvarchar | 50 | Report name |
| `FromDate` | datetime |  | Start date |
| `ToDate` | datetime |  | End date |
| `Period` | char | 1 | Period type (month, quarter or year) |
| `Quarter` | int |  | Quarter |
| `Year` | int |  | Year |
| `Declration` | char | 1 | Declaration type |
| `DocType` | char | 1 | Sales or purchasing |
| `CustomerIn` | char | 1 | Include customers? |
| `VendorIn` | char | 1 | Include vendors? |
| `AccountIn` | char | 1 | Include G/L accounts? |
| `CreditMemo` | char | 1 | Include credit memos? |
| `RoundSum` | char | 1 | Round the amounts? |
| `RptLayout` | char | 1 | Report layout |

## VTR1

Documents included in the tax report

**Primary key:** `AbsEntry, ObjectType, ObjectCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the report |
| `ObjectType` | char | 1 | Object type of the document |
| `ObjectCode` | nvarchar | 30 | Code of the document |
| `Selected` | char | 1 | Selected? |
| `Amount` | numeric | 19,6 | Amount |
| `DispOrder` | int |  | Order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OVTR`](#ovtr) | AbsEntry = AbsEntry |

## VTR2

Document type filter of the tax report

**Primary key:** `AbsEntry, ObjectCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the report |
| `ObjectCode` | nvarchar | 15 | Object type of the document |
| `FromDocNo` | int |  | Document number from |
| `ToDocNo` | int |  | Document number to |
| `Selected` | char | 1 | Selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OVTR`](#ovtr) | AbsEntry = AbsEntry |

## VTR3

Series filter of the tax report

**Primary key:** `AbsEntry, ObjectCode, SeriesCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the report |
| `ObjectCode` | nvarchar | 15 | Object type of the document |
| `SeriesCode` | int |  | Numbering series |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OVTR`](#ovtr) | AbsEntry = AbsEntry |
| `SeriesCode` | [`NNM1`](17-yonetim.md#nnm1) | SeriesCode = Series |

## OBOS

Tax return box sets

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `EffecDate` | datetime |  | Start of validity |
| `FileFmtCo` | int |  | File format code |
| `ReportType` | char | 1 | Report type |
| `IsUsed` | char | 1 | Used? |
| `IsDeleted` | char | 1 | Deleted? |

## OBOX

Tax return box definitions

**Primary key:** `BoxCode, ReportType, BosCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BoxCode` | nvarchar | 30 | Box code |
| `BoxName` | nvarchar | 250 | Box name |
| `BoxType` | char | 1 | Box type |
| `ReportType` | char | 1 | Report type |
| `BosCode` | int |  | Box set code |
| `SummayFld` | char | 1 | Summed field (taxable amount or tax) |
| `DbtCrdt` | char | 1 | Debit or credit |
| `Formula` | nvarchar | 250 | Formula |
| `SortOrder` | int |  | Order |
| `EffecDate` | datetime |  | Start of validity |
| `Inactive` | char | 1 | Inactive? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BosCode` | [`OBOS`](#obos) | BosCode = AbsEntry |

## BOX1

Tax groups and boxes that feed the tax return box

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BoxCode` | nvarchar | 30 | Box code |
| `ReportType` | char | 1 | Report type |
| `BosCode` | int |  | Box set code |
| `SeqNum` | int |  | Order |
| `VATMember` | nvarchar | 8 | Tax group |
| `BoxMember` | nvarchar | 30 | Box used in the formula |
| `FormulSign` | char | 1 | Sign in the formula |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BosCode` | [`OBOS`](#obos) | BosCode = AbsEntry |
| `VATMember` | [`OVTG`](#ovtg) | VATMember = Code |

## BOX2

G/L accounts that feed the tax return box

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BoxCode` | nvarchar | 30 | Box code |
| `ReportType` | char | 1 | Report type |
| `BosCode` | int |  | Box set code |
| `SeqNum` | int |  | Order |
| `Account` | nvarchar | 15 | G/L account code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BosCode` | [`OBOS`](#obos) | BosCode = AbsEntry |
| `Account` | [`OACT`](01-finans.md#oact) | Account = AcctCode |

## DUT1

Levels of the dunning term: days, fee and interest

**Primary key:** `TermCode, LevelNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TermCode` | nvarchar | 25 | Dunning terms code |
| `LevelNum` | int |  | Level number |
| `EffctAftr` | nvarchar | 3 | Number of days after which it takes effect |
| `LetterFrmt` | nvarchar | 8 | Letter format |
| `LetterFee` | numeric | 19,6 | Letter fee |
| `FeeCurr` | nvarchar | 3 | Currency of the fee |
| `MinBalance` | numeric | 19,6 | Minimum balance |
| `CalcIntrst` | char | 1 | Calculate interest? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TermCode` | [`ODUT`](02-is-ortaklari.md#odut) | TermCode = TermCode |

## DWZ2

Invoices selected by the dunning wizard, with interest calculation

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WizardId` | int |  | Run number |
| `LetterNum` | int |  | Letter number |
| `DocType` | int |  | Object type of the document |
| `DocAbs` | int |  | Internal number of the document |
| `DocNum` | int |  | Document number |
| `InstlmntID` | smallint |  | Installment number |
| `DueDate` | datetime |  | Due date |
| `OpenSum` | numeric | 19,6 | Open amount |
| `OpenCurr` | nvarchar | 3 | Currency of the open amount |
| `IntrstDays` | int |  | Interest days |
| `IntrstPC` | numeric | 19,6 | Interest rate (%) |
| `IntrstAmnt` | numeric | 19,6 | Interest amount |
| `TotalFee` | numeric | 19,6 | Total fee |
| `LetterLvl` | nvarchar | 3 | Dunning level of the letter |
| `ChckLine` | char | 1 | Line selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | WizardId = WizardId |

## DWZ5

Branches selected in the dunning wizard

**Primary key:** `WizardId, BPLId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WizardId` | int |  | Run number |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | WizardId = WizardId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## RIT1

Day ranges of the dunning interest

**Primary key:** `Code, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Interest code |
| `LineNum` | int |  | Line number |
| `Days` | smallint |  | Tolerance days |
| `IntrstPrct` | numeric | 19,6 | Interest rate (%) |
| `FixedSum` | numeric | 19,6 | Fixed interest amount |
| `FixSumCurr` | nvarchar | 3 | Currency of the fixed amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`ORIT`](#orit) | Code = Code |
