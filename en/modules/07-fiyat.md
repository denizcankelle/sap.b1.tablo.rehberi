# Pricing, Discounts and Campaigns

[← Home](../README.md) · [Türkçe](../../moduller/07-fiyat.md) · 19 tables

| Table | Description |
|---|---|
| [`OPLN`](#opln) | Price lists |
| [`ITM1`](#itm1) | Prices of the item in the price lists |
| [`ITM9`](#itm9) | Unit of measure specific prices of the item |
| [`OSPP`](#ospp) | Special prices for business partners |
| [`SPP1`](#spp1) | Date ranges of the special price |
| [`SPP2`](#spp2) | Quantity breaks of the special price |
| [`OEDG`](#oedg) | Discount groups |
| [`EDG1`](#edg1) | Lines of the discount groups |
| [`OSPG`](#ospg) | Group discounts for a specific business partner (old structure) |
| [`OCPN`](#ocpn) | Marketing campaigns |
| [`CPN1`](#cpn1) | Target business partners of the campaign |
| [`CPN2`](#cpn2) | Items of the campaign |
| [`CPN3`](#cpn3) | Partners of the campaign |
| [`OTGG`](#otgg) | Target groups |
| [`TGG1`](#tgg1) | People in the target group |
| [`OCPT`](#ocpt) | Campaign types |
| [`OOAT`](#ooat) | Blanket agreements |
| [`OAT1`](#oat1) | Blanket agreement lines |
| [`OAT2`](#oat2) | Delivery schedule of the blanket agreement |

## OPLN

Price lists

**Primary key:** `ListNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ListNum` | smallint |  | Price list number |
| `ListName` | nvarchar | 32 | Price list name |
| `BASE_NUM` | smallint |  | Base price list |
| `Factor` | numeric | 19,6 | Factor applied to the base list |
| `PrimCurr` | nvarchar | 3 | Primary currency |
| `AddCurr1` | nvarchar | 3 | Additional currency 1 |
| `AddCurr2` | nvarchar | 3 | Additional currency 2 |
| `IsGrossPrc` | char | 1 | Prices include VAT? (Y: Yes, N: No) |
| `RoundSys` | smallint |  | Rounding method |
| `RoundRule` | char | 1 | Rounding rule |
| `GroupCode` | smallint |  | Authorization group |
| `ValidFor` | char | 1 | Active? (Y: Yes, N: No) |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BASE_NUM` | [`OPLN`](#opln) | BASE_NUM = ListNum |
| `PrimCurr` | [`OCRN`](01-finans.md#ocrn) | PrimCurr = CurrCode |

## ITM1

Prices of the item in the price lists

> Applies to the pricing unit of the item. Prices for other units of measure are in `ITM9`.

**Primary key:** `ItemCode, PriceList`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `PriceList` | smallint |  | Price list number |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `AddPrice1` | numeric | 19,6 | Price in additional currency 1 |
| `Currency1` | nvarchar | 3 | Additional currency 1 |
| `AddPrice2` | numeric | 19,6 | Price in additional currency 2 |
| `Currency2` | nvarchar | 3 | Additional currency 2 |
| `Factor` | numeric | 19,6 | Factor |
| `BasePLNum` | smallint |  | Base price list |
| `Ovrwritten` | char | 1 | Price entered manually? (Y: Yes, N: No) |
| `UomEntry` | int |  | Internal number of the unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `PriceList` | [`OPLN`](#opln) | PriceList = ListNum |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## ITM9

Unit of measure specific prices of the item

**Primary key:** `ItemCode, PriceList, UomEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `PriceList` | smallint |  | Price list number |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `Factor` | numeric | 19,6 | Discount or factor |
| `AutoUpdate` | char | 1 | Update automatically? (Y: Yes, N: No) |
| `AddPrice1` | numeric | 19,6 | Price in additional currency 1 |
| `AddPrice2` | numeric | 19,6 | Price in additional currency 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `PriceList` | [`OPLN`](#opln) | PriceList = ListNum |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## OSPP

Special prices for business partners

> If `CardCode` is `*1`, `*2` and so on, the record belongs not to a business partner but to the price list with that number (period and volume discounts).

**Primary key:** `ItemCode, CardCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `CardCode` | nvarchar | 15 | Business partner code, or `*` and the price list number |
| `ListNum` | smallint |  | Price list number |
| `Price` | numeric | 19,6 | Special price |
| `Currency` | nvarchar | 3 | Currency |
| `Discount` | numeric | 19,6 | Discount (%) |
| `AutoUpdt` | char | 1 | Update together with the list? (Y: Yes, N: No) |
| `Valid` | char | 1 | Valid? (Y: Yes, N: No) |
| `ValidFrom` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `ListNum` | [`OPLN`](#opln) | ListNum = ListNum |

## SPP1

Date ranges of the special price

**Primary key:** `ItemCode, CardCode, LINENUM *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `CardCode` | nvarchar | 15 | Business partner code, or `*` and the price list number |
| `LINENUM` | smallint |  | Period line number |
| `Price` | numeric | 19,6 | Period price |
| `Currency` | nvarchar | 3 | Currency |
| `Discount` | numeric | 19,6 | Discount (%) |
| `ListNum` | smallint |  | Price list number |
| `FromDate` | datetime |  | Start date |
| `ToDate` | datetime |  | End date |
| `AutoUpdt` | char | 1 | Update together with the list? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `ListNum` | [`OPLN`](#opln) | ListNum = ListNum |

## SPP2

Quantity breaks of the special price

**Primary key:** `ItemCode, CardCode, SPP1LNum, SPP2LNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `CardCode` | nvarchar | 15 | Business partner code, or `*` and the price list number |
| `SPP1LNum` | smallint |  | Period line number |
| `SPP2LNum` | smallint |  | Level number |
| `Amount` | numeric | 19,6 | Quantity at which the break starts |
| `Price` | numeric | 19,6 | Quantity break price |
| `Currency` | nvarchar | 3 | Currency |
| `Discount` | numeric | 19,6 | Discount (%) |
| `UomEntry` | smallint |  | Internal number of the unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |

## OEDG

Discount groups

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Type` | char | 1 | Scope of the group (all business partners, customer group, vendor group, specific business partner) |
| `ObjType` | nvarchar | 20 | Object type code |
| `ObjCode` | nvarchar | 15 | Code of the business partner or group to which the discount group belongs |
| `DiscRel` | char | 1 | Which discount is taken if there are several |
| `ValidFor` | char | 1 | Active? (Y: Yes, N: No) |
| `ValidForm` | datetime |  | Start of validity |
| `ValidTo` | datetime |  | End of validity |

## EDG1

Lines of the discount groups

**Primary key:** `AbsEntry, ObjType, ObjKey *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ObjType` | nvarchar | 20 | Object the discount is given on (such as item group, manufacturer or item) |
| `ObjKey` | nvarchar | 50 | Code of the group or item the discount is given on |
| `DiscType` | char | 1 | Discount type |
| `Discount` | numeric | 19,6 | Discount (%) |
| `PayFor` | numeric | 19,6 | Units to be paid for |
| `ForFree` | numeric | 19,6 | Units given free |
| `UpTo` | numeric | 19,6 | Maximum free quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OEDG`](#oedg) | AbsEntry = AbsEntry |

## OSPG

Group discounts for a specific business partner (old structure)

**Primary key:** `CardCode, ObjType, ObjKey`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `ObjType` | nvarchar | 20 | Type of the object the discount is given on |
| `ObjKey` | nvarchar | 50 | Group or item code |
| `Discount` | numeric | 19,6 | Discount (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## OCPN

Marketing campaigns

**Primary key:** `CpnNo`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CpnNo` | int |  | Campaign number |
| `Name` | nvarchar | 100 | Campaign name |
| `Type` | char | 1 | Campaign type (E: Email, M: Mail, F: Fax, P: Phone, T: Meeting, S: SMS, W: Web, O: Other) |
| `TargetGrp` | nvarchar | 20 | Target group code |
| `TargetType` | char | 1 | Target type |
| `Owner` | int |  | Campaign owner |
| `Status` | char | 1 | Campaign status (O: Open, F: Finished, C: Canceled) |
| `StartDate` | datetime |  | Start date |
| `FinishDate` | datetime |  | End date |
| `Remarks` | ntext |  | Remarks or description |
| `AtcEntry` | int |  | Record number of the attachments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TargetGrp` | [`OTGG`](#otgg) | TargetGrp = TargetCode |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | Owner = empID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |

## CPN1

Target business partners of the campaign

**Primary key:** `CpnNo, CpnLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CpnNo` | int |  | Campaign number |
| `CpnLineNum` | int |  | Line number |
| `BpCode` | nvarchar | 15 | Business partner code |
| `BpName` | nvarchar | 100 | Business partner name |
| `CntCode` | nvarchar | 50 | Internal number of the contact person |
| `CntEmail` | nvarchar | 100 | Email |
| `CntTel` | nvarchar | 20 | Phone |
| `Status` | char | 1 | Line status |
| `Response` | char | 1 | Response received |
| `OpprId` | int |  | Sales opportunity created |
| `DocType` | nvarchar | 20 | Type of the linked document |
| `DocEntry` | int |  | Internal number of the linked document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CpnNo` | [`OCPN`](#ocpn) | CpnNo = CpnNo |
| `BpCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | BpCode = CardCode |
| `CntCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntCode = CntctCode |
| `OpprId` | [`OOPR`](14-crm.md#oopr) | OpprId = OpprId |

## CPN2

Items of the campaign

**Primary key:** `CpnNo, CpnLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CpnNo` | int |  | Campaign number |
| `CpnLineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `ItemType` | char | 1 | Item type |
| `ItemGrp` | nvarchar | 20 | Item group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CpnNo` | [`OCPN`](#ocpn) | CpnNo = CpnNo |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |

## CPN3

Partners of the campaign

**Primary key:** `CpnNo, CpnLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CpnNo` | int |  | Campaign number |
| `CpnLineNum` | int |  | Line number |
| `ParterId` | int |  | Partner number |
| `OrlCode` | int |  | Relationship code |
| `RelatCard` | nvarchar | 15 | Related business partner |
| `Memo` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CpnNo` | [`OCPN`](#ocpn) | CpnNo = CpnNo |
| `ParterId` | [`OPRT`](14-crm.md#oprt) | ParterId = PrtId |
| `OrlCode` | [`OORL`](14-crm.md#oorl) | OrlCode = OrlCode |
| `RelatCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | RelatCard = CardCode |

## OTGG

Target groups

**Primary key:** `TargetCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TargetCode` | nvarchar | 20 | Target group code |
| `TargetName` | nvarchar | 100 | Target group name |
| `TargetType` | char | 1 | Target type |

## TGG1

People in the target group

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TargetCode` | nvarchar | 20 | Target group code |
| `LineNum` | int |  | Line number |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `GroupCode` | nvarchar | 20 | Business partner group number |
| `CntctPrsn` | nvarchar | 50 | Contact person |
| `E_Mail` | nvarchar | 100 | Email |
| `Telephone` | nvarchar | 20 | Phone |
| `City` | nvarchar | 100 | City |
| `Country` | nvarchar | 3 | Country code |
| `validFor` | char | 1 | Active? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TargetCode` | [`OTGG`](#otgg) | TargetCode = TargetCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `GroupCode` | [`OCRG`](02-is-ortaklari.md#ocrg) | GroupCode = GroupCode |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |

## OCPT

Campaign types

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `Code` | smallint |  | Code |
| `Name` | nvarchar | 20 | Name |
| `Descr` | nvarchar | 100 | Remarks or description |
| `Type` | char | 1 | Type |
| `IsDefault` | char | 1 | Default? (Y: Yes, N: No) |

## OOAT

Blanket agreements

**Primary key:** `AbsID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsID` | int |  | Internal number of the agreement |
| `Number` | int |  | Agreement number |
| `Series` | int |  | Numbering series |
| `BpCode` | nvarchar | 15 | Business partner code |
| `BpName` | nvarchar | 100 | Business partner name |
| `BpType` | char | 1 | Business partner type (C: Customer, S: Vendor) |
| `CntctCode` | int |  | Internal number of the contact person |
| `Descript` | nvarchar | 254 | Remarks or description |
| `Type` | char | 1 | Agreement type (general or specific) |
| `Method` | char | 1 | Agreement method (items or monetary) |
| `Status` | char | 1 | Status (A: Approved, F: On hold, D: Draft, T: Terminated) * |
| `StartDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `SignDate` | datetime |  | Signature date |
| `TermDate` | datetime |  | Termination date |
| `Renewal` | char | 1 | Renew? (Y: Yes, N: No) |
| `RemindVal` | smallint |  | Reminder time |
| `RemindUnit` | char | 1 | Reminder unit |
| `Owner` | int |  | Owner employee |
| `GroupNum` | smallint |  | Payment terms |
| `ListNum` | smallint |  | Price list number |
| `PayMethod` | nvarchar | 15 | Payment method |
| `BPCurr` | nvarchar | 3 | Currency |
| `Fulfilled` | char | 1 | Fulfillment rate |
| `Project` | nvarchar | 20 | Project code |
| `Cancelled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `AtchEntry` | int |  | Record number of the attachments |
| `Remarks` | ntext |  | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `BpCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | BpCode = CardCode |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | CntctCode = CntctCode |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | Owner = empID |
| `ListNum` | [`OPLN`](#opln) | ListNum = ListNum |
| `PayMethod` | [`OPYM`](08-banka.md#opym) | PayMethod = PayMethCod |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OAT1

Blanket agreement lines

**Primary key:** `AgrNo, AgrLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AgrNo` | int |  | Internal number of the agreement |
| `AgrLineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `ItemGroup` | smallint |  | Item group number |
| `PlanQty` | numeric | 19,6 | Planned quantity |
| `UnitPrice` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `PlanAmtLC` | numeric | 19,6 | Planned amount (local currency) |
| `PlanAmtFC` | numeric | 19,6 | Planned amount (foreign currency) |
| `CumQty` | numeric | 19,6 | Cumulative quantity |
| `CumAmntLC` | numeric | 19,6 | Cumulative amount (local currency) |
| `CumAmntFC` | numeric | 19,6 | Cumulative amount (foreign currency) |
| `UndlvQty` | numeric | 19,6 | Undelivered quantity |
| `Discount` | numeric | 19,6 | Discount (%) |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `WrrtyEnd` | datetime |  | Warranty end |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AgrNo` | [`OOAT`](#ooat) | AgrNo = AbsID |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | ItemCode = ItemCode |
| `ItemGroup` | [`OITB`](05-stok.md#oitb) | ItemGroup = ItmsGrpCod |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | UomEntry = UomEntry |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OAT2

Delivery schedule of the blanket agreement

**Primary key:** `AgrNo, AgrLnNum, AgrEfctNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AgrNo` | int |  | Internal number of the agreement |
| `AgrLnNum` | int |  | Number of the agreement line |
| `AgrEfctNum` | int |  | Number of the schedule line |
| `DatePeriod` | char | 1 | Period type |
| `FromDate` | datetime |  | Start date |
| `ToDate` | datetime |  | End date |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Planned quantity |
| `AmountLC` | numeric | 19,6 | Planned amount (local currency) |
| `ConsumeFCT` | char | 1 | Consume the forecast? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AgrNo` | [`OOAT`](#ooat) | AgrNo = AbsID |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | WhsCode = WhsCode |
