# Administration, User Fields and Approvals

[← Home](../README.md) · [Türkçe](../../moduller/17-yonetim.md) · 94 tables

| Table | Description |
|---|---|
| [`OADM`](#oadm) | Company settings: name, currencies and decimal places |
| [`ADM1`](#adm1) | Company settings extension: structured address data |
| [`CINF`](#cinf) | Version and localization of the company database |
| [`OBPL`](#obpl) | Branches (places of business) |
| [`OUSR`](#ousr) | Program users |
| [`USR3`](#usr3) | User authorizations |
| [`USR5`](#usr5) | User login records |
| [`USR6`](#usr6) | Branches the user can work in |
| [`USR7`](#usr7) | Authorization groups of the user |
| [`OUGR`](#ougr) | Authorization groups |
| [`OUPT`](#oupt) | Authorization tree: names of the permissions |
| [`OUDG`](#oudg) | User default groups |
| [`ONNM`](#onnm) | Document numbering header |
| [`NNM1`](#nnm1) | Numbering series |
| [`NNM2`](#nnm2) | Default series per user |
| [`CUFD`](#cufd) | User-defined fields (UDF) |
| [`UFD1`](#ufd1) | Valid values of the user-defined fields |
| [`OUTB`](#outb) | User-defined tables (UDT) |
| [`OUDO`](#oudo) | User-defined objects (UDO) |
| [`UDO1`](#udo1) | Child tables of the user-defined object |
| [`UDO2`](#udo2) | Search fields of the user-defined object |
| [`UDO3`](#udo3) | Form fields of the user-defined object |
| [`OALT`](#oalt) | Alert definitions |
| [`OALR`](#oalr) | Internal messages and alerts sent |
| [`OAIB`](#oaib) | Inbox of the users |
| [`OAOB`](#oaob) | Outbox of the users |
| [`OWDD`](#owdd) | Documents pending approval or approved |
| [`WDD1`](#wdd1) | Approvers of the approval record and their decisions |
| [`WDD2`](#wdd2) | Conditions that triggered the approval record |
| [`OWTM`](#owtm) | Approval templates |
| [`WTM1`](#wtm1) | Users to whom the approval template applies |
| [`WTM2`](#wtm2) | Stages of the approval template |
| [`WTM3`](#wtm3) | Document types to which the approval template applies |
| [`WTM4`](#wtm4) | Conditions of the approval template |
| [`WTM5`](#wtm5) | Queries that trigger the approval template |
| [`OWST`](#owst) | Approval stages |
| [`WST1`](#wst1) | Approvers in the approval stage |
| [`OUQR`](#ouqr) | Saved user queries |
| [`OQCN`](#oqcn) | Query categories |
| [`CSHS`](#cshs) | Formatted searches: queries attached to a form field |
| [`RDOC`](#rdoc) | Print layouts (PLD and Crystal Reports) |
| [`RTYP`](#rtyp) | Document types of the print layouts |
| [`OATC`](#oatc) | Attachment record header |
| [`ATC1`](#atc1) | Attachments |
| [`OEML`](#oeml) | Log of emails sent |
| [`ORCP`](#orcp) | Recurring transaction templates (such as subscription invoices) |
| [`ORCL`](#orcl) | Scheduled dates of the recurring transactions |
| [`OMLT`](#omlt) | Multi-language field translations header |
| [`MLT1`](#mlt1) | Multi-language field translations |
| [`OLNG`](#olng) | Languages |
| [`OECM`](#oecm) | Electronic document communication types |
| [`ECM2`](#ecm2) | Electronic document transmission records |
| [`OAAR`](#oaar) | Approver substitutes: who approves during an absence |
| [`ALT1`](#alt1) | Users to whom the alert is sent |
| [`ALT2`](#alt2) | User groups to whom the alert is sent |
| [`ALR1`](#alr1) | Emails and SMS messages in the sending queue |
| [`ALR2`](#alr2) | Column headings of the alert result |
| [`ALR3`](#alr3) | Cell values of the alert result |
| [`AOB1`](#aob1) | Recipients of the sent message and its delivery status |
| [`OMLS`](#omls) | Distribution lists |
| [`MLS1`](#mls1) | Recipients of the distribution list |
| [`UGR1`](#ugr1) | Authorizations of the authorization group |
| [`OPPA`](#oppa) | Password rules and security level |
| [`OUAL`](#oual) | User action log: which record was opened and when |
| [`OSUL`](#osul) | Login records of the support user |
| [`UDG1`](#udg1) | Document printing settings of the user defaults |
| [`UDG2`](#udg2) | Credit card accounts of the user defaults |
| [`NNM4`](#nnm4) | Electronic document series |
| [`NNM5`](#nnm5) | Numbers deleted (freed) from the numbering series |
| [`CUVV`](#cuvv) | Valid value lists defined for fields (user values) |
| [`OUKD`](#oukd) | Indexes added to user-defined tables |
| [`UKD1`](#ukd1) | Fields of the user-defined indexes |
| [`ODOW`](#odow) | Data ownership: which document types are checked for ownership |
| [`ODOX`](#odox) | Data ownership exceptions: queries exempt from the ownership check |
| [`ORER`](#orer) | Return reasons |
| [`OREA`](#orea) | Actions to take on returns |
| [`OPDT`](#opdt) | Predefined texts added to documents |
| [`OADP`](#oadp) | Print settings |
| [`ODGP`](#odgp) | Parameter sets of the document generation wizard |
| [`OPQW`](#opqw) | Parameter sets of the purchase quotation generation wizard |
| [`PQW1`](#pqw1) | Lines of the purchase quotation generation wizard |
| [`OPQN`](#opqn) | Purchase quotation groups |
| [`OMDC`](#omdc) | Master data cleanup runs |
| [`MDC1`](#mdc1) | Records deleted or deactivated by the master data cleanup |
| [`ODAR`](#odar) | Data archiving runs |
| [`DAR1`](#dar1) | Documents processed by the archiving run |
| [`CULG`](#culg) | Version upgrade records of the company database |
| [`OCLC`](#oclc) | Change log cleanup runs |
| [`CLC1`](#clc1) | Scope of the change log cleanup run |
| [`OPFS`](#opfs) | Definition of the personal data fields (GDPR and KVKK tools; KVKK is the Turkish data protection law) |
| [`OGDP`](#ogdp) | Personal data management wizard runs |
| [`GDP2`](#gdp2) | Natural persons processed in the personal data wizard |
| [`OSDL`](#osdl) | Access log for sensitive personal data |
| [`OTIZ`](#otiz) | Time zone of the company |

## OADM

Company settings: name, currencies and decimal places

> Has a single row.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Record code |
| `CompnyName` | nvarchar | 100 | Company name |
| `CompnyAddr` | nvarchar | 254 | Company address |
| `Country` | nvarchar | 3 | Country code |
| `MainCurncy` | nvarchar | 3 | Local currency |
| `SysCurrncy` | nvarchar | 3 | System currency |
| `DirectRate` | char | 1 | Exchange rate direction (direct or indirect) |
| `TaxIdNum` | nvarchar | 32 | Tax number |
| `RevOffice` | nvarchar | 100 | Tax office |
| `SumDec` | smallint |  | Decimal places in amounts |
| `PriceDec` | smallint |  | Decimal places in prices |
| `QtyDec` | smallint |  | Decimal places in quantities |
| `RateDec` | smallint |  | Decimal places in exchange rates |
| `PercentDec` | smallint |  | Decimal places in percentages |
| `DecSep` | char | 1 | Decimal separator |
| `ThousSep` | char | 1 | Thousands separator |
| `DateFormat` | char | 1 | Date format |
| `DfltWhs` | nvarchar | 8 | Default warehouse |
| `DfltSlp` | smallint |  | Default sales employee |
| `ContInvnt` | char | 1 | Perpetual inventory used? (Y: Yes, N: No) |
| `MltpBrnchs` | char | 1 | Multiple branches enabled? (Y: Yes, N: No) |
| `CurrPeriod` | nvarchar | 10 | Current period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |
| `MainCurncy` | [`OCRN`](01-finans.md#ocrn) | MainCurncy = CurrCode |
| `SysCurrncy` | [`OCRN`](01-finans.md#ocrn) | SysCurrncy = CurrCode |
| `DfltWhs` | [`OWHS`](05-stok.md#owhs) | DfltWhs = WhsCode |

## ADM1

Company settings extension: structured address data

**Primary key:** `Code *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Record code |
| `Street` | nvarchar | 100 | Street |
| `Block` | nvarchar | 100 | Block (neighborhood) |
| `Building` | nvarchar | 100 | Building |
| `City` | nvarchar | 100 | City |
| `ZipCode` | nvarchar | 20 | Postal code |
| `County` | nvarchar | 100 | County |
| `State` | nvarchar | 3 | State or province code |
| `Country` | nvarchar | 3 | Country code |
| `IntrntAdrs` | nvarchar | 50 | Internet address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |

## CINF

Version and localization of the company database

> Has a single row. It shows the country localization with which the company was created.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Version` | int |  | Database version |
| `CompnyName` | nvarchar | 100 | Company name |
| `LawsSet` | nvarchar | 3 | Localization (country) code |
| `EnblVatGrp` | char | 1 | Tax system (whether tax groups are used) |
| `EnblExpns` | char | 1 | Freight management enabled? |
| `EnblRsvINV` | char | 1 | Reserve invoice enabled? |

## OBPL

Branches (places of business)

> If multiple branches are enabled, `BPLId` in documents links here.

**Primary key:** `BPLId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `BPLName` | nvarchar | 100 | Branch name |
| `BPLFrName` | nvarchar | 100 | Branch name in the foreign language |
| `VATRegNum` | nvarchar | 12 | Tax number of the branch |
| `TaxIdNum` | nvarchar | 32 | Tax registration number of the branch |
| `MainBPL` | char | 1 | Main branch? |
| `Disabled` | char | 1 | Disabled? (Y: Yes, N: No) |
| `DflCust` | nvarchar | 15 | Default customer |
| `DflVendor` | nvarchar | 15 | Default vendor |
| `DflWhs` | nvarchar | 8 | Default warehouse |
| `Address` | nvarchar | 254 | Address |
| `Street` | nvarchar | 100 | Street |
| `City` | nvarchar | 100 | City |
| `County` | nvarchar | 100 | County |
| `Country` | nvarchar | 3 | Country code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DflCust` | [`OCRD`](02-is-ortaklari.md#ocrd) | DflCust = CardCode |
| `DflVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | DflVendor = CardCode |
| `DflWhs` | [`OWHS`](05-stok.md#owhs) | DflWhs = WhsCode |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |

## OUSR

Program users

> Password fields were left out of this guide. Use only `USER_CODE` and `U_NAME` in reports.

**Primary key:** `USERID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `USERID` | smallint |  | Internal number of the user |
| `USER_CODE` | nvarchar | 25 | User code (typed at login) |
| `U_NAME` | nvarchar | 155 | User name |
| `SUPERUSER` | char | 1 | Superuser? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `GROUPS` | smallint |  | User status (0: Normal, 99: Deleted) |
| `E_Mail` | nvarchar | 100 | Email |
| `PortNum` | nvarchar | 50 | Mobile phone |
| `Department` | smallint |  | Department |
| `Branch` | smallint |  | User branch |
| `DfltsGroup` | nvarchar | 8 | Default values group |
| `DISCOUNT` | numeric | 19,6 | Maximum discount the user can give (%) |
| `CashLimit` | char | 1 | Cash amount limited? |
| `MaxCashSum` | numeric | 19,6 | Maximum cash amount |
| `Language` | int |  | Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Department` | [`OUDP`](15-insan-kaynaklari.md#oudp) | Department = Code |
| `Branch` | [`OUBR`](15-insan-kaynaklari.md#oubr) | Branch = Code |
| `DfltsGroup` | [`OUDG`](#oudg) | DfltsGroup = Code |
| `Language` | [`OLNG`](#olng) | Language = Code |

## USR3

User authorizations

**Primary key:** `UserLink, PermId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserLink` | smallint |  | Internal number of the user |
| `PermId` | nvarchar | 20 | Permission code |
| `Permission` | char | 1 | Permission level (F: Full, R: Read only, N: None) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserLink` | [`OUSR`](#ousr) | UserLink = USERID |
| `PermId` | [`OUPT`](#oupt) | PermId = AbsId |

## USR5

User login records

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserCode` | nvarchar | 25 | User code |
| `Action` | char | 1 | Action performed (such as login or logout) |
| `ActionBy` | nvarchar | 25 | User who performed the action |
| `Date` | datetime |  | Date |
| `Time` | int |  | Time |
| `ClientIP` | nvarchar | 200 | IP address of the computer |
| `ClientName` | nvarchar | 32 | Computer name |
| `ProcName` | nvarchar | 80 | Program used to log in |
| `ReasonDesc` | nvarchar | 250 | Reason description |
| `LogoutTime` | int |  | Logout time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserCode` | [`OUSR`](#ousr) | UserCode = USER_CODE |

## USR6

Branches the user can work in

**Primary key:** `UserCode, BPLId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserCode` | nvarchar | 25 | User code |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserCode` | [`OUSR`](#ousr) | UserCode = USER_CODE |
| `BPLId` | [`OBPL`](#obpl) | BPLId = BPLId |

## USR7

Authorization groups of the user

**Primary key:** `UserId, GroupId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserId` | smallint |  | Internal number of the user |
| `GroupId` | smallint |  | Authorization group number |
| `StartDate` | datetime |  | Start date |
| `DueDate` | datetime |  | End date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserId` | [`OUSR`](#ousr) | UserId = USERID |
| `GroupId` | [`OUGR`](#ougr) | GroupId = GroupId |

## OUGR

Authorization groups

**Primary key:** `GroupId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupId` | smallint |  | Group number |
| `GroupName` | nvarchar | 155 | Group name |
| `GroupDec` | nvarchar | 155 | Group description |
| `GroupType` | char | 1 | Group type |
| `StartDate` | datetime |  | Start date |
| `DueDate` | datetime |  | End date |

## OUPT

Authorization tree: names of the permissions

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | nvarchar | 20 | Permission code |
| `Name` | nvarchar | 64 | Permission name |
| `FathId` | nvarchar | 20 | Parent permission code |
| `Levels` | smallint |  | Level in the tree |
| `VisOrder` | smallint |  | Order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FathId` | [`OUPT`](#oupt) | FathId = AbsId |

## OUDG

User default groups

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Group code |
| `Name` | nvarchar | 20 | Group name |
| `Warehouse` | nvarchar | 8 | Default warehouse |
| `SalePerson` | int |  | Default sales employee |
| `CashAcct` | nvarchar | 15 | Default cash account |
| `CheckAcct` | nvarchar | 15 | Default check account |
| `DflTaxCode` | nvarchar | 8 | Default tax code |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `Language` | int |  | Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | Warehouse = WhsCode |
| `SalePerson` | [`OSLP`](02-is-ortaklari.md#oslp) | SalePerson = SlpCode |
| `CashAcct` | [`OACT`](01-finans.md#oact) | CashAcct = AcctCode |
| `BPLId` | [`OBPL`](#obpl) | BPLId = BPLId |

## ONNM

Document numbering header

**Primary key:** `ObjectCode, DocSubType`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ObjectCode` | nvarchar | 20 | Object type of the document |
| `DocSubType` | nvarchar | 2 | Document subtype |
| `DfltSeries` | int |  | Default series |
| `AutoKey` | int |  | Next internal number |
| `DocAlias` | nvarchar | 20 | Alias of the document |

## NNM1

Numbering series

> The document number (`DocNum`) is unique only together with the series.

**Primary key:** `Series *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Series` | int |  | Serial number |
| `ObjectCode` | nvarchar | 20 | Object type of the document |
| `DocSubType` | nvarchar | 2 | Document subtype |
| `SeriesName` | nvarchar | 8 | Series name |
| `InitialNum` | int |  | First number |
| `NextNumber` | int |  | Next number |
| `LastNum` | int |  | Last number |
| `BeginStr` | nvarchar | 20 | Prefix of the number |
| `EndStr` | nvarchar | 20 | Suffix of the number |
| `NumSize` | int |  | Number length |
| `Indicator` | nvarchar | 10 | Period indicator |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `IsManual` | char | 1 | Manual numbering series? |
| `IsForCncl` | char | 1 | Cancellation document series? |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `Remark` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Indicator` | [`OPID`](01-finans.md#opid) | Indicator = Indicator |
| `BPLId` | [`OBPL`](#obpl) | BPLId = BPLId |

## NNM2

Default series per user

**Primary key:** `ObjectCode, DocSubType, UserSign *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ObjectCode` | nvarchar | 20 | Object type of the document |
| `DocSubType` | nvarchar | 2 | Document subtype |
| `UserSign` | smallint |  | Internal number of the user |
| `Series` | int |  | Default series |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserSign` | [`OUSR`](#ousr) | UserSign = USERID |
| `Series` | [`NNM1`](#nnm1) | Series = Series |

## CUFD

User-defined fields (UDF)

> The field name in the database is `U_` followed by `AliasID`. If `AliasID` is `Plaka`, the field is `U_Plaka`.

> For user-defined tables, `TableID` starts with `@`.

**Primary key:** `TableID, FieldID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableID` | nvarchar | 21 | Table to which the field was added |
| `FieldID` | smallint |  | Number of the field or area |
| `AliasID` | nvarchar | 50 | Field name (without the leading `U_`) |
| `Descr` | nvarchar | 80 | Remarks or description |
| `TypeID` | char | 1 | Field type (A: Text, N: Integer, B: Amount, quantity or rate, D: Date or time, M: Long text) |
| `EditType` | char | 1 | Subtype (such as S: Amount, P: Price, Q: Quantity, R: Exchange rate, %: Percentage, M: Measurement, T: Time) * |
| `SizeID` | smallint |  | Length in the database |
| `EditSize` | smallint |  | Length on screen |
| `Dflt` | nvarchar | 254 | Default value |
| `NotNull` | char | 1 | Mandatory? (Y: Yes, N: No) |
| `RTable` | nvarchar | 21 | Linked user-defined table |
| `RelUDO` | nvarchar | 20 | Linked user-defined object |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RTable` | [`OUTB`](#outb) | RTable = TableName |
| `RelUDO` | [`OUDO`](#oudo) | RelUDO = Code |

## UFD1

Valid values of the user-defined fields

**Primary key:** `TableID, FieldID, IndexID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableID` | nvarchar | 21 | Table to which the field was added |
| `FieldID` | smallint |  | Number of the field or area |
| `IndexID` | smallint |  | Order of the option |
| `FldValue` | nvarchar | 254 | Stored value |
| `Descr` | nvarchar | 254 | Description shown on screen |
| `FldDate` | datetime |  | Date value |

## OUTB

User-defined tables (UDT)

> The table name in the database starts with `@`: if `TableName` is `ARACLAR`, the table is written as `[@ARACLAR]` (SQL Server) or `"@ARACLAR"` (HANA).

**Primary key:** `TableName`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableName` | nvarchar | 20 | Table name (without the leading `@`) |
| `Descr` | nvarchar | 30 | Remarks or description |
| `TblNum` | int |  | Table number |
| `ObjectType` | nvarchar | 20 | Table type (0: No object, 1: Master data, 2: Master data rows, 3: Document, 4: Document rows, 5: No object with auto increment) * |
| `UsedInObj` | nvarchar | 20 | Object in which it is used |
| `LogTable` | nvarchar | 20 | Change log table |
| `Archivable` | char | 1 | Can be archived? |

## OUDO

User-defined objects (UDO)

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Object code |
| `Name` | nvarchar | 100 | Object name |
| `TableName` | nvarchar | 19 | Header table |
| `LogTable` | nvarchar | 20 | Change log table |
| `TYPE` | char | 1 | Object type (1: Master data, 3: Document) |
| `MngSeries` | char | 1 | Uses numbering series? (Y: Yes, N: No) |
| `CanDelete` | char | 1 | Can be deleted? (Y: Yes, N: No) |
| `CanCancel` | char | 1 | Can be canceled? (Y: Yes, N: No) |
| `CanClose` | char | 1 | Can be closed? (Y: Yes, N: No) |
| `CanFind` | char | 1 | Can be searched? (Y: Yes, N: No) |
| `CanLog` | char | 1 | Change log kept? (Y: Yes, N: No) |
| `CanApprove` | char | 1 | Can be subject to approval? (Y: Yes, N: No) |
| `MenuItem` | char | 1 | Show in the menu? |
| `MenuCapt` | nvarchar | 254 | Menu name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TableName` | [`OUTB`](#outb) | TableName = TableName |

## UDO1

Child tables of the user-defined object

**Primary key:** `Code, SonNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Object code |
| `SonNum` | int |  | Order of the child table |
| `TableName` | nvarchar | 19 | Child table name |
| `LogName` | nvarchar | 20 | Change log table |
| `SonName` | nvarchar | 100 | Object name of the child table |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OUDO`](#oudo) | Code = Code |
| `TableName` | [`OUTB`](#outb) | TableName = TableName |

## UDO2

Search fields of the user-defined object

**Primary key:** `Code, ColumnNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Object code |
| `ColumnNum` | int |  | Field order |
| `ColAlias` | nvarchar | 52 | Name of the field or area |
| `ColumnDesc` | nvarchar | 80 | Field description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OUDO`](#oudo) | Code = Code |

## UDO3

Form fields of the user-defined object

**Primary key:** `Code, ColumnNum, SonNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Object code |
| `ColumnNum` | int |  | Field order |
| `SonNum` | int |  | Order of the child table |
| `ColAlias` | nvarchar | 52 | Name of the field or area |
| `ColDesc` | nvarchar | 80 | Field description |
| `ColEdit` | char | 1 | Editable? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OUDO`](#oudo) | Code = Code |

## OALT

Alert definitions

> Alerts based on a query are linked to `OUQR` by `QueryId`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Alert definition number |
| `Name` | nvarchar | 254 | Alert name |
| `Type` | char | 1 | Alert type |
| `Priority` | char | 1 | Priority |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `QueryId` | int |  | Query of the alert |
| `QCategory` | int |  | Query category |
| `FrqncyType` | char | 1 | Frequency unit |
| `FrqncyIntr` | int |  | Frequency |
| `ExecTime` | int |  | Run time |
| `LastDate` | datetime |  | Date of the last run |
| `NextDate` | datetime |  | Date of the next run |
| `NextTime` | smallint |  | Time of the next run |
| `History` | char | 1 | Keep the history? |
| `UserText` | ntext |  | Message text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QueryId` | [`OUQR`](#ouqr) | QueryId = IntrnalKey |

## OALR

Internal messages and alerts sent

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Message number |
| `Type` | char | 1 | Message type |
| `TCode` | int |  | Alert definition number |
| `Priority` | char | 1 | Priority |
| `Subject` | nvarchar | 254 | Subject |
| `UserText` | ntext |  | Message text |
| `UserSign` | smallint |  | Internal number of the sending user |
| `AtcEntry` | int |  | Record number of the attachments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TCode` | [`OALT`](#oalt) | TCode = Code |
| `UserSign` | [`OUSR`](#ousr) | UserSign = USERID |
| `AtcEntry` | [`OATC`](#oatc) | AtcEntry = AbsEntry |

## OAIB

Inbox of the users

**Primary key:** `AlertCode, UserSign`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AlertCode` | int |  | Message number |
| `UserSign` | smallint |  | Internal number of the receiving user |
| `RecDate` | datetime |  | Date received |
| `RecTime` | smallint |  | Time received |
| `WasRead` | char | 1 | Read? (Y: Yes, N: No) |
| `Opened` | char | 1 | Opened? |
| `Deleted` | char | 1 | Deleted? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AlertCode` | [`OALR`](#oalr) | AlertCode = Code |
| `UserSign` | [`OUSR`](#ousr) | UserSign = USERID |

## OAOB

Outbox of the users

**Primary key:** `AlertCode, UserSign`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AlertCode` | int |  | Message number |
| `UserSign` | smallint |  | Internal number of the sending user |
| `SendDate` | datetime |  | Date sent |
| `SendTime` | smallint |  | Time sent |
| `WasSent` | char | 1 | Sent? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AlertCode` | [`OALR`](#oalr) | AlertCode = Code |
| `UserSign` | [`OUSR`](#ousr) | UserSign = USERID |

## OWDD

Documents pending approval or approved

> If the document has not been created yet, `DocEntry` points to the draft (`ODRF`). Check the `IsDraft` field.

**Primary key:** `WddCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WddCode` | int |  | Approval record number |
| `WtmCode` | int |  | Approval template |
| `ObjType` | nvarchar | 20 | Object type of the document under approval |
| `DocEntry` | int |  | Internal number of the document or draft |
| `DraftEntry` | int |  | Internal number of the draft |
| `IsDraft` | char | 1 | Draft? (Y: Yes, N: No) |
| `Status` | char | 1 | Status (W: Pending, Y: Approved, N: Rejected, P: Document generated, A: Generated by the approver, C: Canceled) |
| `ProcesStat` | char | 1 | Status of the approval process |
| `CurrStep` | int |  | Current approval stage |
| `OwnerID` | int |  | User who prepared the document |
| `DocDate` | datetime |  | Posting date |
| `MaxReqr` | smallint |  | Number of approvals required |
| `MaxRejReqr` | smallint |  | Number of rejections required to reject |
| `Remarks` | nvarchar | 254 | Remarks or description |
| `CreateDate` | datetime |  | Creation date |
| `CreateTime` | smallint |  | Creation time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | WtmCode = WtmCode |
| `DraftEntry` | [`ODRF`](18-taslak.md#odrf) | DraftEntry = DocEntry |
| `CurrStep` | [`OWST`](#owst) | CurrStep = WstCode |
| `OwnerID` | [`OUSR`](#ousr) | OwnerID = USERID |

## WDD1

Approvers of the approval record and their decisions

**Primary key:** `WddCode, StepCode, UserID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WddCode` | int |  | Approval record number |
| `StepCode` | int |  | Approval stage |
| `UserID` | int |  | Approving user |
| `Status` | char | 1 | Decision (W: Pending, Y: Approved, N: Rejected) |
| `Remarks` | nvarchar | 254 | Remarks or description |
| `CreateDate` | datetime |  | Date on which the request arrived |
| `UpdateDate` | datetime |  | Decision date |
| `SortId` | smallint |  | Order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WddCode` | [`OWDD`](#owdd) | WddCode = WddCode |
| `StepCode` | [`OWST`](#owst) | StepCode = WstCode |
| `UserID` | [`OUSR`](#ousr) | UserID = USERID |

## WDD2

Conditions that triggered the approval record

**Primary key:** `WddCode, CondId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WddCode` | int |  | Approval record number |
| `CondId` | int |  | Condition number |
| `opCode` | smallint |  | Comparison operator |
| `opValue` | nvarchar | 40 | Compared value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WddCode` | [`OWDD`](#owdd) | WddCode = WddCode |

## OWTM

Approval templates

**Primary key:** `WtmCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WtmCode` | int |  | Template number |
| `Name` | nvarchar | 20 | Template name |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Conds` | char | 1 | Depends on conditions? |
| `AppOnUpd` | char | 1 | Apply to updates as well? |

## WTM1

Users to whom the approval template applies

**Primary key:** `WtmCode, UserID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WtmCode` | int |  | Template number |
| `UserID` | int |  | User who prepared the document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | WtmCode = WtmCode |
| `UserID` | [`OUSR`](#ousr) | UserID = USERID |

## WTM2

Stages of the approval template

**Primary key:** `WtmCode, WstCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WtmCode` | int |  | Template number |
| `WstCode` | int |  | Approval stage |
| `SortId` | smallint |  | Order |
| `Remarks` | nvarchar | 100 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | WtmCode = WtmCode |
| `WstCode` | [`OWST`](#owst) | WstCode = WstCode |

## WTM3

Document types to which the approval template applies

**Primary key:** `WtmCode, TransType *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WtmCode` | int |  | Template number |
| `TransType` | nvarchar | 20 | Object type of the document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | WtmCode = WtmCode |

## WTM4

Conditions of the approval template

**Primary key:** `WtmCode, CondId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WtmCode` | int |  | Template number |
| `CondId` | int |  | Condition number |
| `opCode` | smallint |  | Comparison operator |
| `opValue` | nvarchar | 90 | Compared value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | WtmCode = WtmCode |

## WTM5

Queries that trigger the approval template

**Primary key:** `WtmCode, QueryId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WtmCode` | int |  | Template number |
| `QueryId` | int |  | Query number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WtmCode` | [`OWTM`](#owtm) | WtmCode = WtmCode |
| `QueryId` | [`OUQR`](#ouqr) | QueryId = IntrnalKey |

## OWST

Approval stages

**Primary key:** `WstCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WstCode` | int |  | Stage number |
| `Name` | nvarchar | 20 | Stage name |
| `Remarks` | nvarchar | 100 | Remarks or description |
| `MaxReqr` | smallint |  | Number of approvals required |
| `MaxRejReqr` | smallint |  | Number of rejections required to reject |

## WST1

Approvers in the approval stage

**Primary key:** `WstCode, UserID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WstCode` | int |  | Stage number |
| `UserID` | int |  | Approving user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WstCode` | [`OWST`](#owst) | WstCode = WstCode |
| `UserID` | [`OUSR`](#ousr) | UserID = USERID |

## OUQR

Saved user queries

**Primary key:** `IntrnalKey, QCategory`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IntrnalKey` | int |  | Query number |
| `QCategory` | int |  | Category number |
| `QName` | nvarchar | 100 | Query name |
| `QString` | ntext |  | Text of the query |
| `QType` | char | 1 | Query type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QCategory` | [`OQCN`](#oqcn) | QCategory = CategoryId |

## OQCN

Query categories

**Primary key:** `CategoryId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CategoryId` | int |  | Category number |
| `CatName` | nvarchar | 50 | Category name |
| `PermMask` | nvarchar | 20 | Authorization groups that can use it |

## CSHS

Formatted searches: queries attached to a form field

**Primary key:** `IndexID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Form number |
| `ItemID` | nvarchar | 52 | Item on the form |
| `ColID` | nvarchar | 20 | Column |
| `ActionT` | smallint |  | Type of the search |
| `QueryId` | int |  | Linked query |
| `IndexID` | int |  | Record order |
| `Refresh` | char | 1 | Refresh automatically? |
| `FrceRfrsh` | char | 1 | Refresh every time? |
| `FieldID` | nvarchar | 60 | Field that triggers the refresh |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QueryId` | [`OUQR`](#ouqr) | QueryId = IntrnalKey |

## RDOC

Print layouts (PLD and Crystal Reports)

**Primary key:** `DocCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocCode` | nvarchar | 8 | Layout code |
| `DocName` | nvarchar | 120 | Layout name |
| `TypeCode` | nvarchar | 4 | Document type code |
| `Author` | nvarchar | 155 | Author |
| `Language` | int |  | Language |
| `Notes` | nvarchar | 254 | Notes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TypeCode` | [`RTYP`](#rtyp) | TypeCode = CODE |

## RTYP

Document types of the print layouts

**Primary key:** `CODE`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CODE` | nvarchar | 4 | Type code |
| `NAME` | nvarchar | 250 | Type name |
| `DEFLT_REP` | nvarchar | 8 | Default layout |
| `ADD_NAME` | nvarchar | 250 | Add-on name |
| `IS_SYS` | char | 1 | System type? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DEFLT_REP` | [`RDOC`](#rdoc) | DEFLT_REP = DocCode |

## OATC

Attachment record header

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Attachment record number; `AtcEntry` in documents links here |

## ATC1

Attachments

**Primary key:** `AbsEntry, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Attachment record number |
| `Line` | int |  | Line number |
| `FileName` | nvarchar | 254 | File name (without extension) |
| `FileExt` | nvarchar | 8 | File extension |
| `srcPath` | ntext |  | Source folder |
| `trgtPath` | ntext |  | Target folder |
| `Date` | datetime |  | Date added |
| `UsrID` | int |  | User who added it |
| `FreeText` | nvarchar | 100 | Free text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OATC`](#oatc) | AbsEntry = AbsEntry |
| `UsrID` | [`OUSR`](#ousr) | UsrID = USERID |

## OEML

Log of emails sent

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `ObjType` | nvarchar | 20 | Object type code |
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `EMailAddr` | nvarchar | 100 | Email address |
| `Subject` | nvarchar | 254 | Subject |
| `SendDate` | datetime |  | Date sent |
| `SendTime` | smallint |  | Time sent |
| `USERID` | smallint |  | Sending user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `USERID` | [`OUSR`](#ousr) | USERID = USERID |

## ORCP

Recurring transaction templates (such as subscription invoices)

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | nvarchar | 8 | Template code |
| `Dscription` | nvarchar | 50 | Remarks or description |
| `DocObjType` | nvarchar | 20 | Object type of the linked document |
| `DraftEntry` | int |  | Internal number of the draft to be copied |
| `Frequency` | char | 1 | Frequency |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `IsRemoved` | char | 1 | Removed? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DraftEntry` | [`ODRF`](18-taslak.md#odrf) | DraftEntry = DocEntry |

## ORCL

Scheduled dates of the recurring transactions

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `RcpEntry` | int |  | Internal number of the template |
| `PlanDate` | datetime |  | Planned date |
| `Status` | char | 1 | Status |
| `DocObjType` | nvarchar | 20 | Object type of the linked document |
| `DocEntry` | int |  | Internal number of the document created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `RcpEntry` | [`ORCP`](#orcp) | RcpEntry = AbsEntry |

## OMLT

Multi-language field translations header

**Primary key:** `TranEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TranEntry` | int |  | Translation record number |
| `TableName` | nvarchar | 20 | Translated table |
| `FieldAlias` | nvarchar | 50 | Translated field |
| `PK` | nvarchar | 254 | Key of the translated record |

## MLT1

Multi-language field translations

**Primary key:** `TranEntry, LangCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TranEntry` | int |  | Translation record number |
| `LangCode` | int |  | Language |
| `Trans` | ntext |  | Translation text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TranEntry` | [`OMLT`](#omlt) | TranEntry = TranEntry |
| `LangCode` | [`OLNG`](#olng) | LangCode = Code |

## OLNG

Languages

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Language number |
| `ShortName` | nvarchar | 3 | Short name |
| `Name` | nvarchar | 30 | Language name |
| `SysLang` | int |  | Linked system language |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OECM

Electronic document communication types

> The types in use depend on the country localization.

**Primary key:** `Code *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Communication type |
| `Descr` | nvarchar | 200 | Remarks or description |
| `IsActive` | char | 1 | Active? (Y: Yes, N: No) |

## ECM2

Electronic document transmission records

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | nvarchar | 8 | Communication type |
| `SrcObjType` | nvarchar | 20 | Object type of the source document |
| `SrcObjAbs` | int |  | Internal number of the base document |
| `ActType` | char | 1 | Transaction type |
| `ActDesc` | nvarchar | 100 | Action description |
| `ActStatus` | char | 1 | Action status |
| `ActMessage` | nvarchar | 254 | Action message |
| `ReportID` | nvarchar | 50 | Report or document ID |
| `GUID` | nvarchar | 100 | Unique ID |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateDate` | datetime |  | Date of the last change |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OECM`](#oecm) | Code = Code |
| `BPLId` | [`OBPL`](#obpl) | BPLId = BPLId |

## OAAR

Approver substitutes: who approves during an absence

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `AuthrID` | int |  | Original approver |
| `SubsttID` | int |  | Substitute approver |
| `FromDate` | datetime |  | Start date |
| `ToDate` | datetime |  | End date |
| `WtmCode` | int |  | Approval template |
| `Active` | char |  | Active? (Y: Yes, N: No) |
| `Applied` | char |  | Applied? |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AuthrID` | [`OUSR`](#ousr) | AuthrID = USERID |
| `SubsttID` | [`OUSR`](#ousr) | SubsttID = USERID |
| `WtmCode` | [`OWTM`](#owtm) | WtmCode = WtmCode |

## ALT1

Users to whom the alert is sent

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Alert definition number |
| `UserSign` | smallint |  | Internal number of the user |
| `SendIntrnl` | char | 1 | Send within the program? |
| `SendEMail` | char | 1 | Send an email? |
| `SendSMS` | char | 1 | Send an SMS? |
| `SendFax` | char | 1 | Send a fax? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OALT`](#oalt) | Code = Code |
| `UserSign` | [`OUSR`](#ousr) | UserSign = USERID |

## ALT2

User groups to whom the alert is sent

**Primary key:** `Code, GroupId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Alert definition number |
| `GroupId` | smallint |  | User group number |
| `SendIntrnl` | char | 1 | Send within the program? |
| `SendEMail` | char | 1 | Send an email? |
| `SendSMS` | char | 1 | Send an SMS? |
| `SendFax` | char | 1 | Send a fax? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OALT`](#oalt) | Code = Code |
| `GroupId` | [`OUGR`](#ougr) | GroupId = GroupId |

## ALR1

Emails and SMS messages in the sending queue

**Primary key:** `Code, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Message number |
| `LineId` | int |  | Line number |
| `NameFrom` | nvarchar | 155 | Sender name |
| `AddrFrom` | nvarchar | 100 | Reply address |
| `NameTo` | nvarchar | 155 | Recipient name |
| `Address` | nvarchar | 100 | Recipient address |
| `IsSMS` | char | 1 | SMS? |
| `Status` | char | 1 | Sending status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OALR`](#oalr) | Code = Code |

## ALR2

Column headings of the alert result

**Primary key:** `Code, Location *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Message number |
| `Location` | int |  | Column order |
| `ColName` | nvarchar | 30 | Column heading |
| `Link` | char | 1 | Link to the record? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OALR`](#oalr) | Code = Code |

## ALR3

Cell values of the alert result

**Primary key:** `Code, Location, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Message number |
| `Location` | int |  | Column order |
| `Line` | int |  | Line order |
| `Value` | nvarchar | 254 | Cell value |
| `ObjType` | nvarchar | 20 | Object type of the linked record |
| `KeyStr` | nvarchar | 254 | Key of the linked record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OALR`](#oalr) | Code = Code |

## AOB1

Recipients of the sent message and its delivery status

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AlertCode` | int |  | Message number |
| `ObjType` | nvarchar | 20 | Object type of the recipient |
| `ObjCode` | nvarchar | 50 | Code of the recipient |
| `ObjName` | nvarchar | 155 | Name of the recipient |
| `SendIntrnl` | char | 1 | Sent within the program? |
| `Confirmed1` | char | 1 | Internal message delivered? |
| `SendEMail` | char | 1 | Email sent? |
| `E_Mail` | nvarchar | 100 | Email |
| `Confirmed2` | char | 1 | Email delivered? |
| `SendSMS` | char | 1 | SMS sent? |
| `PortNum` | nvarchar | 50 | Mobile phone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AlertCode` | [`OALR`](#oalr) | AlertCode = Code |

## OMLS

Distribution lists

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | List code |
| `Name` | nvarchar | 30 | List name |

## MLS1

Recipients of the distribution list

**Primary key:** `Code, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | List code |
| `LineNum` | int |  | Line number |
| `ObjType` | nvarchar | 20 | Object type of the recipient |
| `ObjCode` | nvarchar | 50 | Code of the recipient |
| `ObjName` | nvarchar | 155 | Name of the recipient |
| `E_Mail` | nvarchar | 100 | Email |
| `PortNum` | nvarchar | 50 | Mobile phone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OMLS`](#omls) | Code = Code |

## UGR1

Authorizations of the authorization group

**Primary key:** `GroupLink, PermId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupLink` | smallint |  | Authorization group number |
| `PermId` | nvarchar | 20 | Permission code |
| `Permission` | char | 1 | Permission level (F: Full, R: Read only, N: None) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GroupLink` | [`OUGR`](#ougr) | GroupLink = GroupId |
| `PermId` | [`OUPT`](#oupt) | PermId = AbsId |

## OPPA

Password rules and security level

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `SecLevel` | nvarchar | 20 | Security level |
| `PwdExp` | int |  | Password validity period (days) |
| `PwdMinLen` | int |  | Minimum length |
| `MinUppers` | int |  | Minimum number of uppercase letters |
| `MinLowCase` | int |  | Minimum number of lowercase letters |
| `MinDigits` | int |  | Minimum number of digits |
| `MinNonAlph` | int |  | Minimum number of special characters |
| `NumPrevPwd` | int |  | Number of previous passwords that cannot be reused |
| `NumAuthLoc` | int |  | Number of attempts before the account is locked |

## OUAL

User action log: which record was opened and when

**Primary key:** `Id *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | int |  | Record number |
| `UserId` | smallint |  | Internal number of the user |
| `ActionDate` | datetime |  | Transaction date |
| `ActionTime` | int |  | Action time |
| `ActionType` | char | 1 | Transaction type |
| `ObjectId` | int |  | Object type of the record |
| `ObjectKey` | nvarchar | 64 | Key of the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserId` | [`OUSR`](#ousr) | UserId = USERID |

## OSUL

Login records of the support user

**Primary key:** `ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | int |  | Record number |
| `RealName` | nvarchar | 100 | Name of the person logging in |
| `LogReason` | nvarchar | 100 | Reason for the login |
| `LogDetail` | ntext |  | Login details |
| `Machine` | nvarchar | 100 | Computer name |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `StartTime` | int |  | Start time |
| `EndTime` | int |  | End time |

## UDG1

Document printing settings of the user defaults

**Primary key:** `Code, ObjType *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Default values group |
| `ObjType` | nvarchar | 20 | Object type of the document |
| `Copies` | smallint |  | Number of copies |
| `PrintOnAdd` | char | 1 | Print when added? |
| `ExprtOnAdd` | char | 1 | Export when added? |
| `EmailOnAdd` | char | 1 | Send an email when added? |
| `PDFOnAdd` | char | 1 | Create a PDF when added? |
| `Remark` | ntext |  | Permanent remark |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OUDG`](#oudg) | Code = Code |

## UDG2

Credit card accounts of the user defaults

**Primary key:** `Code, CreditCard *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Default values group |
| `CreditCard` | smallint |  | Credit card type |
| `AcctCode` | nvarchar | 15 | Credit card account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OUDG`](#oudg) | Code = Code |
| `CreditCard` | [`OCRC`](08-banka.md#ocrc) | CreditCard = CreditCard |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |

## NNM4

Electronic document series

**Primary key:** `ESeries *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ESeries` | smallint |  | Electronic series number |
| `Series` | int |  | Linked numbering series |
| `SeriesName` | nvarchar | 8 | Series name |
| `InitialNum` | nvarchar | 20 | First number |
| `NextNumber` | nvarchar | 20 | Next number |
| `LastNum` | nvarchar | 20 | Last number |
| `Prefix` | nvarchar | 10 | Prefix |
| `ApprovYear` | int |  | Approval year |
| `ApprovNum` | int |  | Approval number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](#nnm1) | Series = Series |

## NNM5

Numbers deleted (freed) from the numbering series

> Used to investigate document numbers skipped in a series.

**Primary key:** `ObjectCode, Series, DocSubType, Number *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ObjectCode` | nvarchar | 20 | Object type of the document |
| `Series` | int |  | Numbering series |
| `DocSubType` | nvarchar | 2 | Document subtype |
| `Number` | int |  | Freed number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](#nnm1) | Series = Series |

## CUVV

Valid value lists defined for fields (user values)

> The form field to which the list is attached is in `CSHS`.

**Primary key:** `IndexID, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IndexID` | int |  | Number of the list |
| `LineNum` | int |  | Line number |
| `Value` | nvarchar | 254 | Option value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IndexID` | [`CSHS`](#cshs) | IndexID = IndexID |

## OUKD

Indexes added to user-defined tables

**Primary key:** `TableName, KeyId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableName` | nvarchar | 20 | Table name |
| `KeyId` | smallint |  | Index number |
| `KeyName` | nvarchar | 10 | Index name |
| `UniqueKey` | char | 1 | Unique? |

## UKD1

Fields of the user-defined indexes

**Primary key:** `TableName, KeyId, SubKeyId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableName` | nvarchar | 20 | Table name |
| `KeyId` | smallint |  | Index number |
| `SubKeyId` | smallint |  | Order of the field |
| `ColAlias` | nvarchar | 18 | Name of the field or area |

## ODOW

Data ownership: which document types are checked for ownership

**Primary key:** `Object, SubObject`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Object` | nvarchar | 20 | Object type |
| `SubObject` | smallint |  | Subsection |
| `Active` | char | 1 | Checked? |
| `OwnerField` | smallint |  | Order of the owner field |
| `OwnerCtrl` | smallint |  | How ownership is determined |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

## ODOX

Data ownership exceptions: queries exempt from the ownership check

**Primary key:** `QueryId, Object, SubObject`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `QueryId` | nvarchar | 20 | Query number |
| `Object` | nvarchar | 20 | Object type |
| `SubObject` | smallint |  | Subsection |
| `OwnerShpBy` | char | 1 | Ownership method |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `QueryId` | [`OUQR`](#ouqr) | QueryId = IntrnalKey |

## ORER

Return reasons

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Reason` | nvarchar | 228 | Return reason |

## OREA

Actions to take on returns

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Action` | nvarchar | 228 | Action to be taken |

## OPDT

Predefined texts added to documents

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `TextCode` | nvarchar | 20 | Text code |
| `Text` | ntext |  | Text |

## OADP

Print settings

**Primary key:** `PrintId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrintId` | nvarchar | 4 | Setting number |
| `ObjList` | int |  | Objects to which it applies |
| `MaxLineNum` | smallint |  | Maximum number of lines per page |
| `PrnCompany` | char | 1 | Printed on letterhead? |
| `WordPath` | ntext |  | Word template folder |
| `BitmapPath` | ntext |  | Picture folder |
| `ExportCode` | char | 1 | Export code |

## ODGP

Parameter sets of the document generation wizard

> Saved settings of the wizard that creates deliveries or invoices in bulk from orders.

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `SetName` | nvarchar | 20 | Set name |
| `SetDesc` | nvarchar | 100 | Remarks or description |
| `Target` | nvarchar | 20 | Object type of the document to be created |
| `PostDate` | datetime |  | Posting date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `Series` | int |  | Numbering series |
| `CreatDraft` | char | 1 | Create as a draft? |
| `CreateDate` | datetime |  | Creation date |
| `ModifyDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](#nnm1) | Series = Series |

## OPQW

Parameter sets of the purchase quotation generation wizard

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `SetName` | nvarchar | 20 | Set name |
| `SetDesc` | nvarchar | 100 | Remarks or description |
| `ReqDate` | datetime |  | Required date |
| `ValidUntil` | datetime |  | Valid-until date |
| `CreatDraft` | char | 1 | Create as a draft? |
| `GroupBy` | char | 1 | Grouping criterion |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BPLId` | [`OBPL`](#obpl) | BPLId = BPLId |

## PQW1

Lines of the purchase quotation generation wizard

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 100 | Item or service description |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `PQTReqQty` | numeric | 19,6 | Requested quantity |
| `PQTReqDate` | datetime |  | Required date |
| `BuyUnitMsr` | nvarchar | 100 | Purchasing unit of measure name |
| `PRAbsEntry` | int |  | Internal number of the source purchase request |
| `PRLineNum` | int |  | Line number of the source request |
| `ReqName` | nvarchar | 155 | Name of the requester |
| `PQTGrpNum` | int |  | Quotation group number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPQW`](#opqw) | AbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
| `PRAbsEntry` | [`OPRQ`](04-satin-alma.md#oprq) | PRAbsEntry = DocEntry |

## OPQN

Purchase quotation groups

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Quotation group number |
| `DocDate` | datetime |  | Posting date |

## OMDC

Master data cleanup runs

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Name` | nvarchar | 100 | Run name |
| `Status` | char | 1 | Status |
| `CreateDate` | datetime |  | Creation date |
| `UpdUser` | nvarchar | 30 | User who last changed the record |

## MDC1

Records deleted or deactivated by the master data cleanup

**Primary key:** `AbsEntry, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the run |
| `LineID` | int |  | Line number |
| `ObjectType` | nvarchar | 20 | Object type of the record |
| `ObjectKey` | nvarchar | 20 | Key of the record |
| `Name` | nvarchar | 100 | Name of the record |
| `LastDate` | datetime |  | Date of the last action |
| `Action` | char | 1 | Action performed |
| `ActFailed` | char | 1 | Action failed? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OMDC`](#omdc) | AbsEntry = AbsEntry |

## ODAR

Data archiving runs

> Documents of the archived period are replaced by summary records; keep this in mind in reports on old periods.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PeriodDate` | datetime |  | End date of the archived period |
| `CreateDate` | datetime |  | Archiving date |
| `CreateTime` | smallint |  | Archiving time |
| `JEPerLen` | char | 1 | Period length of the summary journal entries |
| `JEMemo` | nvarchar | 50 | Remarks of the summary journal entry |
| `INPerLen` | char | 1 | Period length of the summary inventory records |
| `INPriceSrc` | smallint |  | Source of the inventory price |

## DAR1

Documents processed by the archiving run

**Primary key:** `ArcEntry, Line_ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ArcEntry` | int |  | Internal number of the archiving run |
| `Line_ID` | int |  | Line number |
| `DocType` | nvarchar | 20 | Object type of the document |
| `DocNum` | int |  | Document number |
| `DocAbs` | int |  | Internal number of the document |
| `RefDate` | datetime |  | Posting date |
| `Total` | numeric | 19,6 | Amount |
| `Remarks` | nvarchar | 100 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ArcEntry` | [`ODAR`](#odar) | ArcEntry = AbsEntry |

## CULG

Version upgrade records of the company database

**Primary key:** `LogId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LogId` | int |  | Record number |
| `VersFrom` | int |  | Old version |
| `VersTo` | int |  | New version |
| `UpgStart` | nvarchar | 30 | Upgrade start |
| `ErrLevel` | nvarchar | 30 | Error level |
| `ErrMessage` | nvarchar | 254 | Error message |
| `UserID` | int |  | User who ran the upgrade |

## OCLC

Change log cleanup runs

> If you cannot find old records in the history tables, check here whether they were cleaned up.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ClnpScn` | nvarchar | 100 | Run name |
| `ClnpDate` | datetime |  | Cleanup date |
| `UpTo` | datetime |  | Date up to which the records were deleted |
| `Rmrks` | nvarchar | 254 | Remarks or description |

## CLC1

Scope of the change log cleanup run

**Primary key:** `AbsEntry, ModObjKey *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the run |
| `ModObjKey` | nvarchar | 8 | Module or object key |
| `CurSize` | numeric | 19,6 | Space used (MB) |
| `Status` | int |  | Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OCLC`](#oclc) | AbsEntry = AbsEntry |

## OPFS

Definition of the personal data fields (GDPR and KVKK tools; KVKK is the Turkish data protection law)

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `TableName` | nvarchar | 20 | Table name |
| `FieldName` | nvarchar | 50 | Name of the field or area |
| `RefObjType` | nvarchar | 20 | Object type to which the data belongs |
| `Category` | char | 1 | Data category |
| `Type` | char | 1 | Data class |
| `Descr` | nvarchar | 254 | Remarks or description |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

## OGDP

Personal data management wizard runs

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `RunName` | nvarchar | 100 | Run name |
| `RunDate` | datetime |  | Run date |
| `Action` | char | 1 | Action performed (such as report or erase) |
| `Status` | char | 1 | Status |
| `BPType` | char | 1 | Business partner type |
| `EmpType` | char | 1 | Employee type |
| `PostDateTo` | datetime |  | Up to which date |

## GDP2

Natural persons processed in the personal data wizard

**Primary key:** `AbsEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the run |
| `LineNum` | smallint |  | Line number |
| `NatObjType` | nvarchar | 20 | Object type of the person |
| `NatObjKey1` | nvarchar | 20 | Key of the person |
| `Result` | int |  | Result |
| `ErrorStr` | nvarchar | 254 | Error message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OGDP`](#ogdp) | AbsEntry = AbsEntry |

## OSDL

Access log for sensitive personal data

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `UserSign` | int |  | Internal number of the accessing user |
| `AccessDate` | int |  | Access date |
| `AccessTime` | int |  | Access time |
| `AccessChnl` | char | 1 | Access channel |
| `DataSubjct` | char | 1 | Object type of the person |
| `SubjctKey` | nvarchar | 100 | Key of the person |
| `DataTable` | nvarchar | 5 | Accessed table |
| `Property` | nvarchar | 50 | Accessed property |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserSign` | [`OUSR`](#ousr) | UserSign = USERID |

## OTIZ

Time zone of the company

**Primary key:** `Id *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | int |  | Record number |
| `ChangeDate` | nvarchar | 50 | Change date |
| `TimeZone` | int |  | Time zone number |
| `ActiveDst` | char | 1 | Daylight saving time applied? |
