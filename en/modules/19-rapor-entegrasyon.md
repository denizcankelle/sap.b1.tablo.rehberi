# Reports, Queries and Integration

[← Home](../README.md) · [Türkçe](../../moduller/19-rapor-entegrasyon.md) · 37 tables

| Table | Description |
|---|---|
| [`OQWZ`](#oqwz) | Queries created with the query wizard |
| [`QWZ1`](#qwz1) | Tables of the wizard query |
| [`QWZ2`](#qwz2) | Result fields of the wizard query |
| [`QWZ3`](#qwz3) | Conditions of the wizard query |
| [`OSQR`](#osqr) | System queries shipped with the program |
| [`OSRA`](#osra) | Scheduled reports |
| [`SRA1`](#sra1) | Parameters of the scheduled report |
| [`SRA2`](#sra2) | Run results of the scheduled report |
| [`SRA3`](#sra3) | Recipients of the scheduled report |
| [`RITM`](#ritm) | Elements of the print layout (PLD) |
| [`RDC1`](#rdc1) | Versions of the print layout in other languages |
| [`RPRS`](#rprs) | Print sequences: printing several layouts together for one document |
| [`PRS1`](#prs1) | Layouts in the print sequence |
| [`OFLT`](#oflt) | Report selection criteria of the users |
| [`OKPI`](#okpi) | Key performance indicators (KPI) |
| [`OWPK`](#owpk) | Dashboard packages |
| [`ODAB`](#odab) | Dashboards |
| [`CPRF`](#cprf) | Form column settings of the users |
| [`OGFL`](#ogfl) | Grid filters of the users |
| [`GFL1`](#gfl1) | Rules of the grid filter |
| [`CUMI`](#cumi) | Items in the user menu |
| [`ORLD`](#orld) | Rules for automatic reference fields in the document flow |
| [`RLD1`](#rld1) | Source and target fields of the reference rule |
| [`CTNS`](#ctns) | Objects for which the transaction notification runs |
| [`ECM1`](#ecm1) | Settings of the electronic document communication types |
| [`ECM3`](#ecm3) | Status and error records of electronic document transmissions |
| [`ECM4`](#ecm4) | Mapping rules for incoming electronic documents |
| [`ECM5`](#ecm5) | Documents linked to the electronic transmission |
| [`EML1`](#eml1) | Documents attached to the sent email |
| [`OFRM`](#ofrm) | Electronic file formats (bank and e-document files) |
| [`OSVM`](#osvm) | External systems used for code mapping |
| [`OMPO`](#ompo) | Records whose code is mapped to an external system |
| [`MPO1`](#mpo1) | Codes of the record in external systems |
| [`OCIP`](#ocip) | Integration packages |
| [`OBSJ`](#obsj) | Scheduled jobs running in the background |
| [`BSJ1`](#bsj1) | Steps of the background job |
| [`ODMW`](#odmw) | Data transfer (export) packages |

## OQWZ

Queries created with the query wizard

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Query number |
| `Name` | nvarchar | 50 | Query name |

## QWZ1

Tables of the wizard query

**Primary key:** `Code, Numerator *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Query number |
| `Numerator` | int |  | Order of the table |
| `FileCode` | nvarchar | 20 | Table name |
| `DoJoin` | char | 1 | Join the table? |
| `JoinToTbl` | int |  | Order of the table it is joined to |
| `OuterJoin` | char | 1 | Outer join? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OQWZ`](#oqwz) | Code = Code |

## QWZ2

Result fields of the wizard query

**Primary key:** `Code, Numerator *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Query number |
| `Numerator` | int |  | Order of the field |
| `FileCode` | nvarchar | 20 | Table name |
| `FieldAlias` | nvarchar | 10 | Name of the field or area |
| `Title` | nvarchar | 30 | Heading |
| `SortOrder` | int |  | Sort level |
| `SortType` | char | 1 | Sort direction |
| `GroupBy` | char | 1 | Group by this field? |
| `AgregType` | int |  | Aggregate function |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OQWZ`](#oqwz) | Code = Code |

## QWZ3

Conditions of the wizard query

**Primary key:** `Code, Numerator *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Query number |
| `Numerator` | int |  | Order of the condition |
| `FileCode` | nvarchar | 20 | Table name |
| `FieldAlias` | nvarchar | 30 | Name of the field or area |
| `Operation` | int |  | Comparison operator |
| `CondVal` | nvarchar | 254 | Value |
| `CondEndVal` | nvarchar | 254 | End value |
| `Relatship` | int |  | Relation to the next condition (and, or) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OQWZ`](#oqwz) | Code = Code |

## OSQR

System queries shipped with the program

**Primary key:** `IntrnalKey, QCategory *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IntrnalKey` | int |  | Query number |
| `QCategory` | int |  | Category number |
| `QName` | nvarchar | 100 | Query name |
| `QString` | ntext |  | Text of the query |
| `QType` | char | 1 | Query type |

## OSRA

Scheduled reports

**Primary key:** `ActionCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActionCode` | int |  | Schedule code |
| `Title` | nvarchar | 100 | Heading |
| `ReportType` | int |  | Report type |
| `UserKey` | int |  | User who runs it |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `RunDate` | datetime |  | Next run date |
| `RunTime` | int |  | Next run time |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `RcrType` | char | 1 | Recurrence type |
| `RcrIntervl` | int |  | Recurrence interval |
| `Notes` | ntext |  | Notes |

## SRA1

Parameters of the scheduled report

**Primary key:** `ActionCode, ParamCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActionCode` | int |  | Schedule code |
| `ParamCode` | int |  | Parameter code |
| `KeyString` | nvarchar | 32 | Parameter key |
| `ValString` | ntext |  | Value (text) |
| `ValNumber` | int |  | Value (number) |
| `ValMoney` | numeric | 19,6 | Value (amount) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ActionCode` | [`OSRA`](#osra) | ActionCode = ActionCode |

## SRA2

Run results of the scheduled report

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActionCode` | int |  | Schedule code |
| `Date` | datetime |  | Work date |
| `Time` | int |  | Run time |
| `Status` | char | 1 | Status |
| `ReturnCode` | int |  | Return code |
| `ReturnStr` | nvarchar | 250 | Return message |
| `ResLog` | image |  | Run log |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ActionCode` | [`OSRA`](#osra) | ActionCode = ActionCode |

## SRA3

Recipients of the scheduled report

**Primary key:** `ActionCode, RecipCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ActionCode` | int |  | Schedule code |
| `RecipCode` | int |  | Recipient number |
| `ObjType` | nvarchar | 20 | Object type of the recipient |
| `ObjCode` | nvarchar | 50 | Code of the recipient |
| `Name` | nvarchar | 155 | Name of the recipient |
| `SendInter` | char | 1 | Send within the program? |
| `SendEmail` | char | 1 | Send an email? |
| `Email` | nvarchar | 100 | Email address |
| `AttachPDF` | char | 1 | Attach a PDF? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ActionCode` | [`OSRA`](#osra) | ActionCode = ActionCode |

## RITM

Elements of the print layout (PLD)

> Used to find out which field is printed in a layout.

**Primary key:** `DocCode, ItemId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocCode` | nvarchar | 8 | Layout code |
| `ItemId` | smallint |  | Element number |
| `Type` | smallint |  | Element type |
| `Container` | smallint |  | Parent element type |
| `VISIBLE` | char | 1 | Visible? |
| `ItemLeft` | smallint |  | Left position |
| `ItemTop` | smallint |  | Top position |
| `Width` | smallint |  | Width |
| `Height` | smallint |  | Height |
| `SupZeros` | char | 1 | Suppress zeros? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocCode` | [`RDOC`](17-yonetim.md#rdoc) | DocCode = DocCode |

## RDC1

Versions of the print layout in other languages

**Primary key:** `DocCode, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocCode` | nvarchar | 8 | Layout code |
| `LineNum` | int |  | Line number |
| `LangCode` | int |  | Language |
| `DocName` | nvarchar | 64 | Layout name |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocCode` | [`RDOC`](17-yonetim.md#rdoc) | DocCode = DocCode |
| `LangCode` | [`OLNG`](17-yonetim.md#olng) | LangCode = Code |

## RPRS

Print sequences: printing several layouts together for one document

**Primary key:** `SeqID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SeqID` | int |  | Sequence definition number |
| `SeqName` | nvarchar | 254 | Sequence definition name |
| `ObjectID` | int |  | Object type of the document |
| `SubDocType` | smallint |  | Document subtype |
| `LineNum` | smallint |  | Order on screen |

## PRS1

Layouts in the print sequence

**Primary key:** `SeqID, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SeqID` | int |  | Sequence definition number |
| `LineNum` | smallint |  | Line number |
| `LaytCode` | nvarchar | 8 | Layout code |
| `NumCopy` | smallint |  | Number of copies |
| `Printer` | nvarchar | 100 | Printer |
| `UsrQuery` | int |  | Query that determines the print condition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `SeqID` | [`RPRS`](#rprs) | SeqID = SeqID |
| `LaytCode` | [`RDOC`](17-yonetim.md#rdoc) | LaytCode = DocCode |

## OFLT

Report selection criteria of the users

> Filters saved in the report windows. Only the main ones of its 292 fields are listed.

**Primary key:** `FormNum, UserSign, FilterName`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FormNum` | nvarchar | 20 | Number of the report form |
| `UserSign` | smallint |  | Internal number of the user |
| `FilterName` | nvarchar | 30 | Filter name |
| `CardFrom1` | nvarchar | 15 | Business partner from |
| `CardTo1` | nvarchar | 15 | Business partner to |
| `ItmFrom1` | nvarchar | 50 | Item from |
| `ItmTo1` | nvarchar | 50 | Item to |
| `ItmGroup` | smallint |  | Item group |
| `ClienGroup` | smallint |  | Customer group |
| `VendGroup` | smallint |  | Vendor group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## OKPI

Key performance indicators (KPI)

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | nvarchar | 250 | Indicator code |
| `Name` | nvarchar | 250 | Indicator name |
| `Desc` | nvarchar | 254 | Remarks or description |
| `ValueQid` | int |  | Value query |
| `GoalQid` | nvarchar | 11 | Goal query |
| `TrendQid` | int |  | Trend query |
| `GoalValue` | numeric | 19,6 | Goal value |
| `SBetter` | char | 1 | Is a smaller value better? |
| `MeasUnit` | nvarchar | 50 | Unit of measure |
| `IsSystem` | char | 1 | System indicator? |
| `Author` | nvarchar | 32 | Author |
| `CreateDate` | datetime |  | Creation date |

## OWPK

Dashboard packages

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PackagCode` | nvarchar | 32 | Package code |
| `PackagName` | nvarchar | 100 | Package name |
| `Note` | ntext |  | Remarks or description |
| `PackagType` | char | 1 | Package type |
| `SourceType` | nvarchar | 20 | Type of the query source |
| `Author` | nvarchar | 32 | Author |
| `IsSystem` | char | 1 | System package? |
| `CreateDate` | datetime |  | Creation date |

## ODAB

Dashboards

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PackEntry` | int |  | Internal number of the package |
| `DashbdCode` | nvarchar | 32 | Dashboard code |
| `DashbdName` | nvarchar | 100 | Dashboard name |
| `Status` | char | 1 | Status |
| `JobFlag` | char | 1 | Scheduled? |
| `RenewDate` | datetime |  | Date of the last refresh |
| `RenewTime` | smallint |  | Time of the last refresh |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PackEntry` | [`OWPK`](#owpk) | PackEntry = AbsEntry |

## CPRF

Form column settings of the users

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Form number |
| `ItemID` | nvarchar | 50 | Item on the form |
| `ColID` | nvarchar | 60 | Column |
| `UserSign` | smallint |  | Internal number of the user |
| `Width` | int |  | Width |
| `VisInForm` | char | 1 | Visible? |
| `EditInForm` | char | 1 | Editable? |
| `VisualIndx` | int |  | Column order |
| `TPLId` | smallint |  | Form template number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## OGFL

Grid filters of the users

**Primary key:** `FormID, GridID, UserCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Form number |
| `GridID` | nvarchar | 11 | Grid item |
| `UserCode` | smallint |  | User code |
| `DefFilter` | int |  | Default filter |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserCode` | [`OUSR`](17-yonetim.md#ousr) | UserCode = USER_CODE |

## GFL1

Rules of the grid filter

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FormID` | nvarchar | 20 | Form number |
| `GridID` | nvarchar | 11 | Grid item |
| `UserCode` | smallint |  | User code |
| `FilterID` | int |  | Filter number |
| `GridColumn` | smallint |  | Column |
| `FilterRule` | smallint |  | Rule |
| `Value` | nvarchar | 254 | Value |
| `ValueTo` | nvarchar | 254 | End value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserCode` | [`OUSR`](17-yonetim.md#ousr) | UserCode = USER_CODE |

## CUMI

Items in the user menu

**Primary key:** `UserSign, Id_ *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserSign` | smallint |  | Internal number of the user |
| `Id_` | int |  | Element number |
| `Name_` | nvarchar | 100 | Item name |
| `Type_` | char | 1 | Element type |
| `FatherId` | int |  | Parent item |
| `SortNum` | int |  | Order |
| `ObjType` | nvarchar | 20 | Object type of the record it opens |
| `Key_` | nvarchar | 50 | Key of the record it opens |
| `RepPath` | ntext |  | Report path |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## ORLD

Rules for automatic reference fields in the document flow

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ObjectCode` | nvarchar | 20 | Object type of the document |
| `DocSubType` | nvarchar | 2 | Document subtype |
| `Status` | char | 1 | Status |

## RLD1

Source and target fields of the reference rule

**Primary key:** `AbsEntry, OrderNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the rule |
| `OrderNum` | int |  | Order |
| `SourceType` | char | 1 | Source type |
| `SourceFld` | nvarchar | 50 | Source field |
| `TargetType` | char | 1 | Target type |
| `TargetFld` | nvarchar | 50 | Target field |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ORLD`](#orld) | AbsEntry = AbsEntry |

## CTNS

Objects for which the transaction notification runs

> Shows for each object whether the procedures `SBO_SP_TransactionNotification` and `SBO_SP_PostTransactionNotice` are enabled.

**Primary key:** `AbsId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Record number |
| `ObjectId` | nvarchar | 30 | Object type |
| `EnableTn` | char | 1 | Transaction notification enabled? |
| `EnablePTn` | char | 1 | Post-transaction notification enabled? |
| `EnableAsyN` | char | 1 | Asynchronous notification enabled? |

## ECM1

Settings of the electronic document communication types

**Primary key:** `Code, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 8 | Communication type |
| `LineNum` | int |  | Line number |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `ParamName` | nvarchar | 100 | Parameter name |
| `ParamValue` | ntext |  | Parameter value |
| `ParamType` | nvarchar | 2 | Parameter type |
| `ParamVisib` | char | 1 | Visible on screen? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OECM`](17-yonetim.md#oecm) | Code = Code |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## ECM3

Status and error records of electronic document transmissions

**Primary key:** `AbsEntry, LogNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the transmission |
| `LogNum` | int |  | Record number |
| `LogType` | char | 1 | Entry type |
| `LogMessage` | ntext |  | Message |
| `LogData` | ntext |  | Detail data |
| `LogOpDate` | datetime |  | Transaction date |
| `LogOpTS` | int |  | Action time |
| `ExportFmt` | int |  | File format |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ECM2`](17-yonetim.md#ecm2) | AbsEntry = AbsEntry |

## ECM4

Mapping rules for incoming electronic documents

**Primary key:** `AbsEntry, Code, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | nvarchar | 8 | Communication type |
| `LineNum` | int |  | Line number |
| `ObjType` | nvarchar | 20 | Object type of the document to be created |
| `ObjXPath` | nvarchar | 254 | XML path of the document type |
| `FieldType` | char | 1 | Type of the field or area |
| `FieldXPath` | nvarchar | 254 | XML path of the field |
| `ImportFmt` | int |  | File format |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`OECM`](17-yonetim.md#oecm) | Code = Code |

## ECM5

Documents linked to the electronic transmission

**Primary key:** `AbsEntry, LogNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the transmission |
| `LogNum` | int |  | Record number |
| `DocType` | int |  | Object type of the document |
| `DocAbs` | int |  | Internal number of the document |
| `DocNum` | int |  | Document number |
| `UUID` | nvarchar | 50 | Unique ID of the document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`ECM2`](17-yonetim.md#ecm2) | AbsEntry = AbsEntry |

## EML1

Documents attached to the sent email

**Primary key:** `AbsEntry, Line *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the email record |
| `Line` | int |  | Line number |
| `ObjectID` | int |  | Object type of the document |
| `DocEntry` | int |  | Internal number of the document |
| `DocDate` | datetime |  | Posting date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OEML`](17-yonetim.md#oeml) | AbsEntry = AbsEntry |

## OFRM

Electronic file formats (bank and e-document files)

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Name` | nvarchar | 100 | Format name |
| `FrmatType` | char | 1 | Format type |
| `Encoding` | nvarchar | 100 | Character encoding |
| `FilePath` | ntext |  | Path of the format project |
| `IsSystem` | char | 1 | System format? |
| `FrmatStats` | char | 1 | Status |
| `PaymType` | char | 1 | Payment type |

## OSVM

External systems used for code mapping

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `SysType` | char | 1 | System type |
| `SysDsc` | nvarchar | 50 | System description |

## OMPO

Records whose code is mapped to an external system

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ObjectId` | int |  | Object type of the record |
| `ObAbsEntry` | nvarchar | 100 | Internal number of the record |

## MPO1

Codes of the record in external systems

**Primary key:** `AbsEntry, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number of the mapping |
| `LineId` | int |  | Line number |
| `ThirdPID` | int |  | Internal number of the external system |
| `ThirdPVal` | nvarchar | 100 | Code in the external system |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OMPO`](#ompo) | AbsEntry = AbsEntry |
| `ThirdPID` | [`OSVM`](#osvm) | ThirdPID = AbsEntry |

## OCIP

Integration packages

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | nvarchar | 10 | Package code |
| `Name` | nvarchar | 254 | Package name |
| `IsEnable` | char | 1 | Active? |

## OBSJ

Scheduled jobs running in the background

**Primary key:** `ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | int |  | Job number |
| `Type` | nvarchar | 100 | Job type |
| `Desc` | nvarchar | 100 | Remarks or description |
| `Status` | char | 1 | Status |
| `Schedule` | char | 1 | Schedule type |
| `NextDate` | datetime |  | Next run date |
| `NextTime` | smallint |  | Next run time |
| `Message` | nvarchar | 200 | Status message |

## BSJ1

Steps of the background job

**Primary key:** `ID, TaskID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | int |  | Job number |
| `TaskID` | int |  | Step number |
| `Type` | nvarchar | 50 | Step type |
| `Status` | char | 1 | Status |
| `LastDate` | datetime |  | Date of the last run |
| `LastTime` | smallint |  | Time of the last run |
| `Retry` | int |  | Number of retries |
| `Message` | nvarchar | 200 | Status message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ID` | [`OBSJ`](#obsj) | ID = ID |

## ODMW

Data transfer (export) packages

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Package code |
| `Name` | nvarchar | 20 | Package name |
| `CategoryId` | int |  | Category |
| `DestPath` | ntext |  | Target folder |
