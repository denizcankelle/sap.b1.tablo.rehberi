# Business Partners

[← Home](../README.md) · [Türkçe](../../moduller/02-is-ortaklari.md) · 40 tables

| Table | Description |
|---|---|
| [`OCRD`](#ocrd) | Business partner master data: customer, vendor and lead records |
| [`CRD1`](#crd1) | Bill-to and ship-to addresses of the business partner |
| [`CRD2`](#crd2) | Payment methods available to the business partner |
| [`CRD3`](#crd3) | Control accounts of the business partner |
| [`CRD4`](#crd4) | Withholding tax codes allowed for the business partner |
| [`CRD5`](#crd5) | Payment dates of the business partner |
| [`CRD7`](#crd7) | Country-specific tax IDs of business partner addresses |
| [`CRD8`](#crd8) | Assignment of the business partner to branches |
| [`OCRB`](#ocrb) | Bank accounts of the business partner |
| [`OCPR`](#ocpr) | Contact persons |
| [`OEGP`](#oegp) | Email groups |
| [`OCRG`](#ocrg) | Customer and vendor groups |
| [`OCQG`](#ocqg) | Names of the business partner properties |
| [`OCTG`](#octg) | Payment terms |
| [`CTG1`](#ctg1) | Installments of the payment terms |
| [`OCDC`](#ocdc) | Cash discount definitions |
| [`CDC1`](#cdc1) | Days and rates of the cash discount |
| [`OSLP`](#oslp) | Sales employees and buyers |
| [`OCOG`](#ocog) | Commission groups |
| [`OTER`](#oter) | Sales territories |
| [`OOND`](#oond) | Industries |
| [`OSHP`](#oshp) | Shipping types |
| [`OAGP`](#oagp) | Agents |
| [`OBPP`](#obpp) | Business partner priorities |
| [`OPYB`](#opyb) | Payment block reasons |
| [`OIDC`](#oidc) | Document indicators |
| [`ODUT`](#odut) | Dunning terms |
| [`ODUN`](#odun) | Dunning levels |
| [`OHLD`](#ohld) | Holiday calendars |
| [`HLD1`](#hld1) | Holidays |
| [`OCRY`](#ocry) | Countries |
| [`OADF`](#oadf) | Address formats |
| [`OCST`](#ocst) | States or provinces |
| [`OTBP`](#otbp) | Business partners in a campaign target group |
| [`OVTP`](#ovtp) | Vendor types |
| [`OCNT`](#ocnt) | County definitions |
| [`OTOF`](#otof) | Tax offices |
| [`OCMM`](#ocmm) | Means of communication (such as email and phone) |
| [`CRDC`](#crdc) | Means by which the business partner can be reached |
| [`CPRC`](#cprc) | Means by which the contact person can be reached |

## OCRD

Business partner master data: customer, vendor and lead records

> Customers and vendors are not in separate tables; `CardType` tells them apart. If a company is both a customer and a vendor, two records are created and linked with `ConnBP`.

> `Balance` is in local currency. For a customer, a positive balance means the customer owes money.

**Primary key:** `CardCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `CardFName` | nvarchar | 100 | Name in the foreign language |
| `CardType` | char | 1 | Business partner type (C: Customer, S: Vendor, L: Lead) |
| `GroupCode` | smallint |  | Business partner group number |
| `CmpPrivate` | char | 1 | Company or private individual (C: Company, I: Private) * |
| `LicTradNum` | nvarchar | 32 | Tax number (in Türkiye it holds the tax number, VKN, or the national ID, TCKN) |
| `AddID` | nvarchar | 64 | Additional ID number |
| `Currency` | nvarchar | 3 | Currency (##: All currencies) |
| `Balance` | numeric | 19,6 | Current balance (local currency) |
| `BalanceSys` | numeric | 19,6 | Current balance (system currency) |
| `BalanceFC` | numeric | 19,6 | Current balance (foreign currency) |
| `DNotesBal` | numeric | 19,6 | Total of deliveries not yet invoiced |
| `OrdersBal` | numeric | 19,6 | Total of open orders |
| `ChecksBal` | numeric | 19,6 | Total of uncollected checks |
| `CreditLine` | numeric | 19,6 | Credit limit |
| `DebtLine` | numeric | 19,6 | Commitment limit |
| `Discount` | numeric | 19,6 | General discount (%) |
| `GroupNum` | smallint |  | Payment terms |
| `ListNum` | smallint |  | Price list number |
| `PymCode` | nvarchar | 15 | Default payment method |
| `SlpCode` | int |  | Sales employee code |
| `AgentCode` | nvarchar | 32 | Agent code |
| `Territory` | int |  | Territory number |
| `IndustryC` | int |  | Industry number |
| `CommGrCode` | smallint |  | Commission group |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `DebPayAcct` | nvarchar | 15 | Control account (receivables or payables) |
| `DpmClear` | nvarchar | 15 | Down payment clearing account |
| `VatStatus` | char | 1 | Tax status (Y: Liable, N: Exempt, E: EU) * |
| `ECVatGroup` | nvarchar | 8 | Tax group |
| `WTLiable` | char | 1 | Subject to withholding tax? (Y: Yes, N: No) |
| `Address` | nvarchar | 100 | Default bill-to address |
| `ZipCode` | nvarchar | 20 | Postal code |
| `City` | nvarchar | 100 | City |
| `County` | nvarchar | 100 | County |
| `Country` | nvarchar | 3 | Country code |
| `State1` | nvarchar | 3 | State or province of the bill-to address |
| `MailAddres` | nvarchar | 100 | Default ship-to address |
| `MailCity` | nvarchar | 100 | Ship-to city |
| `MailCounty` | nvarchar | 100 | Ship-to county |
| `MailCountr` | nvarchar | 3 | Ship-to country |
| `MailZipCod` | nvarchar | 20 | Ship-to postal code |
| `BillToDef` | nvarchar | 50 | Code of the default bill-to address |
| `ShipToDef` | nvarchar | 50 | Code of the default ship-to address |
| `Phone1` | nvarchar | 20 | Phone 1 |
| `Phone2` | nvarchar | 20 | Phone 2 |
| `Cellular` | nvarchar | 50 | Mobile phone |
| `Fax` | nvarchar | 20 | Fax |
| `E_Mail` | nvarchar | 100 | Email |
| `IntrntSite` | nvarchar | 100 | Website |
| `CntctPrsn` | nvarchar | 90 | Name of the default contact person |
| `BankCode` | nvarchar | 30 | Default bank code |
| `BankCountr` | nvarchar | 3 | Bank country |
| `DflAccount` | nvarchar | 50 | Default bank account |
| `DflIBAN` | nvarchar | 50 | Default IBAN |
| `DflSwift` | nvarchar | 50 | Default SWIFT code |
| `HouseBank` | nvarchar | 30 | Default house bank |
| `HousBnkAct` | nvarchar | 50 | Default house bank account |
| `FatherCard` | nvarchar | 15 | Consolidating business partner |
| `FatherType` | char | 1 | Consolidation type (P: Payment, D: Delivery) |
| `ConnBP` | nvarchar | 15 | Linked customer or vendor record |
| `ShipType` | smallint |  | Shipping type |
| `ProjectCod` | nvarchar | 20 | Project code |
| `DunTerm` | nvarchar | 25 | Dunning terms |
| `validFor` | char | 1 | Active? (Y: Yes, N: No) |
| `validFrom` | datetime |  | Start of the active period |
| `frozenFor` | char | 1 | Inactive? (Y: Yes, N: No) |
| `frozenFrom` | datetime |  | Start of the inactive period |
| `Free_Text` | ntext |  | Notes |
| `QryGroup1` | char | 1 | Is property 1 selected? (Y/N); continues up to 64 |
| `LangCode` | int |  | Document language |
| `Series` | int |  | Numbering series |
| `OwnerCode` | int |  | Employee number of the document owner |
| `AtcEntry` | int |  | Record number of the attachments |
| `DocEntry` | int |  | Internal number of the record |
| `CreateDate` | datetime |  | Creation date |
| `UpdateDate` | datetime |  | Date of the last change |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `Notes` | nvarchar | 100 | Notes |
| `DdctStatus` | char | 1 | Subject to deduction at source? |
| `DdctPrcnt` | numeric | 19,6 | Withholding deduction rate (%) |
| `ValidUntil` | datetime |  | Expiry date of the deduction rate |
| `Chrctrstcs` | int |  | Combined value of the properties |
| `ExMatchNum` | int |  | Last external reconciliation number |
| `InMatchNum` | int |  | Last internal reconciliation number |
| `DNoteBalFC` | numeric | 19,6 | Total of deliveries not yet invoiced (foreign currency) |
| `OrderBalFC` | numeric | 19,6 | Total of open orders (foreign currency) |
| `DNoteBalSy` | numeric | 19,6 | Total of deliveries not yet invoiced (system currency) |
| `OrderBalSy` | numeric | 19,6 | Total of open orders (system currency) |
| `Transfered` | char | 1 | Transferred to the next year? (Y: Yes, N: No) |
| `BalTrnsfrd` | char | 1 | Balance transferred to the next year? |
| `IntrstRate` | numeric | 19,6 | Interest rate applied to debts (%) |
| `PrevYearAc` | char | 1 | Previous-year closing account |
| `RateDifAct` | nvarchar | 15 | Exchange rate difference account |
| `Protected` | char | 1 | Confidential record? |
| `AvrageLate` | smallint |  | Average payment delay (days) |
| `Picture` | nvarchar | 200 | Picture file |
| `DflBranch` | nvarchar | 50 | Default bank branch |
| `Pager` | nvarchar | 30 | Pager |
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
| `DdctOffice` | nvarchar | 10 | Office that approved the deduction |
| `ExportCode` | nvarchar | 8 | Export code |
| `DscntObjct` | smallint |  | Object on which the discount groups are based |
| `DscntRel` | char | 1 | How discounts are combined |
| `SPGCounter` | smallint |  | Discount group counter (technical) |
| `SPPCounter` | int |  | Special price counter (technical) |
| `DdctFileNo` | nvarchar | 9 | Deduction file number |
| `SCNCounter` | smallint |  | Catalog number counter (technical) |
| `MinIntrst` | numeric | 19,6 | Minimum amount for an interest letter |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `OprCount` | int |  | Number of open opportunities |
| `ExemptNo` | nvarchar | 50 | Exemption number |
| `Priority` | int |  | Business partner priority |
| `CreditCard` | smallint |  | Default credit card type |
| `CrCardNum` | nvarchar | 64 | Credit card number |
| `CardValid` | datetime |  | Credit card expiry date |
| `LocMth` | char | 1 | Reconcile in local currency? |
| `validTo` | datetime |  | End of the active period |
| `frozenTo` | datetime |  | End of the inactive period |
| `sEmployed` | char | 1 | Self-employed? |
| `MTHCounter` | int |  | Reconciliation counter (technical) |
| `BNKCounter` | int |  | Bank statement counter (technical) |
| `DdgKey` | int |  | Withholding deduction group |
| `DdtKey` | int |  | Valid deduction hierarchy |
| `ValidComm` | nvarchar | 30 | Active status remarks |
| `FrozenComm` | nvarchar | 30 | Inactive status remarks |
| `chainStore` | char | 1 | Belongs to a chain store? |
| `DiscInRet` | char | 1 | Document discount allowed in returns? |
| `State2` | nvarchar | 3 | Ship-to address: state or province |
| `VatGroup` | nvarchar | 8 | Tax group |
| `LogInstanc` | int |  | Change log instance number |
| `ObjType` | nvarchar | 20 | Object type code |
| `Indicator` | nvarchar | 2 | Indicator |
| `Block` | nvarchar | 100 | Block (neighborhood) |
| `MailBlock` | nvarchar | 100 | Ship-to address: block (neighborhood) |
| `Password` | nvarchar | 32 | Business partner password (old web module) |
| `Deleted` | char | 1 | Deletion flag |
| `IBAN` | nvarchar | 50 | Default IBAN |
| `FormCode` | int |  | 1099 form code (USA) |
| `Box1099` | nvarchar | 20 | 1099 box number (USA) |
| `BackOrder` | char | 1 | Backorders allowed? (Y: Yes, N: No) |
| `PartDelivr` | char | 1 | Partial delivery allowed? (Y: Yes, N: No) |
| `DunnLevel` | int |  | Dunning level |
| `DunnDate` | datetime |  | Date of the last dunning letter |
| `BlockDunn` | char | 1 | Block dunning letters? (Y: Yes, N: No) |
| `CollecAuth` | char | 1 | Collection authorization given? |
| `DME` | nvarchar | 5 | Bank data exchange ID |
| `InstrucKey` | nvarchar | 30 | Bank instruction key |
| `SinglePaym` | char | 1 | Pay each document separately? |
| `ISRBillId` | nvarchar | 9 | ISR biller ID (payment slip) (Switzerland) |
| `PaymBlock` | char | 1 | Payment blocked? (Y: Yes, N: No) |
| `RefDetails` | nvarchar | 20 | Bank reference details |
| `OwnerIdNum` | nvarchar | 15 | ID number of the account holder |
| `PyBlckDesc` | int |  | Payment block reason |
| `HousBnkCry` | nvarchar | 3 | Country of the house bank |
| `HousBnkBrn` | nvarchar | 50 | Branch of the house bank |
| `SysMatchNo` | int |  | Last system reconciliation number |
| `VatIdUnCmp` | nvarchar | 32 | Unified tax number |
| `TolrncDays` | smallint |  | Tolerance days |
| `SelfInvoic` | char | 1 | Does the buyer issue the invoice (self-invoicing)? |
| `DeferrTax` | char | 1 | Deferred tax? |
| `LetterNum` | nvarchar | 20 | Number of the tax exemption letter |
| `MaxAmount` | numeric | 19,6 | Maximum exemption amount |
| `FromDate` | datetime |  | Start date |
| `ToDate` | datetime |  | End date |
| `CrtfcateNO` | nvarchar | 20 | Certificate number |
| `ExpireDate` | datetime |  | Expiry date of the certificate |
| `NINum` | nvarchar | 20 | National registration number |
| `AccCritria` | char | 1 | Accrual basis? |
| `WTCode` | nvarchar | 4 | Withholding tax code |
| `Equ` | char | 1 | Subject to equalization tax? (Spain) |
| `HldCode` | nvarchar | 20 | Holiday calendar |
| `MltMthNum` | int |  | Last multiple reconciliation number |
| `TypWTReprt` | char | 1 | Business partner type in the withholding tax report |
| `VATRegNum` | nvarchar | 32 | Tax number of the branch |
| `RepName` | nvarchar | 15 | Representative name |
| `Industry` | ntext |  | Line of business (text) |
| `Business` | ntext |  | Type of business (text) |
| `WTTaxCat` | ntext |  | Withholding tax category |
| `IsDomestic` | char | 1 | Domestic business partner? |
| `IsResident` | char | 1 | Resident? |
| `AutoCalBCG` | char | 1 | Calculate the bank charge automatically? |
| `OtrCtlAcct` | nvarchar | 15 | Other receivable or payable account |
| `AliasName` | ntext |  | Alias name |
| `Building` | ntext |  | Building |
| `MailBuildi` | ntext |  | Ship-to address: building |
| `BoEPrsnt` | nvarchar | 15 | Account for customer bills of exchange presented |
| `BoEDiscnt` | nvarchar | 15 | Account for customer bills of exchange discounted |
| `BoEOnClct` | nvarchar | 15 | Account for bills of exchange on collection |
| `UnpaidBoE` | nvarchar | 15 | Account for unpaid bills of exchange |
| `ITWTCode` | nvarchar | 4 | Income tax withholding code |
| `ChannlBP` | nvarchar | 15 | Channel business partner |
| `DfTcnician` | int |  | Default technician |
| `HousActKey` | int |  | Internal number of the house bank account |
| `Profession` | nvarchar | 50 | Profession |
| `CDPNum` | smallint |  | Number of the closing date procedure |
| `DflBankKey` | int |  | Default bank key |
| `BCACode` | nvarchar | 3 | Bank charge allocation code |
| `UseShpdGd` | char | 1 | Use the shipped goods account? |
| `RegNum` | nvarchar | 32 | Company registration number |
| `VerifNum` | nvarchar | 32 | Withholding tax verification number |
| `BankCtlKey` | nvarchar | 2 | Default bank control key |
| `HousCtlKey` | nvarchar | 2 | House bank control key |
| `AddrType` | nvarchar | 100 | Address type (such as street or avenue) |
| `InsurOp347` | char | 1 | 347 report insurance operation (Spain) |
| `MailAddrTy` | nvarchar | 100 | Ship-to address: address type |
| `StreetNo` | nvarchar | 100 | Street number |
| `MailStrNo` | nvarchar | 100 | Ship-to address: street number |
| `TaxRndRule` | char | 1 | Tax rounding rule |
| `VendTID` | int |  | Vendor type number |
| `ThreshOver` | char | 1 | Ignore the withholding tax threshold? (India) |
| `SurOver` | char | 1 | Ignore the surcharge? (India) |
| `VendorOcup` | nvarchar | 15 | Occupation of the vendor |
| `OpCode347` | char | 1 | 347 report operation code (Spain) |
| `DpmIntAct` | nvarchar | 15 | Down payment interim account |
| `ResidenNum` | char | 1 | Residence number |
| `UserSign2` | smallint |  | Internal number of the user who last changed the record |
| `PlngGroup` | nvarchar | 10 | Planning group |
| `VatIDNum` | nvarchar | 32 | VAT ID number |
| `Affiliate` | char | 1 | Affiliated company? |
| `MivzExpSts` | char | 1 | Mivzak export status (Israel) |
| `HierchDdct` | char | 1 | Hierarchical deduction? |
| `CertWHT` | char | 1 | Has a withholding tax certificate? |
| `CertBKeep` | char | 1 | Has a bookkeeping certificate? |
| `WHShaamGrp` | char | 1 | Withholding tax Shaam group (Israel) |
| `DatevAcct` | nvarchar | 9 | DATEV account (Germany) |
| `DatevFirst` | char | 1 | DATEV first data entry (Germany) |
| `GTSRegNum` | nvarchar | 20 | Golden Tax System registration number (China) |
| `GTSBankAct` | nvarchar | 80 | Golden Tax System bank account (China) |
| `GTSBilAddr` | nvarchar | 80 | Golden Tax System billing address (China) |
| `HsBnkSwift` | nvarchar | 50 | SWIFT code of the house bank |
| `HsBnkIBAN` | nvarchar | 50 | IBAN of the house bank |
| `AutoPost` | char | 1 | Automatic posting type (interest and fee) |
| `IntrAcc` | nvarchar | 15 | Interest account |
| `FeeAcc` | nvarchar | 15 | Fee account |
| `CpnNo` | int |  | Campaign number |
| `NTSWebSite` | smallint |  | e-tax website (South Korea) |
| `Number` | int |  | Number |
| `EDocExpFrm` | int |  | Electronic document file format |
| `TaxIdIdent` | char | 1 | Tax number type |
| `Attachment` | ntext |  | Attachment path |
| `DiscRel` | char | 1 | Relation of the discount groups (such as lowest, highest, average or total) |
| `NoDiscount` | char | 1 | Exclude from discounts? (Y: Yes, N: No) |
| `SCAdjust` | char | 1 | Perform the system currency adjustment? |
| `DflAgrmnt` | int |  | Default blanket agreement |
| `GlblLocNum` | nvarchar | 50 | Global location number (GLN) |
| `SenderID` | nvarchar | 50 | EDI sender ID |
| `RcpntID` | nvarchar | 50 | EDI recipient ID |
| `MainUsage` | int |  | Main usage code (Brazil) |
| `SefazCheck` | char | 1 | Check the status at the tax authority? (Brazil) |
| `ChecksBalL` | numeric |  | Uncollected checks (local currency) |
| `ChecksBalS` | numeric |  | Uncollected checks (system currency) |
| `DateFrom` | datetime |  | Relationship start date |
| `DateTill` | datetime |  | Relationship end date |
| `RelCode` | nvarchar | 2 | Relationship code |
| `OKATO` | nvarchar | 11 | OKATO region code (Russia) |
| `OKTMO` | nvarchar | 12 | OKTMO region code (Russia) |
| `KBKCode` | nvarchar | 20 | Budget classification code (Russia) |
| `TypeOfOp` | char | 1 | Transaction type |
| `MandateID` | nvarchar | 35 | SEPA mandate number |
| `SignDate` | datetime |  | Signature date of the SEPA mandate |
| `Remark1` | int |  | Remark 1 code |
| `ConCerti` | nvarchar | 20 | Reduced tax certificate (India) |
| `TpCusPres` | int |  | How the end consumer is present at the sale (Brazil) |
| `RoleTypCod` | nvarchar | 2 | Role type code |
| `BlockComm` | char | 1 | Block marketing messages? |
| `EmplymntCt` | nvarchar | 2 | Employment category (Italy) |
| `ExcptnlEvt` | nvarchar | 1 | Exceptional event code (Italy) |
| `ExpnPrfFnd` | numeric | 19,6 | Professional fund expenses (Italy) |
| `EdrsFromBP` | char | 1 | Are endorsable checks accepted from this business partner? |
| `EdrsToBP` | char | 1 | Does this business partner accept endorsed checks? |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `UpdateTS` | int |  | Time of the last change (number in HHMMSS format) |
| `EDocGenTyp` | char | 1 | Electronic document generation type |
| `eStreet` | nvarchar | 38 | Electronic document address: street |
| `eStreetNum` | nvarchar | 4 | Electronic document address: street number |
| `eBuildnNum` | int |  | Electronic document address: building number |
| `eZipCode` | nvarchar | 10 | Electronic document address: postal code |
| `eCityTown` | nvarchar | 48 | Electronic document address: city |
| `eCountry` | nvarchar | 3 | Electronic document address: country |
| `eDistrict` | nvarchar | 3 | Electronic document address: county |
| `RepFName` | nvarchar | 20 | First name of the representative |
| `RepSName` | nvarchar | 36 | Last name of the representative |
| `RepCmpName` | nvarchar | 36 | Company name of the representative |
| `RepFisCode` | nvarchar | 16 | Tax code of the representative |
| `RepAddID` | nvarchar | 28 | Additional ID number of the representative |
| `PECAddr` | nvarchar | 254 | Certified email address (Italy) |
| `IPACodePA` | nvarchar | 32 | Public administration recipient code (Italy) |
| `PriceMode` | char | 1 | Price type (net or gross) |
| `EffecPrice` | char | 1 | How the effective price is determined |
| `TxExMxVdTp` | char | 1 | Validation type of the maximum exemption amount |
| `MerchantID` | nvarchar | 15 | Merchant ID |
| `UseBilAddr` | char | 1 | Determine tax by the bill-to address? (India) |
| `NaturalPer` | char | 1 | Natural person? |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `EnAddID` | ntext |  | Encrypted form of ID number 2 |
| `EncryptIV` | nvarchar | 100 | Encryption initialization vector (technical) |
| `EnDflAccnt` | ntext |  | Encrypted form of the default account |
| `EnDflIBAN` | ntext |  | Encrypted form of the default IBAN |
| `EnERD4In` | char | 1 | Calculate exchange rate differences on incoming payments? |
| `EnERD4Out` | char | 1 | Calculate exchange rate differences on outgoing payments? |
| `DflCustomr` | char | 1 | Default customer |
| `TspEntry` | int |  | Default transporter |
| `TspLine` | int |  | Default transport line |
| `AggregDoc` | char |  | Aggregated document? |
| `EBVatExCau` | int |  | VAT exemption reason (electronic books) |
| `DataVers` | int |  | Data version (technical) |
| `LegalText` | nvarchar |  | Legal text |
| `VatResDate` | datetime |  | Date of the VAT exemption decision |
| `VatResCode` | int |  | VAT exemption reason code |
| `EnIBAN` | ntext |  | Encrypted form of the IBAN |
| `DefaultCur` | nvarchar |  | Default currency |
| `VatResName` | nvarchar |  | Authority that granted the VAT exemption |
| `VatResAddr` | nvarchar |  | Address of the authority that granted the VAT exemption |
| `CertDetail` | nvarchar |  | Certificate details |
| `EORINumber` | nvarchar |  | EU customs registration number (EORI) |
| `FCEPmnMean` | char |  | Payment means of the electronic credit invoice (Argentina) |
| `ExLettDate` | datetime |  | Date of the exemption letter |
| `NotRel4MI` | char |  | Exclude from the monthly invoice? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GroupCode` | [`OCRG`](#ocrg) | GroupCode = GroupCode |
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | ListNum = ListNum |
| `SlpCode` | [`OSLP`](#oslp) | SlpCode = SlpCode |
| `Territory` | [`OTER`](#oter) | Territory = territryID |
| `IndustryC` | [`OOND`](#oond) | IndustryC = IndCode |
| `DebPayAcct` | [`OACT`](01-finans.md#oact) | DebPayAcct = AcctCode |
| `ECVatGroup` | [`OVTG`](11-vergi.md#ovtg) | ECVatGroup = Code |
| `Country` | [`OCRY`](#ocry) | Country = Code |
| `FatherCard` | [`OCRD`](#ocrd) | FatherCard = CardCode |
| `ConnBP` | [`OCRD`](#ocrd) | ConnBP = CardCode |
| `ShipType` | [`OSHP`](#oshp) | ShipType = TrnspCode |
| `ProjectCod` | [`OPRJ`](01-finans.md#oprj) | ProjectCod = PrjCode |
| `DunTerm` | [`ODUT`](#odut) | DunTerm = TermCode |
| `LangCode` | [`OLNG`](17-yonetim.md#olng) | LangCode = Code |
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | Series = Series |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | OwnerCode = empID |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | AtcEntry = AbsEntry |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | VatGroup = Code |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |

## CRD1

Bill-to and ship-to addresses of the business partner

> The default address is the code in `OCRD.BillToDef` and `ShipToDef`. Add the `AdresType` condition to the join; the same code can exist in both types.

**Primary key:** `CardCode, Address, AdresType *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `Address` | nvarchar | 50 | Address code (name of the address) |
| `AdresType` | char | 1 | Address type (B: Bill-to, S: Ship-to) |
| `LineNum` | int |  | Line number |
| `Street` | nvarchar | 100 | Street |
| `StreetNo` | nvarchar | 100 | Street number |
| `Block` | nvarchar | 100 | Block (neighborhood) |
| `Building` | ntext |  | Building |
| `Address2` | nvarchar | 50 | Address line 2 |
| `Address3` | nvarchar | 50 | Address line 3 |
| `ZipCode` | nvarchar | 20 | Postal code |
| `City` | nvarchar | 100 | City |
| `County` | nvarchar | 100 | County |
| `State` | nvarchar | 3 | State or province code |
| `Country` | nvarchar | 3 | Country code |
| `LicTradNum` | nvarchar | 32 | Address-specific tax number |
| `TaxOffice` | nvarchar | 50 | Tax office |
| `TaxCode` | nvarchar | 8 | Tax code (in localizations that use tax codes) |
| `AltCrdName` | nvarchar | 100 | Different company name at the address |
| `GlblLocNum` | nvarchar | 50 | Global location number (GLN) |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `LogInstanc` | int |  | Change log instance number |
| `ObjType` | nvarchar | 20 | Object type code |
| `AddrType` | nvarchar | 100 | Address type (such as street or avenue) |
| `AltTaxId` | nvarchar | 32 | Other tax number |
| `Ntnlty` | nvarchar | 100 | Nationality |
| `DIOTNat` | nvarchar | 3 | DIOT nationality (Mexico) |
| `GSTRegnNo` | nvarchar | 15 | Goods and services tax number (India) |
| `GSTType` | int |  | Goods and services tax registration type (India) |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `EncryptIV` | nvarchar |  | Encryption initialization vector (technical) |
| `VatResDate` | datetime |  | Date of the VAT exemption decision |
| `VatResCode` | int |  | VAT exemption reason code |
| `VatResName` | nvarchar |  | Authority that granted the VAT exemption |
| `VatResAddr` | nvarchar |  | Address of the authority that granted the VAT exemption |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `Country` | [`OCRY`](#ocry) | Country = Code |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## CRD2

Payment methods available to the business partner

**Primary key:** `CardCode, LineNum *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `LineNum` | int |  | Line number |
| `PymCode` | nvarchar | 15 | Payment method code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |

## CRD3

Control accounts of the business partner

**Primary key:** `CardCode, AcctType *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `AcctType` | char | 1 | Account type (such as R: Receivable/payable, D: Down payment) * |
| `AcctCode` | nvarchar | 15 | G/L account code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `AcctCode` | [`OACT`](01-finans.md#oact) | AcctCode = AcctCode |

## CRD4

Withholding tax codes allowed for the business partner

**Primary key:** `CardCode, WTCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `WTCode` | nvarchar | 4 | Withholding tax code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | WTCode = WTCode |

## CRD5

Payment dates of the business partner

**Primary key:** `CardCode, PmntDate *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `PmntDate` | nvarchar | 2 | Payment day of the month |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |

## CRD7

Country-specific tax IDs of business partner addresses

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 25 | Business partner code |
| `Address` | nvarchar | 50 | Address code |
| `AddrType` | char | 1 | Address type (B: Bill-to, S: Ship-to) * |
| `TaxId0` | nvarchar | 100 | Country-specific tax ID 0 |
| `TaxId1` | nvarchar | 100 | Country-specific tax ID 1 |
| `TaxId2` | nvarchar | 100 | Country-specific tax ID 2 |
| `TaxId3` | nvarchar | 100 | Country-specific tax ID 3 |
| `TaxId4` | nvarchar | 100 | Country-specific tax ID 4 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `Address` | [`CRD1`](#crd1) | Address = Address |

## CRD8

Assignment of the business partner to branches

**Primary key:** `CardCode, BPLId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `BPLId` | int |  | Branch number (when multiple branches are enabled) |
| `DisabledBP` | char | 1 | Business partner disabled in this branch? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | BPLId = BPLId |

## OCRB

Bank accounts of the business partner

**Primary key:** `Country, BankCode, Account, CardCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `CardCode` | nvarchar | 15 | Business partner code |
| `Country` | nvarchar | 3 | Country of the bank |
| `BankCode` | nvarchar | 30 | Bank code |
| `Account` | nvarchar | 50 | Account number |
| `Branch` | nvarchar | 50 | Bank branch |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT code |
| `AcctName` | nvarchar | 250 | Name of the account holder |
| `ControlKey` | nvarchar | 2 | Control key |
| `MandateID` | nvarchar | 35 | Direct debit mandate number |
| `SignDate` | datetime |  | Signature date of the mandate |
| `City` | nvarchar | 100 | City |
| `Street` | nvarchar | 100 | Street |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `Country` | [`OCRY`](#ocry) | Country = Code |

## OCPR

Contact persons

**Primary key:** `CntctCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CntctCode` | int |  | Internal number of the contact person |
| `CardCode` | nvarchar | 15 | Business partner code |
| `Name` | nvarchar | 50 | Contact person code (short name) |
| `Title` | nvarchar | 10 | Title |
| `FirstName` | nvarchar | 50 | Name |
| `MiddleName` | nvarchar | 50 | Middle name |
| `LastName` | nvarchar | 50 | Last name |
| `Position` | nvarchar | 90 | Position |
| `Address` | nvarchar | 100 | Address |
| `Tel1` | nvarchar | 20 | Phone 1 |
| `Tel2` | nvarchar | 20 | Phone 2 |
| `Cellolar` | nvarchar | 50 | Mobile phone |
| `Fax` | nvarchar | 20 | Fax |
| `E_MailL` | nvarchar | 100 | Email |
| `BirthDate` | datetime |  | Date of birth |
| `Gender` | char | 1 | Gender |
| `Profession` | nvarchar | 50 | Profession |
| `EmlGrpCode` | nvarchar | 20 | Email group |
| `BlockComm` | char | 1 | Marketing communication blocked? |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Notes1` | nvarchar | 100 | Note 1 |
| `Notes2` | nvarchar | 100 | Note 2 |
| `Pager` | nvarchar | 30 | Pager |
| `DataSource` | char | 1 | Source of the record (I: User interface, O: DI API, S: Service Layer, N: Unknown, among others) |
| `UserSign` | smallint |  | Internal number of the user who created the record |
| `Password` | nvarchar | 8 | Business partner password (old web module) |
| `LogInstanc` | int |  | Change log instance number |
| `ObjType` | nvarchar | 20 | Object type code |
| `BirthPlace` | nvarchar | 100 | Place of birth |
| `updateDate` | datetime |  | Date of the last change |
| `updateTime` | int |  | Time of the last change |
| `BirthCity` | nvarchar | 100 | City of birth |
| `BirthState` | nvarchar | 3 | State or province of birth |
| `ResidCity` | nvarchar | 100 | City of residence |
| `ResidCntry` | nvarchar | 100 | Country of residence |
| `ResidState` | nvarchar | 3 | State or province of residence |
| `NFeRcpn` | char | 1 | Recipient of the electronic invoice? (Brazil) |
| `FiscalCode` | nvarchar | 16 | Personal tax code |
| `NaturalPer` | char | 1 | Natural person? |
| `DPPStatus` | char | 1 | Personal data protection status (N: None, D: Erased) |
| `CreateDate` | datetime |  | Creation date |
| `CreateTS` | int |  | Creation time (number in HHMMSS format) |
| `EncryptIV` | nvarchar |  | Encryption initialization vector (technical) |
| `Frgncntry` | nvarchar |  | Foreign country |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `EmlGrpCode` | [`OEGP`](#oegp) | EmlGrpCode = EmlGrpCode |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | UserSign = USERID |

## OEGP

Email groups

**Primary key:** `EmlGrpCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `EmlGrpCode` | nvarchar | 20 | Group code |
| `EmlGrpName` | nvarchar | 100 | Group name |

## OCRG

Customer and vendor groups

**Primary key:** `GroupCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupCode` | smallint |  | Group number |
| `GroupName` | nvarchar | 20 | Group name |
| `GroupType` | char | 1 | Group type (C: Customer, S: Vendor) |
| `PriceList` | smallint |  | Price list number |
| `DiscRel` | char | 1 | Discount priority setting |
| `EffecPrice` | char | 1 | Effective price setting |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | PriceList = ListNum |

## OCQG

Names of the business partner properties

> Gives the meaning of the fields `OCRD.QryGroup1` to `QryGroup64`: if `GroupCode` is 5, the field is `QryGroup5`.

**Primary key:** `GroupCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupCode` | smallint |  | Property number (1-64) |
| `GroupName` | nvarchar | 50 | Property name |

## OCTG

Payment terms

**Primary key:** `GroupNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupNum` | smallint |  | Internal number of the payment terms |
| `PymntGroup` | nvarchar | 100 | Name of the payment terms |
| `BslineDate` | char | 1 | Date from which the due date is counted (P: Posting date, T: Document date, S: System date) |
| `PayDuMonth` | char | 1 | Due date start (N: Document date, H: Mid-month, E: End of month, Y: Start of month) * |
| `ExtraMonth` | smallint |  | Months added |
| `ExtraDays` | smallint |  | Days added |
| `TolDays` | smallint |  | Tolerance days |
| `InstNum` | smallint |  | Number of installments |
| `VATFirst` | char | 1 | Charge VAT in the first installment? (Y: Yes, N: No) |
| `CredLimit` | numeric | 19,6 | Credit limit |
| `ObligLimit` | numeric | 19,6 | Commitment limit |
| `VolumDscnt` | numeric | 19,6 | General discount (%) |
| `LatePyChrg` | numeric | 19,6 | Late payment interest (%) |
| `ListNum` | smallint |  | Price list number |
| `DiscCode` | nvarchar | 20 | Cash discount code |
| `OpenRcpt` | char | 1 | Open the incoming payment window when an invoice is posted? |
| `DunningCod` | nvarchar | 20 | Dunning terms |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ListNum` | [`OPLN`](07-fiyat.md#opln) | ListNum = ListNum |
| `DiscCode` | [`OCDC`](#ocdc) | DiscCode = Code |
| `DunningCod` | [`ODUT`](#odut) | DunningCod = TermCode |

## CTG1

Installments of the payment terms

**Primary key:** `CTGCode, IntsNo *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CTGCode` | smallint |  | Internal number of the payment terms |
| `IntsNo` | smallint |  | Installment number |
| `InstMonth` | smallint |  | Added months |
| `InstDays` | smallint |  | Added days |
| `InstPrcnt` | numeric | 19,6 | Installment rate (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CTGCode` | [`OCTG`](#octg) | CTGCode = GroupNum |

## OCDC

Cash discount definitions

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 20 | Discount code |
| `TableDesc` | nvarchar | 100 | Remarks or description |
| `ByDate` | char | 1 | By day? (Y: Yes, N: No) |
| `Freight` | char | 1 | Apply to freight as well? |
| `Tax` | char | 1 | Apply to tax as well? |
| `BaseDate` | char | 1 | Start date type |

## CDC1

Days and rates of the cash discount

**Primary key:** `CdcCode, LineId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CdcCode` | nvarchar | 20 | Discount code |
| `LineId` | int |  | Line number |
| `NumOfDays` | smallint |  | Number of days |
| `Discount` | numeric | 19,6 | Discount rate (%) |
| `Day` | smallint |  | Day of the month |
| `Month` | smallint |  | Number of months |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CdcCode` | [`OCDC`](#ocdc) | CdcCode = Code |

## OSLP

Sales employees and buyers

> The code is -1 in documents without a sales employee. Use `EmpID` to get to the employee record, and `OHEM.salesPrson` to get here from the employee.

**Primary key:** `SlpCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `SlpCode` | int |  | Sales employee code |
| `SlpName` | nvarchar | 155 | Sales employee name |
| `Memo` | nvarchar | 50 | Remarks or description |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `GroupCode` | smallint |  | Commission group |
| `EmpID` | int |  | Employee number |
| `Telephone` | nvarchar | 20 | Phone |
| `Mobil` | nvarchar | 50 | Mobile phone |
| `Email` | nvarchar | 100 | Email |
| `Active` | char | 1 | Active? (Y: Yes, N: No) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `GroupCode` | [`OCOG`](#ocog) | GroupCode = GroupCode |
| `EmpID` | [`OHEM`](15-insan-kaynaklari.md#ohem) | EmpID = empID |

## OCOG

Commission groups

**Primary key:** `GroupCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `GroupCode` | smallint |  | Group number |
| `GroupName` | nvarchar | 30 | Group name |
| `Commission` | numeric | 19,6 | Commission rate (%) |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OTER

Sales territories

**Primary key:** `territryID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `territryID` | int |  | Territory number |
| `descript` | nvarchar | 200 | Territory name |
| `parent` | int |  | Parent territory |
| `lindex` | int |  | Order |
| `inactive` | char | 1 | Inactive? (Y: Yes, N: No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `parent` | [`OTER`](#oter) | parent = territryID |

## OOND

Industries

**Primary key:** `IndCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `IndCode` | int |  | Industry number |
| `IndName` | nvarchar | 15 | Industry name |
| `IndDesc` | nvarchar | 30 | Remarks or description |

## OSHP

Shipping types

**Primary key:** `TrnspCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TrnspCode` | smallint |  | Shipping type number |
| `TrnspName` | nvarchar | 40 | Shipping type name |
| `WebSite` | nvarchar | 50 | Shipment tracking website |
| `Active` | char |  | Active? (Y: Yes, N: No) |

## OAGP

Agents

**Primary key:** `AgentCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AgentCode` | nvarchar | 32 | Agent code |
| `AgentName` | nvarchar | 50 | Agent name |
| `Memo` | nvarchar | 50 | Remarks or description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OBPP

Business partner priorities

**Primary key:** `PrioCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrioCode` | int |  | Priority code |
| `PrioDesc` | nvarchar | 10 | Priority name |

## OPYB

Payment block reasons

**Primary key:** `AbsEntry`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `PayBlock` | nvarchar | 50 | Block reason |

## OIDC

Document indicators

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 2 | Indicator code |
| `Name` | nvarchar | 50 | Indicator name |

## ODUT

Dunning terms

**Primary key:** `TermCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TermCode` | nvarchar | 25 | Terms code |
| `TermName` | nvarchar | 100 | Terms name |
| `GrpMethod` | char | 1 | How the letters are grouped |
| `MaxLevel` | smallint |  | Highest dunning level |
| `YearlyRate` | numeric | 19,6 | Annual interest rate (%) |
| `YearDays` | smallint |  | Days in the year |
| `MonthDays` | smallint |  | Days in the month |
| `TotalFee` | numeric | 19,6 | Total dunning fee |
| `FeeCurr` | nvarchar | 3 | Currency of the fee |
| `MinBalance` | numeric | 19,6 | Minimum balance |
| `AutoPost` | char | 1 | Automatic posting setting |
| `IntrAcc` | nvarchar | 15 | Interest account |
| `FeeAcc` | nvarchar | 15 | Fee account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IntrAcc` | [`OACT`](01-finans.md#oact) | IntrAcc = AcctCode |
| `FeeAcc` | [`OACT`](01-finans.md#oact) | FeeAcc = AcctCode |

## ODUN

Dunning levels

**Primary key:** `LineNum`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `LineNum` | int |  | Level order |
| `LetrFormat` | nvarchar | 8 | Letter format |
| `EffctAftr` | nvarchar | 3 | Number of days after which it is sent |
| `LetterFee` | numeric | 19,6 | Dunning fee |
| `FeeCurr` | nvarchar | 3 | Currency of the fee |
| `MinBalance` | numeric | 19,6 | Minimum balance |
| `CalcIntert` | char | 1 | Calculate interest? (Y: Yes, N: No) |

## OHLD

Holiday calendars

**Primary key:** `HldCode`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HldCode` | nvarchar | 20 | Calendar code |
| `WndFrm` | char | 1 | First day of the weekend |
| `WndTo` | char | 1 | Last day of the weekend |
| `WeekNoRule` | char | 1 | Week numbering rule |

## HLD1

Holidays

**Primary key:** `HldCode, StrDate, EndDate *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `HldCode` | nvarchar | 20 | Calendar code |
| `StrDate` | datetime |  | Start date |
| `EndDate` | datetime |  | End date |
| `Rmrks` | nvarchar | 50 | Remarks or description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `HldCode` | [`OHLD`](#ohld) | HldCode = HldCode |

## OCRY

Countries

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 3 | Country code |
| `Name` | nvarchar | 100 | Country name |
| `AddrFormat` | smallint |  | Address format |
| `ReportCode` | nvarchar | 3 | Report code |
| `IsEC` | char | 1 | EU member? (Y: Yes, N: No) |
| `TaxIdDigts` | smallint |  | Number of digits in the tax number |
| `BnkCodDgts` | int |  | Number of digits in the bank code |
| `ValIban` | char | 1 | Validate the IBAN? (Y: Yes, N: No) |
| `ISO2Code` | nvarchar |  | ISO two-letter code |
| `ISO3Code` | nvarchar |  | ISO three-letter code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `AddrFormat` | [`OADF`](#oadf) | AddrFormat = Code |

## OADF

Address formats

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | smallint |  | Format code |
| `Name` | nvarchar | 50 | Format name |
| `Format` | nvarchar | 100 | Format definition |

## OCST

States or provinces

**Primary key:** `Country, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | nvarchar | 3 | State or province code |
| `Country` | nvarchar | 3 | Country code |
| `Name` | nvarchar | 100 | State or province name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country` | [`OCRY`](#ocry) | Country = Code |

## OTBP

Business partners in a campaign target group

> The target group header is in `OTGG`.

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `CardName` | nvarchar | 100 | Business partner name |
| `CntctPrsn` | nvarchar | 90 | Contact person |
| `Title` | nvarchar | 10 | Title |
| `Position` | nvarchar | 90 | Job position |
| `E_Mail` | nvarchar | 100 | Email |
| `Address` | nvarchar | 100 | Address |
| `Street` | nvarchar | 100 | Street |
| `City` | nvarchar | 100 | City |
| `County` | nvarchar | 100 | County |
| `Telephone` | nvarchar | 20 | Phone |
| `Cellolar` | nvarchar | 50 | Mobile phone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |

## OVTP

Vendor types

**Primary key:** `ABSEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ABSEntry` | int |  | Type number |
| `VendorType` | nvarchar | 32 | Vendor type |
| `Descript` | nvarchar | 120 | Remarks or description |
| `Locked` | char | 1 | Locked? (Y: Yes, N: No) |

## OCNT

County definitions

**Primary key:** `AbsId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsId` | int |  | Internal number of the county |
| `Code` | nvarchar | 7 | County code |
| `Name` | nvarchar | 100 | County name |
| `State` | nvarchar | 3 | State or province code |
| `Country` | nvarchar | 3 | Country code |
| `TaxZone` | char | 1 | Tax-free zone? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country` | [`OCRY`](#ocry) | Country = Code |

## OTOF

Tax offices

**Primary key:** `TOFCode *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TOFCode` | int |  | Tax office code |
| `TOFName` | nvarchar | 100 | Tax office name |

## OCMM

Means of communication (such as email and phone)

**Primary key:** `AbsEntry *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `AbsEntry` | int |  | Internal number (record key) |
| `CommCode` | nvarchar | 50 | Means of communication code |
| `CommDesc` | nvarchar | 100 | Remarks or description |

## CRDC

Means by which the business partner can be reached

**Primary key:** `CardCode, CommMeanId *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Business partner code |
| `CommMeanId` | int |  | Internal number of the means of communication |
| `Select` | char | 1 | Selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CardCode` | [`OCRD`](#ocrd) | CardCode = CardCode |
| `CommMeanId` | [`OCMM`](#ocmm) | CommMeanId = AbsEntry |

## CPRC

Means by which the contact person can be reached

**Primary key:** `CntctCode, CommMeanID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CntctCode` | int |  | Internal number of the contact person |
| `CommMeanID` | int |  | Internal number of the means of communication |
| `Select` | char | 1 | Selected? |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `CntctCode` | [`OCPR`](#ocpr) | CntctCode = CntctCode |
| `CommMeanID` | [`OCMM`](#ocmm) | CommMeanID = AbsEntry |
