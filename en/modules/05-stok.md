# Inventory and Warehouses

[← Home](../README.md) · [Türkçe](../../moduller/05-stok.md) · 87 tables

| Table | Description |
|---|---|
| [`OITM`](#oitm) | Item master data: material, service and fixed asset records |
| [`OITW`](#oitw) | Quantities and accounts of the item per warehouse (warehouse balance) |
| [`ITW1`](#itw1) | Inventory cycle count settings of the item in the warehouse |
| [`OITB`](#oitb) | Item groups |
| [`OITG`](#oitg) | Names of the item properties |
| [`OMRC`](#omrc) | Manufacturers |
| [`OWHS`](#owhs) | Warehouses |
| [`OLCT`](#olct) | Locations |
| [`OINM`](#oinm) | Inventory transactions view (stock ledger) |
| [`OIVL`](#oivl) | Inventory valuation transactions |
| [`IVL1`](#ivl1) | Inventory valuation layers |
| [`OIVK`](#oivk) | Sequence numbers of the valuation layers |
| [`OILM`](#oilm) | Inventory log: document and business partner data of the transaction |
| [`ILM1`](#ilm1) | Serial/batch details of the inventory log |
| [`OITL`](#oitl) | Serial/batch transactions header |
| [`ITL1`](#itl1) | Details of serial/batch transactions |
| [`OBTN`](#obtn) | Batch (lot) records |
| [`OBTQ`](#obtq) | Batch quantities per warehouse |
| [`OBTW`](#obtw) | Additional attributes of the batch in the warehouse |
| [`OSRN`](#osrn) | Serial number records |
| [`OSRQ`](#osrq) | Serial number quantities per warehouse |
| [`OIBT`](#oibt) | Batch quantities per warehouse (old structure) |
| [`OSRI`](#osri) | Serial numbers (old structure) |
| [`OBIN`](#obin) | Warehouse bin locations |
| [`OBSL`](#obsl) | Values of the bin sublevels |
| [`OBFC`](#obfc) | Bin location field settings (sublevel and attribute names) |
| [`OBAT`](#obat) | Values of the bin location attributes |
| [`OIBQ`](#oibq) | Item quantity per bin |
| [`OBBQ`](#obbq) | Batch quantity per bin |
| [`OSBQ`](#osbq) | Serial number quantity per bin |
| [`OINC`](#oinc) | Inventory counting document header |
| [`INC1`](#inc1) | Inventory counting document lines |
| [`INC2`](#inc2) | Unit of measure details of the counting line |
| [`INC3`](#inc3) | Serial/batch details of the counting line |
| [`OIQR`](#oiqr) | Inventory posting header (count differences) |
| [`IQR1`](#iqr1) | Inventory posting lines (count differences) |
| [`OIQI`](#oiqi) | Inventory opening balance document header |
| [`IQI1`](#iqi1) | Inventory opening balance lines |
| [`OMRV`](#omrv) | Inventory revaluation header |
| [`MRV1`](#mrv1) | Inventory revaluation lines |
| [`MRV2`](#mrv2) | FIFO layers of the revaluation |
| [`OPKL`](#opkl) | Pick list header |
| [`PKL1`](#pkl1) | Pick list lines |
| [`PKL2`](#pkl2) | Bin and serial/batch details of the pick list line |
| [`OBCD`](#obcd) | Bar codes |
| [`OUOM`](#ouom) | Units of measure |
| [`OUGP`](#ougp) | Unit of measure groups |
| [`UGP1`](#ugp1) | Conversions of the unit of measure group |
| [`OLGT`](#olgt) | Units of length |
| [`OWGT`](#owgt) | Units of weight |
| [`ITM2`](#itm2) | Preferred vendors of the item |
| [`ITM4`](#itm4) | Packages of the item per unit of measure |
| [`ITM12`](#itm12) | Dimensions and weights of the item per unit of measure |
| [`OPKG`](#opkg) | Package types |
| [`OALI`](#oali) | Alternative items |
| [`OSCN`](#oscn) | Business partner catalog numbers |
| [`OCYC`](#ocyc) | Recurrence cycles (such as counting and MRP) |
| [`OCCS`](#occs) | Warehouse counting cycle settings |
| [`INC4`](#inc4) | Team counters in the inventory counting |
| [`INC8`](#inc8) | Individual counters in the inventory counting |
| [`INC5`](#inc5) | Quantities counted by teams in the inventory counting |
| [`INC9`](#inc9) | Quantities counted by individuals in the inventory counting |
| [`INC6`](#inc6) | Unit of measure details of the quantities counted by teams |
| [`INC10`](#inc10) | Unit of measure details of the quantities counted by individuals |
| [`INC7`](#inc7) | Serial and batch numbers counted by teams in the inventory counting |
| [`INC11`](#inc11) | Serial and batch numbers counted by individuals in the inventory counting |
| [`INC12`](#inc12) | Referenced documents of the inventory counting |
| [`OICD`](#oicd) | Inventory counting drafts |
| [`ICD1`](#icd1) | Inventory counting draft lines |
| [`OIPD`](#oipd) | Inventory posting drafts |
| [`IPD1`](#ipd1) | Inventory posting drafts: lines |
| [`OIOD`](#oiod) | Inventory opening balance drafts |
| [`IOD1`](#iod1) | Inventory opening balance drafts: lines |
| [`IQR2`](#iqr2) | Unit of measure details of the inventory posting |
| [`IQR3`](#iqr3) | Serial and batch details of the inventory posting |
| [`IQI2`](#iqi2) | Serial and batch details of the opening balance |
| [`CCS1`](#ccs1) | Settings and next count date of the cycle count schedule per warehouse |
| [`OIGW`](#oigw) | Default bin of the item group in the warehouse |
| [`IVL2`](#ivl2) | Inventory valuation details of the components used in production |
| [`OSRW`](#osrw) | Additional attributes of the serial number in the warehouse |
| [`OBTL`](#obtl) | Bin transactions: inventory transactions broken down by bin |
| [`MRV3`](#mrv3) | Serial and batch details of the inventory revaluation |
| [`OBVL`](#obvl) | Serial and batch valuation records (serial/batch cost method) |
| [`ODBN`](#odbn) | Batch records in draft documents |
| [`ODSN`](#odsn) | Serial number records in draft documents |
| [`ITM10`](#itm10) | Intrastat data of the item (EU trade reporting) |
| [`ODMC`](#odmc) | Criteria used in advanced G/L account determination (inventory) |

## OITM

Item master data: material, service and fixed asset records

> `OnHand`, `IsCommited` and `OnOrder` are totals over all warehouses. Quantities per warehouse are in `OITW`.

> Available quantity: `OnHand - IsCommited + OnOrder`.

**Primary key:** `ItemCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `FrgnName` | nvarchar | 100 | Name in the foreign language |
| `ItmsGrpCod` | smallint |  | Item group number |
| `ItemType` | char | 1 | Item type (I: Item, L: Labor, T: Travel, F: Fixed asset) |
| `CodeBars` | nvarchar | 254 | Default bar code |
| `InvntItem` | char | 1 | Inventory item? (Y: Yes, N: No) |
| `SellItem` | char | 1 | Sales item? (Y: Yes, N: No) |
| `PrchseItem` | char | 1 | Purchase item? (Y: Yes, N: No) |
| `OnHand` | numeric | 19,6 | Quantity in stock (all warehouses) |
| `IsCommited` | numeric | 19,6 | Quantity committed to customer orders and production |
| `OnOrder` | numeric | 19,6 | Quantity ordered from vendors and production |
| `AvgPrice` | numeric | 19,6 | Unit cost |
| `StockValue` | numeric | 19,6 | Total inventory value |
| `LastPurPrc` | numeric | 19,6 | Last purchase price |
| `LastPurCur` | nvarchar | 3 | Currency of the last purchase price |
| `LastPurDat` | datetime |  | Last purchase date |
| `LstEvlPric` | numeric | 19,6 | Last calculated cost |
| `LstEvlDate` | datetime |  | Date of the last cost calculation |
| `EvalSystem` | char | 1 | Valuation method (A: Moving average, F: FIFO, S: Standard, B: Serial/batch) |
| `ByWh` | char | 1 | Manage inventory levels by warehouse? (Y: Yes, N: No) |
| `GLMethod` | char | 1 | Where the G/L account comes from (W: Warehouse, C: Item group, L: Item) |
| `ManBtchNum` | char | 1 | Managed by batches? (Y: Yes, N: No) |
| `ManSerNum` | char | 1 | Managed by serial numbers? (Y: Yes, N: No) |
| `MngMethod` | char | 1 | Serial/batch management method (A: On every transaction, R: On release only) |
| `DfltWH` | nvarchar | 8 | Default warehouse |
| `CardCode` | nvarchar | 15 | Preferred vendor |
| `SuppCatNum` | nvarchar | 50 | Manufacturer catalog number |
| `FirmCode` | smallint |  | Manufacturer number |
| `VatGourpSa` | nvarchar | 8 | Sales tax group |
| `VatGroupPu` | nvarchar | 8 | Purchasing tax group |
| `VATLiable` | char | 1 | Taxable? (Y: Yes, N: No) |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `InvntryUom` | nvarchar | 100 | Inventory unit of measure name |
| `SalUnitMsr` | nvarchar | 100 | Sales unit of measure name |
| `NumInSale` | numeric | 19,6 | Inventory units per sales unit |
| `SalPackMsr` | nvarchar | 30 | Sales packaging name |
| `SalPackUn` | numeric | 19,6 | Quantity per sales package |
| `BuyUnitMsr` | nvarchar | 100 | Purchasing unit of measure name |
| `NumInBuy` | numeric | 19,6 | Inventory units per purchasing unit |
| `UgpEntry` | int |  | Internal number of the unit of measure group |
| `IUoMEntry` | int |  | Internal number of the inventory unit of measure |
| `SUoMEntry` | int |  | Internal number of the sales unit of measure |
| `PUoMEntry` | int |  | Internal number of the purchasing unit of measure |
| `MinLevel` | numeric | 19,6 | Minimum inventory level |
| `MaxLevel` | numeric | 19,6 | Maximum inventory level |
| `ReorderQty` | numeric | 19,6 | Reorder quantity |
| `PlaningSys` | char | 1 | Planning method (M: MRP, N: None) |
| `PrcrmntMtd` | char | 1 | Procurement method (B: Buy, M: Make) |
| `OrdrMulti` | numeric | 19,6 | Order multiple |
| `MinOrdrQty` | numeric | 19,6 | Minimum order quantity |
| `LeadTime` | int |  | Lead time (days) |
| `OrdrIntrvl` | smallint |  | Order interval |
| `TreeType` | char | 1 | BOM type (N: No BOM, P: Production, S: Sales, A: Assembly, T: Template) |
| `IssueMthd` | char | 1 | Issue method for production (M: Manual, B: Backflush) |
| `Phantom` | char | 1 | Phantom item? (Y: Yes, N: No) |
| `CstGrpCode` | smallint |  | Customs group |
| `CountryOrg` | nvarchar | 3 | Country of origin |
| `ShipType` | smallint |  | Shipping type |
| `SWeight1` | numeric | 19,6 | Weight of the sales unit |
| `SVolume` | numeric | 19,6 | Volume of the sales unit |
| `SLength1` | numeric | 19,6 | Length of the sales unit |
| `SWidth1` | numeric | 19,6 | Width of the sales unit |
| `SHeight1` | numeric | 19,6 | Height of the sales unit |
| `AssetItem` | char | 1 | Fixed asset? (Y: Yes, N: No) |
| `AssetClass` | nvarchar | 20 | Asset class |
| `AssetGroup` | nvarchar | 15 | Asset group |
| `InventryNo` | nvarchar | 12 | Fixed asset inventory number |
| `AssetSerNo` | nvarchar | 32 | Fixed asset serial number |
| `Employee` | int |  | Employee using the fixed asset |
| `Technician` | int |  | Technician in charge |
| `Location` | int |  | Location of the asset |
| `CapDate` | datetime |  | Capitalization date |
| `validFor` | char | 1 | Active? (Y: Yes, N: No) |
| `validFrom` | datetime |  | Start of the active period |
| `validTo` | datetime |  | End of the active period |
| `frozenFor` | char | 1 | Inactive? (Y: Yes, N: No) |
| `frozenFrom` | datetime |  | Start of the inactive period |
| `QryGroup1` | char | 1 | Is property 1 selected? (Y/N); continues up to 64 |
| `SWW` | nvarchar | 16 | Additional identifier |
| `UserText` | ntext |  | Notes |
| `PicturName` | nvarchar | 200 | Picture file |
| `NoDiscount` | char | 1 | Exclude from discounts? (Y: Yes, N: No) |
| `Deleted` | char | 1 | Deletion flag |
| `Series` | int |  | Numbering series |
| `AtcEntry` | int |  | Record number of the attachments |
| `DocEntry` | int |  | Internal number of the record |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `IncomeAcct` | nvarchar | 15 | Revenue account |
| `ExmptIncom` | nvarchar | 15 | Tax-exempt revenue account |
| `CustomPer` | numeric | 19,6 | Customs rate (%) |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `MnufctTime` | int |  | Production time (days) |
| `WholSlsTax` | char | 1 | Wholesale tax rate (%) |
| `RetilrTax` | char | 1 | Retail tax rate (%) |
| `SpcialDisc` | numeric | 19,6 | Special discount (%) |
| `DscountCod` | smallint |  | Discount code |
| `TrackSales` | char | 1 | Sales tracked? |
| `Consig` | numeric | 19,6 | Consignment quantity |
| `QueryGroup` | int |  | Combined value of the properties |
| `Counted` | numeric | 19,6 | Counted quantity |
| `OpenBlnc` | numeric | 19,6 | Opening stock |
| `FREE` | char | 1 | Free of charge? |
| `Transfered` | char | 1 | Transferred to the next year? (Y: Yes, N: No) |
| `BlncTrnsfr` | char | 1 | Balance transferred to the next year? |
| `SerialNum` | nvarchar | 17 | Serial number (text) |
| `CommisPcnt` | numeric | 19,6 | Item commission rate (%) |
| `CommisSum` | numeric | 19,6 | Item commission amount |
| `CommisGrp` | smallint |  | Commission group |
| `TreeQty` | numeric | 19,6 | Production quantity in the BOM |
| `ExitCur` | nvarchar | 3 | Currency of the issue price |
| `ExitPrice` | numeric | 19,6 | Issue price |
| `ExitWH` | nvarchar | 8 | Issue warehouse |
| `WasCounted` | char | 1 | Counted? (Y: Yes, N: No) |
| `SHght1Unit` | smallint |  | Unit of sales unit height 1 |
| `SHeight2` | numeric | 19,6 | Sales unit height 2 |
| `SHght2Unit` | smallint |  | Unit of sales unit height 2 |
| `SWdth1Unit` | smallint |  | Unit of sales unit width 1 |
| `SWidth2` | numeric | 19,6 | Sales unit width 2 |
| `SWdth2Unit` | smallint |  | Unit of sales unit width 2 |
| `SLen1Unit` | smallint |  | Unit of sales unit length 1 |
| `Slength2` | numeric | 19,6 | Sales unit length 2 |
| `SLen2Unit` | smallint |  | Unit of sales unit length 2 |
| `SVolUnit` | smallint |  | Unit of the sales unit volume |
| `SWght1Unit` | smallint |  | Unit of sales unit weight 1 |
| `SWeight2` | numeric | 19,6 | Sales unit weight 2 |
| `SWght2Unit` | smallint |  | Unit of sales unit weight 2 |
| `BHeight1` | numeric | 19,6 | Purchasing unit height 1 |
| `BHght1Unit` | smallint |  | Unit of purchasing unit height 1 |
| `BHeight2` | numeric | 19,6 | Purchasing unit height 2 |
| `BHght2Unit` | smallint |  | Unit of purchasing unit height 2 |
| `BWidth1` | numeric | 19,6 | Purchasing unit width 1 |
| `BWdth1Unit` | smallint |  | Unit of purchasing unit width 1 |
| `BWidth2` | numeric | 19,6 | Purchasing unit width 2 |
| `BWdth2Unit` | smallint |  | Unit of purchasing unit width 2 |
| `BLength1` | numeric | 19,6 | Purchasing unit length 1 |
| `BLen1Unit` | smallint |  | Unit of purchasing unit length 1 |
| `Blength2` | numeric | 19,6 | Purchasing unit length 2 |
| `BLen2Unit` | smallint |  | Unit of purchasing unit length 2 |
| `BVolume` | numeric | 19,6 | Purchasing unit volume |
| `BVolUnit` | smallint |  | Unit of the purchasing unit volume |
| `BWeight1` | numeric | 19,6 | Purchasing unit weight 1 |
| `BWght1Unit` | smallint |  | Unit of purchasing unit weight 1 |
| `BWeight2` | numeric | 19,6 | Purchasing unit weight 2 |
| `BWght2Unit` | smallint |  | Unit of purchasing unit weight 2 |
| `FixCurrCms` | nvarchar | 3 | Currency of the fixed commission |
| `LstSalDate` | datetime |  | Last sales date |
| `QryGroup2` | char | 1 | Is property 2 selected? (Y/N) |
| `QryGroup3` | char | 1 | Is property 3 selected? (Y/N) |
| `QryGroup4` | char | 1 | Is property 4 selected? (Y/N) |
| `QryGroup5` | char | 1 | Is property 5 selected? (Y/N) |
| `QryGroup6` | char | 1 | Is property 6 selected? (Y/N) |
| `QryGroup7` | char | 1 | Is property 7 selected? (Y/N) |
| `QryGroup8` | char | 1 | Is property 8 selected? (Y/N) |
| `QryGroup9` | char | 1 | Is property 9 selected? (Y/N) |
| `QryGroup10` | char | 1 | Is property 10 selected? (Y/N) |
| `QryGroup11` | char | 1 | Is property 11 selected? (Y/N) |
| `QryGroup12` | char | 1 | Is property 12 selected? (Y/N) |
| `QryGroup13` | char | 1 | Is property 13 selected? (Y/N) |
| `QryGroup14` | char | 1 | Is property 14 selected? (Y/N) |
| `QryGroup15` | char | 1 | Is property 15 selected? (Y/N) |
| `QryGroup16` | char | 1 | Is property 16 selected? (Y/N) |
| `QryGroup17` | char | 1 | Is property 17 selected? (Y/N) |
| `QryGroup18` | char | 1 | Is property 18 selected? (Y/N) |
| `QryGroup19` | char | 1 | Is property 19 selected? (Y/N) |
| `QryGroup20` | char | 1 | Is property 20 selected? (Y/N) |
| `QryGroup21` | char | 1 | Is property 21 selected? (Y/N) |
| `QryGroup22` | char | 1 | Is property 22 selected? (Y/N) |
| `QryGroup23` | char | 1 | Is property 23 selected? (Y/N) |
| `QryGroup24` | char | 1 | Is property 24 selected? (Y/N) |
| `QryGroup25` | char | 1 | Is property 25 selected? (Y/N) |
| `QryGroup26` | char | 1 | Is property 26 selected? (Y/N) |
| `QryGroup27` | char | 1 | Is property 27 selected? (Y/N) |
| `QryGroup28` | char | 1 | Is property 28 selected? (Y/N) |
| `QryGroup29` | char | 1 | Is property 29 selected? (Y/N) |
| `QryGroup30` | char | 1 | Is property 30 selected? (Y/N) |
| `QryGroup31` | char | 1 | Is property 31 selected? (Y/N) |
| `QryGroup32` | char | 1 | Is property 32 selected? (Y/N) |
| `QryGroup33` | char | 1 | Is property 33 selected? (Y/N) |
| `QryGroup34` | char | 1 | Is property 34 selected? (Y/N) |
| `QryGroup35` | char | 1 | Is property 35 selected? (Y/N) |
| `QryGroup36` | char | 1 | Is property 36 selected? (Y/N) |
| `QryGroup37` | char | 1 | Is property 37 selected? (Y/N) |
| `QryGroup38` | char | 1 | Is property 38 selected? (Y/N) |
| `QryGroup39` | char | 1 | Is property 39 selected? (Y/N) |
| `QryGroup40` | char | 1 | Is property 40 selected? (Y/N) |
| `QryGroup41` | char | 1 | Is property 41 selected? (Y/N) |
| `QryGroup42` | char | 1 | Is property 42 selected? (Y/N) |
| `QryGroup43` | char | 1 | Is property 43 selected? (Y/N) |
| `QryGroup44` | char | 1 | Is property 44 selected? (Y/N) |
| `QryGroup45` | char | 1 | Is property 45 selected? (Y/N) |
| `QryGroup46` | char | 1 | Is property 46 selected? (Y/N) |
| `QryGroup47` | char | 1 | Is property 47 selected? (Y/N) |
| `QryGroup48` | char | 1 | Is property 48 selected? (Y/N) |
| `QryGroup49` | char | 1 | Is property 49 selected? (Y/N) |
| `QryGroup50` | char | 1 | Is property 50 selected? (Y/N) |
| `QryGroup51` | char | 1 | Is property 51 selected? (Y/N) |
| `QryGroup52` | char | 1 | Is property 52 selected? (Y/N) |
| `QryGroup53` | char | 1 | Is property 53 selected? (Y/N) |
| `QryGroup54` | char | 1 | Is property 54 selected? (Y/N) |
| `QryGroup55` | char | 1 | Is property 55 selected? (Y/N) |
| `QryGroup56` | char | 1 | Is property 56 selected? (Y/N) |
| `QryGroup57` | char | 1 | Is property 57 selected? (Y/N) |
| `QryGroup58` | char | 1 | Is property 58 selected? (Y/N) |
| `QryGroup59` | char | 1 | Is property 59 selected? (Y/N) |
| `QryGroup60` | char | 1 | Is property 60 selected? (Y/N) |
| `QryGroup61` | char | 1 | Is property 61 selected? (Y/N) |
| `QryGroup62` | char | 1 | Is property 62 selected? (Y/N) |
| `QryGroup63` | char | 1 | Is property 63 selected? (Y/N) |
| `QryGroup64` | char | 1 | Is property 64 selected? (Y/N) |
| `ExportCode` | nvarchar | 20 | Export code |
| `SalFactor1` | numeric | 19,6 | Sales quantity factor 1 |
| `SalFactor2` | numeric | 19,6 | Sales quantity factor 2 |
| `SalFactor3` | numeric | 19,6 | Sales quantity factor 3 |
| `SalFactor4` | numeric | 19,6 | Sales quantity factor 4 |
| `PurFactor1` | numeric | 19,6 | Purchasing quantity factor 1 |
| `PurFactor2` | numeric | 19,6 | Purchasing quantity factor 2 |
| `PurFactor3` | numeric | 19,6 | Purchasing quantity factor 3 |
| `PurFactor4` | numeric | 19,6 | Purchasing quantity factor 4 |
| `SalFormula` | nvarchar | 40 | Sales quantity formula |
| `PurFormula` | nvarchar | 40 | Purchasing quantity formula |
| `PurPackMsr` | nvarchar | 30 | Unit of the purchasing package |
| `PurPackUn` | numeric | 19,6 | Quantity per purchasing package |
| `SCNCounter` | smallint |  | Catalog number counter (technical) |
| `ManOutOnly` | char | 1 | Serial number tracked on release only? |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `frozenTo` | datetime |  | End of the inactive period |
| `BlockOut` | char | 1 | Serial number mandatory on release? |
| `ValidComm` | nvarchar | 30 | Active status remarks |
| `FrozenComm` | nvarchar | 30 | Inactive status remarks |
| `LogInstanc` | int |  | Change log instance number |
| `ObjType` | nvarchar | 20 | Object type code |
| `ExpensAcct` | nvarchar | 15 | Expense account |
| `FrgnInAcct` | nvarchar | 15 | Foreign revenue account |
| `ECInAcct` | nvarchar | 15 | EU revenue account |
| `FrgnExpAcc` | nvarchar | 15 | Foreign expense account |
| `ECExpAcc` | nvarchar | 15 | EU expense account |
| `TaxType` | char | 1 | Tax type |
| `WarrntTmpl` | nvarchar | 20 | Warranty (contract) template |
| `BaseUnit` | nvarchar | 20 | Base unit name |
| `FREE1` | char | 1 | Yield (%) |
| `PricingPrc` | numeric | 19,6 | Pricing percentage (%) |
| `ReorderPnt` | numeric | 19,6 | Reorder point |
| `IndirctTax` | char | 1 | Subject to indirect tax? |
| `TaxCodeAR` | nvarchar | 8 | Sales tax code |
| `TaxCodeAP` | nvarchar | 8 | Purchasing tax code |
| `OSvcCode` | int |  | Outgoing service code (Brazil) |
| `ISvcCode` | int |  | Incoming service code (Brazil) |
| `ServiceGrp` | int |  | Service group (Brazil) |
| `NCMCode` | int |  | Goods classification code (Brazil, NCM) |
| `MatType` | nvarchar | 3 | Material type (Brazil) |
| `MatGrp` | int |  | Material group (Brazil) |
| `ProductSrc` | nvarchar | 2 | Product source (Brazil) |
| `ServiceCtg` | int |  | Service category (India) |
| `ItemClass` | char | 1 | Service or material |
| `Excisable` | char | 1 | Subject to excise duty? (India) |
| `ChapterID` | int |  | Customs tariff chapter (India) |
| `NotifyASN` | nvarchar | 40 | Serial number of the exemption notification (India) |
| `ProAssNum` | nvarchar | 20 | Provisional assessment number (India) |
| `AssblValue` | numeric | 19,6 | Assessable value (India) |
| `DNFEntry` | int |  | Internal number of the DNF code (Brazil) |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `Spec` | nvarchar | 30 | Item specification |
| `TaxCtg` | nvarchar | 4 | Tax category |
| `Number` | int |  | Number |
| `FuelCode` | int |  | Fuel code (Brazil) |
| `BeverTblC` | nvarchar | 2 | Beverage table code (Brazil) |
| `BeverGrpC` | nvarchar | 2 | Beverage group code (Brazil) |
| `BeverTM` | int |  | Beverage brand (Brazil) |
| `Attachment` | ntext |  | Attachment path |
| `ToleranDay` | int |  | Tolerance days |
| `IssuePriBy` | smallint |  | Issue priority (serial/batch or bin) |
| `StatAsset` | char | 1 | Does the asset belong to the company? |
| `Cession` | char | 1 | Given for use free of charge? |
| `DeacAftUL` | char | 1 | Deactivate at the end of the useful life? |
| `AsstStatus` | char | 1 | Status of the fixed asset (such as new, active or inactive) |
| `AcqDate` | datetime |  | Acquisition date |
| `RetDate` | datetime |  | Retirement date |
| `GLPickMeth` | char | 1 | How the G/L account is chosen |
| `MgrByQty` | char | 1 | Asset managed by quantity? |
| `AssetRmk1` | nvarchar | 100 | Asset remarks 1 |
| `AssetRmk2` | nvarchar | 100 | Asset remarks 2 |
| `AssetAmnt1` | numeric | 19,6 | Asset amount 1 |
| `AssetAmnt2` | numeric | 19,6 | Asset amount 2 |
| `DeprGroup` | nvarchar | 15 | Depreciation group |
| `CntUnitMsr` | nvarchar | 100 | Counting unit of measure name |
| `NumInCnt` | numeric | 19,6 | Inventory units per counting unit |
| `INUoMEntry` | int |  | Internal number of the counting unit of measure |
| `OneBOneRec` | char | 1 | Open a separate batch for each receipt? |
| `RuleCode` | nvarchar | 2 | Validation rule code |
| `ScsCode` | nvarchar | 10 | Standard commodity class code |
| `SpProdType` | nvarchar | 2 | Special product type |
| `IWeight1` | numeric | 19,6 | Inventory unit weight 1 |
| `IWght1Unit` | smallint |  | Unit of inventory unit weight 1 |
| `IWeight2` | numeric | 19,6 | Inventory unit weight 2 |
| `IWght2Unit` | smallint |  | Unit of inventory unit weight 2 |
| `CompoWH` | char | 1 | Warehouse from which production components are taken |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `VirtAstItm` | char | 1 | Virtual fixed asset? |
| `SouVirAsst` | nvarchar | 50 | Source virtual fixed asset |
| `InCostRoll` | char | 1 | Include in the production cost rollup? |
| `PrdStdCst` | numeric | 19,6 | Standard production cost |
| `EnAstSeri` | char | 1 | Serial number mandatory for the fixed asset? |
| `LinkRsc` | nvarchar | 50 | Linked production resource |
| `OnHldPert` | numeric | 19,6 | Retained capital goods tax rate (India) |
| `onHldLimt` | numeric | 19,6 | Retained capital goods tax limit (India) |
| `PriceUnit` | int |  | Unit of measure to which the price applies |
| `GSTRelevnt` | char | 1 | Subject to goods and services tax? (India) |
| `SACEntry` | int |  | Internal number of the service accounting code (India) |
| `GstTaxCtg` | char | 1 | Goods and services tax class (India) |
| `AssVal4WTR` | numeric | 19,6 | Assessable value in transfers (India) |
| `ExcImpQUoM` | int |  | Unit of measure of the imported quantity |
| `ExcFixAmnt` | numeric | 19,6 | Fixed excise duty amount |
| `ExcRate` | numeric | 19,6 | Excise duty rate (%) |
| `SOIExc` | char | 1 | Subject to excise duty in the import declaration? |
| `TNVED` | nvarchar | 10 | Customs commodity code (Russia) |
| `Imported` | char | 1 | Imported item? |
| `AutoBatch` | char | 1 | Assign batch numbers automatically? |
| `CstmActing` | char | 1 | Does the buyer calculate the tax? |
| `DataVers` | int |  | Data version (technical) |
| `LegalText` | nvarchar |  | Legal text |
| `QRCodeSrc` | ntext |  | Source text of the QR code |
| `Traceable` | char |  | Traceable product? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItmsGrpCod` | [`OITB`](#oitb) | ItmsGrpCod = ItmsGrpCod |
| `LastPurCur` | [`OCRN`](01-finans.md#ocrn) | LastPurCur = CurrCode |
| `DfltWH` | [`OWHS`](#owhs) | DfltWH = WhsCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `FirmCode` | [`OMRC`](#omrc) | FirmCode = FirmCode |
| `VatGourpSa` | [`OVTG`](11-vergi.md#ovtg) | VatGourpSa = Code |
| `VatGroupPu` | [`OVTG`](11-vergi.md#ovtg) | VatGroupPu = Code |
| `UgpEntry` | [`OUGP`](#ougp) | UgpEntry = UgpEntry |
| `IUoMEntry` | [`OUOM`](#ouom) | IUoMEntry = UomEntry |
| `CstGrpCode` | [`OARG`](12-ithalat.md#oarg) | CstGrpCode = CstGrpCode |
| `ShipType` | [`OSHP`](02-is-ortaklari.md#oshp) | ShipType = TrnspCode |
| `AssetClass` | [`OACS`](10-duran-varlik.md#oacs) | AssetClass = Code |
| `AssetGroup` | [`OAGS`](10-duran-varlik.md#oags) | AssetGroup = Code |
| `Employee` | [`OHEM`](15-insan-kaynaklari.md#ohem) | Employee = empID |
| `Location` | [`OLCT`](#olct) | Location = Code |
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## OITW

Quantities and accounts of the item per warehouse (warehouse balance)

> There is one row per item and warehouse; filter out the rows with zero quantity.

**Primary key:** `ItemCode, WhsCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `OnHand` | numeric | 19,6 | Quantity in stock |
| `IsCommited` | numeric | 19,6 | Committed quantity |
| `OnOrder` | numeric | 19,6 | Ordered quantity |
| `AvgPrice` | numeric | 19,6 | Unit cost in the warehouse |
| `StockValue` | numeric | 19,6 | Inventory value in the warehouse |
| `MinStock` | numeric | 19,6 | Minimum stock |
| `MaxStock` | numeric | 19,6 | Maximum stock |
| `MinOrder` | numeric | 19,6 | Minimum order quantity |
| `Counted` | numeric | 19,6 | Counted quantity |
| `WasCounted` | char | 1 | Counted? (Y: Yes, N: No) |
| `Consig` | numeric | 19,6 | Consignment quantity |
| `Locked` | char | 1 | Item locked in this warehouse? (Y: Yes, N: No) |
| `BalInvntAc` | nvarchar | 15 | Inventory account |
| `SaleCostAc` | nvarchar | 15 | Cost of goods sold account |
| `TransferAc` | nvarchar | 15 | Allocation account |
| `RevenuesAc` | nvarchar | 15 | Revenue account |
| `VarianceAc` | nvarchar | 15 | Variance account |
| `PriceDifAc` | nvarchar | 15 | Price difference account |
| `ReturnAc` | nvarchar | 15 | Sales return account |
| `ExpensesAc` | nvarchar | 15 | Expense account |
| `DftBinAbs` | int |  | Internal number of the default bin location |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `DecreasAc` | nvarchar | 15 | Inventory offset account for decreases |
| `IncreasAc` | nvarchar | 15 | Inventory offset account for increases |
| `EURevenuAc` | nvarchar | 15 | EU revenue account |
| `EUExpensAc` | nvarchar | 15 | EU expense account |
| `FrRevenuAc` | nvarchar | 15 | Foreign revenue account |
| `FrExpensAc` | nvarchar | 15 | Foreign expense account |
| `ExmptIncom` | nvarchar | 15 | Tax-exempt revenue account |
| `ExchangeAc` | nvarchar | 15 | Exchange rate difference account |
| `BalanceAcc` | nvarchar | 15 | Goods clearing (exchange) account |
| `PurchaseAc` | nvarchar | 15 | Purchase account |
| `PAReturnAc` | nvarchar | 15 | Purchase return account |
| `PurchOfsAc` | nvarchar | 15 | Purchase offset account |
| `ShpdGdsAct` | nvarchar | 15 | Shipped goods account |
| `VatRevAct` | nvarchar | 15 | VAT in revenue account |
| `DecresGlAc` | nvarchar | 15 | G/L account for inventory decreases |
| `IncresGlAc` | nvarchar | 15 | G/L account for inventory increases |
| `StokRvlAct` | nvarchar | 15 | Inventory inflation adjustment account |
| `StkOffsAct` | nvarchar | 15 | Inventory inflation offset account |
| `WipAcct` | nvarchar | 15 | WIP (production) account |
| `WipVarAcct` | nvarchar | 15 | WIP variance account |
| `CostRvlAct` | nvarchar | 15 | Cost inflation adjustment account |
| `CstOffsAct` | nvarchar | 15 | Cost inflation offset account |
| `ExpClrAct` | nvarchar | 15 | Expense clearing account |
| `ExpOfstAct` | nvarchar | 15 | Expense offset account |
| `Object` | nvarchar | 20 | Object type code |
| `logInstanc` | int |  | Change log instance number |
| `createDate` | datetime |  | Creation date |
| `userSign2` | smallint |  | Internal number of the user who last changed the record |
| `updateDate` | datetime |  | Date of the last change |
| `ARCMAct` | nvarchar | 15 | Sales credit memo account |
| `ARCMFrnAct` | nvarchar | 15 | Sales credit memo account (foreign) |
| `ARCMEUAct` | nvarchar | 15 | Sales credit memo account (EU) |
| `ARCMExpAct` | nvarchar | 15 | Tax-exempt credit memo account |
| `APCMAct` | nvarchar | 15 | Purchase credit memo account |
| `APCMFrnAct` | nvarchar | 15 | Purchase credit memo account (foreign) |
| `APCMEUAct` | nvarchar | 15 | Purchase credit memo account (EU) |
| `RevRetAct` | nvarchar | 15 | Sales return revenue account |
| `NegStckAct` | nvarchar | 15 | Negative inventory adjustment account |
| `StkInTnAct` | nvarchar | 15 | Stock in transit account |
| `PurBalAct` | nvarchar | 15 | Purchase balance account |
| `WhICenAct` | nvarchar | 15 | Incoming CENVAT account (India) |
| `WhOCenAct` | nvarchar | 15 | Outgoing CENVAT account (India) |
| `WipOffset` | nvarchar | 15 | WIP offset profit and loss account |
| `StockOffst` | nvarchar | 15 | Inventory offset profit and loss account |
| `DftBinEnfd` | char | 1 | Default bin mandatory? |
| `Freezed` | char | 1 | Frozen for counting? (Y: Yes, N: No) |
| `FreezeDoc` | int |  | Internal number of the counting document that froze it |
| `FreeChrgSA` | nvarchar | 15 | Free-of-charge sales account |
| `FreeChrgPU` | nvarchar | 15 | Free-of-charge purchase account |
| `IndEscala` | char |  | Production scale indicator (Brazil) |
| `CNJPMan` | nvarchar |  | Tax number of the manufacturer (Brazil) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `BalInvntAc` | [`OACT`](01-finans.md#oact) | BalInvntAc = AcctCode |
| `DftBinAbs` | [`OBIN`](#obin) | DftBinAbs = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## ITW1

Inventory cycle count settings of the item in the warehouse

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `CycleCode` | smallint |  | Counting cycle |
| `Alert` | char | 1 | Send an alert? (Y: Yes, N: No) |
| `NextDate` | datetime |  | Next count date |
| `DestUser` | smallint |  | User to be alerted |
| `BinAbs` | int |  | Internal number of the bin location |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `CycleCode` | [`OCYC`](#ocyc) | CycleCode = Code |
| `DestUser` | [`OUSR`](17-yonetim.md#ousr) | DestUser = USERID |
| `BinAbs` | [`OBIN`](#obin) | BinAbs = AbsEntry |

## OITB

Item groups

**Primary key:** `ItmsGrpCod`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItmsGrpCod` | smallint |  | Item group number |
| `ItmsGrpNam` | nvarchar | 20 | Item group name |
| `InvntSys` | char | 1 | Default valuation method |
| `BalInvntAc` | nvarchar | 15 | Inventory account |
| `SaleCostAc` | nvarchar | 15 | Cost of goods sold account |
| `TransferAc` | nvarchar | 15 | Allocation account |
| `RevenuesAc` | nvarchar | 15 | Revenue account |
| `ExpensesAc` | nvarchar | 15 | Expense account |
| `ReturnAc` | nvarchar | 15 | Sales return account |
| `PriceDifAc` | nvarchar | 15 | Price difference account |
| `PlaningSys` | char | 1 | Planning method (M: MRP, N: None) |
| `PrcrmntMtd` | char | 1 | Procurement method (B: Buy, M: Make) |
| `LeadTime` | int |  | Lead time (days) |
| `MinOrdrQty` | numeric | 19,6 | Minimum order quantity |
| `CycleCode` | smallint |  | Counting cycle |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `VarianceAc` | nvarchar | 15 | Variance account |
| `DecreasAc` | nvarchar | 15 | Inventory offset account for decreases |
| `IncreasAc` | nvarchar | 15 | Inventory offset account for increases |
| `EURevenuAc` | nvarchar | 15 | EU revenue account |
| `EUExpensAc` | nvarchar | 15 | EU expense account |
| `FrRevenuAc` | nvarchar | 15 | Foreign revenue account |
| `FrExpensAc` | nvarchar | 15 | Foreign expense account |
| `ExmptIncom` | nvarchar | 15 | Tax-exempt revenue account |
| `Alert` | char | 1 | Send an alert? |
| `ExchangeAc` | nvarchar | 15 | Exchange rate difference account |
| `BalanceAcc` | nvarchar | 15 | Goods clearing (exchange) account |
| `PurchaseAc` | nvarchar | 15 | Purchase account |
| `PAReturnAc` | nvarchar | 15 | Purchase return account |
| `PurchOfsAc` | nvarchar | 15 | Purchase offset account |
| `ShpdGdsAct` | nvarchar | 15 | Shipped goods account |
| `VatRevAct` | nvarchar | 15 | VAT in revenue account |
| `DecresGlAc` | nvarchar | 15 | G/L account for inventory decreases |
| `IncresGlAc` | nvarchar | 15 | G/L account for inventory increases |
| `OrdrIntrvl` | smallint |  | Order interval |
| `OrdrMulti` | numeric | 19,6 | Order multiple |
| `StokRvlAct` | nvarchar | 15 | Inventory inflation adjustment account |
| `StkOffsAct` | nvarchar | 15 | Inventory inflation offset account |
| `WipAcct` | nvarchar | 15 | WIP (production) account |
| `WipVarAcct` | nvarchar | 15 | WIP variance account |
| `CostRvlAct` | nvarchar | 15 | Cost inflation adjustment account |
| `CstOffsAct` | nvarchar | 15 | Cost inflation offset account |
| `ExpClrAct` | nvarchar | 15 | Expense clearing account |
| `ExpOfstAct` | nvarchar | 15 | Expense offset account |
| `Object` | nvarchar | 20 | Object type code |
| `logInstanc` | int |  | Change log instance number |
| `createDate` | datetime |  | Creation date |
| `userSign2` | smallint |  | Internal number of the user who last changed the record |
| `updateDate` | datetime |  | Date of the last change |
| `ARCMAct` | nvarchar | 15 | Sales credit memo account |
| `ARCMFrnAct` | nvarchar | 15 | Sales credit memo account (foreign) |
| `ARCMEUAct` | nvarchar | 15 | Sales credit memo account (EU) |
| `ARCMExpAct` | nvarchar | 15 | Tax-exempt credit memo account |
| `APCMAct` | nvarchar | 15 | Purchase credit memo account |
| `APCMFrnAct` | nvarchar | 15 | Purchase credit memo account (foreign) |
| `APCMEUAct` | nvarchar | 15 | Purchase credit memo account (EU) |
| `RevRetAct` | nvarchar | 15 | Sales return revenue account |
| `ItemClass` | char | 1 | Service or material |
| `OSvcCode` | int |  | Outgoing service code (Brazil) |
| `ISvcCode` | int |  | Incoming service code (Brazil) |
| `ServiceGrp` | int |  | Service group (Brazil) |
| `NCMCode` | int |  | Goods classification code (Brazil, NCM) |
| `MatType` | nvarchar | 3 | Material type (Brazil) |
| `MatGrp` | int |  | Material group (Brazil) |
| `ProductSrc` | nvarchar | 2 | Product source (Brazil) |
| `NegStckAct` | nvarchar | 15 | Negative inventory adjustment account |
| `StkInTnAct` | nvarchar | 15 | Stock in transit account |
| `PurBalAct` | nvarchar | 15 | Purchase balance account |
| `WhICenAct` | nvarchar | 15 | Incoming CENVAT account (India) |
| `WhOCenAct` | nvarchar | 15 | Outgoing CENVAT account (India) |
| `WipOffset` | nvarchar | 15 | WIP offset profit and loss account |
| `StockOffst` | nvarchar | 15 | Inventory offset profit and loss account |
| `UgpEntry` | int |  | Internal number of the unit of measure group |
| `IUoMEntry` | int |  | Internal number of the default inventory unit of measure |
| `ToleranDay` | int |  | Tolerance days |
| `RuleCode` | nvarchar | 2 | Validation rule code |
| `CompoWH` | char | 1 | Warehouse from which production components are taken |
| `FreeChrgSA` | nvarchar | 15 | Free-of-charge sales account |
| `FreeChrgPU` | nvarchar | 15 | Free-of-charge purchase account |
| `RawMtrl` | char | 1 | Raw material group? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BalInvntAc` | [`OACT`](01-finans.md#oact) | BalInvntAc = AcctCode |
| `CycleCode` | [`OCYC`](#ocyc) | CycleCode = Code |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |
| `UgpEntry` | [`OUGP`](#ougp) | UgpEntry = UgpEntry |

## OITG

Names of the item properties

> Gives the meaning of the fields `OITM.QryGroup1` to `QryGroup64`.

**Primary key:** `ItmsTypCod`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItmsTypCod` | smallint |  | Property number (1-64) |
| `ItmsGrpNam` | nvarchar | 50 | Property name |

## OMRC

Manufacturers

**Primary key:** `FirmCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FirmCode` | smallint |  | Manufacturer number |
| `FirmName` | nvarchar | 30 | Manufacturer name |

## OWHS

Warehouses

**Primary key:** `WhsCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `WhsName` | nvarchar | 100 | Warehouse name |
| `Location` | int |  | Location number |
| `Inactive` | char | 1 | Inactive? (Y: Yes, N: No) |
| `DropShip` | char | 1 | Drop-ship warehouse? (Y: Yes, N: No) |
| `Nettable` | char | 1 | Use in the MRP requirement calculation? (Y: Yes, N: No) |
| `BinActivat` | char | 1 | Bin locations enabled? (Y: Yes, N: No) |
| `DftBinAbs` | int |  | Internal number of the default bin location |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |
| `Street` | nvarchar | 100 | Street |
| `Block` | nvarchar | 100 | Block (neighborhood) |
| `City` | nvarchar | 100 | City |
| `County` | nvarchar | 100 | County |
| `ZipCode` | nvarchar | 20 | Postal code |
| `Country` | nvarchar | 3 | Country code |
| `State` | nvarchar | 3 | State or province code |
| `BPLid` | int |  | Branch number |
| `BalInvntAc` | nvarchar | 15 | Inventory account |
| `SaleCostAc` | nvarchar | 15 | Cost of goods sold account |
| `TransferAc` | nvarchar | 15 | Allocation account |
| `RevenuesAc` | nvarchar | 15 | Revenue account |
| `ExpensesAc` | nvarchar | 15 | Expense account |
| `VatGroup` | nvarchar | 8 | Tax group |
| `IntrnalKey` | int |  | Internal number of the record |
| `Grp_Code` | nvarchar | 4 | Group code |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `VarianceAc` | nvarchar | 15 | Variance account |
| `DecreasAc` | nvarchar | 15 | Inventory offset account for decreases |
| `IncreasAc` | nvarchar | 15 | Inventory offset account for increases |
| `ReturnAc` | nvarchar | 15 | Sales return account |
| `EURevenuAc` | nvarchar | 15 | EU revenue account |
| `EUExpensAc` | nvarchar | 15 | EU expense account |
| `FrRevenuAc` | nvarchar | 15 | Foreign revenue account |
| `FrExpensAc` | nvarchar | 15 | Foreign expense account |
| `ExmptIncom` | nvarchar | 15 | Tax-exempt revenue account |
| `UseTax` | char | 1 | Use tax allowed? (USA) |
| `PriceDifAc` | nvarchar | 15 | Price difference account |
| `ExchangeAc` | nvarchar | 15 | Exchange rate difference account |
| `BalanceAcc` | nvarchar | 15 | Goods clearing (exchange) account |
| `PurchaseAc` | nvarchar | 15 | Purchase account |
| `PAReturnAc` | nvarchar | 15 | Purchase return account |
| `PurchOfsAc` | nvarchar | 15 | Purchase offset account |
| `FedTaxID` | nvarchar | 32 | Tax number |
| `Building` | ntext |  | Building |
| `ShpdGdsAct` | nvarchar | 15 | Shipped goods account |
| `VatRevAct` | nvarchar | 15 | VAT in revenue account |
| `DecresGlAc` | nvarchar | 15 | G/L account for inventory decreases |
| `IncresGlAc` | nvarchar | 15 | G/L account for inventory increases |
| `StokRvlAct` | nvarchar | 15 | Inventory inflation adjustment account |
| `StkOffsAct` | nvarchar | 15 | Inventory inflation offset account |
| `WipAcct` | nvarchar | 15 | WIP (production) account |
| `WipVarAcct` | nvarchar | 15 | WIP variance account |
| `CostRvlAct` | nvarchar | 15 | Cost inflation adjustment account |
| `CstOffsAct` | nvarchar | 15 | Cost inflation offset account |
| `ExpClrAct` | nvarchar | 15 | Expense clearing account |
| `ExpOfstAct` | nvarchar | 15 | Expense offset account |
| `objType` | nvarchar | 20 | Object type code |
| `logInstanc` | int |  | Change log instance number |
| `createDate` | datetime |  | Creation date |
| `userSign2` | smallint |  | Internal number of the user who last changed the record |
| `updateDate` | datetime |  | Date of the last change |
| `ARCMAct` | nvarchar | 15 | Sales credit memo account |
| `ARCMFrnAct` | nvarchar | 15 | Sales credit memo account (foreign) |
| `ARCMEUAct` | nvarchar | 15 | Sales credit memo account (EU) |
| `ARCMExpAct` | nvarchar | 15 | Tax-exempt credit memo account |
| `APCMAct` | nvarchar | 15 | Purchase credit memo account |
| `APCMFrnAct` | nvarchar | 15 | Purchase credit memo account (foreign) |
| `APCMEUAct` | nvarchar | 15 | Purchase credit memo account (EU) |
| `RevRetAct` | nvarchar | 15 | Sales return revenue account |
| `OwnerCode` | char | 1 | Employee number of the document owner |
| `NegStckAct` | nvarchar | 15 | Negative inventory adjustment account |
| `StkInTnAct` | nvarchar | 15 | Stock in transit account |
| `AddrType` | nvarchar | 100 | Address type (such as street or avenue) |
| `StreetNo` | nvarchar | 100 | Street number |
| `PurBalAct` | nvarchar | 15 | Purchase balance account |
| `Excisable` | char | 1 | Subject to excise duty? (India) |
| `WhICenAct` | nvarchar | 15 | Incoming CENVAT account (India) |
| `WhOCenAct` | nvarchar | 15 | Outgoing CENVAT account (India) |
| `WhShipTo` | nvarchar | 100 | Ship-to name |
| `WipOffset` | nvarchar | 15 | WIP offset profit and loss account |
| `StockOffst` | nvarchar | 15 | Inventory offset profit and loss account |
| `StorKeeper` | int |  | Storekeeper |
| `Shipper` | nvarchar | 15 | Shipper |
| `BinSeptor` | nvarchar | 5 | Bin code separator |
| `DftBinEnfd` | char | 1 | Default bin mandatory? |
| `AutoIssMtd` | smallint |  | Automatic issue method |
| `ManageSnB` | char | 1 | Track serials/batches in drop shipments? |
| `RecItemsBy` | smallint |  | How the receiving bin is chosen |
| `RecBinEnab` | char | 1 | Receiving bins used? |
| `GlblLocNum` | nvarchar | 50 | Global location number (GLN) |
| `RecvEmpBin` | char | 1 | Receive into empty bins only? |
| `RecvMaxQty` | char | 1 | Receive only up to the maximum quantity of the bin? |
| `AutoRecvMd` | smallint |  | Automatic receipt method |
| `RecvMaxWT` | char | 1 | Receive only up to the maximum weight of the bin? |
| `RecvUpTo` | nvarchar | 6 | Receiving limit |
| `FreeChrgSA` | nvarchar | 15 | Free-of-charge sales account |
| `FreeChrgPU` | nvarchar | 15 | Free-of-charge purchase account |
| `TaxOffice` | nvarchar | 50 | Tax office |
| `Address2` | nvarchar | 50 | Address name 2 |
| `Address3` | nvarchar | 50 | Address name 3 |
| `External` | char | 1 | External warehouse? |
| `LegalText` | nvarchar |  | Legal text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location` | [`OLCT`](#olct) | Location = Code |
| `DftBinAbs` | [`OBIN`](#obin) | DftBinAbs = AbsEntry |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |
| `BPLid` | [`OBPL`](17-yonetim.md#obpl) | BPLid = BPLId |
| `BalInvntAc` | [`OACT`](01-finans.md#oact) | BalInvntAc = AcctCode |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |

## OLCT

Locations

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | int |  | Location number |
| `Location` | nvarchar | 100 | Location name |
| `Street` | nvarchar | 100 | Street |
| `Block` | nvarchar | 100 | Block (neighborhood) |
| `Building` | ntext |  | Building |
| `City` | nvarchar | 100 | City |
| `County` | nvarchar | 100 | County |
| `ZipCode` | nvarchar | 20 | Postal code |
| `State` | nvarchar | 3 | State or province code |
| `Country` | nvarchar | 3 | Country code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | Country = Code |

## OINM

Inventory transactions view (stock ledger)

> In newer versions this is a view, not a table; it is built from `OIVL`, `OILM` and related tables. It is the easiest source for reports.

> There is no cancellation field. The cancellation document writes a new transaction in the opposite direction, so the total comes out right.

**Primary key:** `TransNum, Instance`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransNum` | - |  | Transaction number |
| `Instance` | - |  | Instance number |
| `TransType` | - |  | Object type of the transaction (such as 13: A/R invoice, 24: Incoming payment, 30: Manual journal entry) |
| `CreatedBy` | - |  | Internal number of the document that created the transaction |
| `BASE_REF` | - |  | Number of the document that created the transaction |
| `DocLineNum` | - |  | Line number of the document |
| `DocDate` | - |  | Posting date |
| `ItemCode` | - |  | Item code |
| `Dscription` | - |  | Item or service description * |
| `Warehouse` | - |  | Warehouse code |
| `InQty` | - |  | Quantity received |
| `OutQty` | - |  | Quantity issued |
| `CalcPrice` | - |  | Calculated unit cost |
| `TransValue` | - |  | Effect of the transaction on the inventory value (receipt positive, issue negative) |
| `Balance` | - |  | Inventory value balance after the transaction * |
| `Price` | - |  | Unit price in the document * |
| `Currency` | - |  | Currency * |
| `CardCode` | - |  | Business partner code * |
| `CardName` | - |  | Business partner name * |
| `Comments` | - |  | Remarks or description * |
| `JrnlMemo` | - |  | Journal entry remarks * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `Warehouse` | [`OWHS`](#owhs) | Warehouse = WhsCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## OIVL

Inventory valuation transactions

> A document line can have one or more rows (for example FIFO layers). Details are in `IVL1`.

**Primary key:** `TransSeq *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransSeq` | int |  | Transaction sequence number |
| `TransType` | int |  | Object type of the transaction (such as 13: A/R invoice, 24: Incoming payment, 30: Manual journal entry) |
| `CreatedBy` | int |  | Internal number of the document that created the transaction |
| `BASE_REF` | nvarchar | 11 | Number of the document that created the transaction |
| `DocLineNum` | int |  | Line number of the document |
| `SubLineNum` | int |  | Subline number |
| `DocDate` | datetime |  | Posting date |
| `ItemCode` | nvarchar | 50 | Item code |
| `InQty` | numeric | 19,6 | Quantity received |
| `OutQty` | numeric | 19,6 | Quantity issued |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `Rate` | numeric | 19,6 | Exchange rate |
| `SumStock` | numeric | 19,6 | Total inventory value of the transaction * |
| `OpenStock` | numeric | 19,6 | Open inventory value * |
| `CostMethod` | char | 1 | Valuation method |
| `LocType` | int |  | Location type (64: Warehouse) |
| `LocCode` | nvarchar | 8 | Location (warehouse) code |
| `InvntAct` | nvarchar | 15 | Inventory account |
| `CostAct` | nvarchar | 15 | Cost account |
| `PriceDiff` | numeric | 19,6 | Price difference |
| `Expenses` | numeric | 19,6 | Additional expense amount |
| `MessageID` | int |  | Inventory log number |
| `CreateDate` | datetime |  | Creation date |
| `CreateTime` | smallint |  | Creation time |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `LocCode` | [`OWHS`](#owhs) | LocCode = WhsCode |
| `InvntAct` | [`OACT`](01-finans.md#oact) | InvntAct = AcctCode |
| `MessageID` | [`OILM`](#oilm) | MessageID = MessageID |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## IVL1

Inventory valuation layers

**Primary key:** `TransSeq, LayerID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransSeq` | int |  | Transaction sequence number |
| `LayerID` | int |  | Layer number |
| `CalcPrice` | numeric | 19,6 | Calculated unit cost |
| `TransValue` | numeric | 19,6 | Effect of the transaction on the inventory value |
| `Balance` | numeric | 19,6 | Inventory value balance after the transaction * |
| `LayerInQty` | numeric | 19,6 | Quantity entering the layer |
| `LayerOutQ` | numeric | 19,6 | Quantity leaving the layer |
| `RevalTotal` | numeric | 19,6 | Revaluation amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TransSeq` | [`OIVL`](#oivl) | TransSeq = TransSeq |

## OIVK

Sequence numbers of the valuation layers

**Primary key:** `TransSeq`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TransSeq` | int |  | Transaction sequence number |
| `LayerID` | int |  | Layer number |
| `RootID` | int |  | Root layer number |
| `TransNum` | int |  | Transaction number (`OINM.TransNum`) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `TransSeq` | [`OIVL`](#oivl) | TransSeq = TransSeq |
| `TransNum` | [`OINM`](#oinm) | TransNum = TransNum |

## OILM

Inventory log: document and business partner data of the transaction

**Primary key:** `MessageID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MessageID` | int |  | Number of the log record |
| `DocEntry` | int |  | Internal number of the document (record key) |
| `TransType` | int |  | Object type of the transaction (such as 13: A/R invoice, 24: Incoming payment, 30: Manual journal entry) |
| `DocLineNum` | int |  | Line number of the document |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 100 | Item or service description |
| `Quantity` | numeric | 19,6 | Quantity |
| `EffectQty` | numeric | 19,6 | Quantity affecting stock |
| `LocType` | smallint |  | Location type (64: Warehouse) |
| `LocCode` | nvarchar | 8 | Location (warehouse) code |
| `TotalLC` | numeric | 19,6 | Total (local currency) |
| `TotalFC` | numeric | 19,6 | Total (foreign currency) |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `BPCardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `DocDate` | datetime |  | Posting date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `ActionType` | int |  | Transaction type (such as receipt, issue or revaluation) |
| `AccumType` | int |  | Accumulation type |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 100 | Reference 2 |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `PrjCode` | nvarchar | 20 | Project code |
| `SlpCode` | int |  | Sales employee code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `LocCode` | [`OWHS`](#owhs) | LocCode = WhsCode |
| `BPCardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | BPCardCode = CardCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | PrjCode = PrjCode |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | SlpCode = SlpCode |

## ILM1

Serial/batch details of the inventory log

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MessageID` | int |  | Number of the log record |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number of the serial or batch |
| `Quantity` | numeric | 19,6 | Quantity |
| `MdAbsEntry` | int |  | Internal number of the serial or batch record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MessageID` | [`OILM`](#oilm) | MessageID = MessageID |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## OITL

Serial/batch transactions header

> To find the serials or batches of a document line, join this table by `DocType`, `DocEntry` and `DocLine`, `ITL1` by `LogEntry`, and `OBTN` or `OSRN` by `MdAbsEntry`.

**Primary key:** `LogEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LogEntry` | int |  | Number of the transaction |
| `TransId` | int |  | Transaction group number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `ManagedBy` | int |  | Tracking type (10000044: Batch, 10000045: Serial) |
| `DocType` | int |  | Object type of the document |
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocLine` | int |  | Line number of the document |
| `DocNum` | int |  | Document number (shown on screen) |
| `DocDate` | datetime |  | Posting date |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `ApplyType` | int |  | Object type of the applied document |
| `ApplyEntry` | int |  | Internal number of the applied document |
| `ApplyLine` | int |  | Line number of the applied document |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `DocQty` | numeric | 19,6 | Quantity in the document |
| `StockQty` | numeric | 19,6 | Inventory quantity |
| `DefinedQty` | numeric | 19,6 | Defined quantity |
| `StockEff` | int |  | Inventory effect (1: Affects stock) * |
| `LocType` | smallint |  | Location type (64: Warehouse) |
| `LocCode` | nvarchar | 8 | Location (warehouse) code |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `LocCode` | [`OWHS`](#owhs) | LocCode = WhsCode |

## ITL1

Details of serial/batch transactions

**Primary key:** `LogEntry, ItemCode, SysNumber *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LogEntry` | int |  | Number of the transaction |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number of the serial or batch |
| `Quantity` | numeric | 19,6 | Quantity (receipt positive, issue negative) |
| `AllocQty` | numeric | 19,6 | Committed quantity |
| `MdAbsEntry` | int |  | Internal number of the serial or batch record |
| `ReleaseQty` | numeric | 19,6 | Quantity released for picking |
| `PickedQty` | numeric | 19,6 | Picked quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `LogEntry` | [`OITL`](#oitl) | LogEntry = LogEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `SysNumber` | [`OSRN`](#osrn) | SysNumber = SysNumber, ItemCode is also equal, OITL.ManagedBy = 10000045 |
| `MdAbsEntry` | [`OBTN`](#obtn) | MdAbsEntry = AbsEntry, OITL.ManagedBy = 10000044 |

## OBTN

Batch (lot) records

> The quantity of the batch in the warehouse is not here but in `OBTQ`.

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number (sequence within the item) |
| `DistNumber` | nvarchar | 36 | Batch number |
| `MnfSerial` | nvarchar | 36 | Batch attribute 1 |
| `LotNumber` | nvarchar | 36 | Batch attribute 2 |
| `ExpDate` | datetime |  | Expiration date |
| `MnfDate` | datetime |  | Manufacturing date |
| `InDate` | datetime |  | Admission date |
| `GrntStart` | datetime |  | Warranty start |
| `GrntExp` | datetime |  | Warranty end |
| `Status` | char | 1 | Status (0: Released, 1: Not accessible, 2: Locked) |
| `Location` | nvarchar | 100 | Location details |
| `CostTotal` | numeric | 19,6 | Total cost |
| `Quantity` | numeric | 19,6 | Total quantity received |
| `QuantOut` | numeric | 19,6 | Total quantity issued |
| `itemName` | nvarchar | 100 | Item name |
| `Notes` | ntext |  | Notes |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## OBTQ

Batch quantities per warehouse

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `MdAbsEntry` | int |  | Internal number of the batch record |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number of the batch |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity in stock |
| `CommitQty` | numeric | 19,6 | Committed quantity |
| `CountQty` | numeric | 19,6 | Counted quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MdAbsEntry` | [`OBTN`](#obtn) | MdAbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OBTW

Additional attributes of the batch in the warehouse

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `MdAbsEntry` | int |  | Internal number of the batch record |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number of the batch |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Location` | nvarchar | 100 | Location details |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MdAbsEntry` | [`OBTN`](#obtn) | MdAbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OSRN

Serial number records

> The warehouse that holds the serial number is in `OSRQ` (it is there if `Quantity` is 1).

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number (sequence within the item) |
| `DistNumber` | nvarchar | 36 | Serial number |
| `MnfSerial` | nvarchar | 36 | Manufacturer serial number |
| `LotNumber` | nvarchar | 36 | Lot number |
| `ExpDate` | datetime |  | Expiration date |
| `MnfDate` | datetime |  | Manufacturing date |
| `InDate` | datetime |  | Admission date |
| `GrntStart` | datetime |  | Warranty start |
| `GrntExp` | datetime |  | Warranty end |
| `Status` | char | 1 | Status |
| `Location` | nvarchar | 100 | Location details |
| `CostTotal` | numeric | 19,6 | Total cost |
| `itemName` | nvarchar | 100 | Item name |
| `Notes` | ntext |  | Notes |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## OSRQ

Serial number quantities per warehouse

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `MdAbsEntry` | int |  | Internal number of the serial number record |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number of the serial number |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity in stock (0 or 1) |
| `CommitQty` | numeric | 19,6 | Committed quantity |
| `CountQty` | numeric | 19,6 | Counted quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MdAbsEntry` | [`OSRN`](#osrn) | MdAbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OIBT

Batch quantities per warehouse (old structure)

> In newer versions this is a view kept for backward compatibility. Use `OBTN` and `OBTQ` in new reports.

**Primary key:** `ItemCode, BatchNum, WhsCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | - |  | Item code |
| `BatchNum` | - |  | Batch number |
| `WhsCode` | - |  | Warehouse code |
| `Quantity` | - |  | Quantity in stock * |
| `ExpDate` | - |  | Expiration date * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OSRI

Serial numbers (old structure)

> In newer versions this is a view kept for backward compatibility. Use `OSRN` and `OSRQ` in new reports.

**Primary key:** `ItemCode, SysSerial`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | - |  | Item code |
| `SysSerial` | - |  | System serial number |
| `IntrSerial` | - |  | Internal serial number * |
| `SuppSerial` | - |  | Manufacturer serial number * |
| `WhsCode` | - |  | Warehouse code * |
| `Status` | - |  | Status (0: In the warehouse, 1: Issued) * |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OBIN

Warehouse bin locations

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `BinCode` | nvarchar | 228 | Bin location code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `SysBin` | char | 1 | System bin? (Y: Yes, N: No) |
| `SL1Code` | nvarchar | 50 | Sublevel 1 code (such as the aisle) |
| `SL2Code` | nvarchar | 50 | Sublevel 2 code |
| `SL3Code` | nvarchar | 50 | Sublevel 3 code |
| `SL4Code` | nvarchar | 50 | Sublevel 4 code |
| `Descr` | nvarchar | 50 | Remarks or description |
| `BarCode` | nvarchar | 100 | Bar code |
| `Attr1Val` | nvarchar | 20 | Attribute 1 value |
| `Attr2Val` | nvarchar | 20 | Attribute 2 value |
| `Disabled` | char | 1 | Inactive? (Y: Yes, N: No) |
| `ReceiveBin` | char | 1 | Receiving bin? (Y: Yes, N: No) |
| `NoAutoAllc` | char | 1 | Excluded from automatic allocation? (Y: Yes, N: No) |
| `ItmRtrictT` | smallint |  | Item restriction type |
| `RtrictType` | smallint |  | Transaction restriction type |
| `MinLevel` | numeric | 19,6 | Minimum quantity |
| `MaxLevel` | numeric | 19,6 | Maximum quantity |
| `MaxWeight1` | numeric | 19,6 | Maximum weight |
| `Deleted` | char | 1 | Deletion flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OBSL

Values of the bin sublevels

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `FldAbs` | int |  | Internal number of the field |
| `SLCode` | nvarchar | 50 | Sublevel code |
| `Descr` | nvarchar | 50 | Remarks or description |
| `Deleted` | char | 1 | Deletion flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FldAbs` | [`OBFC`](#obfc) | FldAbs = AbsEntry |

## OBFC

Bin location field settings (sublevel and attribute names)

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `FldType` | char | 1 | Field type (sublevel or attribute) |
| `FldNum` | smallint |  | Field order |
| `DispName` | nvarchar | 20 | Display name |
| `DftName` | nvarchar | 20 | Default name |
| `Activated` | char | 1 | Active? (Y: Yes, N: No) |

## OBAT

Values of the bin location attributes

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `FldAbs` | int |  | Internal number of the field |
| `AttrValue` | nvarchar | 20 | Attribute value |
| `Deleted` | char | 1 | Deletion flag |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FldAbs` | [`OBFC`](#obfc) | FldAbs = AbsEntry |

## OIBQ

Item quantity per bin

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `BinAbs` | int |  | Internal number of the bin location |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `OnHandQty` | numeric | 19,6 | Quantity in the bin |
| `Freezed` | char | 1 | Frozen for counting? (Y: Yes, N: No) |
| `FreezeDoc` | int |  | Internal number of the counting document that froze it |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `BinAbs` | [`OBIN`](#obin) | BinAbs = AbsEntry |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `FreezeDoc` | [`OINC`](#oinc) | FreezeDoc = DocEntry |

## OBBQ

Batch quantity per bin

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `SnBMDAbs` | int |  | Internal number of the batch record |
| `BinAbs` | int |  | Internal number of the bin location |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `OnHandQty` | numeric | 19,6 | Quantity in the bin |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `SnBMDAbs` | [`OBTN`](#obtn) | SnBMDAbs = AbsEntry |
| `BinAbs` | [`OBIN`](#obin) | BinAbs = AbsEntry |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OSBQ

Serial number quantity per bin

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `SnBMDAbs` | int |  | Internal number of the serial number record |
| `BinAbs` | int |  | Internal number of the bin location |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `OnHandQty` | numeric | 19,6 | Quantity in the bin |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `SnBMDAbs` | [`OSRN`](#osrn) | SnBMDAbs = AbsEntry |
| `BinAbs` | [`OBIN`](#obin) | BinAbs = AbsEntry |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OINC

Inventory counting document header

> The counting document does not change the stock. The difference is posted with the `OIQR` document created from the counting.

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `CountDate` | datetime |  | Count date |
| `Time` | int |  | Count time |
| `CountType` | char | 1 | Counting type (single or multiple counters) |
| `Taker1Type` | int |  | Type of counter 1 (user or employee) |
| `Taker1Id` | int |  | Number of counter 1 |
| `Taker2Type` | int |  | Type of counter 2 |
| `Taker2Id` | int |  | Number of counter 2 |
| `Status` | char | 1 | Document status (O: Open, C: Closed) |
| `Remarks` | ntext |  | Remarks or description |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `CreateDate` | datetime |  | Creation date |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## INC1

Inventory counting document lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemDesc` | nvarchar | 100 | Item name |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BinEntry` | int |  | Internal number of the bin location |
| `InWhsQty` | numeric | 19,6 | System quantity on the count date |
| `Counted` | char | 1 | Counted? (Y: Yes, N: No) |
| `CountQty` | numeric | 19,6 | Counted quantity |
| `Difference` | numeric | 19,6 | Difference |
| `DiffPercen` | numeric | 19,6 | Difference (%) |
| `InvUoM` | char | 1 | Inventory unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `UomQty` | numeric | 19,6 | Quantity counted in the unit of measure |
| `BarCode` | nvarchar | 254 | Bar code |
| `Freeze` | char | 1 | Freeze the item? (Y: Yes, N: No) |
| `CountDate` | datetime |  | Count date |
| `CountTime` | int |  | Count time |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `TargetType` | int |  | Object type of the target document |
| `TargetEntr` | int |  | Internal number of the target document |
| `TargetLine` | int |  | Line number of the target document |
| `Remark` | nvarchar | 254 | Remarks or description |
| `ProjCode` | nvarchar | 20 | Project code |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `BinEntry` | [`OBIN`](#obin) | BinEntry = AbsEntry |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |

## INC2

Unit of measure details of the counting line

**Primary key:** `DocEntry, LineNum, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Subline number |
| `BarCode` | nvarchar | 254 | Bar code |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `UomQty` | numeric | 19,6 | Quantity in the unit of measure |
| `ItmsPerUnt` | numeric | 19,6 | Number of inventory units in the unit of measure |
| `CountQty` | numeric | 19,6 | Counted quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## INC3

Serial/batch details of the counting line

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `SnbIndex` | int |  | Serial/batch order |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `ObjId` | int |  | Tracking type (10000044: Batch, 10000045: Serial) |
| `ObjAbs` | int |  | Internal number of the serial or batch record |
| `Quantity` | numeric | 19,6 | Counted quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OIQR

Inventory posting header (count differences)

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `DocDueDate` | datetime |  | Due date |
| `CountDate` | datetime |  | Count date |
| `PriceSrc` | int |  | Price source |
| `PriceList` | int |  | Price list number |
| `IOffIncAcc` | nvarchar | 15 | Inventory surplus account |
| `DOffDecAcc` | nvarchar | 15 | Inventory shortage account |
| `JdtNum` | int |  | Internal number of the journal entry |
| `DocTotal` | numeric | 19,6 | Document total |
| `Reference` | nvarchar | 11 | Reference 1 |
| `Reference2` | nvarchar | 11 | Reference 2 |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `Status` | char | 1 | Status |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `FinncPriod` | int |  | Internal number of the posting period |
| `CreateDate` | datetime |  | Creation date |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | IOffIncAcc = AcctCode |
| `DOffDecAcc` | [`OACT`](01-finans.md#oact) | DOffDecAcc = AcctCode |
| `JdtNum` | [`OJDT`](01-finans.md#ojdt) | JdtNum = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## IQR1

Inventory posting lines (count differences)

**Primary key:** `DocEntry, DocLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocLineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BinEntry` | int |  | Internal number of the bin location |
| `OnHandBef` | numeric | 19,6 | Quantity before posting |
| `CountQty` | numeric | 19,6 | Counted quantity |
| `Quantity` | numeric | 19,6 | Difference quantity |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `DocTotal` | numeric | 19,6 | Line amount |
| `InvntryUom` | nvarchar | 100 | Inventory unit of measure |
| `BaseType` | int |  | Object type of the base document; -1 if there is none |
| `BaseEntry` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |
| `Remark` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIQR`](#oiqr) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `BinEntry` | [`OBIN`](#obin) | BinEntry = AbsEntry |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OIQI

Inventory opening balance document header

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `PriceSrc` | char | 1 | Price source |
| `PriceList` | int |  | Price list number |
| `IOffIncAcc` | nvarchar | 15 | Opening surplus account |
| `DOffDecAcc` | nvarchar | 15 | Opening shortage account |
| `JdtNum` | int |  | Internal number of the journal entry |
| `DocTotal` | numeric | 19,6 | Document total |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `FinncPriod` | int |  | Internal number of the posting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | IOffIncAcc = AcctCode |
| `JdtNum` | [`OJDT`](01-finans.md#ojdt) | JdtNum = TransId |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | FinncPriod = AbsEntry |

## IQI1

Inventory opening balance lines

**Primary key:** `DocEntry, DocLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocLineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BinEntry` | int |  | Internal number of the bin location |
| `OnHandBef` | numeric | 19,6 | Quantity before posting |
| `Quantity` | numeric | 19,6 | Opening quantity |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `DocTotal` | numeric | 19,6 | Line amount |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIQI`](#oiqi) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `BinEntry` | [`OBIN`](#obin) | BinEntry = AbsEntry |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OMRV

Inventory revaluation header

**Primary key:** `DocEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `TaxDate` | datetime |  | Document date (the date printed on the document) |
| `RevalType` | char | 1 | Revaluation type (P: Price change, M: Debit/credit) |
| `RIncmAcct` | nvarchar | 15 | Value increase account |
| `RExpnAcct` | nvarchar | 15 | Value decrease account |
| `Ref1` | nvarchar | 11 | Reference 1 |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `TransId` | int |  | Internal number of the journal entry |
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `CreateDate` | datetime |  | Creation date |
| `UserSign` | smallint |  | Internal number of the user who created the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `RIncmAcct` | [`OACT`](01-finans.md#oact) | RIncmAcct = AcctCode |
| `RExpnAcct` | [`OACT`](01-finans.md#oact) | RExpnAcct = AcctCode |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | TransId = TransId |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## MRV1

Inventory revaluation lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `Dscription` | nvarchar | 100 | Item or service description |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity |
| `ROnHand` | numeric | 19,6 | Quantity in stock |
| `RActPrice` | numeric | 19,6 | Current cost |
| `Price` | numeric | 19,6 | New price |
| `LineTotal` | numeric | 19,6 | Line amount |
| `RToStock` | numeric | 19,6 | Amount added to or deducted from the inventory value |
| `EvalSystem` | char | 1 | Valuation method |
| `RIncmAcct` | nvarchar | 15 | Value increase account |
| `RDcrmAcct` | nvarchar | 15 | Value decrease account |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OMRV`](#omrv) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## MRV2

FIFO layers of the revaluation

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BaseLine` | int |  | Number of the revaluation line |
| `LineNum` | int |  | Line number |
| `Quantity` | numeric | 19,6 | Quantity |
| `Price` | numeric | 19,6 | New price |
| `RActPrice` | numeric | 19,6 | Current cost |
| `RToStock` | numeric | 19,6 | Amount added to or deducted from the inventory value |
| `IVLTransSe` | int |  | Sequence number of the valuation transaction |
| `IVLLayerID` | int |  | Layer number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OMRV`](#omrv) | DocEntry = DocEntry |
| `IVLTransSe` | [`OIVL`](#oivl) | IVLTransSe = TransSeq |

## OPKL

Pick list header

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Pick list number |
| `Name` | nvarchar | 155 | Picker |
| `PickDate` | datetime |  | Pick date |
| `Status` | char | 1 | Status (R: Released for picking, P: Partially picked, Y: Picked, D: Partially delivered, C: Closed) |
| `OwnerCode` | smallint |  | Number of the owning user |
| `OwnerName` | nvarchar | 155 | Name of the owner |
| `Remarks` | ntext |  | Remarks or description |
| `Canceled` | char | 1 | Canceled? (Y: Yes, N: No) |
| `Printed` | char | 1 | Printed? (Y: Yes, N: No) |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OwnerCode` | [`OUSR`](17-yonetim.md#ousr) | OwnerCode = USERID |

## PKL1

Pick list lines

**Primary key:** `AbsEntry, PickEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Pick list number |
| `PickEntry` | int |  | Line number |
| `OrderEntry` | int |  | Internal number of the order document |
| `OrderLine` | int |  | Number of the order line |
| `BaseObject` | int |  | Object type of the order document (17: Sales order, 13: Reserve invoice, 202: Production order) |
| `RelQtty` | numeric | 19,6 | Quantity released for picking |
| `PickQtty` | numeric | 19,6 | Picked quantity |
| `PickStatus` | char | 1 | Line status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPKL`](#opkl) | AbsEntry = AbsEntry |
| `OrderEntry` | [`ORDR`](03-satis.md#ordr) | OrderEntry = DocEntry, BaseObject = 17 |

## PKL2

Bin and serial/batch details of the pick list line

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Pick list number |
| `PickEntry` | int |  | Line number |
| `Pkl2LinNum` | int |  | Number of the detail line |
| `ItemCode` | nvarchar | 50 | Item code |
| `BinAbs` | int |  | Internal number of the bin location |
| `ManagedBy` | int |  | Tracking type |
| `SnBEntry` | int |  | Internal number of the serial or batch record |
| `RelQtty` | numeric | 19,6 | Quantity released for picking |
| `PickQtty` | numeric | 19,6 | Picked quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AbsEntry` | [`OPKL`](#opkl) | AbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `BinAbs` | [`OBIN`](#obin) | BinAbs = AbsEntry |

## OBCD

Bar codes

> An item can have several bar codes for each unit of measure. The default bar code is also in `OITM.CodeBars`.

**Primary key:** `BcdEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `BcdEntry` | int |  | Internal number of the bar code |
| `BcdCode` | nvarchar | 254 | Bar code |
| `BcdName` | nvarchar | 100 | Bar code description |
| `ItemCode` | nvarchar | 50 | Item code |
| `UomEntry` | int |  | Internal number of the unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](#ouom) | UomEntry = UomEntry |

## OUOM

Units of measure

> `UomEntry = -1` is the manual unit of measure (without a group).

**Primary key:** `UomEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UomEntry` | int |  | Internal number of the unit of measure |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `UomName` | nvarchar | 100 | Unit of measure name |
| `Length1` | numeric | 19,6 | Length |
| `Width1` | numeric | 19,6 | Width |
| `Height1` | numeric | 19,6 | Height |
| `Volume` | numeric | 19,6 | Volume |
| `Weight1` | numeric | 19,6 | Weight |
| `IntSymbol` | nvarchar | 20 | International symbol |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OUGP

Unit of measure groups

**Primary key:** `UgpEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UgpEntry` | int |  | Internal number of the unit of measure group |
| `UgpCode` | nvarchar | 20 | Group code |
| `UgpName` | nvarchar | 100 | Group name |
| `BaseUom` | int |  | Internal number of the base unit of measure |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `BaseUom` | [`OUOM`](#ouom) | BaseUom = UomEntry |

## UGP1

Conversions of the unit of measure group

> Conversion: `AltQty` units of `UomEntry` equal `BaseQty` base units.

**Primary key:** `UgpEntry, UomEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UgpEntry` | int |  | Internal number of the unit of measure group |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `AltQty` | numeric | 19,6 | Quantity in the alternative unit |
| `BaseQty` | numeric | 19,6 | Equivalent in the base unit |
| `LineNum` | int |  | Line number |
| `IsActive` | char |  | Active? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `UgpEntry` | [`OUGP`](#ougp) | UgpEntry = UgpEntry |
| `UomEntry` | [`OUOM`](#ouom) | UomEntry = UomEntry |

## OLGT

Units of length

**Primary key:** `UnitCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UnitCode` | smallint |  | Unit number |
| `UnitDisply` | nvarchar | 2 | Unit abbreviation |
| `UnitName` | nvarchar | 20 | Unit name |
| `SizeInMM` | numeric | 19,6 | Equivalent in millimeters |
| `VolDisply` | nvarchar | 3 | Volume unit display |

## OWGT

Units of weight

**Primary key:** `UnitCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UnitCode` | smallint |  | Unit number |
| `UnitDisply` | nvarchar | 2 | Unit abbreviation |
| `UnitName` | nvarchar | 20 | Unit name |
| `WightInMG` | numeric | 19,6 | Equivalent in milligrams |

## ITM2

Preferred vendors of the item

**Primary key:** `ItemCode, VendorCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `VendorCode` | nvarchar | 15 | Vendor code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | VendorCode = CardCode |

## ITM4

Packages of the item per unit of measure

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `UomType` | char | 1 | Use of the unit (sales, purchasing, inventory) |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `PkgCode` | int |  | Package type number |
| `QtyPerPack` | numeric | 19,6 | Quantity in the package |
| `Length1` | numeric | 19,6 | Length |
| `Width1` | numeric | 19,6 | Width |
| `Height1` | numeric | 19,6 | Height |
| `Volume` | numeric | 19,6 | Volume |
| `Weight1` | numeric | 19,6 | Weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](#ouom) | UomEntry = UomEntry |
| `PkgCode` | [`OPKG`](#opkg) | PkgCode = PkgCode |

## ITM12

Dimensions and weights of the item per unit of measure

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `UomType` | char | 1 | Use of the unit (sales, purchasing, inventory) |
| `UomEntry` | int |  | Internal number of the unit of measure |
| `BcdEntDft` | int |  | Internal number of the default bar code |
| `PkgCodeDft` | int |  | Default package type |
| `Length1` | numeric | 19,6 | Length |
| `Width1` | numeric | 19,6 | Width |
| `Height1` | numeric | 19,6 | Height |
| `Volume` | numeric | 19,6 | Volume |
| `Weight1` | numeric | 19,6 | Weight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `UomEntry` | [`OUOM`](#ouom) | UomEntry = UomEntry |
| `BcdEntDft` | [`OBCD`](#obcd) | BcdEntDft = BcdEntry |

## OPKG

Package types

**Primary key:** `PkgCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PkgCode` | int |  | Package type number |
| `PkgType` | nvarchar | 30 | Package type name |
| `Length1` | numeric | 19,6 | Length |
| `Width1` | numeric | 19,6 | Width |
| `Height1` | numeric | 19,6 | Height |
| `Volume` | numeric | 19,6 | Volume |
| `Weight1` | numeric | 19,6 | Weight |

## OALI

Alternative items

**Primary key:** `OrigItem, AltItem`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `OrigItem` | nvarchar | 50 | Original item code |
| `AltItem` | nvarchar | 50 | Alternative item code |
| `Match` | numeric | 19,6 | Match rate (%) |
| `Remarks` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `OrigItem` | [`OITM`](#oitm) | OrigItem = ItemCode |
| `AltItem` | [`OITM`](#oitm) | AltItem = ItemCode |

## OSCN

Business partner catalog numbers

**Primary key:** `ItemCode, CardCode, Substitute`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `CardCode` | nvarchar | 15 | Business partner code |
| `Substitute` | nvarchar | 50 | Item code used by the business partner |
| `Descriptio` | nvarchar |  | Remarks or description |
| `IsDefault` | char |  | Default? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | CardCode = CardCode |

## OCYC

Recurrence cycles (such as counting and MRP)

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | smallint |  | Cycle number |
| `Name` | nvarchar | 20 | Cycle name |
| `Frequency` | char | 1 | Recurrence frequency |
| `Day` | int |  | Day |
| `Hour` | int |  | Time |
| `NextDate` | datetime |  | Next date |
| `Interval` | int |  | Interval |
| `EndType` | char | 1 | End type |
| `SeEndDat` | datetime |  | End date |

## OCCS

Warehouse counting cycle settings

**Primary key:** `WhsCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `CycleType` | char | 1 | Cycle type |
| `CycleBy` | smallint |  | What the cycle is based on |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## INC4

Team counters in the inventory counting

**Primary key:** `DocEntry, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `CounterNum` | int |  | Order of the counter |
| `CounteType` | int |  | Type of the counter (12: User, 171: Employee) |
| `CounterId` | int |  | Number of the counter |
| `CounteName` | nvarchar | 155 | Name of the counter |
| `VisOrder` | int |  | Order of the line on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## INC8

Individual counters in the inventory counting

**Primary key:** `DocEntry, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `CounterNum` | int |  | Order of the counter |
| `CounteType` | int |  | Type of the counter (12: User, 171: Employee) |
| `CounterId` | int |  | Number of the counter |
| `CounteName` | nvarchar | 155 | Name of the counter |
| `VisOrder` | int |  | Order of the line on screen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## INC5

Quantities counted by teams in the inventory counting

**Primary key:** `DocEntry, LineNum, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `CounterNum` | int |  | Order of the counter |
| `TotalQty` | numeric | 19,6 | Quantity counted (inventory unit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## INC9

Quantities counted by individuals in the inventory counting

**Primary key:** `DocEntry, LineNum, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `CounterNum` | int |  | Order of the counter |
| `TotalQty` | numeric | 19,6 | Quantity counted (inventory unit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## INC6

Unit of measure details of the quantities counted by teams

**Primary key:** `DocEntry, LineNum, ChildNum, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Subline number |
| `CounterNum` | int |  | Order of the counter |
| `UomQty` | numeric | 19,6 | Quantity counted in the unit of measure |
| `InvtQty` | numeric | 19,6 | Quantity counted in the inventory unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## INC10

Unit of measure details of the quantities counted by individuals

**Primary key:** `DocEntry, LineNum, ChildNum, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Subline number |
| `CounterNum` | int |  | Order of the counter |
| `UomQty` | numeric | 19,6 | Quantity counted in the unit of measure |
| `InvtQty` | numeric | 19,6 | Quantity counted in the inventory unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## INC7

Serial and batch numbers counted by teams in the inventory counting

**Primary key:** `DocEntry, LineNum, SnbIndex, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `SnbIndex` | int |  | Order of the serial/batch line |
| `ObjId` | int |  | Tracking type (10000044: Batch, 10000045: Serial) |
| `ObjAbs` | int |  | Internal number of the serial or batch record |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity |
| `CounterNum` | int |  | Order of the counter |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## INC11

Serial and batch numbers counted by individuals in the inventory counting

**Primary key:** `DocEntry, LineNum, SnbIndex, CounterNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `SnbIndex` | int |  | Order of the serial/batch line |
| `ObjId` | int |  | Tracking type (10000044: Batch, 10000045: Serial) |
| `ObjAbs` | int |  | Internal number of the serial or batch record |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity |
| `CounterNum` | int |  | Order of the counter |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## INC12

Referenced documents of the inventory counting

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `RefDocEntr` | int |  | Internal number of the referenced document |
| `RefDocNum` | int |  | Number of the referenced document |
| `RefObjType` | nvarchar |  | Object type of the referenced document |
| `ExtDocNum` | nvarchar |  | External document number |
| `IssueDate` | datetime |  | Date of the referenced document |
| `Remark` | nvarchar |  | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OINC`](#oinc) | DocEntry = DocEntry |

## OICD

Inventory counting drafts

> Counting documents that are under approval or not yet posted. The structure is the same as `OINC`.

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `CountDate` | datetime |  | Count date |
| `Time` | int |  | Count time |
| `CountType` | char | 1 | Counting type (single counter or multiple counters) |
| `Taker1Type` | int |  | Type of the counter (12: User, 171: Employee) |
| `Taker1Id` | int |  | Number of the counter |
| `Status` | char | 1 | Status (O: Open, C: Closed) |
| `WddStatus` | char | 1 | Approval status |
| `DiffQty` | numeric | 19,6 | Total difference quantity |
| `DiffPercen` | numeric | 19,6 | Total difference (%) |
| `Ref2` | nvarchar | 11 | Reference 2 |
| `Remarks` | ntext |  | Remarks or description |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## ICD1

Inventory counting draft lines

**Primary key:** `DocEntry, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemDesc` | nvarchar | 100 | Item name |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BinEntry` | int |  | Internal number of the bin location |
| `Freeze` | char | 1 | Item frozen? |
| `InWhsQty` | numeric | 19,6 | Warehouse quantity on the count date |
| `Counted` | char | 1 | Counted? |
| `CountQty` | numeric | 19,6 | Counted quantity |
| `Difference` | numeric | 19,6 | Difference |
| `DiffPercen` | numeric | 19,6 | Difference (%) |
| `InvUoM` | char | 1 | Inventory unit of measure |
| `BarCode` | nvarchar | 254 | Bar code |
| `LineStatus` | char | 1 | Line status (O: Open, C: Closed) |
| `Remark` | nvarchar | 254 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OICD`](#oicd) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `BinEntry` | [`OBIN`](#obin) | BinEntry = AbsEntry |

## OIPD

Inventory posting drafts

> Count differences that are under approval or not yet posted. The structure is the same as `OIQR`.

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `Status` | char | 1 | Status |
| `WddStatus` | char | 1 | Approval status |
| `IOffIncAcc` | nvarchar | 15 | Increase offset account |
| `DOffDecAcc` | nvarchar | 15 | Decrease offset account |
| `PriceSrc` | int |  | Price source |
| `PriceList` | int |  | Price list number |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `Reference` | nvarchar | 11 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `CreateDate` | datetime |  | Creation date |
| `JdtNum` | int |  | Internal number of the journal entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | IOffIncAcc = AcctCode |
| `DOffDecAcc` | [`OACT`](01-finans.md#oact) | DOffDecAcc = AcctCode |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## IPD1

Inventory posting drafts: lines

**Primary key:** `DocEntry, DocLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocLineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BinEntry` | int |  | Internal number of the bin location |
| `OnHandBef` | numeric | 19,6 | Quantity before posting |
| `Quantity` | numeric | 19,6 | Quantity difference |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `DocTotal` | numeric | 19,6 | Line amount |
| `IOffIncAcc` | nvarchar | 15 | Increase offset account |
| `DOffDecAcc` | nvarchar | 15 | Decrease offset account |
| `BarCode` | nvarchar | 254 | Bar code |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIPD`](#oipd) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## OIOD

Inventory opening balance drafts

> Opening balance documents that are under approval or not yet posted. The structure is the same as `OIQI`.

**Primary key:** `DocEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocNum` | int |  | Document number (shown on screen) |
| `Series` | int |  | Numbering series |
| `DocDate` | datetime |  | Posting date |
| `Status` | char | 1 | Status |
| `WddStatus` | char | 1 | Approval status |
| `IOffIncAcc` | nvarchar | 15 | Increase offset account |
| `DOffDecAcc` | nvarchar | 15 | Decrease offset account |
| `PriceSrc` | char | 1 | Price source |
| `PriceList` | int |  | Price list number |
| `DocTotal` | numeric | 19,6 | Document total including tax (local currency) |
| `Reference` | nvarchar | 11 | Reference |
| `Comments` | nvarchar | 254 | Remarks or description |
| `JrnlMemo` | nvarchar | 50 | Journal entry remarks |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `CreateDate` | datetime |  | Creation date |
| `JdtNum` | int |  | Internal number of the journal entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `IOffIncAcc` | [`OACT`](01-finans.md#oact) | IOffIncAcc = AcctCode |
| `DOffDecAcc` | [`OACT`](01-finans.md#oact) | DOffDecAcc = AcctCode |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## IOD1

Inventory opening balance drafts: lines

**Primary key:** `DocEntry, DocLineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `DocLineNum` | int |  | Line number |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemName` | nvarchar | 100 | Item name |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `BinEntry` | int |  | Internal number of the bin location |
| `OnHandBef` | numeric | 19,6 | Quantity before posting |
| `Quantity` | numeric | 19,6 | Quantity difference |
| `Price` | numeric | 19,6 | Unit price |
| `Currency` | nvarchar | 3 | Currency |
| `DocTotal` | numeric | 19,6 | Line amount |
| `IOffIncAcc` | nvarchar | 15 | Increase offset account |
| `DOffDecAcc` | nvarchar | 15 | Decrease offset account |
| `BarCode` | nvarchar | 254 | Bar code |
| `OcrCode` | nvarchar | 8 | Distribution rule of dimension 1 (cost center) |
| `Project` | nvarchar | 20 | Project code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIOD`](#oiod) | DocEntry = DocEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | OcrCode = OcrCode |
| `Project` | [`OPRJ`](01-finans.md#oprj) | Project = PrjCode |

## IQR2

Unit of measure details of the inventory posting

**Primary key:** `DocEntry, LineNum, ChildNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `ChildNum` | int |  | Subline number |
| `BarCode` | nvarchar | 254 | Bar code |
| `UomCode` | nvarchar | 20 | Unit of measure code |
| `UomQty` | numeric | 19,6 | Quantity counted in the unit of measure |
| `ItmsPerUnt` | numeric | 19,6 | Number of inventory units in the unit |
| `CountQty` | numeric | 19,6 | Quantity counted in the inventory unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIQR`](#oiqr) | DocEntry = DocEntry |

## IQR3

Serial and batch details of the inventory posting

**Primary key:** `DocEntry, LineNum, SnbIndex *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `SnbIndex` | int |  | Order of the serial/batch line |
| `ObjId` | int |  | Tracking type (10000044: Batch, 10000045: Serial) |
| `ObjAbs` | int |  | Internal number of the serial or batch record |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIQR`](#oiqr) | DocEntry = DocEntry |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## IQI2

Serial and batch details of the opening balance

**Primary key:** `DocEntry, LineNum, SnbIndex *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `LineNum` | int |  | Line number |
| `SnbIndex` | int |  | Order of the serial/batch line |
| `ObjId` | int |  | Tracking type (10000044: Batch, 10000045: Serial) |
| `ObjAbs` | int |  | Internal number of the serial or batch record |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Quantity` | numeric | 19,6 | Quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OIQI`](#oiqi) | DocEntry = DocEntry |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## CCS1

Settings and next count date of the cycle count schedule per warehouse

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry` | int |  | Internal number of the count schedule |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `CycleCode` | smallint |  | Counting cycle code |
| `NextDate` | datetime |  | Next count date |
| `Time` | smallint |  | Alert time |
| `Alert` | char | 1 | Send an alert? |
| `DestUser` | smallint |  | User to be alerted |
| `ExcldZrQty` | char | 1 | Skip items with zero stock? |
| `Alerted` | char | 1 | Alert sent? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `CycleCode` | [`OCYC`](#ocyc) | CycleCode = Code |
| `DestUser` | [`OUSR`](17-yonetim.md#ousr) | DestUser = USERID |

## OIGW

Default bin of the item group in the warehouse

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItmsGrpCod` | smallint |  | Item group number |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `DftBinAbs` | int |  | Internal number of the default bin location |
| `DftBinEnfd` | char | 1 | Default bin mandatory? |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItmsGrpCod` | [`OITB`](#oitb) | ItmsGrpCod = ItmsGrpCod |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |
| `DftBinAbs` | [`OBIN`](#obin) | DftBinAbs = AbsEntry |

## IVL2

Inventory valuation details of the components used in production

**Primary key:** `Transseq, LineID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transseq` | int |  | Number of the inventory valuation transaction |
| `LineID` | int |  | Line number |
| `MessageID` | int |  | Message number of the inventory record |
| `ItemCode` | nvarchar | 50 | Item code |
| `ItemType` | int |  | Component type (4: Item, 290: Resource) * |
| `POLine` | int |  | Line number of the production order |
| `LocCode` | nvarchar | 8 | Location (warehouse) code |
| `Quantity` | numeric | 19,6 | Quantity |
| `TotalLC` | numeric | 19,6 | Amount (local currency) |
| `LayerId` | int |  | FIFO layer number |
| `BaseType` | int |  | Object type of the source transaction |
| `BaseAbsEnt` | int |  | Internal number of the base document |
| `BaseLine` | int |  | Line number of the base document |
| `StgSeqNum` | int |  | Order of the production stage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Transseq` | [`OIVL`](#oivl) | Transseq = TransSeq |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## OSRW

Additional attributes of the serial number in the warehouse

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `MdAbsEntry` | int |  | Internal number of the serial number record |
| `SysNumber` | int |  | System number of the serial number |
| `ItemCode` | nvarchar | 50 | Item code |
| `WhsCode` | nvarchar | 8 | Warehouse code |
| `Location` | nvarchar | 100 | Location in the warehouse |
| `UpdateDate` | datetime |  | Date of the last change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MdAbsEntry` | [`OSRN`](#osrn) | MdAbsEntry = AbsEntry |
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |
| `WhsCode` | [`OWHS`](#owhs) | WhsCode = WhsCode |

## OBTL

Bin transactions: inventory transactions broken down by bin

> Shows how the bin stock came about. The current bin quantity is in `OIBQ`.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `MessageID` | int |  | Message number of the inventory record |
| `BinAbs` | int |  | Internal number of the bin location |
| `SnBMDAbs` | int |  | Internal number of the serial or batch record |
| `Quantity` | numeric | 19,6 | Quantity (receipt positive, issue negative) |
| `ITLEntry` | int |  | Number of the serial/batch transaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `MessageID` | [`OILM`](#oilm) | MessageID = MessageID |
| `BinAbs` | [`OBIN`](#obin) | BinAbs = AbsEntry |
| `ITLEntry` | [`OITL`](#oitl) | ITLEntry = LogEntry |

## MRV3

Serial and batch details of the inventory revaluation

**Primary key:** `DocEntry, BaseLine, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DocEntry` | int |  | Internal number of the document (record key) |
| `BaseLine` | int |  | Line number of the revaluation document |
| `LineNum` | int |  | Line number |
| `SNBNum` | nvarchar | 36 | Serial or batch number |
| `SnbSysNum` | int |  | System number of the serial or batch |
| `SnbAbsEnt` | int |  | Internal number of the serial or batch record |
| `SnbQty` | numeric | 19,6 | Quantity |
| `CurrCost` | numeric | 19,6 | Old cost |
| `NewCost` | numeric | 19,6 | New cost |
| `DebCred` | numeric | 19,6 | Debit or credit amount |
| `RToStock` | numeric | 19,6 | Revaluation amount posted to stock |
| `ExpiryDate` | datetime |  | Expiration date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `DocEntry` | [`OMRV`](#omrv) | DocEntry = DocEntry |

## OBVL

Serial and batch valuation records (serial/batch cost method)

> Filled only for items with the serial/batch valuation method (`OITM.EvalSystem = 'B'`).

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `SysNumber` | int |  | System number of the serial or batch |
| `DistNumber` | nvarchar | 36 | Serial or batch number |
| `MdAbsEntry` | int |  | Internal number of the serial or batch record |
| `ManagedBy` | int |  | Tracking type (10000044: Batch, 10000045: Serial) |
| `DocType` | int |  | Object type of the transaction |
| `DocEntry` | int |  | Internal number of the document |
| `DocLineNum` | int |  | Line number of the document |
| `Quantity` | numeric | 19,6 | Quantity |
| `CalcPrice` | numeric | 19,6 | Calculated unit cost |
| `TransValue` | numeric | 19,6 | Value of the transaction |
| `InvValue` | numeric | 19,6 | Inventory value |
| `CogsValue` | numeric | 19,6 | Cost of goods sold |
| `PriceDiff` | numeric | 19,6 | Price difference |
| `Balance` | numeric | 19,6 | Value balance of the batch |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## ODBN

Batch records in draft documents

> When the document is posted, the record is written to `OBTN`.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `itemName` | nvarchar | 100 | Item name |
| `SysNumber` | int |  | System number |
| `DistNumber` | nvarchar | 36 | Serial or batch number |
| `MnfSerial` | nvarchar | 36 | Manufacturer serial number or batch attribute 1 |
| `LotNumber` | nvarchar | 36 | Lot number or batch attribute 2 |
| `ExpDate` | datetime |  | Expiration date |
| `MnfDate` | datetime |  | Manufacturing date |
| `InDate` | datetime |  | Admission date |
| `Status` | char | 1 | Status (0: Released, 1: Not accessible, 2: Locked) |
| `Quantity` | numeric | 19,6 | Quantity |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## ODSN

Serial number records in draft documents

> When the document is posted, the record is written to `OSRN`.

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `ItemCode` | nvarchar | 50 | Item code |
| `itemName` | nvarchar | 100 | Item name |
| `SysNumber` | int |  | System number |
| `DistNumber` | nvarchar | 36 | Serial or batch number |
| `MnfSerial` | nvarchar | 36 | Manufacturer serial number or batch attribute 1 |
| `LotNumber` | nvarchar | 36 | Lot number or batch attribute 2 |
| `ExpDate` | datetime |  | Expiration date |
| `MnfDate` | datetime |  | Manufacturing date |
| `InDate` | datetime |  | Admission date |
| `Status` | char | 1 | Status (0: Released, 1: Not accessible, 2: Locked) |
| `Quantity` | numeric | 19,6 | Quantity |
| `CreateDate` | datetime |  | Creation date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## ITM10

Intrastat data of the item (EU trade reporting)

> Used only in EU localizations.

**Primary key:** `ItemCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Item code |
| `ISCommCode` | int |  | Commodity code |
| `ISOriCntry` | nvarchar | 3 | Country of origin |
| `ISFactor` | numeric | 19,6 | Supplementary unit factor |
| `ISNaTraImp` | int |  | Nature of transaction for imports |
| `ISNaTraExp` | int |  | Nature of transaction for exports |
| `ISStProImp` | int |  | Statistical procedure code for imports |
| `ISStProExp` | int |  | Statistical procedure code for exports |
| `ISSerCode` | int |  | Service code |
| `ISItemType` | char | 1 | Item type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ItemCode` | [`OITM`](#oitm) | ItemCode = ItemCode |

## ODMC

Criteria used in advanced G/L account determination (inventory)

> The rules that choose the G/L account by criteria such as item, warehouse and business partner group are in `OGAR`.

**Primary key:** `DmcId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `DmcId` | smallint |  | Criterion number |
| `DmcAlias` | nvarchar | 100 | Criterion field |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Priority` | smallint |  | Priority order |
| `AdvRulCol` | smallint |  | Corresponding field in the rule table |
| `IsUDF` | char | 1 | User-defined field? |
| `UpdateDate` | datetime |  | Date of the last change |
