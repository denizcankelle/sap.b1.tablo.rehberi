# Banking, Cash, Checks and Bills of Exchange

[← Home](../README.md) · [Türkçe](../../moduller/08-banka.md) · 71 tables

| Table | Description |
|---|---|
| [`ORCT`](#orct) | Incoming payment header |
| [`RCT1`](#rct1) | Checks of the incoming payment |
| [`RCT2`](#rct2) | Documents cleared by the incoming payment |
| [`RCT3`](#rct3) | Credit card payments of the incoming payment |
| [`RCT4`](#rct4) | Lines of an incoming payment posted to an account |
| [`RCT6`](#rct6) | Withholding tax lines of the incoming payment |
| [`OVPM`](#ovpm) | Outgoing payment header |
| [`VPM1`](#vpm1) | Checks issued in the outgoing payment |
| [`VPM2`](#vpm2) | Documents cleared by the outgoing payment |
| [`VPM3`](#vpm3) | Credit card lines of the outgoing payment |
| [`VPM4`](#vpm4) | Lines of an outgoing payment posted to an account |
| [`VPM6`](#vpm6) | Withholding tax lines of the outgoing payment |
| [`OPDF`](#opdf) | Payment drafts not yet posted |
| [`PDF1`](#pdf1) | Checks of the payment draft |
| [`PDF2`](#pdf2) | Documents to be cleared by the payment draft |
| [`PDF4`](#pdf4) | Account lines of the payment draft |
| [`OCHH`](#ochh) | Register of checks received (check portfolio) |
| [`OCHO`](#ocho) | Checks for payment |
| [`CHO1`](#cho1) | Description lines of the check for payment |
| [`OBOE`](#oboe) | Bills of exchange and promissory notes (received and issued) |
| [`OBOT`](#obot) | Bill of exchange status change transactions |
| [`BOT1`](#bot1) | Bills of exchange whose status was changed |
| [`ODPS`](#odps) | Deposits: checks, cash, credit card vouchers or bills of exchange handed to the bank |
| [`DPS1`](#dps1) | Checks in the deposit |
| [`ODPT`](#odpt) | Postdated check deposits |
| [`OBNK`](#obnk) | Bank statement lines |
| [`OBNH`](#obnh) | Bank statement headers |
| [`BNK1`](#bnk1) | Documents matched to the statement line |
| [`ODSC`](#odsc) | Bank definitions |
| [`DSC1`](#dsc1) | House bank accounts |
| [`OCRC`](#ocrc) | Credit card types |
| [`OCRP`](#ocrp) | Credit card payment methods |
| [`OCRH`](#ocrh) | Credit card vouchers |
| [`OCRV`](#ocrv) | Installments of the credit card vouchers |
| [`OCDT`](#ocdt) | Credit card payment due dates |
| [`OPYM`](#opym) | Payment methods (for bulk payments) |
| [`PYM1`](#pym1) | Currency restrictions of the payment method |
| [`OPYD`](#opyd) | Payment run defaults |
| [`OPWZ`](#opwz) | Payment wizard runs |
| [`PWZ1`](#pwz1) | Business partners selected in the payment wizard |
| [`PWZ3`](#pwz3) | Documents proposed by the payment wizard |
| [`PWZ4`](#pwz4) | Payments created by the payment wizard |
| [`OPEX`](#opex) | Payments exported to the payment file |
| [`OBTC`](#obtc) | Bank transaction codes (internal codes) |
| [`BNK2`](#bnk2) | Proposed matches for the statement line |
| [`OMTC`](#omtc) | Statement matching criteria |
| [`BTC1`](#btc1) | Accounts of the bank transaction code |
| [`OBOC`](#oboc) | Groups of the bank's own transaction codes |
| [`BOC1`](#boc1) | Mapping of the bank's transaction code to the code in the program |
| [`OSVR`](#osvr) | Saved manual bank reconciliations |
| [`SVR1`](#svr1) | Journal lines of the saved reconciliation |
| [`OCHD`](#ochd) | Check for payment drafts |
| [`CHD1`](#chd1) | Lines of the check for payment draft |
| [`CHO2`](#cho2) | Print history of the checks for payment |
| [`BOE1`](#boe1) | Lines of the bill of exchange |
| [`ODTY`](#odty) | Bill of exchange document types |
| [`OIST`](#oist) | Bill of exchange instructions |
| [`OPTF`](#optf) | Bill of exchange portfolios |
| [`OBST`](#obst) | Stamp tax brackets for bills of exchange |
| [`OBCA`](#obca) | Codes showing who bears the bank charge |
| [`OPWB`](#opwb) | House bank accounts used in the payment wizard |
| [`PWZ2`](#pwz2) | Payment methods selected in the payment wizard |
| [`PWZ5`](#pwz5) | Documents the payment wizard could not pay, with error reasons |
| [`PWZ6`](#pwz6) | Selection criteria of the payment wizard |
| [`PWZ7`](#pwz7) | Branches selected in the payment wizard |
| [`PYD1`](#pyd1) | Payment methods allowed in the payment run |
| [`PEX1`](#pex1) | Document lines exported to the payment file |
| [`PDF3`](#pdf3) | Credit card lines of the payment draft |
| [`RCT7`](#rct7) | Tax portion of the documents cleared by the incoming payment |
| [`VPM7`](#vpm7) | Tax portion of the documents cleared by the outgoing payment |
| [`PDF7`](#pdf7) | Tax portion of the documents cleared by the payment draft |

## ORCT

Incoming payment header

> One incoming payment can combine cash, bank transfer, checks and credit cards. The amounts are split into `CashSum`, `TrsfrSum`, `CheckSum` and `CreditSum`.

> The `DocNum` field in the child tables is the `DocEntry` value of the header, not the number shown on screen.

> The cancellation field is spelled `Canceled` in this table and `CANCELED` in the invoice table. In HANA, names in double quotes are case sensitive.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Counterparty type (C: Customer, S: Vendor, A: Account) |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `Address` | nvarchar | 254 | Address |
| `CashAcct` | nvarchar | 15 | Cash account |
| `CashSum` | numeric | 19,6 | Cash amount |
| `CashSumFC` | numeric | 19,6 | Cash amount (foreign currency) |
| `TrsfrAcct` | nvarchar | 15 | Bank transfer account |
| `TrsfrSum` | numeric | 19,6 | Bank transfer amount |
| `TrsfrSumFC` | numeric | 19,6 | Bank transfer amount (foreign currency) |
| `TrsfrDate` | datetime |  | Bank transfer date |
| `TrsfrRef` | nvarchar | 27 | Bank transfer reference |
| `CheckAcct` | nvarchar | 15 | Check account |
| `CheckSum` | numeric | 19,6 | Check amount |
| `CheckSumFC` | numeric | 19,6 | Check amount (foreign currency) |
| `CreditSum` | numeric | 19,6 | Credit card amount |
| `CredSumFC` | numeric | 19,6 | Credit card amount (foreign currency) |
| `BoeAcc` | nvarchar | 15 | Bill of exchange account |
| `BoeNum` | int |  | Bill of exchange number |
| `BoeSum` | numeric | 19,6 | Bill of exchange amount |
| `BoeAbs` | int |  | Internal number of the bill of exchange |
| `DocCurr` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `DocTotal` | numeric | 19,6 | Payment total (local currency) |
| `DocTotalFC` | numeric | 19,6 | Payment total (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Payment total (system currency) |
| `NoDocSum` | numeric | 19,6 | Amount paid on account (not linked to a document) |
| `NoDocSumFC` | numeric | 19,6 | Amount paid on account (foreign currency) |
| `OpenBal` | numeric | 19,6 | Open amount |
| `PayNoDoc` | char | 1 | Payment on account? (Y: Yes, N: No) |
| `CounterRef` | nvarchar | 8 | Counterparty reference |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 8 | Reference 2 |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransId` | int |  | Internal number of the journal entry |
| `PrjCode` | nvarchar | 20 | Project code |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `FinncPriod` | int |  | Internal number of the posting period |
| `CntctCode` | int |  | Internal number of the contact person |
| `AgrNo` | int |  | Blanket agreement number |
| `CreateDate` | datetime |  | Creation date |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |
| `DdctPrcnt` | numeric | 19,6 | Withholding deduction rate (%) |
| `DdctSum` | numeric | 19,6 | Deduction total |
| `DdctSumFC` | numeric | 19,6 | Deduction total (foreign currency) |
| `DiffCurr` | char | 1 | Entered in local currency? |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `ShowAtCard` | char | 1 | Show the business partner reference? |
| `SpiltTrans` | char | 1 | Split the journal entry? |
| `CreateTran` | char | 1 | Create a journal entry? |
| `Flags` | int |  | Document flags (technical) |
| `DdctSumSy` | numeric | 19,6 | Deduction total (system currency) |
| `CashSumSy` | numeric | 19,6 | Cash amount (system currency) |
| `CredSumSy` | numeric | 19,6 | Credit card amount (system currency) |
| `CheckSumSy` | numeric | 19,6 | Check amount (system currency) |
| `TrsfrSumSy` | numeric | 19,6 | Bank transfer amount (system currency) |
| `NoDocSumSy` | numeric | 19,6 | Amount not linked to a document (system currency) |
| `ObjType` | nvarchar | 20 | Object type code |
| `StornoRate` | numeric | 19,6 | Cancellation exchange rate |
| `UpdateDate` | datetime |  | Date of the last change |
| `ApplyVAT` | char | 1 | Apply tax? |
| `confirmed` | char | 1 | Confirmed? |
| `ShowJDT` | char | 1 | Show the journal entries? |
| `BankCode` | nvarchar | 30 | Code of the bank to be paid |
| `BankAcct` | nvarchar | 50 | Bank account of the transfer |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `LogInstanc` | int |  | Change log instance number |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `Dcount` | numeric | 19,6 | Discount (%) |
| `DcntSum` | numeric | 19,6 | Discount amount |
| `DcntSumFC` | numeric | 19,6 | Discount amount (foreign currency) |
| `DcntSumSy` | numeric | 19,6 | Discount amount (system currency) |
| `SpltCredLn` | char | 1 | Split the vendor credit line? |
| `PaymentRef` | nvarchar | 27 | Payment reference number |
| `Submitted` | char | 1 | Sent? |
| `Status` | char | 1 | Status |
| `PayMth` | nvarchar | 15 | Payment method |
| `BankCountr` | nvarchar | 3 | Country of the bank |
| `FreightSum` | numeric | 19,6 | Additional expense amount |
| `FreigtFC` | numeric | 19,6 | Additional expense amount (foreign currency) |
| `FreigtSC` | numeric | 19,6 | Additional expense amount (system currency) |
| `BoeSumFc` | numeric | 19,6 | Bill of exchange amount (foreign currency) |
| `BoeSumSc` | numeric | 19,6 | Bill of exchange amount (system currency) |
| `BoeAgent` | nvarchar | 32 | Bill of exchange agent |
| `BoeStatus` | char | 1 | Bill of exchange status (G: Generated, S: Sent, D: Deposited, P: Paid, C: Canceled, L: Closed, F: Failed, V: Given to a vendor) |
| `WtCode` | nvarchar | 4 | Withholding tax code |
| `WtSum` | numeric | 19,6 | Withholding tax amount |
| `WtSumFrgn` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WtSumSys` | numeric | 19,6 | Withholding tax amount (system currency) |
| `WtAccount` | nvarchar | 15 | Withholding tax account |
| `WtBaseAmnt` | numeric | 19,6 | Base amount subject to withholding tax |
| `Proforma` | char | 1 | Pro forma? |
| `BpAct` | nvarchar | 15 | Control account of the business partner |
| `BcgSum` | numeric | 19,6 | Bank charge amount |
| `BcgSumFC` | numeric | 19,6 | Bank charge amount (foreign currency) |
| `BcgSumSy` | numeric | 19,6 | Bank charge amount (system currency) |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `PaPriority` | char | 1 | Payment priority |
| `PayToCode` | nvarchar | 50 | Payment address code |
| `IsPaytoBnk` | char | 1 | Payable to the bank? |
| `PBnkCnt` | nvarchar | 3 | Country of the paid bank |
| `PBnkCode` | nvarchar | 30 | Code of the paid bank |
| `PBnkAccnt` | nvarchar | 50 | Paid bank account |
| `PBnkBranch` | nvarchar | 50 | Branch of the paid bank |
| `WizDunBlck` | char | 1 | Dunning block in the wizard |
| `WtBaseSum` | numeric | 19,6 | Withholding tax base total |
| `WtBaseSumF` | numeric | 19,6 | Withholding tax base total (foreign currency) |
| `WtBaseSumS` | numeric | 19,6 | Withholding tax base total (system currency) |
| `UndOvDiff` | numeric | 19,6 | Underpayment or overpayment difference |
| `UndOvDiffS` | numeric | 19,6 | Underpayment or overpayment difference (system currency) |
| `BankActKey` | int |  | Internal number of the bank account |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `VatDate` | datetime |  | VAT date |
| `TransCode` | nvarchar | 4 | Transaction code |
| `PaymType` | char | 1 | Payment type |
| `TfrRealAmt` | numeric | 19,6 | Actual transfer amount |
| `CancelDate` | datetime |  | Cancellation date |
| `OpenBalFc` | numeric | 19,6 | Open amount (foreign currency) |
| `OpenBalSc` | numeric | 19,6 | Open amount (system currency) |
| `BcgTaxSum` | numeric | 19,6 | Tax on the bank charge |
| `BcgTaxSumF` | numeric | 19,6 | Tax on the bank charge (foreign currency) |
| `BcgTaxSumS` | numeric | 19,6 | Tax on the bank charge (system currency) |
| `TpwID` | int |  | Tax payment wizard number |
| `ChallanNo` | nvarchar | 32 | Tax payment challan (receipt) number (India) |
| `ChallanBak` | nvarchar | 60 | Bank of the tax payment challan (India) |
| `ChallanDat` | datetime |  | Date of the tax payment challan (India) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `BcgVatGrp` | nvarchar | 8 | Tax group of the bank charge |
| `BcgVatPcnt` | numeric | 19,6 | VAT rate of the bank charge (%) |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `BSRCode` | nvarchar | 25 | BSR code of the bank branch (India) |
| `LocCode` | int |  | Location code |
| `WTOnhldPst` | numeric | 19,6 | Withholding tax on hold posted? |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `BuildDesc` | nvarchar | 50 | Program build that created the record |
| `ResidenNum` | char | 1 | Residence number |
| `OperatCode` | char | 1 | Transaction code |
| `UndOvDiffF` | numeric | 19,6 | Underpayment or overpayment difference (foreign currency) |
| `MIEntry` | int |  | Monthly invoice that includes the payment |
| `FreeText1` | nvarchar | 100 | Free text 1 |
| `FreeText2` | nvarchar | 100 | Free text 2 |
| `FreeText3` | nvarchar | 100 | Free text 3 |
| `ShowDocNo` | char | 1 | Show the document number? |
| `TDSInterst` | numeric | 19,6 | Withholding tax interest (India) |
| `TDSCharges` | numeric | 19,6 | Other withholding tax charges (India) |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `MIType` | nvarchar | 20 | Type of the monthly invoice that includes the payment |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `BPLCentPmt` | char | 1 | Payment made by the central branch? |
| `DraftKey` | int |  | Internal number of the payment draft |
| `TDSFee` | numeric | 19,6 | Withholding tax fee (India) |
| `MinHeadCL` | int |  | Minor head of the tax payment challan (India) |
| `SEPADate` | datetime |  | Requested SEPA payment date |
| `OwnerCode` | int |  | Employee number of the document owner |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `TDSType` | char | 1 | Withholding tax type (India) |
| `DrNo` | nvarchar | 32 | Dr. number |
| `PmntWTCert` | char | 1 | Paid with a withholding tax certificate only? |
| `EnPBnkAcct` | ntext |  | Encrypted form of the paid bank account |
| `EncryptIV` | nvarchar | 100 | Encryption initialization vector (technical) |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `PriceMode` | char |  | Price type (net or gross) |
| `AtcEntry` | int |  | Record number of the attachments |
| `Attachment` | ntext |  | Attachment path |
| `EnblDpmTax` | char |  | Down payment tax enabled? |
| `SignMsg` | ntext |  | Input text of the digital signature |
| `SignDigest` | ntext |  | Digital signature digest |
| `CertifNum` | nvarchar |  | Signature certificate number |
| `KeyVersion` | int |  | Version of the signature key |
| `QRCodeSPGn` | ntext |  | Text of the payment QR code |
| `DataVers` | int |  | Data version (technical) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CashAcct` | [`OACT`](01-finans.md#oact) | CashAcct = AcctCode |
| `TrsfrAcct` | [`OACT`](01-finans.md#oact) | TrsfrAcct = AcctCode |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | CheckAcct = AcctCode |
| `BoeAbs` | [`OBOE`](#oboe) | BoeAbs = BoeKey |
| `DocCurr` | [`OCRN`](01-finans.md#ocrn) | DocCurr = CurrCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | PrjCode = PrjCode |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |

## RCT1

Checks of the incoming payment

> The deposit and cancellation status of the check is not here but in `OCHH`; it is linked by `CheckAbs`.

**Primary key:** `DocNum, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the incoming payment (`ORCT.DocEntry`) |
| `LineID` | int |  | Line number |
| `DueDate` | datetime |  | Check due date |
| `CheckNum` | int |  | Check number |
| `BankCode` | nvarchar | 30 | Bank code |
| `Branch` | nvarchar | 50 | Bank branch |
| `AcctNum` | nvarchar | 50 | Account number |
| `CheckSum` | numeric | 19,6 | Check amount |
| `Currency` | nvarchar | 3 | Currency |
| `CheckAct` | nvarchar | 15 | Check account |
| `CheckAbs` | int |  | Internal number of the check record |
| `CountryCod` | nvarchar | 3 | Country of the bank |
| `Trnsfrable` | char | 1 | Endorsable? (Y: Yes, N: No) |
| `OrigIssdBy` | nvarchar | 254 | Original issuer of the check |
| `Endorse` | char | 1 | Endorsed? (Y: Yes, N: No) |
| `FiscalID` | nvarchar | 100 | Tax number of the check owner |
| `Details` | nvarchar | 254 | Details |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | DocNum = DocEntry |
| `CheckAct` | [`OACT`](01-finans.md#oact) | CheckAct = AcctCode |
| `CheckAbs` | [`OCHH`](#ochh) | CheckAbs = CheckKey |

## RCT2

Documents cleared by the incoming payment

> `DocEntry` is the internal number of the cleared document, `DocNum` that of the incoming payment. Use `InvType` as well when joining the document.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the incoming payment (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Line number |
| `DocEntry` | int |  | Internal number of the cleared document |
| `InvType` | nvarchar | 20 | Object type of the cleared document (such as 13: Invoice, 14: Credit memo, 203: Down payment invoice, 30: Journal entry) |
| `DocLine` | int |  | Line number of the cleared journal entry |
| `InstId` | smallint |  | Installment number |
| `SumApplied` | numeric | 19,6 | Cleared amount (local currency) |
| `AppliedFC` | numeric | 19,6 | Cleared amount (foreign currency) |
| `AppliedSys` | numeric | 19,6 | Cleared amount (system currency) |
| `vatApplied` | numeric | 19,6 | Cleared VAT |
| `Dcount` | numeric | 19,6 | Cash discount rate (%) |
| `DcntSum` | numeric | 19,6 | Cash discount amount |
| `WtAppld` | numeric | 19,6 | Applied withholding tax |
| `PaidSum` | numeric | 19,6 | Amount paid |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `DocTransId` | int |  | Journal entry of the cleared document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | DocNum = DocEntry |
| `DocEntry` | [`OINV`](03-satis.md#oinv) | DocEntry = DocEntry, InvType = 13 |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `DocTransId` | [`OJDT`](01-finans.md#ojdt) | DocTransId = TransId |

## RCT3

Credit card payments of the incoming payment

> Card numbers and card holder details are sensitive data; do not put them in reports.

**Primary key:** `DocNum, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the incoming payment (`ORCT.DocEntry`) |
| `LineID` | int |  | Line number |
| `CreditCard` | smallint |  | Credit card type |
| `CreditAcct` | nvarchar | 15 | Credit card account |
| `CrCardNum` | nvarchar | 64 | Card number (sensitive data) |
| `CardValid` | datetime |  | Expiry date of the card |
| `VoucherNum` | nvarchar | 20 | Voucher number |
| `CrTypeCode` | smallint |  | Credit card payment method |
| `NumOfPmnts` | smallint |  | Number of installments |
| `FirstDue` | datetime |  | First payment date |
| `FirstSum` | numeric | 19,6 | First payment amount |
| `AddPmntSum` | numeric | 19,6 | Amount of the other installments |
| `CreditSum` | numeric | 19,6 | Total amount |
| `CreditCur` | nvarchar | 3 | Currency |
| `ConfNum` | nvarchar | 20 | Approval number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | DocNum = DocEntry |
| `CreditCard` | [`OCRC`](#ocrc) | CreditCard = CreditCard |
| `CreditAcct` | [`OACT`](01-finans.md#oact) | CreditAcct = AcctCode |
| `CrTypeCode` | [`OCRP`](#ocrp) | CrTypeCode = CrTypeCode |

## RCT4

Lines of an incoming payment posted to an account

> Filled for incoming payments with `ORCT.DocType = 'A'`.

**Primary key:** `DocNum, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the incoming payment (`ORCT.DocEntry`) |
| `LineId` | int |  | Line number |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `AcctName` | nvarchar | 100 | Account name |
| `Descrip` | nvarchar | 250 | Remarks or description |
| `SumApplied` | numeric | 19,6 | Amount (local currency) |
| `AppliedFC` | numeric | 19,6 | Amount (foreign currency) |
| `AppliedSys` | numeric | 19,6 | Amount (system currency) |
| `GrossAmnt` | numeric | 19,6 | Gross amount |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatAmnt` | numeric | 19,6 | VAT amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | DocNum = DocEntry |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## RCT6

Withholding tax lines of the incoming payment

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the incoming payment (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Cleared document line |
| `Line` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `DueDate` | datetime |  | Due date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | DocNum = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |

## OVPM

Outgoing payment header

> The structure is the same as `ORCT`. `DocNum` in the child tables is the `DocEntry` value of the header.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | char | 1 | Counterparty type (S: Vendor, C: Customer, A: Account) |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `CashAcct` | nvarchar | 15 | Cash account |
| `CashSum` | numeric | 19,6 | Cash amount |
| `CashSumFC` | numeric | 19,6 | Cash amount (foreign currency) |
| `TrsfrAcct` | nvarchar | 15 | Bank transfer account |
| `TrsfrSum` | numeric | 19,6 | Bank transfer amount |
| `TrsfrSumFC` | numeric | 19,6 | Bank transfer amount (foreign currency) |
| `TrsfrDate` | datetime |  | Bank transfer date |
| `TrsfrRef` | nvarchar | 27 | Bank transfer reference |
| `CheckAcct` | nvarchar | 15 | Check account |
| `CheckSum` | numeric | 19,6 | Check amount |
| `CheckSumFC` | numeric | 19,6 | Check amount (foreign currency) |
| `CreditSum` | numeric | 19,6 | Credit card amount |
| `BoeSum` | numeric | 19,6 | Bill of exchange amount |
| `DocCurr` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `DocTotal` | numeric | 19,6 | Payment total (local currency) |
| `DocTotalFC` | numeric | 19,6 | Payment total (foreign currency) |
| `DocTotalSy` | numeric | 19,6 | Payment total (system currency) |
| `NoDocSum` | numeric | 19,6 | Amount paid to an account (not linked to a document) |
| `OpenBal` | numeric | 19,6 | Open amount |
| `CounterRef` | nvarchar | 8 | Counterparty reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransId` | int |  | Internal number of the journal entry |
| `PrjCode` | nvarchar | 20 | Project code |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `CreateDate` | datetime |  | Creation date |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `Handwrtten` | char | 1 | Numbered manually? (Y: Yes, N: No) |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |
| `Address` | nvarchar | 254 | Address |
| `DdctPrcnt` | numeric | 19,6 | Withholding deduction rate (%) |
| `DdctSum` | numeric | 19,6 | Deduction total |
| `DdctSumFC` | numeric | 19,6 | Deduction total (foreign currency) |
| `CredSumFC` | numeric | 19,6 | Credit card amount (foreign currency) |
| `PayNoDoc` | char | 1 | Payment not linked to a document? |
| `NoDocSumFC` | numeric | 19,6 | Amount not linked to a document (foreign currency) |
| `DiffCurr` | char | 1 | Entered in local currency? |
| `SysRate` | numeric | 19,6 | System currency exchange rate |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 8 | Reference 2 |
| `DocTime` | smallint |  | Entry time (number in HHMM format) |
| `ShowAtCard` | char | 1 | Show the business partner reference? |
| `SpiltTrans` | char | 1 | Split the journal entry? |
| `CreateTran` | char | 1 | Create a journal entry? |
| `Flags` | int |  | Document flags (technical) |
| `CntctCode` | int |  | Internal number of the contact person |
| `DdctSumSy` | numeric | 19,6 | Deduction total (system currency) |
| `CashSumSy` | numeric | 19,6 | Cash amount (system currency) |
| `CredSumSy` | numeric | 19,6 | Credit card amount (system currency) |
| `CheckSumSy` | numeric | 19,6 | Check amount (system currency) |
| `TrsfrSumSy` | numeric | 19,6 | Bank transfer amount (system currency) |
| `NoDocSumSy` | numeric | 19,6 | Amount not linked to a document (system currency) |
| `ObjType` | nvarchar | 20 | Object type code |
| `StornoRate` | numeric | 19,6 | Cancellation exchange rate |
| `UpdateDate` | datetime |  | Date of the last change |
| `ApplyVAT` | char | 1 | Apply tax? |
| `confirmed` | char | 1 | Confirmed? |
| `ShowJDT` | char | 1 | Show the journal entries? |
| `BankCode` | nvarchar | 30 | Code of the bank to be paid |
| `BankAcct` | nvarchar | 50 | Bank account of the transfer |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `LogInstanc` | int |  | Change log instance number |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatSum` | numeric | 19,6 | VAT amount |
| `VatSumFC` | numeric | 19,6 | VAT amount (foreign currency) |
| `VatSumSy` | numeric | 19,6 | VAT amount (system currency) |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `Dcount` | numeric | 19,6 | Discount (%) |
| `DcntSum` | numeric | 19,6 | Discount amount |
| `DcntSumFC` | numeric | 19,6 | Discount amount (foreign currency) |
| `DcntSumSy` | numeric | 19,6 | Discount amount (system currency) |
| `SpltCredLn` | char | 1 | Split the vendor credit line? |
| `PaymentRef` | nvarchar | 27 | Payment reference number |
| `Submitted` | char | 1 | Sent? |
| `Status` | char | 1 | Status |
| `PayMth` | nvarchar | 15 | Payment method |
| `BankCountr` | nvarchar | 3 | Country of the bank |
| `FreightSum` | numeric | 19,6 | Additional expense amount |
| `FreigtFC` | numeric | 19,6 | Additional expense amount (foreign currency) |
| `FreigtSC` | numeric | 19,6 | Additional expense amount (system currency) |
| `BoeAcc` | nvarchar | 15 | Bill of exchange account |
| `BoeNum` | int |  | Bill of exchange number |
| `BoeSumFc` | numeric | 19,6 | Bill of exchange amount (foreign currency) |
| `BoeSumSc` | numeric | 19,6 | Bill of exchange amount (system currency) |
| `BoeAgent` | nvarchar | 32 | Bill of exchange agent |
| `BoeStatus` | char | 1 | Bill of exchange status (G: Generated, S: Sent, D: Deposited, P: Paid, C: Canceled, L: Closed, F: Failed, V: Given to a vendor) |
| `WtCode` | nvarchar | 4 | Withholding tax code |
| `WtSum` | numeric | 19,6 | Withholding tax amount |
| `WtSumFrgn` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WtSumSys` | numeric | 19,6 | Withholding tax amount (system currency) |
| `WtAccount` | nvarchar | 15 | Withholding tax account |
| `WtBaseAmnt` | numeric | 19,6 | Base amount subject to withholding tax |
| `Proforma` | char | 1 | Pro forma? |
| `BoeAbs` | int |  | Internal number of the bill of exchange |
| `BpAct` | nvarchar | 15 | Control account of the business partner |
| `BcgSum` | numeric | 19,6 | Bank charge amount |
| `BcgSumFC` | numeric | 19,6 | Bank charge amount (foreign currency) |
| `BcgSumSy` | numeric | 19,6 | Bank charge amount (system currency) |
| `PIndicator` | nvarchar | 10 | Period indicator |
| `PaPriority` | char | 1 | Payment priority |
| `PayToCode` | nvarchar | 50 | Payment address code |
| `IsPaytoBnk` | char | 1 | Payable to the bank? |
| `PBnkCnt` | nvarchar | 3 | Country of the paid bank |
| `PBnkCode` | nvarchar | 30 | Code of the paid bank |
| `PBnkAccnt` | nvarchar | 50 | Paid bank account |
| `PBnkBranch` | nvarchar | 50 | Branch of the paid bank |
| `WizDunBlck` | char | 1 | Dunning block in the wizard |
| `WtBaseSum` | numeric | 19,6 | Withholding tax base total |
| `WtBaseSumF` | numeric | 19,6 | Withholding tax base total (foreign currency) |
| `WtBaseSumS` | numeric | 19,6 | Withholding tax base total (system currency) |
| `UndOvDiff` | numeric | 19,6 | Underpayment or overpayment difference |
| `UndOvDiffS` | numeric | 19,6 | Underpayment or overpayment difference (system currency) |
| `BankActKey` | int |  | Internal number of the bank account |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `VatDate` | datetime |  | VAT date |
| `TransCode` | nvarchar | 4 | Transaction code |
| `PaymType` | char | 1 | Payment type |
| `TfrRealAmt` | numeric | 19,6 | Actual transfer amount |
| `CancelDate` | datetime |  | Cancellation date |
| `OpenBalFc` | numeric | 19,6 | Open amount (foreign currency) |
| `OpenBalSc` | numeric | 19,6 | Open amount (system currency) |
| `BcgTaxSum` | numeric | 19,6 | Tax on the bank charge |
| `BcgTaxSumF` | numeric | 19,6 | Tax on the bank charge (foreign currency) |
| `BcgTaxSumS` | numeric | 19,6 | Tax on the bank charge (system currency) |
| `TpwID` | int |  | Tax payment wizard number |
| `ChallanNo` | nvarchar | 32 | Tax payment challan (receipt) number (India) |
| `ChallanBak` | nvarchar | 60 | Bank of the tax payment challan (India) |
| `ChallanDat` | datetime |  | Date of the tax payment challan (India) |
| `WddStatus` | char | 1 | Approval process status (-: No approval, W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `BcgVatGrp` | nvarchar | 8 | Tax group of the bank charge |
| `BcgVatPcnt` | numeric | 19,6 | VAT rate of the bank charge (%) |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `BSRCode` | nvarchar | 25 | BSR code of the bank branch (India) |
| `LocCode` | int |  | Location code |
| `WTOnhldPst` | numeric | 19,6 | Withholding tax on hold posted? |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `BuildDesc` | nvarchar | 50 | Program build that created the record |
| `ResidenNum` | char | 1 | Residence number |
| `OperatCode` | char | 1 | Transaction code |
| `UndOvDiffF` | numeric | 19,6 | Underpayment or overpayment difference (foreign currency) |
| `MIEntry` | int |  | Monthly invoice that includes the payment |
| `FreeText1` | nvarchar | 100 | Free text 1 |
| `FreeText2` | nvarchar | 100 | Free text 2 |
| `FreeText3` | nvarchar | 100 | Free text 3 |
| `ShowDocNo` | char | 1 | Show the document number? |
| `TDSInterst` | numeric | 19,6 | Withholding tax interest (India) |
| `TDSCharges` | numeric | 19,6 | Other withholding tax charges (India) |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `MIType` | nvarchar | 20 | Type of the monthly invoice that includes the payment |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `BPLName` | nvarchar | 100 | Branch name |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `BPLCentPmt` | char | 1 | Payment made by the central branch? |
| `DraftKey` | int |  | Internal number of the payment draft |
| `TDSFee` | numeric | 19,6 | Withholding tax fee (India) |
| `MinHeadCL` | int |  | Minor head of the tax payment challan (India) |
| `SEPADate` | datetime |  | Requested SEPA payment date |
| `OwnerCode` | int |  | Employee number of the document owner |
| `AgrNo` | int |  | Blanket agreement number |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `TDSType` | char | 1 | Withholding tax type (India) |
| `DrNo` | nvarchar | 32 | Dr. number |
| `PmntWTCert` | char | 1 | Paid with a withholding tax certificate only? |
| `EnPBnkAcct` | ntext |  | Encrypted form of the paid bank account |
| `EncryptIV` | nvarchar | 100 | Encryption initialization vector (technical) |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `PriceMode` | char |  | Price type (net or gross) |
| `AtcEntry` | int |  | Record number of the attachments |
| `Attachment` | ntext |  | Attachment path |
| `EnblDpmTax` | char |  | Down payment tax enabled? |
| `SignMsg` | ntext |  | Input text of the digital signature |
| `SignDigest` | ntext |  | Digital signature digest |
| `CertifNum` | nvarchar |  | Signature certificate number |
| `KeyVersion` | int |  | Version of the signature key |
| `QRCodeSPGn` | ntext |  | Text of the payment QR code |
| `DataVers` | int |  | Data version (technical) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `CashAcct` | [`OACT`](01-finans.md#oact) | CashAcct = AcctCode |
| `TrsfrAcct` | [`OACT`](01-finans.md#oact) | TrsfrAcct = AcctCode |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | CheckAcct = AcctCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | PrjCode = PrjCode |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |

## VPM1

Checks issued in the outgoing payment

**Primary key:** `DocNum, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the outgoing payment (`OVPM.DocEntry`) |
| `LineID` | int |  | Line number |
| `DueDate` | datetime |  | Check due date |
| `CheckNum` | int |  | Check number |
| `BankCode` | nvarchar | 30 | Bank code |
| `Branch` | nvarchar | 50 | Bank branch |
| `AcctNum` | nvarchar | 50 | Account number |
| `CheckSum` | numeric | 19,6 | Check amount |
| `Currency` | nvarchar | 3 | Currency |
| `CheckAct` | nvarchar | 15 | Account on which the check is drawn |
| `CheckAbs` | int |  | Internal number of the check record |
| `Trnsfrable` | char | 1 | Endorsable? (Y: Yes, N: No) |
| `ManualChk` | char | 1 | Check number assigned manually? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | DocNum = DocEntry |
| `CheckAct` | [`OACT`](01-finans.md#oact) | CheckAct = AcctCode |
| `CheckAbs` | [`OCHO`](#ocho) | CheckAbs = CheckKey |

## VPM2

Documents cleared by the outgoing payment

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the outgoing payment (`OVPM.DocEntry`) |
| `InvoiceId` | int |  | Line number |
| `DocEntry` | int |  | Internal number of the cleared document |
| `InvType` | nvarchar | 20 | Object type of the cleared document (such as 18: A/P invoice, 19: A/P credit memo, 204: Down payment invoice, 30: Journal entry) |
| `DocLine` | int |  | Line number of the cleared journal entry |
| `InstId` | smallint |  | Installment number |
| `SumApplied` | numeric | 19,6 | Cleared amount (local currency) |
| `AppliedFC` | numeric | 19,6 | Cleared amount (foreign currency) |
| `AppliedSys` | numeric | 19,6 | Cleared amount (system currency) |
| `vatApplied` | numeric | 19,6 | Cleared VAT |
| `Dcount` | numeric | 19,6 | Cash discount rate (%) |
| `DcntSum` | numeric | 19,6 | Cash discount amount |
| `WtAppld` | numeric | 19,6 | Applied withholding tax |
| `DocTransId` | int |  | Journal entry of the cleared document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | DocNum = DocEntry |
| `DocEntry` | [`OPCH`](04-satin-alma.md#opch) | DocEntry = DocEntry, InvType = 18 |

## VPM3

Credit card lines of the outgoing payment

**Primary key:** `DocNum, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the outgoing payment (`OVPM.DocEntry`) |
| `LineID` | int |  | Line number |
| `CreditCard` | smallint |  | Credit card type |
| `CreditAcct` | nvarchar | 15 | Credit card account |
| `VoucherNum` | nvarchar | 20 | Voucher number |
| `NumOfPmnts` | smallint |  | Number of installments |
| `FirstDue` | datetime |  | First payment date |
| `CreditSum` | numeric | 19,6 | Total amount |
| `CreditCur` | nvarchar | 3 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | DocNum = DocEntry |
| `CreditCard` | [`OCRC`](#ocrc) | CreditCard = CreditCard |

## VPM4

Lines of an outgoing payment posted to an account

**Primary key:** `DocNum, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the outgoing payment (`OVPM.DocEntry`) |
| `LineId` | int |  | Line number |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `AcctName` | nvarchar | 100 | Account name |
| `Descrip` | nvarchar | 250 | Remarks or description |
| `SumApplied` | numeric | 19,6 | Amount (local currency) |
| `AppliedFC` | numeric | 19,6 | Amount (foreign currency) |
| `GrossAmnt` | numeric | 19,6 | Gross amount |
| `VatGroup` | nvarchar | 8 | Tax group |
| `VatPrcnt` | numeric | 19,6 | VAT rate (%) |
| `VatAmnt` | numeric | 19,6 | VAT amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | DocNum = DocEntry |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | OcrCode2 = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## VPM6

Withholding tax lines of the outgoing payment

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the outgoing payment (`OVPM.DocEntry`) |
| `InvoiceId` | int |  | Cleared document line |
| `Line` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `WTSum` | numeric | 19,6 | Withholding tax amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | DocNum = DocEntry |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |

## OPDF

Payment drafts not yet posted

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `ObjType` | nvarchar | 20 | Object type of the draft (24: Incoming payment, 46: Outgoing payment) |
| `DocType` | char | 1 | Counterparty type (C: Customer, S: Vendor, A: Account) |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `CashSum` | numeric | 19,6 | Cash amount |
| `TrsfrSum` | numeric | 19,6 | Bank transfer amount |
| `CheckSum` | numeric | 19,6 | Check amount |
| `CreditSum` | numeric | 19,6 | Credit card amount |
| `DocCurr` | nvarchar | 3 | Document currency |
| `DocTotal` | numeric | 19,6 | Payment total (local currency) |
| `Comments` | nvarchar | 254 | Remarks or description |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## PDF1

Checks of the payment draft

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the draft (`OPDF.DocEntry`) |
| `LineID` | int |  | Line number |
| `DueDate` | datetime |  | Check due date |
| `CheckNum` | int |  | Check number |
| `BankCode` | nvarchar | 30 | Bank code |
| `CheckSum` | numeric | 19,6 | Check amount |
| `Currency` | nvarchar | 3 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | DocNum = DocEntry |

## PDF2

Documents to be cleared by the payment draft

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the draft (`OPDF.DocEntry`) |
| `InvoiceId` | int |  | Line number |
| `DocEntry` | int |  | Internal number of the document to be cleared |
| `InvType` | nvarchar | 20 | Object type of the document to be cleared |
| `SumApplied` | numeric | 19,6 | Amount to be cleared |
| `InstId` | smallint |  | Installment number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | DocNum = DocEntry |

## PDF4

Account lines of the payment draft

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the draft (`OPDF.DocEntry`) |
| `LineId` | int |  | Line number |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Descrip` | nvarchar | 250 | Remarks or description |
| `SumApplied` | numeric | 19,6 | Amount (local currency) |
| `VatGroup` | nvarchar | 8 | Tax group |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | DocNum = DocEntry |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OCHH

Register of checks received (check portfolio)

> Checks in the portfolio: `Canceled = 'N' AND Deposited = 'N'`. Check `Converted` as well to separate the endorsed ones.

**Primary key:** `CheckKey`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CheckKey` | int |  | Internal number of the check |
| `CheckNum` | int |  | Check number |
| `CheckDate` | datetime |  | Check due date |
| `CheckSum` | numeric | 19,6 | Check amount |
| `Currency` | nvarchar | 3 | Currency |
| `CardCode` | nvarchar | 15 | Customer who gave the check |
| `CardName` | nvarchar | 100 | Customer name |
| `BankCode` | nvarchar | 30 | Bank code |
| `Branch` | nvarchar | 50 | Bank branch |
| `AcctNum` | nvarchar | 50 | Account number |
| `BankCountr` | nvarchar | 3 | Country of the bank |
| `RcptNum` | int |  | Internal number of the incoming payment |
| `RcptDate` | datetime |  | Incoming payment date |
| `RcptLineId` | int |  | Line number in the incoming payment |
| `Deposited` | char | 1 | Deposit status (N: Not deposited, C: Deposited as a cash check, S: Deposited as postdated) * |
| `DpstAbs` | int |  | Internal number of the deposit |
| `BankAcct` | nvarchar | 15 | Check account |
| `Converted` | char | 1 | Endorsed? (Y: Yes, N: No) |
| `Vendor` | nvarchar | 15 | Vendor to whom it was endorsed |
| `Trnsfrable` | char | 1 | Endorsable? (Y: Yes, N: No) |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `TransNum` | int |  | Internal number of the journal entry |
| `OrigIssdBy` | nvarchar | 254 | Original issuer of the check |
| `Project` | nvarchar | 20 | Project code |
| `Details` | nvarchar | 20 | Details |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `RcptNum` | [`ORCT`](#orct) | RcptNum = DocEntry |
| `DpstAbs` | [`ODPS`](#odps) | DpstAbs = DeposId |
| `BankAcct` | [`OACT`](01-finans.md#oact) | BankAcct = AcctCode |
| `Vendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | Vendor = CardCode |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OCHO

Checks for payment

**Primary key:** `CheckKey`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CheckKey` | int |  | Internal number of the check |
| `CheckNum` | int |  | Check number |
| `CheckDate` | datetime |  | Check date |
| `PmntDate` | datetime |  | Payment date |
| `PmntNum` | int |  | Internal number of the outgoing payment |
| `CheckSum` | numeric | 19,6 | Check amount |
| `Currency` | nvarchar | 3 | Currency |
| `VendorCode` | nvarchar | 15 | Vendor code |
| `VendorName` | nvarchar | 100 | Vendor name |
| `CardOrAcct` | char | 1 | To a business partner or an account (C: Business partner, A: Account) |
| `BankNum` | nvarchar | 30 | Bank code |
| `BankName` | nvarchar | 250 | Bank name |
| `Branch` | nvarchar | 50 | Bank branch |
| `AcctNum` | nvarchar | 50 | Account number |
| `CheckAcct` | nvarchar | 15 | Check account |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |
| `PrnConfrm` | char | 1 | Printing confirmed? |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `CancelDate` | datetime |  | Cancellation date |
| `Trnsfrable` | char | 1 | Endorsable? (Y: Yes, N: No) |
| `TransNum` | int |  | Internal number of the journal entry |
| `TotalWords` | nvarchar | 254 | Amount in words |
| `Details` | nvarchar | 50 | Details |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PmntNum` | [`OVPM`](#ovpm) | PmntNum = DocEntry |
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | VendorCode = CardCode |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | CheckAcct = AcctCode |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## CHO1

Description lines of the check for payment

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CheckKey` | int |  | Internal number of the check |
| `LineId` | int |  | Line number |
| `LineDitail` | nvarchar | 40 | Line remarks |
| `LineMoney` | numeric | 19,6 | Line amount |
| `LineCurr` | nvarchar | 3 | Currency |
| `LineAcct` | nvarchar | 15 | Account |
| `VatPercent` | numeric | 19,6 | VAT rate (%) |
| `TotalLine` | numeric | 19,6 | Line total |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CheckKey` | [`OCHO`](#ocho) | CheckKey = CheckKey |

## OBOE

Bills of exchange and promissory notes (received and issued)

**Primary key:** `BoeKey`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BoeKey` | int |  | Internal number of the bill of exchange |
| `BoeNum` | int |  | Bill of exchange number |
| `BoeType` | char | 1 | Direction (I: Incoming, O: Outgoing) |
| `BoeStatus` | char | 1 | Status (G: Generated, S: Sent, D: Deposited, P: Paid, C: Canceled, L: Closed, F: Failed, V: Given to a vendor) |
| `DueDate` | datetime |  | Due date of the bill of exchange |
| `PmntDate` | datetime |  | Date of the payment document |
| `PmntNum` | int |  | Internal number of the payment document |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 200 | Business partner name |
| `Currency` | nvarchar | 3 | Currency |
| `BoeSum` | numeric | 19,6 | Bill of exchange amount (local currency) |
| `BoeSumFC` | numeric | 19,6 | Bill of exchange amount (foreign currency) |
| `BoeSumSC` | numeric | 19,6 | Bill of exchange amount (system currency) |
| `BoeAcct` | nvarchar | 15 | Bill of exchange account |
| `PayMethCod` | nvarchar | 15 | Payment method code |
| `BPBankCod` | nvarchar | 30 | Bank code of the business partner |
| `BPBankAct` | nvarchar | 50 | Bank account of the business partner |
| `DepositNum` | int |  | Internal number of the deposit |
| `DepositTyp` | char | 1 | Deposit type (C: For collection, D: Discounted) |
| `TransNum` | int |  | Internal number of the journal entry |
| `RefNum` | nvarchar | 254 | Reference number |
| `Comments` | nvarchar | 254 | Remarks or description |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `BoeAcct` | [`OACT`](01-finans.md#oact) | BoeAcct = AcctCode |
| `PayMethCod` | [`OPYM`](#opym) | PayMethCod = PayMethCod |
| `DepositNum` | [`ODPS`](#odps) | DepositNum = DeposId |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | TransNum = TransId |

## OBOT

Bill of exchange status change transactions

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `StatusFrom` | char | 1 | Previous status |
| `StatusTo` | char | 1 | New status |
| `TranDate` | datetime |  | Transaction date |
| `PostDate` | datetime |  | Posting date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `Reconciled` | char | 1 | Reconciled? (Y: Yes, N: No) |
| `TransId` | int |  | Internal number of the journal entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |

## BOT1

Bills of exchange whose status was changed

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the transaction |
| `BOEAbs` | int |  | Internal number of the bill of exchange |
| `BOENumber` | int |  | Bill of exchange number |
| `BoeType` | char | 1 | Direction (I: Incoming, O: Outgoing) |
| `DueDate` | datetime |  | Due date of the bill of exchange |
| `BPBankCod` | nvarchar | 30 | Bank code of the business partner |
| `BPBankAct` | nvarchar | 50 | Bank account of the business partner |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OBOT`](#obot) | AbsEntry = AbsEntry |
| `BOEAbs` | [`OBOE`](#oboe) | BOEAbs = BoeKey |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## ODPS

Deposits: checks, cash, credit card vouchers or bills of exchange handed to the bank

**Primary key:** `DeposId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DeposId` | int |  | Internal number of the deposit |
| `DeposNum` | int |  | Number of the deposit |
| `DeposType` | char | 1 | Means of payment deposited (K: Check, C: Cash, V: Credit card, B: Bill of exchange) * |
| `DeposDate` | datetime |  | Deposit date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `BanckAcct` | nvarchar | 15 | Bank account (G/L account) |
| `AllocAcct` | nvarchar | 15 | Source account (cash or check account) |
| `DeposCurr` | nvarchar | 3 | Currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |
| `LocTotal` | numeric | 19,6 | Total (local currency) |
| `FcTotal` | numeric | 19,6 | Total (foreign currency) |
| `SysTotal` | numeric | 19,6 | Total (system currency) |
| `Comission` | numeric | 19,6 | Bank commission |
| `ComissAct` | nvarchar | 15 | Commission account |
| `ComissDate` | datetime |  | Commission date |
| `VatTotal` | numeric | 19,6 | VAT on the commission |
| `DpsBank` | nvarchar | 30 | Name of the bank |
| `DpostorNam` | nvarchar | 30 | Depositor |
| `ChkType` | char | 1 | Check type |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `CnclDps` | int |  | Internal number of the canceling document |
| `TransAbs` | int |  | Internal number of the journal entry |
| `Memo` | nvarchar | 250 | Remarks or description |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `Project` | nvarchar | 20 | Project code |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BanckAcct` | [`OACT`](01-finans.md#oact) | BanckAcct = AcctCode |
| `AllocAcct` | [`OACT`](01-finans.md#oact) | AllocAcct = AcctCode |
| `ComissAct` | [`OACT`](01-finans.md#oact) | ComissAct = AcctCode |
| `TransAbs` | [`OJDT`](01-finans.md#ojdt) | TransAbs = TransId |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## DPS1

Checks in the deposit

**Primary key:** `DepositId, CheckKey *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DepositId` | int |  | Internal number of the deposit |
| `CheckKey` | int |  | Internal number of the check |
| `DepCancel` | char | 1 | Deposit canceled? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DepositId` | [`ODPS`](#odps) | DepositId = DeposId |
| `CheckKey` | [`OCHH`](#ochh) | CheckKey = CheckKey |

## ODPT

Postdated check deposits

**Primary key:** `DeposId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DeposId` | int |  | Internal number of the document |
| `DeposDate` | datetime |  | Deposit date |
| `BanckAcct` | nvarchar | 15 | Bank account |
| `LocTotal` | numeric | 19,6 | Total (local currency) |
| `FcTotal` | numeric | 19,6 | Total (foreign currency) |
| `Memo` | nvarchar | 250 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BanckAcct` | [`OACT`](01-finans.md#oact) | BanckAcct = AcctCode |

## OBNK

Bank statement lines

**Primary key:** `AcctCode, Sequence`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdNumber` | int |  | Internal number of the statement |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Sequence` | int |  | Line order |
| `AcctName` | nvarchar | 100 | Account name |
| `DueDate` | datetime |  | Transaction date |
| `Ref` | nvarchar | 27 | Reference |
| `Memo` | nvarchar | 254 | Remarks or description |
| `Memo2` | nvarchar | 254 | Additional description |
| `DebAmount` | numeric | 19,6 | Debit (local currency) |
| `CredAmnt` | numeric | 19,6 | Credit (local currency) |
| `DebAmntCur` | nvarchar | 3 | Debit (foreign currency) |
| `CredAmntCu` | nvarchar | 3 | Credit (foreign currency) |
| `balance` | numeric | 19,6 | Balance |
| `BankMatch` | int |  | Reconciliation number |
| `ExternCode` | nvarchar | 30 | Bank transaction code |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `StatemNo` | int |  | Statement number |
| `PaymCreat` | char | 1 | Payment document created? (Y: Yes, N: No) |
| `LineStatus` | char | 1 | Line status |
| `BSLineDate` | datetime |  | Posting date in the statement |
| `BSValuDate` | datetime |  | Value date |
| `BPIBAN` | nvarchar | 50 | IBAN of the business partner |
| `JDTID` | int |  | Internal number of the journal entry |
| `PmntID` | int |  | Internal number of the payment document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | IdNumber = IdNumber |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `JDTID` | [`OJDT`](01-finans.md#ojdt) | JDTID = TransId |

## OBNH

Bank statement headers

**Primary key:** `IdNumber *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdNumber` | int |  | Internal number of the statement |
| `ActKey` | int |  | Internal number of the house bank account |
| `BSFileNum` | nvarchar | 50 | Statement number |
| `BSDate` | datetime |  | Statement date |
| `Status` | char | 1 | Statement status (E: Finalized, D: Draft, O: Old) |
| `Currency` | nvarchar | 3 | Currency |
| `StrtBlncL` | numeric | 19,6 | Opening balance (local currency) |
| `EndBlncL` | numeric | 19,6 | Closing balance (local currency) |
| `StrtBlncF` | numeric | 19,6 | Opening balance (foreign currency) |
| `EndBlncF` | numeric | 19,6 | Closing balance (foreign currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ActKey` | [`DSC1`](#dsc1) | ActKey = AbsEntry |

## BNK1

Documents matched to the statement line

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdNumber` | int |  | Internal number of the statement |
| `BSLine` | int |  | Order of the statement line |
| `ListLineID` | smallint |  | Match line |
| `DocID` | nvarchar | 27 | Internal number of the matched document |
| `AmntLC` | numeric | 19,6 | Amount (local currency) |
| `AmnFC` | numeric | 19,6 | Amount (foreign currency) |
| `IsDebit` | char | 1 | Debit side? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | IdNumber = IdNumber |

## ODSC

Bank definitions

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `BankCode` | nvarchar | 30 | Bank code |
| `BankName` | nvarchar | 250 | Bank name |
| `CountryCod` | nvarchar | 3 | Country of the bank |
| `SwiftNum` | nvarchar | 50 | SWIFT code |
| `DfltAcct` | nvarchar | 50 | Default bank account |
| `DfltBranch` | nvarchar | 50 | Default branch |
| `DfltActKey` | int |  | Internal number of the default account |
| `NextChckNo` | int |  | Next check number |
| `IBAN` | nvarchar | 50 | IBAN of the default account |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CountryCod` | [`OCRY`](02-is-ortaklari.md#ocry) | CountryCod = Code |
| `DfltActKey` | [`DSC1`](#dsc1) | DfltActKey = AbsEntry |

## DSC1

House bank accounts

> The G/L account of the bank account is in `GLAccount`. The bank balance comes from the `JDT1` lines of that account.

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `BankCode` | nvarchar | 30 | Bank code |
| `Country` | nvarchar | 3 | Country of the bank |
| `Account` | nvarchar | 50 | Bank account number |
| `AcctName` | nvarchar | 250 | Account name |
| `Branch` | nvarchar | 50 | Bank branch code |
| `BranchName` | nvarchar | 50 | Bank branch name |
| `GLAccount` | nvarchar | 15 | Linked G/L account |
| `GLIntriAct` | nvarchar | 15 | Interim G/L account |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT code |
| `NextCheck` | int |  | Next check number |
| `MaxChkLine` | smallint |  | Maximum number of lines on the check |
| `BankCollec` | nvarchar | 15 | Collection account |
| `BankDiscou` | nvarchar | 15 | Discount account |
| `DscntLimit` | numeric | 19,6 | Discount limit |
| `City` | nvarchar | 100 | City |
| `Street` | nvarchar | 100 | Street |
| `LockChk` | char | 1 | Check printing locked? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |
| `GLAccount` | [`OACT`](01-finans.md#oact) | GLAccount = AcctCode |

## OCRC

Credit card types

**Primary key:** `CreditCard`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CreditCard` | smallint |  | Card type number |
| `CardName` | nvarchar | 30 | Card type name |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Phone` | nvarchar | 20 | Phone |
| `CompanyId` | nvarchar | 20 | Company ID |
| `Country` | nvarchar | 3 | Country code |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |

## OCRP

Credit card payment methods

**Primary key:** `CrTypeCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CrTypeCode` | smallint |  | Method number |
| `CrTypeName` | nvarchar | 30 | Method name |
| `CreditCard` | smallint |  | Card type number |
| `DueTerms` | nvarchar | 8 | Due terms |
| `MinCredit` | numeric | 19,6 | Minimum credit amount |
| `MinToPay` | numeric | 19,6 | Minimum payment amount |
| `MaxValid` | numeric | 19,6 | Maximum amount without approval |
| `InstalMent` | char | 1 | Installments allowed? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OCRH

Credit card vouchers

**Primary key:** `AbsId, Instance`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Internal number of the voucher |
| `Instance` | smallint |  | Instance number |
| `CreditCard` | smallint |  | Card type number |
| `VoucherNum` | nvarchar | 27 | Voucher number |
| `PayDate` | datetime |  | Payment date |
| `NumOfPmnts` | smallint |  | Number of installments |
| `FirstSum` | numeric | 19,6 | First installment amount |
| `AddPmntSum` | numeric | 19,6 | Amount of the other installments |
| `CreditSum` | numeric | 19,6 | Total amount |
| `CreditCurr` | nvarchar | 3 | Currency |
| `Deposited` | char | 1 | Transferred to the bank? |
| `DeposDate` | datetime |  | Transfer date |
| `RctAbs` | int |  | Internal number of the incoming payment |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CreditCard` | [`OCRC`](#ocrc) | CreditCard = CreditCard |
| `RctAbs` | [`ORCT`](#orct) | RctAbs = DocEntry |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |

## OCRV

Installments of the credit card vouchers

**Primary key:** `AbsId, PayId, Instance`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Internal number of the voucher |
| `PayId` | int |  | Installment order |
| `Instance` | smallint |  | Instance number |
| `CreditCard` | smallint |  | Card type number |
| `VoucherNum` | nvarchar | 27 | Voucher number |
| `PayDate` | datetime |  | Installment date |
| `PayAmount` | numeric | 19,6 | Installment amount |
| `CreditCurr` | nvarchar | 3 | Currency |
| `Deposited` | char | 1 | Transferred to the bank? |
| `DepNum` | int |  | Internal number of the deposit |
| `CardCode` | nvarchar | 15 | Business partner code |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsId` | [`OCRH`](#ocrh) | AbsId = AbsId |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |

## OCDT

Credit card payment due dates

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Due date code |
| `Name` | nvarchar | 30 | Due date name |
| `After_Days` | smallint |  | Added days |
| `After_Mnth` | smallint |  | Added months |

## OPYM

Payment methods (for bulk payments)

**Primary key:** `PayMethCod`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PayMethCod` | nvarchar | 15 | Payment method code |
| `Descript` | nvarchar | 100 | Remarks or description |
| `Type` | char | 1 | Direction (I: Incoming, O: Outgoing) * |
| `BankTransf` | char | 1 | Means of payment (check, bank transfer, bill of exchange) |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `MinAmount` | numeric | 19,6 | Minimum amount |
| `MaxAmount` | numeric | 19,6 | Maximum amount |
| `BnkDflt` | nvarchar | 30 | Default bank code |
| `BankCountr` | nvarchar | 3 | Country of the bank |
| `DflAccount` | nvarchar | 50 | Default bank account |
| `GLAccount` | nvarchar | 15 | G/L account |
| `Format` | nvarchar | 11 | Bank file format |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GLAccount` | [`OACT`](01-finans.md#oact) | GLAccount = AcctCode |

## PYM1

Currency restrictions of the payment method

**Primary key:** `PymCode, CurrCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PymCode` | nvarchar | 15 | Payment method code |
| `CurrCode` | nvarchar | 3 | Currency code |
| `CurrName` | nvarchar | 20 | Currency name |
| `Choose` | char | 1 | Selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CurrCode` | [`OCRN`](01-finans.md#ocrn) | CurrCode = CurrCode |

## OPYD

Payment run defaults

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Code |
| `Name` | nvarchar | 50 | Name |
| `TolerDays` | smallint |  | Tolerance days |
| `MinCashDis` | numeric | 19,6 | Minimum cash discount (%) |
| `UseMinPay` | char | 1 | Use the minimum amount? |
| `MinPayAR` | numeric | 19,6 | Minimum incoming payment amount |
| `MinPayAP` | numeric | 19,6 | Minimum payment amount |

## OPWZ

Payment wizard runs

**Primary key:** `IdNumber`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdNumber` | int |  | Run number |
| `WizardName` | nvarchar | 100 | Run name |
| `PmntDate` | datetime |  | Payment date |
| `NextDate` | datetime |  | Next payment date |
| `OutgoType` | char | 1 | Include outgoing payments? |
| `IncomType` | char | 1 | Include incoming payments? |
| `CheckPmntM` | char | 1 | Check method selected? |
| `BnkTrnsPmM` | char | 1 | Bank transfer method selected? |
| `Status` | char | 1 | Status |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `TotalOut` | numeric | 19,6 | Payment total |
| `TotalIn` | numeric | 19,6 | Incoming payments total |
| `SeriesOut` | int |  | Outgoing payment series |
| `SeriesIn` | int |  | Incoming payment series |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## PWZ1

Business partners selected in the payment wizard

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdEntry` | int |  | Run number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `CardType` | char | 1 | Business partner type (C: Customer, S: Vendor) |
| `Checked` | char | 1 | Selected? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | IdEntry = IdNumber |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## PWZ3

Documents proposed by the payment wizard

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdEntry` | int |  | Run number |
| `Line_ID` | int |  | Line number |
| `PymNum` | int |  | Payment number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `PymMeth` | nvarchar | 15 | Payment method |
| `GLAccCode` | nvarchar | 15 | G/L account |
| `InvKey` | int |  | Internal number of the document |
| `DocNum` | int |  | Document number |
| `ObjType` | nvarchar | 20 | Object type of the document |
| `PostDate` | datetime |  | Posting date |
| `TotalLoc` | numeric | 19,6 | Document total (local currency) |
| `DueBal` | numeric | 19,6 | Remaining amount (local currency) |
| `DueBalFC` | numeric | 19,6 | Remaining amount (foreign currency) |
| `PayAmount` | numeric | 19,6 | Amount to be paid (local currency) |
| `PayAmntFC` | numeric | 19,6 | Amount to be paid (foreign currency) |
| `DiscSum` | numeric | 19,6 | Cash discount amount |
| `InstId` | smallint |  | Installment number |
| `Checked` | char | 1 | Selected? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | IdEntry = IdNumber |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `PymMeth` | [`OPYM`](#opym) | PymMeth = PayMethCod |

## PWZ4

Payments created by the payment wizard

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdEntry` | int |  | Run number |
| `PymNum` | int |  | Payment number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `PymMeth` | nvarchar | 15 | Payment method |
| `GLAccCode` | nvarchar | 15 | G/L account |
| `PymAmount` | numeric | 19,6 | Payment amount |
| `PymAmntFC` | numeric | 19,6 | Payment amount (foreign currency) |
| `RctId` | int |  | Internal number of the payment created |
| `DocCurr` | nvarchar | 3 | Currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | IdEntry = IdNumber |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## OPEX

Payments exported to the payment file

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PayRunDate` | datetime |  | Payment run date |
| `PaymWizCod` | int |  | Payment wizard number |
| `VendorNum` | nvarchar | 15 | Vendor code |
| `CustNum` | nvarchar | 15 | Customer code |
| `PayeeName` | nvarchar | 100 | Name of the payee |
| `PaymMethod` | nvarchar | 15 | Payment method |
| `PaymDocNum` | int |  | Payment document number |
| `PayBnkCode` | nvarchar | 30 | Code of the receiving bank |
| `PayBnkIBAN` | nvarchar | 50 | IBAN of the payee |
| `PymBnkCode` | nvarchar | 30 | Code of the paying bank |
| `PymBnkIBAN` | nvarchar | 50 | IBAN of the paying account |
| `PymDocAmnt` | numeric | 19,6 | Payment amount |
| `PymDocCurr` | nvarchar | 3 | Payment currency |
| `Status` | char | 1 | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PaymWizCod` | [`OPWZ`](#opwz) | PaymWizCod = IdNumber |

## OBTC

Bank transaction codes (internal codes)

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `InOpCode` | nvarchar | 15 | Internal transaction code |
| `Descript` | nvarchar | 40 | Remarks or description |
| `PstMethod` | char | 1 | Posting method |
| `ActFee` | nvarchar | 15 | Charges account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ActFee` | [`OACT`](01-finans.md#oact) | ActFee = AcctCode |

## BNK2

Proposed matches for the statement line

**Primary key:** `IdNumber, BSLine, ListLineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdNumber` | int |  | Internal number of the statement |
| `BSLine` | int |  | Statement line |
| `ListLineID` | smallint |  | Proposal line |
| `DocType` | smallint |  | Object type of the document |
| `DocID` | nvarchar | 27 | ID of the document |
| `DocNum` | int |  | Document number |
| `JdtLine` | int |  | Journal entry line |
| `Installmnt` | int |  | Installment number |
| `GLAct` | nvarchar | 15 | G/L account or business partner code |
| `AmntLC` | numeric | 19,6 | Applied amount (local currency) |
| `AmntFC` | numeric | 19,6 | Applied amount (foreign currency) |
| `DueBal` | numeric | 19,6 | Remaining balance due |
| `IsDebit` | char | 1 | Debit? |
| `Selected` | char | 1 | Proposal selected? |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | IdNumber = IdNumber |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OMTC

Statement matching criteria

**Primary key:** `MatchID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MatchID` | smallint |  | Criterion number |
| `MtcRule` | smallint |  | Matching rule |
| `MtcAlias` | nvarchar | 18 | Matched field |
| `Differnce` | int |  | Difference allowed? |
| `DiffAmnt` | numeric | 19,6 | Allowed difference amount |
| `Round` | smallint |  | Apply rounding? |
| `RuleIndex` | smallint |  | Rule order |

## BTC1

Accounts of the bank transaction code

**Primary key:** `AbsEntry, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the bank transaction code |
| `LineId` | smallint |  | Line number |
| `GLAct` | nvarchar | 15 | G/L account |
| `Project` | nvarchar | 20 | Project code |
| `PrftCenter` | nvarchar | 8 | Distribution rule of dimension 1 |
| `VatCode` | nvarchar | 8 | Tax group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OBTC`](#obtc) | AbsEntry = AbsEntry |
| `GLAct` | [`OACT`](01-finans.md#oact) | GLAct = AcctCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |
| `VatCode` | [`OVTG`](11-vergi.md#ovtg) | VatCode = Code |

## OBOC

Groups of the bank's own transaction codes

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `OpCodeCat` | nvarchar | 30 | Transaction code group |
| `UpdateDate` | datetime |  | Date of the last change |

## BOC1

Mapping of the bank's transaction code to the code in the program

**Primary key:** `AbsEntry, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the group |
| `LineId` | smallint |  | Line number |
| `ExOpCode` | nvarchar | 40 | Transaction code of the bank |
| `OPDscrpt` | nvarchar | 40 | Remarks or description |
| `InOpCode` | int |  | Transaction code in the program |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OBOC`](#oboc) | AbsEntry = AbsEntry |

## OSVR

Saved manual bank reconciliations

**Primary key:** `acctCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `acctCode` | nvarchar | 15 | G/L account code |
| `statemntNo` | int |  | Statement number |
| `endDate` | datetime |  | Statement end date |
| `endBalanc` | numeric | 19,6 | Statement ending balance |
| `createDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `acctCode` | [`OACT`](01-finans.md#oact) | acctCode = AcctCode |

## SVR1

Journal lines of the saved reconciliation

**Primary key:** `acctCode, transID, transLine *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `acctCode` | nvarchar | 15 | G/L account code |
| `transID` | int |  | Internal number of the journal entry |
| `transLine` | int |  | Line number of the journal entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `acctCode` | [`OSVR`](#osvr) | acctCode = acctCode |
| `transID` | [`OJDT`](01-finans.md#ojdt) | transID = TransId |

## OCHD

Check for payment drafts

**Primary key:** `CheckKey`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CheckKey` | int |  | Internal number of the draft |
| `CheckNum` | int |  | Check number |
| `CheckDate` | datetime |  | Check date |
| `CheckSum` | numeric | 19,6 | Check amount |
| `Currency` | nvarchar | 3 | Currency |
| `VendorCode` | nvarchar | 15 | Vendor code |
| `VendorName` | nvarchar | 100 | Vendor name |
| `CardOrAcct` | char | 1 | To a business partner or an account (C: Business partner, A: Account) |
| `BankNum` | nvarchar | 30 | Bank code |
| `BankName` | nvarchar | 250 | Bank name |
| `Branch` | nvarchar | 50 | Bank branch |
| `AcctNum` | nvarchar | 50 | Account number |
| `PmntDate` | datetime |  | Payment date |
| `PmntNum` | int |  | Payment number |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |
| `Trnsfrable` | char | 1 | Endorsable? (Y: Yes, N: No) |
| `Details` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | VendorCode = CardCode |

## CHD1

Lines of the check for payment draft

**Primary key:** `CheckKey, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CheckKey` | int |  | Internal number of the draft |
| `LineId` | int |  | Line number |
| `LineDitail` | nvarchar | 40 | Remarks or description |
| `LineMoney` | numeric | 19,6 | Line amount |
| `LineCurr` | nvarchar | 3 | Currency of the line |
| `LineAcct` | nvarchar | 15 | Account of the line |
| `CredAcct` | nvarchar | 15 | Credited account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CheckKey` | [`OCHD`](#ochd) | CheckKey = CheckKey |

## CHO2

Print history of the checks for payment

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Number of the record |
| `LineNum` | int |  | Line number |
| `ChkNum` | int |  | Check number |
| `Status` | char | 1 | Print status |
| `PrnBy` | smallint |  | User who printed it |

## BOE1

Lines of the bill of exchange

**Primary key:** `BoeKey, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BoeKey` | int |  | Internal number of the bill of exchange |
| `LineId` | int |  | Line number |
| `LineDitail` | nvarchar | 40 | Remarks or description |
| `LineMoney` | numeric | 19,6 | Line amount |
| `LineCurr` | nvarchar | 3 | Currency of the line |
| `LineAcct` | nvarchar | 15 | Account of the line |
| `CredAcct` | nvarchar | 15 | Credited account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BoeKey` | [`OBOE`](#oboe) | BoeKey = BoeKey |

## ODTY

Bill of exchange document types

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `DocType` | nvarchar | 2 | Document type code |
| `DocDespt` | nvarchar | 20 | Remarks or description |

## OIST

Bill of exchange instructions

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `InstrCode` | nvarchar | 2 | Instruction code |
| `InstrDespt` | nvarchar | 128 | Remarks or description |
| `IsCancel` | char | 1 | Cancellation instruction? |

## OPTF

Bill of exchange portfolios

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PtfId` | nvarchar | 3 | Internal code of the portfolio |
| `PtfCode` | nvarchar | 2 | Portfolio code |
| `PtfNum` | nvarchar | 4 | Portfolio number |
| `PtfDespt` | nvarchar | 20 | Remarks or description |

## OBST

Stamp tax brackets for bills of exchange

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Amount` | numeric | 19,6 | Amount limit of the bill of exchange |
| `StampTax` | numeric | 19,6 | Stamp tax amount |

## OBCA

Codes showing who bears the bank charge

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 3 | Allocation code |
| `Name` | nvarchar | 50 | Remarks or description |

## OPWB

House bank accounts used in the payment wizard

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PWZAbsEntr` | int |  | Internal number of the wizard run |
| `BankKey` | int |  | Internal number of the bank account |
| `BankCode` | nvarchar | 30 | Bank code |
| `Account` | nvarchar | 50 | Bank account number |
| `AcctName` | nvarchar | 250 | Account name |
| `Branch` | nvarchar | 50 | Bank branch |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT code |
| `Country` | nvarchar | 3 | Country code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PWZAbsEntr` | [`OPWZ`](#opwz) | PWZAbsEntr = IdNumber |
| `BankKey` | [`DSC1`](#dsc1) | BankKey = AbsEntry |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |

## PWZ2

Payment methods selected in the payment wizard

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdEntry` | int |  | Internal number of the wizard run |
| `PymCode` | nvarchar | 15 | Payment method code |
| `PymDisc` | nvarchar | 100 | Payment method description |
| `PymType` | char | 1 | Direction (incoming or outgoing) |
| `PaymenMean` | char | 1 | Means of payment |
| `BnkAccount` | nvarchar | 15 | G/L account of the bank |
| `BnkCode` | nvarchar | 30 | Bank code |
| `BnkAccNo` | nvarchar | 50 | Bank account number |
| `MaxIncom` | numeric | 19,6 | Maximum incoming payment amount |
| `MaxOutgo` | numeric | 19,6 | Maximum outgoing payment amount |
| `Balance` | numeric | 19,6 | Balance of the account |
| `ExpectBal` | numeric | 19,6 | Expected balance |
| `Checked` | char | 1 | Selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | IdEntry = IdNumber |
| `PymCode` | [`OPYM`](#opym) | PymCode = PayMethCod |
| `BnkAccount` | [`OACT`](01-finans.md#oact) | BnkAccount = AcctCode |

## PWZ5

Documents the payment wizard could not pay, with error reasons

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdEntry` | int |  | Internal number of the wizard run |
| `Object` | nvarchar | 20 | Object type of the document |
| `InvID` | int |  | Internal number of the document |
| `invNum` | int |  | Document number |
| `InstlmntID` | smallint |  | Installment number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `Amount` | numeric | 19,6 | Document amount |
| `DueBal` | numeric | 19,6 | Remaining balance due |
| `Currency` | nvarchar | 3 | Currency |
| `PostDate` | datetime |  | Posting date |
| `ValDate` | datetime |  | Due date |
| `ErrDisc` | nvarchar | 254 | Error description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | IdEntry = IdNumber |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## PWZ6

Selection criteria of the payment wizard

**Primary key:** `IdEntry, CondNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdEntry` | int |  | Internal number of the wizard run |
| `CondNum` | int |  | Criterion number |
| `SelFldID` | nvarchar | 100 | Criterion field |
| `FromString` | nvarchar | 200 | Start value (text) |
| `ToString` | nvarchar | 200 | End value (text) |
| `FromNumber` | int |  | Start value (number) |
| `ToNumber` | int |  | End value (number) |
| `FromMoney` | numeric | 19,6 | Start value (amount) |
| `ToMoney` | numeric | 19,6 | End value (amount) |
| `FromDate` | datetime |  | Start value (date) |
| `ToDate` | datetime |  | End value (date) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | IdEntry = IdNumber |

## PWZ7

Branches selected in the payment wizard

**Primary key:** `IdNumber, BPLId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdNumber` | int |  | Internal number of the wizard run |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IdNumber` | [`OPWZ`](#opwz) | IdNumber = IdNumber |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## PYD1

Payment methods allowed in the payment run

**Primary key:** `PYDCode, PYMCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PYDCode` | nvarchar | 20 | Payment run code |
| `PYMCode` | nvarchar | 15 | Payment method code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PYDCode` | [`OPYD`](#opyd) | PYDCode = Code |
| `PYMCode` | [`OPYM`](#opym) | PYMCode = PayMethCod |

## PEX1

Document lines exported to the payment file

**Primary key:** `AbsEntry, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the payment result |
| `LineId` | int |  | Line number |
| `PaymWizCod` | int |  | Payment wizard number |
| `PayRunDate` | datetime |  | Payment run date |
| `PaymDocNum` | int |  | Number of the payment document |
| `PaymMethod` | nvarchar | 15 | Means of payment |
| `VendorNum` | nvarchar | 15 | Vendor code |
| `CustNum` | nvarchar | 15 | Customer code |
| `VendRefNum` | nvarchar | 100 | Vendor reference number |
| `ObjType` | nvarchar | 20 | Object type of the paid document |
| `DocDate` | datetime |  | Posting date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `DocTotalFC` | numeric | 19,6 | Document total including tax (foreign currency) |
| `DocCurr` | nvarchar | 3 | Document currency |
| `DocRate` | numeric | 19,6 | Document exchange rate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPEX`](#opex) | AbsEntry = AbsEntry |

## PDF3

Credit card lines of the payment draft

**Primary key:** `DocNum, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the draft |
| `LineID` | int |  | Line number |
| `CreditCard` | smallint |  | Credit card type |
| `CreditAcct` | nvarchar | 15 | Credit card account |
| `VoucherNum` | nvarchar | 20 | Voucher number |
| `NumOfPmnts` | smallint |  | Number of installments |
| `FirstDue` | datetime |  | First payment date |
| `FirstSum` | numeric | 19,6 | First payment amount |
| `AddPmntSum` | numeric | 19,6 | Amount of the following payments |
| `CreditSum` | numeric | 19,6 | Card amount |
| `CreditCur` | nvarchar | 3 | Currency |
| `ConfNum` | nvarchar | 20 | Approval number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | DocNum = DocEntry |
| `CreditCard` | [`OCRC`](#ocrc) | CreditCard = CreditCard |
| `CreditAcct` | [`OACT`](01-finans.md#oact) | CreditAcct = AcctCode |

## RCT7

Tax portion of the documents cleared by the incoming payment

**Primary key:** `DocNum, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the incoming payment |
| `LineSeq` | int |  | Line order |
| `InvoiceSeq` | int |  | Order of the cleared document line |
| `ValueDate` | datetime |  | Due date |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | DocNum = DocEntry |

## VPM7

Tax portion of the documents cleared by the outgoing payment

**Primary key:** `DocNum, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the outgoing payment |
| `LineSeq` | int |  | Line order |
| `InvoiceSeq` | int |  | Order of the cleared document line |
| `ValueDate` | datetime |  | Due date |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | DocNum = DocEntry |

## PDF7

Tax portion of the documents cleared by the payment draft

**Primary key:** `DocNum, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocNum` | int |  | Internal number of the outgoing payment |
| `LineSeq` | int |  | Line order |
| `InvoiceSeq` | int |  | Order of the cleared document line |
| `ValueDate` | datetime |  | Due date |
| `BaseSum` | numeric | 19,6 | Taxable amount (local currency) |
| `BaseSumFrg` | numeric | 19,6 | Taxable amount (foreign currency) |
| `TaxSum` | numeric | 19,6 | Tax amount (local currency) |
| `TaxSumFrgn` | numeric | 19,6 | Tax amount (foreign currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | DocNum = DocEntry |
