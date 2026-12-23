# Servis Modülü

[← Ana sayfa](../README.md) · 24 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OSCL`](#oscl) | Servis çağrıları | 37 |
| [`SCL1`](#scl1) | Servis çağrısına bağlanan çözümler | 4 |
| [`SCL2`](#scl2) | Servis çağrısının malzeme masrafları | 11 |
| [`SCL3`](#scl3) | Servis çağrısının yol ve işçilik masrafları | 8 |
| [`SCL4`](#scl4) | Servis çağrısına bağlı belgeler (teslimat, transfer, fatura) | 8 |
| [`SCL5`](#scl5) | Servis çağrısına bağlı aktiviteler | 4 |
| [`SCL6`](#scl6) | Servis çağrısının teknisyen planı | 22 |
| [`OINS`](#oins) | Müşteri ekipman kartları (satılan seri numaralı ürünler) | 30 |
| [`OCTR`](#octr) | Servis sözleşmeleri | 23 |
| [`CTR1`](#ctr1) | Servis sözleşmesinin kapsadığı kalemler | 12 |
| [`OCTT`](#octt) | Servis sözleşmesi şablonları | 12 |
| [`OSLT`](#oslt) | Çözüm bilgi bankası | 10 |
| [`OSCS`](#oscs) | Servis çağrısı durumları | 5 |
| [`OSCT`](#osct) | Servis çağrısı türleri | 4 |
| [`OSCP`](#oscp) | Servis sorun türleri | 4 |
| [`OPST`](#opst) | Servis sorun alt türleri | 4 |
| [`OSCO`](#osco) | Servis çağrısı kanalları (telefon, e-posta gibi) | 5 |
| [`OSST`](#osst) | Çözüm durumları | 4 |
| [`OQUE`](#oque) | Servis kuyrukları | 5 |
| [`QUE1`](#que1) | Kuyruk üyeleri | 2 |
| [`QUE2`](#que2) | Kuyrukta bekleyen kayıtlar | 6 |
| [`SCL7`](#scl7) | Servis çağrısının parçalı adres ve sevkiyat bilgileri | 14 |
| [`CTR2`](#ctr2) | Servis sözleşmesine bağlı yinelenen işlemler | 2 |
| [`INS1`](#ins1) | Ekipman kartına bağlı diğer muhataplar | 2 |

## OSCL

Servis çağrıları

> `callID` iç numara, `DocNum` ekrandaki çağrı numarasıdır.

**Birincil anahtar:** `callID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `callID` | int |  | Çağrının iç numarası |
| `DocNum` | int |  | Çağrı numarası |
| `Series` | int |  | Numara serisi |
| `subject` | nvarchar | 254 | Konu |
| `descrption` | ntext |  | Açıklama |
| `customer` | nvarchar | 15 | Muhatap kodu |
| `custmrName` | nvarchar | 200 | Muhatap adı |
| `contctCode` | int |  | İlgili kişinin iç numarası |
| `status` | smallint |  | Çağrı durumu (-3: Açık, -2: Beklemede, -1: Kapalı; kendi durumlarınız artı numara alır) |
| `priority` | char | 1 | Öncelik (L: Düşük, M: Orta, H: Yüksek) |
| `callType` | smallint |  | Çağrı türü |
| `problemTyp` | smallint |  | Sorun türü |
| `origin` | smallint |  | Çağrının geldiği kanal |
| `itemCode` | nvarchar | 50 | Kalem kodu |
| `itemName` | nvarchar | 200 | Kalem adı |
| `itemGroup` | smallint |  | Kalem grubu |
| `manufSN` | nvarchar | 36 | Üreticinin seri numarası |
| `internalSN` | nvarchar | 36 | Seri numarası |
| `insID` | int |  | Ekipman kartı numarası |
| `contractID` | int |  | Servis sözleşmesi numarası |
| `cntrctDate` | datetime |  | Sözleşme bitiş tarihi |
| `assignee` | smallint |  | Çağrıyı üstlenen kullanıcı |
| `technician` | int |  | Teknisyen (çalışan numarası) |
| `Queue` | nvarchar | 20 | Kuyruk |
| `resolution` | ntext |  | Çözüm metni |
| `createDate` | datetime |  | Oluşturulma tarihi |
| `createTime` | smallint |  | Oluşturulma saati |
| `StartDate` | datetime |  | Planlanan başlangıç tarihi |
| `EndDate` | datetime |  | Planlanan bitiş tarihi |
| `closeDate` | datetime |  | Kapanış tarihi |
| `closeTime` | smallint |  | Kapanış saati |
| `respOnDate` | datetime |  | Yanıtlandığı tarih |
| `respByDate` | datetime |  | Yanıtlanması gereken tarih |
| `resolDate` | datetime |  | Çözülmesi gereken tarih |
| `resolOnDat` | datetime |  | Çözüldüğü tarih |
| `responder` | smallint |  | Yanıtlayan |
| `updateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `customer` | [`OCRD`](02-is-ortaklari.md#ocrd) | `customer` = `CardCode` |
| `contctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `contctCode` = `CntctCode` |
| `status` | [`OSCS`](#oscs) | `status` = `statusID` |
| `callType` | [`OSCT`](#osct) | `callType` = `callTypeID` |
| `problemTyp` | [`OSCP`](#oscp) | `problemTyp` = `prblmTypID` |
| `origin` | [`OSCO`](#osco) | `origin` = `originID` |
| `itemCode` | [`OITM`](05-stok.md#oitm) | `itemCode` = `ItemCode` |
| `itemGroup` | [`OITB`](05-stok.md#oitb) | `itemGroup` = `ItmsGrpCod` |
| `insID` | [`OINS`](#oins) | `insID` = `insID` |
| `contractID` | [`OCTR`](#octr) | `contractID` = `ContractID` |
| `assignee` | [`OUSR`](17-yonetim.md#ousr) | `assignee` = `USERID` |
| `technician` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `technician` = `empID` |
| `Queue` | [`OQUE`](#oque) | `Queue` = `queueID` |

## SCL1

Servis çağrısına bağlanan çözümler

**Birincil anahtar:** `srvcCallID`, `line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `srvcCallID` | int |  | Çağrının iç numarası |
| `line` | smallint |  | Satır numarası |
| `solutionID` | int |  | Çözüm numarası |
| `createDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `srvcCallID` | [`OSCL`](#oscl) | `srvcCallID` = `callID` |
| `solutionID` | [`OSLT`](#oslt) | `solutionID` = `SltCode` |

## SCL2

Servis çağrısının malzeme masrafları

> Alan adındaki `SrcvCallID` yazımı tablonun kendisinden gelir.

**Birincil anahtar:** `SrcvCallID`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `TransToTec` | numeric | 19,6 | Teknisyene verilen miktar |
| `Delivered` | numeric | 19,6 | Teslim edilen miktar |
| `RetFromTec` | numeric | 19,6 | Teknisyenden dönen miktar |
| `Returned` | numeric | 19,6 | İade edilen miktar |
| `Bill` | char | 1 | Faturalanacak mı |
| `QtyToBill` | numeric | 19,6 | Faturalanacak miktar |
| `QtyToInv` | numeric | 19,6 | Faturalanan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | `SrcvCallID` = `callID` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## SCL3

Servis çağrısının yol ve işçilik masrafları

**Birincil anahtar:** `SrcvCallID`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `Quantity` | numeric | 19,6 | Miktar |
| `Bill` | char | 1 | Faturalanacak mı |
| `QtyToBill` | numeric | 19,6 | Faturalanacak miktar |
| `QtyToInv` | numeric | 19,6 | Faturalanan miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | `SrcvCallID` = `callID` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## SCL4

Servis çağrısına bağlı belgeler (teslimat, transfer, fatura)

**Birincil anahtar:** `SrcvCallID`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `Object` | nvarchar | 20 | Belgenin nesne türü |
| `DocAbs` | int |  | Belgenin iç numarası |
| `DocNumber` | int |  | Belge numarası |
| `DocPstDate` | datetime |  | Belgenin kayıt tarihi |
| `PartType` | char | 1 | Masraf türü |
| `StckTrnDir` | char | 1 | Stok hareketinin yönü |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | `SrcvCallID` = `callID` |

## SCL5

Servis çağrısına bağlı aktiviteler

**Birincil anahtar:** `SrvcCallId`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrvcCallId` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `ClgID` | int |  | Aktivite numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrvcCallId` | [`OSCL`](#oscl) | `SrvcCallId` = `callID` |
| `ClgID` | [`OCLG`](14-crm.md#oclg) | `ClgID` = `ClgCode` |

## SCL6

Servis çağrısının teknisyen planı

**Birincil anahtar:** `SrcvCallID`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SrcvCallID` | int |  | Çağrının iç numarası |
| `Line` | smallint |  | Satır numarası |
| `Technician` | int |  | Teknisyen (çalışan numarası) |
| `HandledBy` | smallint |  | Üstlenen kullanıcı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `StartTime` | int |  | Başlangıç saati |
| `EndTime` | int |  | Bitiş saati |
| `Duration` | numeric | 19,6 | Planlanan süre |
| `DurType` | char | 1 | Süre birimi |
| `ActualDur` | numeric | 19,6 | Gerçekleşen süre |
| `ActDurType` | char | 1 | Gerçekleşen sürenin birimi |
| `Address` | nvarchar | 254 | Adres |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `City` | nvarchar | 100 | Şehir |
| `Country` | nvarchar | 3 | Ülke kodu |
| `ChkInDate` | datetime |  | Yere varış tarihi |
| `ChkInTime` | int |  | Yere varış saati |
| `ChkOutDate` | datetime |  | Yerden ayrılış tarihi |
| `ChkOutTime` | int |  | Yerden ayrılış saati |
| `Close` | char | 1 | Kapandı mı |
| `Remark` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `SrcvCallID` | [`OSCL`](#oscl) | `SrcvCallID` = `callID` |
| `Technician` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `Technician` = `empID` |
| `HandledBy` | [`OUSR`](17-yonetim.md#ousr) | `HandledBy` = `USERID` |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## OINS

Müşteri ekipman kartları (satılan seri numaralı ürünler)

**Birincil anahtar:** `insID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `insID` | int |  | Ekipman kartı numarası |
| `status` | char | 1 | Durum (A: Etkin, R: İade, T: Sonlandı, L: Ödünç, I: Onarımda) |
| `customer` | nvarchar | 15 | Muhatap kodu |
| `custmrName` | nvarchar | 100 | Muhatap adı |
| `contactCod` | int |  | İlgili kişinin iç numarası |
| `directCsmr` | nvarchar | 15 | Ürünü doğrudan alan muhatap |
| `itemCode` | nvarchar | 50 | Kalem kodu |
| `itemName` | nvarchar | 100 | Kalem adı |
| `itemGroup` | smallint |  | Kalem grubu |
| `manufSN` | nvarchar | 36 | Üreticinin seri numarası |
| `internalSN` | nvarchar | 36 | Seri numarası |
| `wrrntyStrt` | datetime |  | Garanti başlangıcı |
| `wrrntyEnd` | datetime |  | Garanti bitişi |
| `delivery` | int |  | Teslimatın iç numarası |
| `deliveryNo` | int |  | Teslimat numarası |
| `dlvryDate` | datetime |  | Teslim tarihi |
| `invoice` | int |  | Faturanın iç numarası |
| `invoiceNum` | int |  | Fatura numarası |
| `contract` | int |  | Servis sözleşmesi numarası |
| `cntrctStrt` | datetime |  | Sözleşme başlangıcı |
| `cntrctEnd` | datetime |  | Sözleşme bitişi |
| `replcIns` | int |  | Bu kartın yerine geçtiği eski kart |
| `repByIns` | int |  | Bu kartın yerine geçen yeni kart |
| `technician` | int |  | Varsayılan teknisyen |
| `territory` | int |  | Bölge |
| `city` | nvarchar | 100 | Şehir |
| `country` | nvarchar | 3 | Ülke kodu |
| `instLction` | nvarchar | 254 | Kurulum yeri |
| `createDate` | datetime |  | Oluşturulma tarihi |
| `updateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `customer` | [`OCRD`](02-is-ortaklari.md#ocrd) | `customer` = `CardCode` |
| `itemCode` | [`OITM`](05-stok.md#oitm) | `itemCode` = `ItemCode` |
| `delivery` | [`ODLN`](03-satis.md#odln) | `delivery` = `DocEntry` |
| `invoice` | [`OINV`](03-satis.md#oinv) | `invoice` = `DocEntry` |
| `replcIns` | [`OINS`](#oins) | `replcIns` = `insID` |
| `technician` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `technician` = `empID` |
| `territory` | [`OTER`](02-is-ortaklari.md#oter) | `territory` = `territryID` |

## OCTR

Servis sözleşmeleri

**Birincil anahtar:** `ContractID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContractID` | int |  | Sözleşme numarası |
| `CstmrCode` | nvarchar | 15 | Muhatap kodu |
| `CstmrName` | nvarchar | 100 | Muhatap adı |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `Status` | char | 1 | Durum (A: Onaylı, F: Beklemede, D: Taslak, T: Sonlandırıldı) |
| `CntrcType` | char | 1 | Sözleşme türü (C: Müşteri, G: Kalem grubu, S: Seri numarası) |
| `CntrcTmplt` | nvarchar | 20 | Sözleşme şablonu |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `TermDate` | datetime |  | Sonlandırma tarihi |
| `Renewal` | char | 1 | Yenilenir mi |
| `RemindVal` | smallint |  | Yenilemeden ne kadar önce hatırlatılacağı |
| `RemindUnit` | char | 1 | Hatırlatma süresinin birimi |
| `Duration` | smallint |  | Sözleşme süresi |
| `ResponseV` | smallint |  | Yanıt süresi |
| `ResponseU` | char | 1 | Yanıt süresinin birimi |
| `ResponsVal` | smallint |  | Çözüm süresi |
| `ResponsUnt` | char | 1 | Çözüm süresinin birimi |
| `InclParts` | char | 1 | Parça dahil mi |
| `InclWork` | char | 1 | İşçilik dahil mi |
| `InclTravel` | char | 1 | Yol dahil mi |
| `Owner` | smallint |  | Sahibi |
| `Descriptio` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CstmrCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CstmrCode` = `CardCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `CntrcTmplt` | [`OCTT`](#octt) | `CntrcTmplt` = `TmpltName` |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `Owner` = `empID` |

## CTR1

Servis sözleşmesinin kapsadığı kalemler

**Birincil anahtar:** `ContractID`, `Line` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContractID` | int |  | Sözleşme numarası |
| `Line` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `ItemGroup` | smallint |  | Kalem grubu |
| `ItmGrpName` | nvarchar | 20 | Kalem grubu adı |
| `ManufSN` | nvarchar | 36 | Üreticinin seri numarası |
| `InternalSN` | nvarchar | 36 | Seri numarası |
| `InsID` | int |  | Ekipman kartı numarası |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `TermDate` | datetime |  | Sonlandırma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ContractID` | [`OCTR`](#octr) | `ContractID` = `ContractID` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `ItemGroup` | [`OITB`](05-stok.md#oitb) | `ItemGroup` = `ItmsGrpCod` |
| `InsID` | [`OINS`](#oins) | `InsID` = `insID` |

## OCTT

Servis sözleşmesi şablonları

**Birincil anahtar:** `TmpltName`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TmpltName` | nvarchar | 20 | Şablon adı |
| `CntrctType` | char | 1 | Sözleşme türü (C: Müşteri, G: Kalem grubu, S: Seri numarası) |
| `Descriptio` | nvarchar | 254 | Açıklama |
| `Duration` | smallint |  | Sözleşme süresi |
| `Renewal` | char | 1 | Yenilenir mi |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `ResponsVal` | smallint |  | Çözüm süresi |
| `ResponsUnt` | char | 1 | Çözüm süresinin birimi |
| `InclParts` | char | 1 | Parça dahil mi |
| `InclWork` | char | 1 | İşçilik dahil mi |
| `InclTravel` | char | 1 | Yol dahil mi |
| `Deleted` | char | 1 | Silinme işareti |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |

## OSLT

Çözüm bilgi bankası

**Birincil anahtar:** `SltCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `SltCode` | int |  | Çözüm numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `StatusNum` | int |  | Çözüm durumu |
| `Subject` | nvarchar | 254 | Konu |
| `Symptom` | nvarchar | 254 | Belirti |
| `Cause` | nvarchar | 254 | Neden |
| `Descriptio` | ntext |  | Açıklama |
| `Owner` | int |  | Sahibi |
| `DateCreate` | datetime |  | Oluşturulma tarihi |
| `DateUpdate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `StatusNum` | [`OSST`](#osst) | `StatusNum` = `Number` |

## OSCS

Servis çağrısı durumları

**Birincil anahtar:** `statusID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `statusID` | smallint |  | Durum numarası |
| `Name` | nvarchar | 20 | Durum adı |
| `Descriptio` | ntext |  | Açıklama |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |

## OSCT

Servis çağrısı türleri

**Birincil anahtar:** `callTypeID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `callTypeID` | smallint |  | Tür numarası |
| `Name` | nvarchar | 20 | Tür adı |
| `Descriptio` | ntext |  | Açıklama |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |

## OSCP

Servis sorun türleri

**Birincil anahtar:** `prblmTypID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `prblmTypID` | smallint |  | Sorun türü numarası |
| `Name` | nvarchar | 20 | Sorun türü adı |
| `Descriptio` | ntext |  | Açıklama |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |

## OPST

Servis sorun alt türleri

**Birincil anahtar:** `ProSubTyId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ProSubTyId` | smallint |  | Alt tür numarası |
| `Name` | nvarchar | 20 | Alt tür adı |
| `Descriptio` | ntext |  | Açıklama |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |

## OSCO

Servis çağrısı kanalları (telefon, e-posta gibi)

**Birincil anahtar:** `originID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `originID` | smallint |  | Kanal numarası |
| `Name` | nvarchar | 20 | Kanal adı |
| `Descriptio` | ntext |  | Açıklama |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |

## OSST

Çözüm durumları

**Birincil anahtar:** `Number`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Number` | int |  | Durum numarası |
| `Name` | nvarchar | 20 | Durum adı |
| `Descriptio` | nvarchar | 254 | Açıklama |
| `Active` | char |  | Etkin mi (Y: Evet, N: Hayır) |

## OQUE

Servis kuyrukları

**Birincil anahtar:** `queueID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `queueID` | nvarchar | 20 | Kuyruk kodu |
| `descript` | nvarchar | 200 | Açıklama |
| `manager` | int |  | Kuyruk yöneticisi |
| `email` | nvarchar | 200 | Kuyruğun e-postası |
| `inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `manager` | [`OUSR`](17-yonetim.md#ousr) | `manager` = `USERID` |

## QUE1

Kuyruk üyeleri

**Birincil anahtar:** `queueID`, `member` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `queueID` | nvarchar | 20 | Kuyruk kodu |
| `member` | int |  | Üye kullanıcı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `queueID` | [`OQUE`](#oque) | `queueID` = `queueID` |
| `member` | [`OUSR`](17-yonetim.md#ousr) | `member` = `USERID` |

## QUE2

Kuyrukta bekleyen kayıtlar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `queueID` | nvarchar | 20 | Kuyruk kodu |
| `objType` | nvarchar | 20 | Kaydın nesne türü |
| `elementId` | int |  | Kaydın iç numarası |
| `elementNum` | int |  | Kaydın numarası |
| `priority` | int |  | Öncelik |
| `createDate` | datetime |  | Oluşturulma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `queueID` | [`OQUE`](#oque) | `queueID` = `queueID` |

## SCL7

Servis çağrısının parçalı adres ve sevkiyat bilgileri

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Çağrının iç numarası |
| `StreetS` | nvarchar | 100 | Teslimat adresi: sokak |
| `CityS` | nvarchar | 100 | Teslimat adresi: şehir |
| `CountyS` | nvarchar | 100 | Teslimat adresi: ilçe |
| `ZipCodeS` | nvarchar | 20 | Teslimat adresi: posta kodu |
| `StateS` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `CountryS` | nvarchar | 3 | Teslimat adresi: ülke |
| `StreetB` | nvarchar | 100 | Fatura adresi: sokak |
| `CityB` | nvarchar | 100 | Fatura adresi: şehir |
| `CountyB` | nvarchar | 100 | Fatura adresi: ilçe |
| `CountryB` | nvarchar | 3 | Fatura adresi: ülke |
| `Carrier` | nvarchar | 15 | Taşıyıcı |
| `NetWeight` | numeric | 19,6 | Net ağırlık |
| `GrsWeight` | numeric | 19,6 | Brüt ağırlık |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OSCL`](#oscl) | `DocEntry` = `callID` |

## CTR2

Servis sözleşmesine bağlı yinelenen işlemler

**Birincil anahtar:** `ContractID`, `RcpEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ContractID` | int |  | Sözleşme numarası |
| `RcpEntry` | int |  | Yinelenen işlem şablonunun iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ContractID` | [`OCTR`](#octr) | `ContractID` = `ContractID` |
| `RcpEntry` | [`ORCP`](17-yonetim.md#orcp) | `RcpEntry` = `AbsEntry` |

## INS1

Ekipman kartına bağlı diğer muhataplar

**Birincil anahtar:** `InsID`, `BpCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `InsID` | int |  | Ekipman kartı numarası |
| `BpCode` | nvarchar |  | Muhatap kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `InsID` | [`OINS`](#oins) | `InsID` = `insID` |
| `BpCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BpCode` = `CardCode` |
