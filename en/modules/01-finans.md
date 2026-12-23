# Finance and Accounting

[← Home](../README.md) · [Türkçe](../../moduller/01-finans.md) · 60 tables

| Table | Description |
|---|---|
| [`OACT`](#oact) | Chart of accounts: G/L account master records |
| [`OJDT`](#ojdt) | Journal entry header |
| [`JDT1`](#jdt1) | Journal entry lines |
| [`JDT2`](#jdt2) | Withholding tax lines of the journal entry |
| [`OBTF`](#obtf) | Journal vouchers: headers of journal entries not yet posted |
| [`BTF1`](#btf1) | Lines of the entries in a journal voucher |
| [`OBTD`](#obtd) | List of journal vouchers |
| [`OFPR`](#ofpr) | Posting periods |
| [`OACP`](#oacp) | Period categories: the fiscal year and its default accounts |
| [`OPID`](#opid) | Period indicators |
| [`OTRC`](#otrc) | Accounting transaction codes |
| [`ORTT`](#ortt) | Daily exchange rates |
| [`OCRN`](#ocrn) | Currencies |
| [`OPRC`](#oprc) | Cost centers |
| [`OCCT`](#occt) | Cost center types |
| [`ODIM`](#odim) | Cost accounting dimensions |
| [`OOCR`](#oocr) | Distribution rules |
| [`OCR1`](#ocr1) | Cost centers of a distribution rule |
| [`OPRJ`](#oprj) | Project codes (accounting project) |
| [`OBGS`](#obgs) | Budget scenarios |
| [`OBGT`](#obgt) | Annual budget per account |
| [`BGT1`](#bgt1) | Monthly breakdown of the budget |
| [`BGT2`](#bgt2) | Breakdown of the budget by cost center |
| [`BGT3`](#bgt3) | Monthly breakdown of the cost center budget |
| [`OBGD`](#obgd) | Budget distribution methods |
| [`OITR`](#oitr) | Internal reconciliation header |
| [`ITR1`](#itr1) | Lines cleared by an internal reconciliation |
| [`OMTH`](#omth) | External reconciliation history (bank matching) |
| [`ORCR`](#orcr) | Recurring postings |
| [`RCR1`](#rcr1) | Lines of a recurring posting |
| [`OTRT`](#otrt) | Posting templates |
| [`TRT1`](#trt1) | Lines of a posting template |
| [`OFRT`](#ofrt) | Financial report templates |
| [`OFRC`](#ofrc) | Lines (categories) of a financial report template |
| [`FRC1`](#frc1) | Accounts assigned to financial report categories |
| [`OCFW`](#ocfw) | Cash flow line items |
| [`OCFT`](#ocft) | Cash flow transactions |
| [`OASG`](#oasg) | Account segment definitions (segmented chart of accounts) |
| [`OASC`](#oasc) | Values of the account segments |
| [`OGAR`](#ogar) | Advanced G/L account determination rules |
| [`OIDX`](#oidx) | Indexes (for inflation adjustment) |
| [`OCBI`](#ocbi) | Central bank indicators |
| [`CCPD`](#ccpd) | Period-end closing records: transfer of profit and loss accounts |
| [`ORTM`](#ortm) | Exchange rate difference revaluation: result per account and business partner |
| [`RTM1`](#rtm1) | Journal line details of the exchange rate difference revaluation |
| [`ORTS`](#orts) | Inflation index and exchange rates kept for reporting |
| [`OMDR`](#omdr) | Manual distribution rule: one-off cost center split on a document line |
| [`MDR1`](#mdr1) | Cost centers of a manual distribution rule |
| [`OCEM`](#ocem) | Cost elements |
| [`OACG`](#oacg) | G/L account categories (reporting classes) |
| [`OACR`](#oacr) | Accrual types |
| [`OJET`](#ojet) | Journal entry document types |
| [`OTTR`](#ottr) | Journal remark templates |
| [`CPA1`](#cpa1) | WIP account mapping of the fiscal year |
| [`OCFL`](#ocfl) | Expected receipts and payments added manually to the cash flow |
| [`OCFH`](#ocfh) | Saved cash flow statements |
| [`CFH1`](#cfh1) | Lines of a saved cash flow statement |
| [`OGPA`](#ogpa) | Gross profit adjustment runs |
| [`GPA1`](#gpa1) | Document lines in a gross profit adjustment |
| [`BTF2`](#btf2) | Withholding tax lines of the entries in a journal voucher |

## OACT

Chart of accounts: G/L account master records

> Title accounts are also in this table. Use the filter `Postable = 'Y'` to get only the accounts that can be posted to.

> `CurrTotal` is the current balance. For the balance on a given date, sum the `JDT1` lines.

**Primary key:** `AcctCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AcctCode` | nvarchar | 15 | G/L account code; internal code for a segmented account |
| `FormatCode` | nvarchar | 210 | Combined code of the segmented account |
| `AcctName` | nvarchar | 100 | Account name |
| `FrgnName` | nvarchar | 100 | Account name in the foreign language |
| `Postable` | char | 1 | Postable? (Y: Yes, N: Title account) |
| `Levels` | smallint |  | Level in the chart of accounts |
| `FatherNum` | nvarchar | 15 | Parent account code |
| `GrpLine` | int |  | Order under the parent account |
| `GroupMask` | smallint |  | Account drawer (1: Assets, 2: Liabilities, 3: Equity, 4: Revenues, 5 and above: cost, expenses and others) * |
| `ActType` | char | 1 | Account type (I: Income, E: Expense, N: Other) |
| `CurrTotal` | numeric | 19,6 | Current balance (local currency) |
| `SysTotal` | numeric | 19,6 | Current balance (system currency) |
| `FcTotal` | numeric | 19,6 | Current balance (foreign currency) |
| `ActCurr` | nvarchar | 3 | Currency of the account (##: All currencies) |
| `Finanse` | char | 1 | Cash account? (Y: Yes, N: No) |
| `LocManTran` | char | 1 | Control account? (Y: Yes, N: No); if yes, no direct manual posting is made to it |
| `Budget` | char | 1 | Subject to budget? (Y: Yes, N: No) |
| `RealAcct` | char | 1 | Real account? |
| `RevalMatch` | char | 1 | Include in exchange rate revaluation? (Y: Yes, N: No) |
| `RateTrans` | char | 1 | Perform exchange rate conversion? |
| `Protected` | char | 1 | Confidential account? (Y: Yes, N: No) |
| `Segment_0` | nvarchar | 20 | Segment 1 of the account code |
| `Segment_1` | nvarchar | 20 | Segment 2 of the account code |
| `Project` | nvarchar | 20 | Project code |
| `Details` | nvarchar | 254 | Detailed description |
| `ExportCode` | nvarchar | 10 | Export code |
| `ValidFor` | char | 1 | Active? (Y: Yes, N: No) |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |
| `FrozenFor` | char | 1 | Inactive? (Y: Yes, N: No) |
| `FrozenFrom` | datetime |  | Start of the inactive period |
| `FrozenTo` | datetime |  | End of the inactive period |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `EndTotal` | numeric | 19,6 | Opening balance |
| `Groups` | nvarchar | 8 | Main group |
| `Frozen` | char | 1 | Inactive? (Y: Yes, N: No) |
| `Fixed` | char | 1 | G/L account? |
| `AccntntCod` | nvarchar | 15 | External accounting code |
| `CashBox` | char | 1 | Capital account? |
| `TaxIncome` | char | 1 | Taxable income definition |
| `ExmIncome` | char | 1 | Exempt income definition |
| `ExtrMatch` | int |  | Last external reconciliation number |
| `IntrMatch` | int |  | Last internal reconciliation number |
| `Transfered` | char | 1 | Transferred to the next year? (Y: Yes, N: No) |
| `BlncTrnsfr` | char | 1 | Balance transferred to the next year? |
| `OverType` | char | 1 | Distribution type |
| `OverCode` | nvarchar | 8 | Distribution rule |
| `SysMatch` | int |  | Last system reconciliation number |
| `PrevYear` | char | 1 | Carried over from the previous year? |
| `RateDifAct` | nvarchar | 15 | Exchange rate difference account |
| `Advance` | char | 1 | Down payment account? |
| `ExtraSum` | numeric | 19,6 | Additional amount |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `LocMth` | char | 1 | Reconcile in local currency? |
| `MTHCounter` | int |  | Reconciliation counter (technical) |
| `BNKCounter` | int |  | Bank statement counter (technical) |
| `LogInstanc` | int |  | Change log instance number |
| `ObjType` | nvarchar | 20 | Object type code |
| `ValidComm` | nvarchar | 30 | Active status remarks |
| `FrozenComm` | nvarchar | 30 | Inactive status remarks |
| `Segment_2` | nvarchar | 20 | Segment 3 of the account code |
| `Segment_3` | nvarchar | 20 | Segment 4 of the account code |
| `Segment_4` | nvarchar | 20 | Segment 5 of the account code |
| `Segment_5` | nvarchar | 20 | Segment 6 of the account code |
| `Segment_6` | nvarchar | 20 | Segment 7 of the account code |
| `Segment_7` | nvarchar | 20 | Segment 8 of the account code |
| `Segment_8` | nvarchar | 20 | Segment 9 of the account code |
| `Segment_9` | nvarchar | 20 | Segment 10 of the account code |
| `CfwRlvnt` | char | 1 | Relevant to cash flow? (Y: Yes, N: No) |
| `ExchRate` | char | 1 | Exchange rate difference account? |
| `RevalAcct` | nvarchar | 15 | Revaluation account |
| `LastRevBal` | numeric | 19,6 | Balance at the last revaluation |
| `LastRevDat` | datetime |  | Date of the last revaluation |
| `DfltVat` | nvarchar | 8 | Default tax group |
| `VatChange` | char | 1 | Can the tax group be changed? |
| `Category` | int |  | Account category |
| `TransCode` | nvarchar | 4 | Transaction code |
| `OverCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `OverCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OverCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OverCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `DfltTax` | nvarchar | 8 | Default tax code |
| `TaxPostAcc` | char | 1 | Tax account type (N: None, R: Sales tax, P: Purchase tax) |
| `AcctStrLe` | nvarchar | 2 | Account structure level |
| `MeaUnit` | nvarchar | 10 | Unit of measure |
| `BalDirect` | nvarchar | 4 | Expected balance side |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `PlngLevel` | nvarchar | 2 | Planning level (for integration) |
| `MultiLink` | char | 1 | Multiple links allowed? |
| `PrjRelvnt` | char | 1 | Project required in postings? |
| `Dim1Relvnt` | char | 1 | Dimension 1 required in postings? |
| `Dim2Relvnt` | char | 1 | Dimension 2 required in postings? |
| `Dim3Relvnt` | char | 1 | Dimension 3 required in postings? |
| `Dim4Relvnt` | char | 1 | Dimension 4 required in postings? |
| `Dim5Relvnt` | char | 1 | Dimension 5 required in postings? |
| `AccrualTyp` | char | 1 | Accrual type |
| `DatevAcct` | nvarchar | 8 | DATEV account (Germany) |
| `DatevAutoA` | char | 1 | DATEV automatic account? (Germany) |
| `DatevFirst` | char | 1 | DATEV first data entry (Germany) |
| `SnapShotId` | int |  | Snapshot number (technical) |
| `PCN874Rpt` | char | 1 | Include in the PCN874 report? (Israel) |
| `SCAdjust` | char | 1 | Perform the system currency adjustment? |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `SubLedgerN` | nvarchar | 60 | Subledger number |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `ActId` | nvarchar | 210 | Account ID |
| `ClosingAcc` | nvarchar | 15 | Closing account |
| `PurpCode` | nvarchar | 2 | Account purpose code |
| `RefCode` | nvarchar | 30 | Referential account code (Brazil) |
| `BlocManPos` | char | 1 | Manual posting blocked? (Y: Yes, N: No) |
| `PriAccCode` | nvarchar | 15 | Primary closing account |
| `CstAccOnly` | char | 1 | Cost accounting only? |
| `AlloweFrom` | numeric | 19,6 | Lower limit of the allowed balance |
| `AllowedTo` | numeric | 19,6 | Upper limit of the allowed balance |
| `BalanceA` | char | 1 | Allowed balance |
| `RmrkTmpt` | int |  | Remarks template |
| `CemRelvnt` | char | 1 | Cost element required? |
| `CemCode` | nvarchar | 20 | Cost element code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FatherNum` | [`OACT`](#oact) | FatherNum = AcctCode |
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## OJDT

Journal entry header

> The accounting entries of all documents are collected here. Find the source document by its type in `TransType` and its internal number in `CreatedBy`.

> `Number` is the entry number shown on screen; `TransId` is the internal number that links the tables.

**Primary key:** `TransId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransId` | int |  | Internal number of the journal entry |
| `Number` | int |  | Journal entry number |
| `Series` | int |  | Numbering series |
| `TransType` | nvarchar | 20 | Object type of the transaction (such as 13: A/R invoice, 24: Incoming payment, 30: Manual journal entry) |
| `CreatedBy` | int |  | Internal number of the document that created the transaction |
| `BaseRef` | nvarchar | 11 | Number of the document that created the transaction |
| `RefDate` | datetime |  | Posting date |
| `DueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `VatDate` | datetime |  | VAT date |
| `Memo` | nvarchar | 50 | Remarks or description |
| `Ref1` | nvarchar | 100 | Reference 1 |
| `Ref2` | nvarchar | 100 | Reference 2 |
| `Ref3` | nvarchar | 27 | Reference 3 |
| `LocTotal` | numeric | 19,6 | Journal entry total (local currency) |
| `FcTotal` | numeric | 19,6 | Journal entry total (foreign currency) |
| `SysTotal` | numeric | 19,6 | Journal entry total (system currency) |
| `TransCurr` | nvarchar | 3 | Currency of the journal entry |
| `TransRate` | numeric | 19,6 | Exchange rate of the journal entry |
| `TransCode` | nvarchar | 4 | Transaction code |
| `Project` | nvarchar | 20 | Project code |
| `Indicator` | nvarchar | 2 | Indicator |
| `FinncPriod` | int |  | Internal number of the posting period |
| `AdjTran` | char | 1 | Adjustment entry? (Y: Yes, N: No) |
| `AutoStorno` | char | 1 | Automatic reversal? (Y: Yes, N: No) |
| `StornoDate` | datetime |  | Reversal date |
| `StornoToTr` | int |  | Internal number of the journal entry that this entry reverses |
| `BatchNum` | int |  | Journal voucher number |
| `BtfStatus` | char | 1 | Voucher status of the entry (O: Draft, C: Posted) * |
| `AutoVAT` | char | 1 | Calculate VAT automatically? (Y: Yes, N: No) |
| `AutoWT` | char | 1 | Calculate withholding tax automatically? (Y: Yes, N: No) |
| `WTSum` | numeric | 19,6 | Withholding tax total |
| `AtcEntry` | int |  | Record number of the attachments |
| `Creator` | nvarchar | 155 | Entered by |
| `Approver` | nvarchar | 155 | Approved by |
| `ObjType` | nvarchar | 20 | Object type code |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |
| `OrignCurr` | nvarchar | 3 | Revaluation currency |
| `BtfLine` | int |  | Line number in the journal voucher |
| `PCAddition` | char | 1 | PCA appendix |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `RefndRprt` | char | 1 | Include in the refund report? |
| `LogInstanc` | int |  | Change log instance number |
| `RevSource` | char | 1 | Revaluation source |
| `Corisptivi` | char | 1 | Retail sales amounts (Italy) |
| `StampTax` | char | 1 | Subject to stamp tax? |
| `DocSeries` | int |  | Document series |
| `FolioPref` | nvarchar | 4 | Folio prefix |
| `FolioNum` | int |  | Folio number |
| `CreateTime` | smallint |  | Creation time |
| `BlockDunn` | char | 1 | Block dunning letters? (Y: Yes, N: No) |
| `ReportEU` | char | 1 | Include in the EU report? |
| `Report347` | char | 1 | Include in the 347 report? (Spain) |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |
| `DocType` | nvarchar | 60 | Document type |
| `AttNum` | int |  | Number of attachments |
| `GenRegNo` | char | 1 | Generate a registration number? |
| `RG23APart2` | int |  | RG23A part 2 number (India) |
| `RG23CPart2` | int |  | RG23C part 2 number (India) |
| `MatType` | int |  | Material type (Brazil) |
| `Location` | int |  | Location |
| `SeqCode` | smallint |  | Fiscal sequence code (Brazil) |
| `Serial` | int |  | Fiscal serial number (Brazil) |
| `SeriesStr` | nvarchar | 3 | Fiscal series string (Brazil) |
| `SubStr` | nvarchar | 3 | Fiscal subseries string (Brazil) |
| `WTSumSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `WTAppliedS` | numeric | 19,6 | Applied withholding tax (system currency) |
| `WTAppliedF` | numeric | 19,6 | Applied withholding tax (foreign currency) |
| `BaseAmnt` | numeric | 19,6 | Withholding tax base amount |
| `BaseAmntSC` | numeric | 19,6 | Withholding tax base amount (system currency) |
| `BaseAmntFC` | numeric | 19,6 | Withholding tax base amount (foreign currency) |
| `BaseVtAt` | numeric | 19,6 | VAT in the withholding tax base |
| `BaseVtAtSC` | numeric | 19,6 | VAT in the withholding tax base (system currency) |
| `BaseVtAtFC` | numeric | 19,6 | VAT in the withholding tax base (foreign currency) |
| `VersionNum` | nvarchar | 11 | Program version that created the record |
| `BaseTrans` | int |  | Internal number of the source journal entry |
| `ResidenNum` | char | 1 | Residence number |
| `OperatCode` | char | 1 | Transaction code |
| `SSIExmpt` | char | 1 | Exempt from SSI reporting? |
| `SignMsg` | ntext |  | Input text of the digital signature |
| `SignDigest` | ntext |  | Digital signature digest |
| `CertifNum` | nvarchar | 50 | Signature certificate number |
| `KeyVersion` | int |  | Version of the signature key |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `SupplCode` | nvarchar | 254 | Supplementary code |
| `SPSrcType` | int |  | Source type of the service entry |
| `SPSrcID` | int |  | Source number of the service entry |
| `SPSrcDLN` | int |  | Source delivery of the service entry |
| `DeferedTax` | char | 1 | Deferred tax entry? |
| `AgrNo` | int |  | Blanket agreement number |
| `SeqNum` | int |  | Sequence number |
| `ECDPosTyp` | char | 1 | Electronic ledger posting type (Brazil) |
| `RptPeriod` | nvarchar | 5 | Reporting period |
| `RptMonth` | datetime |  | Reporting month |
| `ExTransId` | int |  | Internal number of the exposed journal entry |
| `PrlLinked` | char | 1 | Linked to payroll? (Mexico) |
| `PTICode` | nvarchar | 5 | Point of issue code of the document (Argentina) |
| `Letter` | char | 1 | Folio letter (Argentina) |
| `FolNumFrom` | int |  | First folio number |
| `FolNumTo` | int |  | Last folio number |
| `RepSection` | nvarchar | 3 | Tax return section |
| `ExclTaxRep` | char | 1 | Excluded from the control statement? |
| `IsCoEntry` | char | 1 | Cost center transfer entry? |
| `SAPPassprt` | ntext |  | Technical tracing data (SAP Passport) |
| `Attachment` | ntext |  | Attachment path |
| `EBookable` | char |  | Include in the electronic books? (Greece) * |
| `DataVers` | int |  | Data version (technical) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `TransCurr` | [`OCRN`](#ocrn) | TransCurr = CurrCode |
| `TransCode` | [`OTRC`](#otrc) | TransCode = TrnsCode |
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |
| `FinncPriod` | [`OFPR`](#ofpr) | FinncPriod = AbsEntry |
| `StornoToTr` | [`OJDT`](#ojdt) | StornoToTr = TransId |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## JDT1

Journal entry lines

> Account balances, the trial balance and business partner statements come from this table.

> `ShortName` holds the business partner code on business partner lines and the G/L account code on other lines. `Account` is always the G/L account (the control account for a business partner).

**Primary key:** `TransId, Line_ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransId` | int |  | Internal number of the journal entry |
| `Line_ID` | int |  | Line number (starts at 0) |
| `Account` | nvarchar | 15 | G/L account; the control account on a business partner line |
| `ShortName` | nvarchar | 15 | Business partner code; the G/L account code if it is not a business partner line |
| `ContraAct` | nvarchar | 15 | Offset account or business partner code |
| `Debit` | numeric | 19,6 | Debit (local currency) |
| `Credit` | numeric | 19,6 | Credit (local currency) |
| `FCDebit` | numeric | 19,6 | Debit (foreign currency) |
| `FCCredit` | numeric | 19,6 | Credit (foreign currency) |
| `FCCurrency` | nvarchar | 3 | Foreign currency of the line |
| `SYSDeb` | numeric | 19,6 | Debit (system currency) |
| `SYSCred` | numeric | 19,6 | Credit (system currency) |
| `BalDueDeb` | numeric | 19,6 | Uncleared debit (local currency) |
| `BalDueCred` | numeric | 19,6 | Uncleared credit (local currency) |
| `BalFcDeb` | numeric | 19,6 | Uncleared debit (foreign currency) |
| `BalFcCred` | numeric | 19,6 | Uncleared credit (foreign currency) |
| `BalScDeb` | numeric | 19,6 | Uncleared debit (system currency) |
| `BalScCred` | numeric | 19,6 | Uncleared credit (system currency) |
| `DebCred` | char | 1 | Side of the line (D: Debit, C: Credit) |
| `RefDate` | datetime |  | Posting date |
| `DueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `LineMemo` | nvarchar | 50 | Line remarks |
| `Ref1` | nvarchar | 200 | Reference 1 |
| `Ref2` | nvarchar | 200 | Reference 2 |
| `Ref3Line` | nvarchar | 27 | Line reference 3 |
| `TransType` | nvarchar | 20 | Object type of the transaction (such as 13: A/R invoice, 24: Incoming payment, 30: Manual journal entry) |
| `CreatedBy` | int |  | Internal number of the document that created the transaction |
| `BaseRef` | nvarchar | 11 | Number of the document that created the transaction |
| `SourceID` | int |  | Internal number of the source record |
| `SourceLine` | smallint |  | Source line number; the installment number for a document with installments |
| `IntrnMatch` | int |  | Internal reconciliation (clearing) number |
| `ExtrMatch` | int |  | External reconciliation number (matching with the bank statement) |
| `MthDate` | datetime |  | Date of the last reconciliation |
| `ProfitCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `OcrCode2` | nvarchar | 8 | Distribution rule of dimension 2 |
| `OcrCode3` | nvarchar | 8 | Distribution rule of dimension 3 |
| `OcrCode4` | nvarchar | 8 | Distribution rule of dimension 4 |
| `OcrCode5` | nvarchar | 8 | Distribution rule of dimension 5 |
| `Project` | nvarchar | 20 | Project code |
| `VatGroup` | nvarchar | 8 | Tax group |
| `BaseSum` | numeric | 19,6 | VAT base amount |
| `VatRate` | numeric | 19,6 | VAT rate (%) |
| `VatAmount` | numeric | 19,6 | VAT amount |
| `VatLine` | char | 1 | VAT line? (Y: Yes, N: No) |
| `AdjTran` | char | 1 | Adjustment entry? (Y: Yes, N: No) |
| `Closed` | char | 1 | Closed? (Y: Yes, N: No) |
| `BatchNum` | int |  | Journal voucher number |
| `FinncPriod` | int |  | Internal number of the posting period |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `DunnLevel` | int |  | Dunning level |
| `PayBlock` | char | 1 | Payment blocked? (Y: Yes, N: No) |
| `ObjType` | nvarchar | 20 | Object type code |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `Ref2Date` | datetime |  | Reference date |
| `TransCode` | nvarchar | 4 | Transaction code |
| `SystemRate` | numeric | 19,6 | System currency exchange rate |
| `ToMthSum` | numeric | 19,6 | Total selected for reconciliation |
| `RelTransId` | int |  | Internal number of the related journal entry |
| `RelLineID` | int |  | Line number of the related journal entry |
| `RelType` | char | 1 | Relation type |
| `LogInstanc` | int |  | Change log instance number |
| `Indicator` | nvarchar | 2 | Indicator |
| `RevSource` | char | 1 | Revaluation source |
| `VatDate` | datetime |  | VAT date |
| `PaymentRef` | nvarchar | 27 | Payment reference number |
| `SYSBaseSum` | numeric | 19,6 | VAT base amount (system currency) |
| `MultMatch` | int |  | Multiple business partner reconciliation number |
| `SYSVatSum` | numeric | 19,6 | VAT amount (system currency) |
| `GrossValue` | numeric | 19,6 | Gross amount |
| `CheckAbs` | int |  | Internal number of the check record |
| `LineType` | int |  | Line type |
| `SequenceNr` | int |  | Assigned sequence number |
| `StornoAcc` | nvarchar | 15 | Reversal account |
| `IsNet` | char | 1 | Net amount entered? |
| `DunWizBlck` | char | 1 | Blocked in the dunning wizard? |
| `DunDate` | datetime |  | Date of the last dunning letter |
| `TaxType` | smallint |  | Tax type |
| `TaxPostAcc` | char | 1 | Tax account type (N: None, R: Sales tax, P: Purchase tax) |
| `StaCode` | nvarchar | 8 | Tax jurisdiction code |
| `StaType` | int |  | Tax jurisdiction type |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `ValidFrom` | datetime |  | Start of validity |
| `GrossValFc` | numeric | 19,6 | Gross amount (foreign currency) |
| `LvlUpdDate` | datetime |  | Date on which the dunning level changed |
| `MIEntry` | int |  | Monthly invoice that includes the payment |
| `MIVEntry` | int |  | Internal number of the vendor's monthly invoice |
| `ClsInTP` | int |  | Closed in the tax payment wizard? |
| `CenVatCom` | int |  | CENVAT component (India) |
| `MatType` | int |  | Material type (Brazil) |
| `PstngType` | int |  | Entry type |
| `ValidFrom2` | datetime |  | Start of validity of the dimension 2 distribution rule |
| `ValidFrom3` | datetime |  | Start of validity of the dimension 3 distribution rule |
| `ValidFrom4` | datetime |  | Start of validity of the dimension 4 distribution rule |
| `ValidFrom5` | datetime |  | Start of validity of the dimension 5 distribution rule |
| `Location` | int |  | Location |
| `WTaxCode` | nvarchar | 4 | Withholding tax code |
| `EquVatRate` | numeric | 19,6 | Equalization tax rate (%) |
| `EquVatSum` | numeric | 19,6 | Equalization tax total (Spain) |
| `SYSEquSum` | numeric | 19,6 | Equalization tax amount (system currency) |
| `TotalVat` | numeric | 19,6 | Total tax |
| `SYSTVat` | numeric | 19,6 | Total tax (system currency) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `WTLine` | char | 1 | Withholding tax line? |
| `WTApplied` | numeric | 19,6 | Applied withholding tax |
| `WTAppliedS` | numeric | 19,6 | Applied withholding tax (system currency) |
| `WTAppliedF` | numeric | 19,6 | Applied withholding tax (foreign currency) |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `WTSumFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `WTSumSC` | numeric | 19,6 | Withholding tax amount (system currency) |
| `PayBlckRef` | int |  | Internal number of the payment block reason |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `InterimTyp` | int |  | Interim account type |
| `DprId` | int |  | Number of the down payment request |
| `MatchRef` | nvarchar | 20 | Reconciliation reference |
| `Ordered` | char | 1 | Included in a payment order? (Y: Yes, N: No) |
| `CUP` | int |  | Unique project code (Italy) |
| `CIG` | int |  | Tender contract code (Italy) |
| `BPLName` | nvarchar | 100 | Branch name |
| `VatRegNum` | nvarchar | 32 | VAT registration number |
| `SLEDGERF` | char | 1 | Subledger flag |
| `InitRef2` | nvarchar | 100 | Initial reference 2 |
| `InitRef3Ln` | nvarchar | 27 | Initial line reference 3 |
| `ExpUUID` | nvarchar | 50 | Unique ID of the expense document |
| `ExpOPType` | char | 1 | Expense operation type |
| `ExTransId` | int |  | Internal number of the exposed journal entry |
| `DocArr` | smallint |  | Section of the document that the record comes from |
| `DocLine` | int |  | Internal number of the source line |
| `MYFtype` | nvarchar | 2 | MYF report type (Greece) |
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocType` | nvarchar | 20 | Document type |
| `DocSubType` | nvarchar | 2 | Document subtype |
| `RmrkTmpt` | int |  | Remarks template |
| `CemCode` | nvarchar | 20 | Cost element code |
| `EBVatExCau` | int |  | VAT exemption reason (electronic books) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TransId` | [`OJDT`](#ojdt) | TransId = TransId |
| `Account` | [`OACT`](#oact) | Account = AcctCode |
| `ShortName` | [`OCRD`](02-is-ortaklari.md#ocrd) | ShortName = CardCode |
| `ProfitCode` | [`OOCR`](#oocr) | ProfitCode = OcrCode |
| `OcrCode2` | [`OOCR`](#oocr) | OcrCode2 = OcrCode |
| `OcrCode3` | [`OOCR`](#oocr) | OcrCode3 = OcrCode |
| `OcrCode4` | [`OOCR`](#oocr) | OcrCode4 = OcrCode |
| `OcrCode5` | [`OOCR`](#oocr) | OcrCode5 = OcrCode |
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `FinncPriod` | [`OFPR`](#ofpr) | FinncPriod = AbsEntry |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## JDT2

Withholding tax lines of the journal entry

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the journal entry |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |
| `BaseType` | char | 1 | Object type of the base document; -1 if there is none |
| `ObjType` | nvarchar | 20 | Object type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OJDT`](#ojdt) | AbsEntry = TransId |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](#oact) | Account = AcctCode |

## OBTF

Journal vouchers: headers of journal entries not yet posted

> Records here do not affect balances. When the voucher is posted, the entry is written to `OJDT`.

**Primary key:** `BatchNum, TransId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BatchNum` | int |  | Journal voucher number |
| `TransId` | int |  | Number of the entry in the voucher |
| `BtfStatus` | char | 1 | Status (O: Open, C: Posted) * |
| `RefDate` | datetime |  | Posting date |
| `DueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `Memo` | nvarchar | 50 | Remarks or description |
| `Ref1` | nvarchar | 100 | Reference 1 |
| `Ref2` | nvarchar | 100 | Reference 2 |
| `LocTotal` | numeric | 19,6 | Journal entry total (local currency) |
| `FcTotal` | numeric | 19,6 | Journal entry total (foreign currency) |
| `SysTotal` | numeric | 19,6 | Journal entry total (system currency) |
| `TransCurr` | nvarchar | 3 | Currency of the journal entry |
| `TransRate` | numeric | 19,6 | Exchange rate of the journal entry |
| `Project` | nvarchar | 20 | Project code |
| `Series` | int |  | Numbering series |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BatchNum` | [`OBTD`](#obtd) | BatchNum = BatchNum |
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## BTF1

Lines of the entries in a journal voucher

**Primary key:** `BatchNum, TransId, Line_ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BatchNum` | int |  | Journal voucher number |
| `TransId` | int |  | Number of the entry in the voucher |
| `Line_ID` | int |  | Line number |
| `Account` | nvarchar | 15 | G/L account code |
| `ShortName` | nvarchar | 15 | Business partner code or G/L account code |
| `ContraAct` | nvarchar | 15 | Offset account |
| `Debit` | numeric | 19,6 | Debit (local currency) |
| `Credit` | numeric | 19,6 | Credit (local currency) |
| `FCDebit` | numeric | 19,6 | Debit (foreign currency) |
| `FCCredit` | numeric | 19,6 | Credit (foreign currency) |
| `FCCurrency` | nvarchar | 3 | Foreign currency of the line |
| `RefDate` | datetime |  | Posting date |
| `DueDate` | datetime |  | Due date |
| `LineMemo` | nvarchar | 50 | Line remarks |
| `ProfitCode` | nvarchar | 8 | Distribution rule of dimension 1 |
| `Project` | nvarchar | 20 | Project code |
| `VatGroup` | nvarchar | 8 | Tax group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BatchNum` | [`OBTF`](#obtf) | BatchNum = BatchNum |
| `TransId` | [`OBTF`](#obtf) | TransId = TransId |
| `Account` | [`OACT`](#oact) | Account = AcctCode |
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |

## OBTD

List of journal vouchers

**Primary key:** `BatchNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BatchNum` | int |  | Journal voucher number |
| `Status` | char | 1 | Voucher status (O: Open, C: Closed) * |
| `NumOfTrans` | smallint |  | Number of entries in the voucher |
| `DateID` | datetime |  | Voucher date |
| `LocTotal` | numeric | 19,6 | Total (local currency) |
| `FcTotal` | numeric | 19,6 | Total (foreign currency) |
| `SysTotal` | numeric | 19,6 | Total (system currency) |
| `Remarks` | nvarchar | 50 | Remarks or description |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## OFPR

Posting periods

> The `FinncPriod` field in documents holds the `AbsEntry` value of this table, not the month number.

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | nvarchar | 20 | Period code |
| `Name` | nvarchar | 20 | Period name |
| `Category` | nvarchar | 10 | Period category (fiscal year definition) |
| `SubNum` | int |  | Order of the subperiod within the year |
| `F_RefDate` | datetime |  | Posting date from |
| `T_RefDate` | datetime |  | Posting date to |
| `F_DueDate` | datetime |  | Allowed due date from |
| `T_DueDate` | datetime |  | Allowed due date to |
| `F_TaxDate` | datetime |  | Allowed document date from |
| `T_TaxDate` | datetime |  | Allowed document date to |
| `PeriodStat` | char | 1 | Period status (N: Unlocked, S: Unlocked except sales, C: Closing period, Y: Locked, A: Archived) |
| `Indicator` | nvarchar | 10 | Period indicator |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Category` | [`OACP`](#oacp) | Category = PeriodCat |
| `Indicator` | [`OPID`](#opid) | Indicator = Indicator |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## OACP

Period categories: the fiscal year and its default accounts

> Default accounts (such as revenue, expense, VAT and exchange rate difference) are kept in the `LinkAct_` fields and the other account fields of this table.

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PeriodCat` | nvarchar | 10 | Period category |
| `PeriodName` | nvarchar | 20 | Period name |
| `FinancYear` | datetime |  | Start date of the fiscal year |
| `Year` | smallint |  | Fiscal year |
| `SubType` | char | 1 | Subperiod type (Y: Year, Q: Quarter, M: Month, D: Day) |
| `PeriodNum` | int |  | Number of subperiods |
| `F_RefDate` | datetime |  | Posting date from |
| `T_RefDate` | datetime |  | Posting date to |
| `DfltIncom` | nvarchar | 15 | Default revenue account |
| `DfltExpn` | nvarchar | 15 | Default expense account |
| `COGM_Act` | nvarchar | 15 | Default cost of goods sold account |
| `DftStockOB` | nvarchar | 15 | Default opening stock account |
| `RturnngAct` | nvarchar | 15 | Default sales return account |
| `PricDifAct` | nvarchar | 15 | Default price difference account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DfltIncom` | [`OACT`](#oact) | DfltIncom = AcctCode |
| `DfltExpn` | [`OACT`](#oact) | DfltExpn = AcctCode |

## OPID

Period indicators

**Primary key:** `Indicator`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Indicator` | nvarchar | 10 | Period indicator (groups the numbering series and periods) |

## OTRC

Accounting transaction codes

**Primary key:** `TrnsCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TrnsCode` | nvarchar | 4 | Transaction code |
| `TrnsCodDsc` | nvarchar | 20 | Transaction code description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## ORTT

Daily exchange rates

> Index values can also be kept in this table; join `OCRN` to get the currency list.

**Primary key:** `RateDate, Currency`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RateDate` | datetime |  | Exchange rate date |
| `Currency` | nvarchar | 3 | Currency |
| `Rate` | numeric | 19,6 | Exchange rate (value of 1 unit of foreign currency in local currency) |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## OCRN

Currencies

**Primary key:** `CurrCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CurrCode` | nvarchar | 3 | Currency code |
| `CurrName` | nvarchar | 20 | Currency name |
| `DocCurrCod` | nvarchar | 3 | International code |
| `ISOCurrCod` | nvarchar | 3 | ISO currency code |
| `FrgnName` | nvarchar | 20 | Name in the foreign language |
| `ChkName` | nvarchar | 20 | Name used when the amount is written in words on documents |
| `Decimals` | smallint |  | Decimal places setting |
| `RoundSys` | smallint |  | Rounding setting |
| `MaxInDiff` | numeric | 19,6 | Largest amount difference allowed in incoming payments |
| `MaxOutDiff` | numeric | 19,6 | Largest amount difference allowed in outgoing payments |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OPRC

Cost centers

**Primary key:** `PrcCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrcCode` | nvarchar | 8 | Cost center code |
| `PrcName` | nvarchar | 30 | Cost center name |
| `DimCode` | smallint |  | Dimension number (1-5) |
| `GrpCode` | nvarchar | 4 | Sort code |
| `CCTypeCode` | nvarchar | 8 | Cost center type |
| `CCOwner` | int |  | Employee in charge |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimCode` | [`ODIM`](#odim) | DimCode = DimCode |
| `CCTypeCode` | [`OCCT`](#occt) | CCTypeCode = CctCode |
| `CCOwner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | CCOwner = empID |

## OCCT

Cost center types

**Primary key:** `CctCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CctCode` | nvarchar | 8 | Type code |
| `CctName` | nvarchar | 30 | Type name |

## ODIM

Cost accounting dimensions

**Primary key:** `DimCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DimCode` | smallint |  | Dimension number (1-5) |
| `DimName` | nvarchar | 15 | Name of the dimension in the system |
| `DimDesc` | nvarchar | 50 | Name given to the dimension by the company |
| `DimActive` | char | 1 | Dimension in use? (Y: Yes, N: No) |

## OOCR

Distribution rules

> The `OcrCode` fields in documents link to this table. Every cost center has a direct rule with the same code; use `OCR1` to get to the cost center.

**Primary key:** `OcrCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Distribution rule code |
| `OcrName` | nvarchar | 30 | Distribution rule name |
| `OcrTotal` | numeric | 19,6 | Distribution total |
| `Direct` | char | 1 | Direct cost center rule? (Y: Yes, N: No) |
| `DimCode` | smallint |  | Dimension number (1-5) |
| `IsFixedAmt` | char | 1 | Distributed by fixed amount? (Y: Yes, N: No) |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimCode` | [`ODIM`](#odim) | DimCode = DimCode |

## OCR1

Cost centers of a distribution rule

**Primary key:** `OcrCode, PrcCode, ValidFrom *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Distribution rule code |
| `PrcCode` | nvarchar | 8 | Cost center code |
| `PrcAmount` | numeric | 19,6 | Share of the cost center |
| `OcrTotal` | numeric | 19,6 | Distribution total |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OcrCode` | [`OOCR`](#oocr) | OcrCode = OcrCode |
| `PrcCode` | [`OPRC`](#oprc) | PrcCode = PrcCode |

## OPRJ

Project codes (accounting project)

> Projects of the project management module are in `OPMG`; its `FIPROJECT` field links to this table.

**Primary key:** `PrjCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrjCode` | nvarchar | 20 | Project code |
| `PrjName` | nvarchar | 100 | Project name |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OBGS

Budget scenarios

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Internal number of the scenario |
| `Name` | nvarchar | 100 | Scenario name |
| `BaseId` | int |  | Base scenario |
| `InitRate` | numeric | 19,6 | Initial ratio |
| `FinancYear` | datetime |  | Start of the fiscal year |
| `IsMain` | char | 1 | Main budget? (Y: Yes, N: No) |
| `PrjCode` | nvarchar | 20 | Project code |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PrjCode` | [`OPRJ`](#oprj) | PrjCode = PrjCode |

## OBGT

Annual budget per account

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Internal number of the budget record |
| `Instance` | int |  | Budget scenario |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `BgdCode` | int |  | Budget distribution method |
| `FinancYear` | datetime |  | Start of the fiscal year |
| `FatherCode` | nvarchar | 15 | Parent account code |
| `FthrPrcnt` | numeric | 19,6 | Share in the parent account (%) |
| `DebLTotal` | numeric | 19,6 | Annual debit budget (local currency) |
| `CredLTotal` | numeric | 19,6 | Annual credit budget (local currency) |
| `DebSTotal` | numeric | 19,6 | Annual debit budget (system currency) |
| `CredSTotal` | numeric | 19,6 | Annual credit budget (system currency) |
| `DebRLTotal` | numeric | 19,6 | Actual debit (local currency) |
| `CrdRLTotal` | numeric | 19,6 | Actual credit (local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Instance` | [`OBGS`](#obgs) | Instance = AbsId |
| `AcctCode` | [`OACT`](#oact) | AcctCode = AcctCode |
| `BgdCode` | [`OBGD`](#obgd) | BgdCode = BgdCode |

## BGT1

Monthly breakdown of the budget

**Primary key:** `BudgId, Line_ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgId` | int |  | Internal number of the budget record |
| `Line_ID` | int |  | Month number |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `DebLTotal` | numeric | 19,6 | Monthly debit budget (local currency) |
| `CredLTotal` | numeric | 19,6 | Monthly credit budget (local currency) |
| `DebSTotal` | numeric | 19,6 | Monthly debit budget (system currency) |
| `CredSTotal` | numeric | 19,6 | Monthly credit budget (system currency) |
| `DebRLTotal` | numeric | 19,6 | Actual debit (local currency) |
| `CrdRLTotal` | numeric | 19,6 | Actual credit (local currency) |
| `MonthPrcnt` | numeric | 19,6 | Share of the month (%) |
| `LineMemo` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgId` | [`OBGT`](#obgt) | BudgId = AbsId |
| `AcctCode` | [`OACT`](#oact) | AcctCode = AcctCode |

## BGT2

Breakdown of the budget by cost center

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgId` | int |  | Internal number of the budget record |
| `OcrCode` | nvarchar | 8 | Distribution rule code |
| `DimCode` | smallint |  | Dimension number |
| `DebLTotal` | numeric | 19,6 | Debit budget (local currency) |
| `CredLTotal` | numeric | 19,6 | Credit budget (local currency) |
| `DebSTotal` | numeric | 19,6 | Debit budget (system currency) |
| `CredSTotal` | numeric | 19,6 | Credit budget (system currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgId` | [`OBGT`](#obgt) | BudgId = AbsId |
| `OcrCode` | [`OOCR`](#oocr) | OcrCode = OcrCode |

## BGT3

Monthly breakdown of the cost center budget

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BudgId` | int |  | Internal number of the budget record |
| `OcrCode` | nvarchar | 8 | Distribution rule code |
| `DimCode` | smallint |  | Dimension number |
| `Line_ID` | int |  | Month number |
| `DebLTotal` | numeric | 19,6 | Monthly debit budget (local currency) |
| `CredLTotal` | numeric | 19,6 | Monthly credit budget (local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BudgId` | [`OBGT`](#obgt) | BudgId = AbsId |
| `OcrCode` | [`OOCR`](#oocr) | OcrCode = OcrCode |

## OBGD

Budget distribution methods

**Primary key:** `BgdCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BgdCode` | int |  | Method code |
| `BgdName` | nvarchar | 30 | Method name |
| `BgdTotal` | numeric | 19,6 | Total share |
| `Month1` | numeric | 19,6 | Share of month 1 |
| `Month2` | numeric | 19,6 | Share of month 2 |
| `Month3` | numeric | 19,6 | Share of month 3 |
| `Month4` | numeric | 19,6 | Share of month 4 |
| `Month5` | numeric | 19,6 | Share of month 5 |
| `Month6` | numeric | 19,6 | Share of month 6 |
| `Month7` | numeric | 19,6 | Share of month 7 |
| `Month8` | numeric | 19,6 | Share of month 8 |
| `Month9` | numeric | 19,6 | Share of month 9 |
| `Month10` | numeric | 19,6 | Share of month 10 |
| `Month11` | numeric | 19,6 | Share of month 11 |
| `Month12` | numeric | 19,6 | Share of month 12 |

## OITR

Internal reconciliation header

> This record shows which payment cleared which invoice. Open items on a past date are calculated from this table and `ITR1`.

**Primary key:** `ReconNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ReconNum` | int |  | Reconciliation number |
| `IsCard` | char | 1 | Business partner or account (C: Business partner, A: G/L account) |
| `ReconType` | nvarchar | 2 | Reconciliation type (0: Manual, 1: Automatic, 2: Semi-automatic, 3: Payment, 4: Credit memo, 5: Reversal, 6: Zero value, 7: Cancellation, 8: Bill of exchange, 9: Deposit, 10: Bank statement) |
| `ReconDate` | datetime |  | Reconciliation date |
| `Total` | numeric | 19,6 | Reconciliation total |
| `ReconCurr` | nvarchar | 3 | Reconciliation currency |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `CancelAbs` | int |  | Number of the canceling or canceled reconciliation |
| `IsSystem` | char | 1 | Created by the system? (Y: Yes, N: No) |
| `InitObjTyp` | nvarchar | 20 | Object type of the document that initiated the reconciliation |
| `InitObjAbs` | int |  | Internal number of the document that initiated the reconciliation |
| `ReconJEId` | int |  | Internal number of the exchange rate or difference journal entry |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ReconCurr` | [`OCRN`](#ocrn) | ReconCurr = CurrCode |
| `CancelAbs` | [`OITR`](#oitr) | CancelAbs = ReconNum |
| `ReconJEId` | [`OJDT`](#ojdt) | ReconJEId = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## ITR1

Lines cleared by an internal reconciliation

**Primary key:** `ReconNum, LineSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ReconNum` | int |  | Reconciliation number |
| `LineSeq` | int |  | Line order |
| `ShortName` | nvarchar | 15 | Business partner or account code |
| `Account` | nvarchar | 15 | G/L account (control account) |
| `TransId` | int |  | Internal number of the journal entry |
| `TransRowId` | int |  | Line number of the journal entry |
| `SrcObjTyp` | nvarchar | 20 | Object type of the cleared document |
| `SrcObjAbs` | int |  | Internal number of the cleared document |
| `ReconSum` | numeric | 19,6 | Cleared amount (local currency) |
| `ReconSumFC` | numeric | 19,6 | Cleared amount (foreign currency) |
| `ReconSumSC` | numeric | 19,6 | Cleared amount (system currency) |
| `IsCredit` | char | 1 | Side of the line (D: Debit, C: Credit) |
| `CashDisSum` | numeric | 19,6 | Cash discount |
| `WTSum` | numeric | 19,6 | Withholding tax amount |
| `InstID` | int |  | Installment number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ReconNum` | [`OITR`](#oitr) | ReconNum = ReconNum |
| `ShortName` | [`OCRD`](02-is-ortaklari.md#ocrd) | ShortName = CardCode |
| `Account` | [`OACT`](#oact) | Account = AcctCode |
| `TransId` | [`JDT1`](#jdt1) | TransId = TransId |

## OMTH

External reconciliation history (bank matching)

**Primary key:** `MthAcctCod, IsInternal, MatchNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MthAcctCod` | nvarchar | 15 | Account or business partner code |
| `MatchNum` | int |  | Reconciliation number |
| `IsInternal` | char | 1 | Internal reconciliation? |
| `Totals` | numeric | 19,6 | Total amount |
| `IsCard` | char | 1 | Business partner or account |
| `MatchType` | nvarchar | 2 | Reconciliation type |
| `MatchDate` | datetime |  | Reconciliation date |
| `TransId` | int |  | Internal number of the journal entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TransId` | [`OJDT`](#ojdt) | TransId = TransId |

## ORCR

Recurring postings

**Primary key:** `RcurCode, Instance`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RcurCode` | nvarchar | 8 | Recurring posting code |
| `Instance` | smallint |  | Instance number (0: Template) * |
| `RcurDesc` | nvarchar | 50 | Remarks or description |
| `Frequency` | char | 1 | Recurrence frequency |
| `Remind` | smallint |  | Recurrence day |
| `LastPosted` | datetime |  | Last posting date |
| `NextDeu` | datetime |  | Next posting date |
| `EntryCount` | smallint |  | Number of times posted |
| `LimitDate` | datetime |  | End date |
| `Volume` | numeric | 19,6 | Amount |
| `VolCurr` | nvarchar | 3 | Currency |
| `TransCode` | nvarchar | 4 | Transaction code |
| `Memo` | nvarchar | 50 | Remarks or description |
| `Ref1` | nvarchar | 100 | Reference 1 |
| `Ref2` | nvarchar | 100 | Reference 2 |

## RCR1

Lines of a recurring posting

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RcurCode` | nvarchar | 8 | Recurring posting code |
| `LineId` | int |  | Line number |
| `AcctCode` | nvarchar | 15 | Account or business partner code |
| `AcctDesc` | nvarchar | 100 | Account name |
| `Debit` | numeric | 19,6 | Debit |
| `Credit` | numeric | 19,6 | Credit |
| `Currency` | nvarchar | 3 | Currency |
| `VatGroup` | nvarchar | 8 | Tax group |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RcurCode` | [`ORCR`](#orcr) | RcurCode = RcurCode |
| `AcctCode` | [`OACT`](#oact) | AcctCode = AcctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |

## OTRT

Posting templates

**Primary key:** `TrtCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TrtCode` | nvarchar | 8 | Template code |
| `Dscription` | nvarchar | 60 | Template description |
| `Memo` | nvarchar | 50 | Remarks or description |
| `TransCode` | nvarchar | 4 | Transaction code |
| `AutoVat` | char | 1 | Calculate VAT automatically? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TransCode` | [`OTRC`](#otrc) | TransCode = TrnsCode |

## TRT1

Lines of a posting template

**Primary key:** `TrtCode, Sequence *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TrtCode` | nvarchar | 8 | Template code |
| `Sequence` | int |  | Line order |
| `AcctCode` | nvarchar | 15 | Account or business partner code |
| `Line_Descr` | nvarchar | 100 | Line remarks |
| `Debit` | numeric | 19,6 | Debit percentage or share |
| `Credit` | numeric | 19,6 | Credit percentage or share |
| `VatGroup` | nvarchar | 8 | Tax group |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TrtCode` | [`OTRT`](#otrt) | TrtCode = TrtCode |
| `AcctCode` | [`OACT`](#oact) | AcctCode = AcctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `OcrCode` | [`OOCR`](#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |

## OFRT

Financial report templates

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Internal number of the template |
| `Name` | nvarchar | 100 | Template name |
| `DocType` | char | 1 | Report type (such as balance sheet or profit and loss statement) |
| `Title_1` | nvarchar | 100 | Title 1 |
| `Title_2` | nvarchar | 100 | Title 2 |

## OFRC

Lines (categories) of a financial report template

**Primary key:** `TemplateId, CatId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TemplateId` | int |  | Internal number of the template |
| `CatId` | smallint |  | Category number |
| `Name` | nvarchar | 254 | Category name |
| `FrgnName` | nvarchar | 254 | Name in the foreign language |
| `Levels` | smallint |  | Level |
| `FatherNum` | smallint |  | Parent category |
| `HasSons` | char | 1 | Has subcategories? (Y: Yes, N: No) |
| `VisOrder` | smallint |  | Display order |
| `SubSum` | char | 1 | Show a subtotal? |
| `SubName` | nvarchar | 100 | Subtotal name |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TemplateId` | [`OFRT`](#ofrt) | TemplateId = AbsId |

## FRC1

Accounts assigned to financial report categories

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TemplateId` | int |  | Internal number of the template |
| `CatId` | smallint |  | Category number |
| `AcctCode` | nvarchar | 15 | G/L account code |
| `VisOrder` | smallint |  | Display order |
| `CFWId` | int |  | Cash flow line item |
| `SlpCode` | int |  | Sales employee code |
| `CalcMethod` | nvarchar | 30 | Calculation method |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TemplateId` | [`OFRT`](#ofrt) | TemplateId = AbsId |
| `CatId` | [`OFRC`](#ofrc) | CatId = CatId |
| `AcctCode` | [`OACT`](#oact) | AcctCode = AcctCode |
| `CFWId` | [`OCFW`](#ocfw) | CFWId = CFWId |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |

## OCFW

Cash flow line items

**Primary key:** `CFWId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CFWId` | int |  | Internal number of the line item |
| `CFWName` | nvarchar | 100 | Item name |
| `LineNum` | nvarchar | 5 | Line order |
| `Postable` | char | 1 | Postable? (Y: Yes, N: Title) |
| `FatherNum` | int |  | Parent line item |
| `Levels` | smallint |  | Level |

## OCFT

Cash flow transactions

**Primary key:** `CFTId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CFTId` | int |  | Internal number of the transaction |
| `CFWId` | int |  | Cash flow line item |
| `JDTId` | int |  | Internal number of the journal entry |
| `JDTLineId` | int |  | Line number of the journal entry |
| `Account` | nvarchar | 15 | G/L account code |
| `Debit` | numeric | 19,6 | Debit (local currency) |
| `Credit` | numeric | 19,6 | Credit (local currency) |
| `FCDebit` | numeric | 19,6 | Debit (foreign currency) |
| `FCCredit` | numeric | 19,6 | Credit (foreign currency) |
| `FCCurrency` | nvarchar | 3 | Foreign currency |
| `SysDebit` | numeric | 19,6 | Debit (system currency) |
| `SysCredit` | numeric | 19,6 | Credit (system currency) |
| `TransType` | nvarchar | 20 | Object type of the transaction (such as 13: A/R invoice, 24: Incoming payment, 30: Manual journal entry) |
| `BaseRef` | nvarchar | 11 | Number of the source document |
| `PostDate` | datetime |  | Posting date |
| `ValueDate` | datetime |  | Value date |
| `Status` | char | 1 | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CFWId` | [`OCFW`](#ocfw) | CFWId = CFWId |
| `JDTId` | [`OJDT`](#ojdt) | JDTId = TransId |
| `Account` | [`OACT`](#oact) | Account = AcctCode |

## OASG

Account segment definitions (segmented chart of accounts)

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | smallint |  | Segment number |
| `Name` | nvarchar | 100 | Segment name |
| `Size` | smallint |  | Number of characters |
| `Type` | char | 1 | Segment type |

## OASC

Values of the account segments

**Primary key:** `SegmentId, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SegmentId` | smallint |  | Segment number |
| `Code` | nvarchar | 20 | Value code |
| `Name` | nvarchar | 100 | Value name |
| `ShortName` | nvarchar | 10 | Short name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SegmentId` | [`OASG`](#oasg) | SegmentId = AbsId |

## OGAR

Advanced G/L account determination rules

> Determines the account to which inventory entries are posted, by item, item group, warehouse or business partner group.

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PeriodCat` | nvarchar | 10 | Period category |
| `Year` | smallint |  | Fiscal year |
| `RuleCode` | nvarchar | 20 | Rule code |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItmsGrpCod` | smallint |  | Item group number |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BPGrpCod` | smallint |  | Business partner group number |
| `LicTradNum` | nvarchar | 32 | Tax number |
| `ShipCountr` | nvarchar | 3 | Ship-to country |
| `ShipState` | nvarchar | 3 | Ship-to state or province |
| `FromDate` | datetime |  | Start date |
| `ToDate` | datetime |  | End date |
| `DfltIncom` | nvarchar | 15 | Revenue account |
| `DfltExpn` | nvarchar | 15 | Expense account |
| `StockAct` | nvarchar | 15 | Inventory account |
| `COGM_Act` | nvarchar | 15 | Cost of goods sold account |
| `AlocCstAct` | nvarchar | 15 | Allocation account |
| `PricDifAct` | nvarchar | 15 | Price difference account |
| `RturnngAct` | nvarchar | 15 | Sales return account |
| `WipAcct` | nvarchar | 15 | WIP account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `ItmsGrpCod` | [`OITB`](05-stok.md#oitb) | ItmsGrpCod = ItmsGrpCod |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `DfltIncom` | [`OACT`](#oact) | DfltIncom = AcctCode |
| `StockAct` | [`OACT`](#oact) | StockAct = AcctCode |

## OIDX

Indexes (for inflation adjustment)

**Primary key:** `IdexCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IdexCode` | nvarchar | 3 | Index code |
| `IndexName` | nvarchar | 50 | Index name |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OCBI

Central bank indicators

**Primary key:** `Indicator`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Indicator` | nvarchar | 15 | Indicator code |
| `Dsc` | nvarchar | 50 | Remarks or description |

## CCPD

Period-end closing records: transfer of profit and loss accounts

> Lines of the transaction that closes the revenue and expense accounts at year end. The resulting entry is in `OJDT`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PerAbs` | int |  | Internal number of the closed period |
| `Line_ID` | int |  | Line number |
| `ToPerAbs` | int |  | Internal number of the period transferred to |
| `ProfitAct` | nvarchar | 15 | Profit and loss closing account |
| `CtrlAct` | nvarchar | 15 | Control account |
| `PL_ACCOUNT` | char | 1 | Profit and loss account |
| `ActKeyLine` | nvarchar | 15 | Closed account |
| `LocBalLine` | numeric | 19,6 | Closed balance (local currency) |
| `FcBalLine` | numeric | 19,6 | Closed balance (account currency) |
| `SysBalLine` | numeric | 19,6 | Closed balance (system currency) |
| `MarkLine` | char | 1 | Line selected? |
| `RefDate` | datetime |  | Posting date |
| `DueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `Memo` | nvarchar | 50 | Remarks or description |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PerAbs` | [`OFPR`](#ofpr) | PerAbs = AbsEntry |
| `ToPerAbs` | [`OFPR`](#ofpr) | ToPerAbs = AbsEntry |
| `ProfitAct` | [`OACT`](#oact) | ProfitAct = AcctCode |
| `ActKeyLine` | [`OACT`](#oact) | ActKeyLine = AcctCode |

## ORTM

Exchange rate difference revaluation: result per account and business partner

> Holds the differences calculated by the exchange rate difference run. Details per journal entry are in `RTM1`.

**Primary key:** `LineNum, IsSysCurr`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineNum` | int |  | Number of the revaluation record |
| `IsSysCurr` | char | 1 | System currency revaluation? |
| `Rtmdate` | datetime |  | Revaluation date |
| `AcctCode` | nvarchar | 15 | G/L account or business partner code |
| `IsCard` | char | 1 | Business partner? (C: Business partner, A: G/L account) * |
| `ActCurrncy` | nvarchar | 3 | Currency of the revalued documents |
| `ActRate` | numeric | 19,6 | Revaluation exchange rate |
| `RevalRate` | numeric | 19,6 | New revaluation exchange rate |
| `Balance` | numeric | 19,6 | Balance (local currency) |
| `FrnBlnc` | numeric | 19,6 | Balance (foreign currency) |
| `CntBlnc` | numeric | 19,6 | Balance converted at the exchange rate |
| `Delta` | numeric | 19,6 | Exchange rate difference (local currency) |
| `TransNum` | int |  | Internal number of the journal entry created |
| `StornoDate` | datetime |  | Reversal date |
| `Valid` | char | 1 | Confirmed? |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TransNum` | [`OJDT`](#ojdt) | TransNum = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## RTM1

Journal line details of the exchange rate difference revaluation

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineNum` | int |  | Number of the revaluation record |
| `TransId` | int |  | Internal number of the revalued journal entry |
| `JdtLine` | int |  | Revalued journal line |
| `IsSysCurr` | char | 1 | System currency revaluation? |
| `AcctCode` | nvarchar | 15 | G/L account or business partner code |
| `JdtAcctCod` | nvarchar | 15 | G/L account on the journal line |
| `FCCurrency` | nvarchar | 3 | Foreign currency |
| `Balance` | numeric | 19,6 | Balance (local currency) |
| `FrnBlnc` | numeric | 19,6 | Balance (foreign currency) |
| `RevalRate` | numeric | 19,6 | New revaluation exchange rate |
| `Delta` | numeric | 19,6 | Exchange rate difference (local currency) |
| `RefDate` | datetime |  | Posting date |
| `DueDate` | datetime |  | Due date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BaseRef` | nvarchar | 11 | Number of the document that created the transaction |
| `Valid` | char | 1 | Confirmed? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LineNum` | [`ORTM`](#ortm) | LineNum = LineNum |
| `TransId` | [`OJDT`](#ojdt) | TransId = TransId |
| `JdtAcctCod` | [`OACT`](#oact) | JdtAcctCod = AcctCode |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## ORTS

Inflation index and exchange rates kept for reporting

**Primary key:** `RateDate, Currency *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `RateDate` | datetime |  | Date of the rate or index |
| `Currency` | nvarchar | 3 | Currency |
| `Rate` | numeric | 19,6 | Value of the rate or index |
| `ReportType` | char | 1 | Report it is kept for |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency` | [`OCRN`](#ocrn) | Currency = CurrCode |

## OMDR

Manual distribution rule: one-off cost center split on a document line

> Permanent rules are in `OOCR`. A split made by hand while entering a document is written here, and `OcrCode` on the line can hold this code.

**Primary key:** `OcrCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Distribution rule code |
| `OcrName` | nvarchar | 30 | Distribution rule name |
| `OcrTotal` | numeric | 19,6 | Distribution total |
| `Direct` | char | 1 | Posted to a single cost center? |
| `DimCode` | smallint |  | Dimension number (1-5) |
| `IsFixedAmt` | char | 1 | Distributed by fixed amount? |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `AbsEntry` | int |  | Internal number (record key) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DimCode` | [`ODIM`](#odim) | DimCode = DimCode |

## MDR1

Cost centers of a manual distribution rule

**Primary key:** `OcrCode, PrcCode, ValidFrom *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OcrCode` | nvarchar | 8 | Distribution rule code |
| `PrcCode` | nvarchar | 8 | Cost center code |
| `PrcAmount` | numeric | 19,6 | Share of the cost center |
| `OcrTotal` | numeric | 19,6 | Distribution total |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OcrCode` | [`OMDR`](#omdr) | OcrCode = OcrCode |
| `PrcCode` | [`OPRC`](#oprc) | PrcCode = PrcCode |

## OCEM

Cost elements

**Primary key:** `CemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CemCode` | nvarchar | 20 | Cost element code |
| `CemDescr` | nvarchar | 50 | Remarks or description |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

## OACG

G/L account categories (reporting classes)

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Category number |
| `Name` | nvarchar | 40 | Category name |
| `Source` | char | 1 | Report to which the category belongs (such as C: Trial balance, O: Other) * |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OACR

Accrual types

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Accrual type code |
| `Name` | nvarchar | 30 | Accrual type name |
| `PostingAct` | nvarchar | 15 | Posting account |
| `CalcAcct` | nvarchar | 15 | Calculation account |
| `InterimAct` | nvarchar | 15 | Interim account |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PostingAct` | [`OACT`](#oact) | PostingAct = AcctCode |
| `CalcAcct` | [`OACT`](#oact) | CalcAcct = AcctCode |
| `InterimAct` | [`OACT`](#oact) | InterimAct = AcctCode |

## OJET

Journal entry document types

**Primary key:** `JEType *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `JEType` | nvarchar | 60 | Journal entry type |
| `ShortName` | nvarchar | 254 | Short name |
| `DocTypDesc` | nvarchar | 254 | Remarks or description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OTTR

Journal remark templates

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Descr` | nvarchar | 254 | Template description |

## CPA1

WIP account mapping of the fiscal year

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the fiscal year definition |
| `LineNum` | int |  | Line number |
| `AcctFrom` | nvarchar | 15 | Source account |
| `AcctTo` | nvarchar | 15 | Account to be accumulated to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OACP`](#oacp) | AbsEntry = AbsEntry |
| `AcctFrom` | [`OACT`](#oact) | AcctFrom = AcctCode |
| `AcctTo` | [`OACT`](#oact) | AcctTo = AcctCode |

## OCFL

Expected receipts and payments added manually to the cash flow

> Used in the cash flow report for expectations outside documents (such as rent and salaries).

**Primary key:** `Code *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Record code |
| `DateID` | datetime |  | Expected date |
| `Dscription` | nvarchar | 50 | Remarks or description |
| `Credit` | numeric | 19,6 | Receipt amount |
| `CredCur` | nvarchar | 3 | Receipt currency |
| `Debit` | numeric | 19,6 | Payment amount |
| `DebCur` | nvarchar | 3 | Payment currency |
| `Frequency` | char | 1 | Recurrence frequency |
| `Remind` | smallint |  | Sub-frequency |
| `EndDate` | datetime |  | Last recurrence date |
| `Project` | nvarchar | 20 | Project code |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `UserId` | smallint |  | User who opened the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Project` | [`OPRJ`](#oprj) | Project = PrjCode |
| `OcrCode` | [`OOCR`](#oocr) | OcrCode = OcrCode |
| `UserId` | [`OUSR`](17-yonetim.md#ousr) | UserId = USERID |

## OCFH

Saved cash flow statements

**Primary key:** `CFHId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CFHId` | int |  | Record number |
| `CFHName` | nvarchar | 100 | Record name |
| `UserName` | nvarchar | 30 | User who saved the record |
| `CreateDate` | datetime |  | Posting date |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |

## CFH1

Lines of a saved cash flow statement

**Primary key:** `CFHId, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CFHId` | int |  | Record number |
| `LineId` | int |  | Line number |
| `DispItem` | nvarchar | 100 | Line heading |
| `Levels` | smallint |  | Level |
| `LineNum` | nvarchar | 5 | Number of the cash flow line item |
| `Amount` | numeric | 19,6 | Amount |
| `Formula` | char | 1 | Formula line? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CFHId` | [`OCFH`](#ocfh) | CFHId = CFHId |

## OGPA

Gross profit adjustment runs

> Runs of the wizard that recalculates gross profit and production cost when costs change retroactively.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Name` | nvarchar | 100 | Run name |
| `WizType` | char | 1 | Wizard type |
| `Status` | char | 1 | Status |
| `nGPAdj` | int |  | Number of recalculated gross profits |
| `nPCAdj` | int |  | Number of recalculated product costs |
| `nGPFail` | int |  | Number of gross profits that could not be calculated |
| `nPCFail` | int |  | Number of product costs that could not be calculated |
| `nJECreate` | int |  | Number of journal entries created |
| `nMRVCreate` | int |  | Number of inventory revaluation documents created |
| `Remarks` | nvarchar | 254 | Remarks or description |
| `CreateDate` | datetime |  | Creation date |

## GPA1

Document lines in a gross profit adjustment

**Primary key:** `AbsEntry, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the run |
| `LineId` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `DocType` | nvarchar | 20 | Object type of the document |
| `DocNum` | int |  | Document number |
| `DocAbs` | int |  | Internal number of the document |
| `DocLineNum` | int |  | Line number of the document |
| `PostDate` | datetime |  | Posting date |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity |
| `CogsAcct` | nvarchar | 15 | Cost of goods sold account |
| `CogsAmnt` | numeric | 19,6 | Cost in the document |
| `SalesAmnt` | numeric | 19,6 | Sales amount |
| `GrssProfit` | numeric | 19,6 | Gross profit in the document |
| `COGSByCC` | numeric | 19,6 | Cost of goods sold at the current cost |
| `GPByCC` | numeric | 19,6 | Gross profit at the current cost |
| `DeltaGP` | numeric | 19,6 | Gross profit difference |
| `Selected` | char | 1 | Line selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OGPA`](#ogpa) | AbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `CogsAcct` | [`OACT`](#oact) | CogsAcct = AcctCode |

## BTF2

Withholding tax lines of the entries in a journal voucher

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Number of the entry in the voucher |
| `LineNum` | int |  | Line number |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Rate` | numeric | 19,6 | Withholding tax rate (%) |
| `TaxbleAmnt` | numeric | 19,6 | Withholding tax base amount |
| `WTAmnt` | numeric | 19,6 | Withholding tax amount |
| `WTAmntFC` | numeric | 19,6 | Withholding tax amount (foreign currency) |
| `Account` | nvarchar | 15 | Withholding tax account |
| `Category` | char | 1 | When the withholding tax is applied (I: Invoice, P: Payment) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |
| `Account` | [`OACT`](#oact) | Account = AcctCode |
