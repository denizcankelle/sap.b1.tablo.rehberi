# Fiyat, İndirim ve Kampanya Modülü

[← Ana sayfa](../README.md) · 19 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OPLN`](#opln) | Fiyat listeleri | 16 |
| [`ITM1`](#itm1) | Kalemin fiyat listelerindeki fiyatları | 12 |
| [`ITM9`](#itm9) | Kalemin ölçü birimine özel fiyatları | 9 |
| [`OSPP`](#ospp) | Muhataba özel fiyatlar | 10 |
| [`SPP1`](#spp1) | Özel fiyatın tarih dönemleri | 10 |
| [`SPP2`](#spp2) | Özel fiyatın miktar kademeleri | 9 |
| [`OEDG`](#oedg) | İndirim grupları | 8 |
| [`EDG1`](#edg1) | İndirim gruplarının satırları | 8 |
| [`OSPG`](#ospg) | Muhataba özel grup indirimleri (eski yapı) | 4 |
| [`OCPN`](#ocpn) | Pazarlama kampanyaları | 11 |
| [`CPN1`](#cpn1) | Kampanyanın hedef muhatapları | 12 |
| [`CPN2`](#cpn2) | Kampanyanın kalemleri | 6 |
| [`CPN3`](#cpn3) | Kampanyanın iş ortakları (partnerler) | 6 |
| [`OTGG`](#otgg) | Hedef gruplar | 3 |
| [`TGG1`](#tgg1) | Hedef gruptaki kişiler | 11 |
| [`OCPT`](#ocpt) | Kampanya türleri | 6 |
| [`OOAT`](#ooat) | Çerçeve (blanket) anlaşmalar | 28 |
| [`OAT1`](#oat1) | Çerçeve anlaşma satırları | 19 |
| [`OAT2`](#oat2) | Çerçeve anlaşmanın teslim planı | 10 |

## OPLN

Fiyat listeleri

**Birincil anahtar:** `ListNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `ListName` | nvarchar | 32 | Fiyat listesi adı |
| `BASE_NUM` | smallint |  | Temel fiyat listesi |
| `Factor` | numeric | 19,6 | Temel listeye uygulanan çarpan |
| `PrimCurr` | nvarchar | 3 | Ana para birimi |
| `AddCurr1` | nvarchar | 3 | Ek para birimi 1 |
| `AddCurr2` | nvarchar | 3 | Ek para birimi 2 |
| `IsGrossPrc` | char | 1 | Fiyatlar KDV dahil mi (Y: Evet, N: Hayır) |
| `RoundSys` | smallint |  | Yuvarlama yöntemi |
| `RoundRule` | char | 1 | Yuvarlama kuralı |
| `GroupCode` | smallint |  | Yetki grubu |
| `ValidFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BASE_NUM` | [`OPLN`](#opln) | `BASE_NUM` = `ListNum` |
| `PrimCurr` | [`OCRN`](01-finans.md#ocrn) | `PrimCurr` = `CurrCode` |

## ITM1

Kalemin fiyat listelerindeki fiyatları

> Kalemin fiyatlandırma birimi içindir. Diğer ölçü birimlerinin fiyatı `ITM9` tablosundadır.

**Birincil anahtar:** `ItemCode`, `PriceList`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `AddPrice1` | numeric | 19,6 | Ek para birimi 1 ile fiyat |
| `Currency1` | nvarchar | 3 | Ek para birimi 1 |
| `AddPrice2` | numeric | 19,6 | Ek para birimi 2 ile fiyat |
| `Currency2` | nvarchar | 3 | Ek para birimi 2 |
| `Factor` | numeric | 19,6 | Çarpan |
| `BasePLNum` | smallint |  | Temel fiyat listesi |
| `Ovrwritten` | char | 1 | Fiyat elle mi girildi (Y: Evet, N: Hayır) |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `PriceList` | [`OPLN`](#opln) | `PriceList` = `ListNum` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## ITM9

Kalemin ölçü birimine özel fiyatları

**Birincil anahtar:** `ItemCode`, `PriceList`, `UomEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `Factor` | numeric | 19,6 | İndirim veya çarpan |
| `AutoUpdate` | char | 1 | Otomatik güncellensin mi (Y: Evet, N: Hayır) |
| `AddPrice1` | numeric | 19,6 | Ek para birimi 1 ile fiyat |
| `AddPrice2` | numeric | 19,6 | Ek para birimi 2 ile fiyat |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `PriceList` | [`OPLN`](#opln) | `PriceList` = `ListNum` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## OSPP

Muhataba özel fiyatlar

> `CardCode` alanı `*1`, `*2` gibi ise kayıt muhataba değil o numaralı fiyat listesine aittir (dönem ve miktar indirimleri).

**Birincil anahtar:** `ItemCode`, `CardCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu veya `*` ve fiyat listesi numarası |
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `Price` | numeric | 19,6 | Özel fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `AutoUpdt` | char | 1 | Listeyle birlikte güncellensin mi (Y: Evet, N: Hayır) |
| `Valid` | char | 1 | Geçerli mi (Y: Evet, N: Hayır) |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `ListNum` | [`OPLN`](#opln) | `ListNum` = `ListNum` |

## SPP1

Özel fiyatın tarih dönemleri

**Birincil anahtar:** `ItemCode`, `CardCode`, `LINENUM` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu veya `*` ve fiyat listesi numarası |
| `LINENUM` | smallint |  | Dönem satırı numarası |
| `Price` | numeric | 19,6 | Dönem fiyatı |
| `Currency` | nvarchar | 3 | Para birimi |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `AutoUpdt` | char | 1 | Listeyle birlikte güncellensin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `ListNum` | [`OPLN`](#opln) | `ListNum` = `ListNum` |

## SPP2

Özel fiyatın miktar kademeleri

**Birincil anahtar:** `ItemCode`, `CardCode`, `SPP1LNum`, `SPP2LNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu veya `*` ve fiyat listesi numarası |
| `SPP1LNum` | smallint |  | Dönem satırı numarası |
| `SPP2LNum` | smallint |  | Kademe numarası |
| `Amount` | numeric | 19,6 | Kademenin başladığı miktar |
| `Price` | numeric | 19,6 | Kademe fiyatı |
| `Currency` | nvarchar | 3 | Para birimi |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `UomEntry` | smallint |  | Ölçü biriminin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## OEDG

İndirim grupları

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Type` | char | 1 | Grubun kapsamı (bütün muhataplar, müşteri grubu, satıcı grubu, belirli muhatap) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `ObjCode` | nvarchar | 15 | Grubun ait olduğu muhatap veya grup kodu |
| `DiscRel` | char | 1 | Birden çok indirim varsa hangisinin alınacağı |
| `ValidFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `ValidForm` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |

## EDG1

İndirim gruplarının satırları

**Birincil anahtar:** `AbsEntry`, `ObjType`, `ObjKey` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ObjType` | nvarchar | 20 | İndirimin verildiği nesne (kalem grubu, üretici, kalem gibi) |
| `ObjKey` | nvarchar | 50 | İndirimin verildiği grup veya kalem kodu |
| `DiscType` | char | 1 | İndirim türü |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `PayFor` | numeric | 19,6 | Kaç adet alınırsa |
| `ForFree` | numeric | 19,6 | Kaç adet bedelsiz |
| `UpTo` | numeric | 19,6 | En fazla bedelsiz miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OEDG`](#oedg) | `AbsEntry` = `AbsEntry` |

## OSPG

Muhataba özel grup indirimleri (eski yapı)

**Birincil anahtar:** `CardCode`, `ObjType`, `ObjKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `ObjType` | nvarchar | 20 | İndirimin verildiği nesne türü |
| `ObjKey` | nvarchar | 50 | Grup veya kalem kodu |
| `Discount` | numeric | 19,6 | İndirim (%) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## OCPN

Pazarlama kampanyaları

**Birincil anahtar:** `CpnNo`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `Name` | nvarchar | 100 | Kampanya adı |
| `Type` | char | 1 | Kampanya türü (E: E-posta, M: Posta, F: Faks, P: Telefon, T: Toplantı, S: SMS, W: Web, O: Diğer) |
| `TargetGrp` | nvarchar | 20 | Hedef grup kodu |
| `TargetType` | char | 1 | Hedef türü |
| `Owner` | int |  | Kampanya sahibi |
| `Status` | char | 1 | Kampanya durumu (O: Açık, F: Bitti, C: İptal) |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `FinishDate` | datetime |  | Bitiş tarihi |
| `Remarks` | ntext |  | Açıklama |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TargetGrp` | [`OTGG`](#otgg) | `TargetGrp` = `TargetCode` |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `Owner` = `empID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |

## CPN1

Kampanyanın hedef muhatapları

**Birincil anahtar:** `CpnNo`, `CpnLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `CpnLineNum` | int |  | Satır numarası |
| `BpCode` | nvarchar | 15 | Muhatap kodu |
| `BpName` | nvarchar | 100 | Muhatap adı |
| `CntCode` | nvarchar | 50 | İlgili kişinin iç numarası |
| `CntEmail` | nvarchar | 100 | E-posta |
| `CntTel` | nvarchar | 20 | Telefon |
| `Status` | char | 1 | Satır durumu |
| `Response` | char | 1 | Alınan yanıt |
| `OpprId` | int |  | Oluşan satış fırsatı |
| `DocType` | nvarchar | 20 | Bağlı belgenin türü |
| `DocEntry` | int |  | Bağlı belgenin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CpnNo` | [`OCPN`](#ocpn) | `CpnNo` = `CpnNo` |
| `BpCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BpCode` = `CardCode` |
| `CntCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntCode` = `CntctCode` |
| `OpprId` | [`OOPR`](14-crm.md#oopr) | `OpprId` = `OpprId` |

## CPN2

Kampanyanın kalemleri

**Birincil anahtar:** `CpnNo`, `CpnLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `CpnLineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `ItemType` | char | 1 | Kalem türü |
| `ItemGrp` | nvarchar | 20 | Kalem grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CpnNo` | [`OCPN`](#ocpn) | `CpnNo` = `CpnNo` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## CPN3

Kampanyanın iş ortakları (partnerler)

**Birincil anahtar:** `CpnNo`, `CpnLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CpnNo` | int |  | Kampanya numarası |
| `CpnLineNum` | int |  | Satır numarası |
| `ParterId` | int |  | Partner numarası |
| `OrlCode` | int |  | İlişki kodu |
| `RelatCard` | nvarchar | 15 | İlgili muhatap |
| `Memo` | nvarchar | 50 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CpnNo` | [`OCPN`](#ocpn) | `CpnNo` = `CpnNo` |
| `ParterId` | [`OPRT`](14-crm.md#oprt) | `ParterId` = `PrtId` |
| `OrlCode` | [`OORL`](14-crm.md#oorl) | `OrlCode` = `OrlCode` |
| `RelatCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | `RelatCard` = `CardCode` |

## OTGG

Hedef gruplar

**Birincil anahtar:** `TargetCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TargetCode` | nvarchar | 20 | Hedef grup kodu |
| `TargetName` | nvarchar | 100 | Hedef grup adı |
| `TargetType` | char | 1 | Hedef türü |

## TGG1

Hedef gruptaki kişiler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TargetCode` | nvarchar | 20 | Hedef grup kodu |
| `LineNum` | int |  | Satır numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `GroupCode` | nvarchar | 20 | Muhatap grubu numarası |
| `CntctPrsn` | nvarchar | 50 | İlgili kişi |
| `E_Mail` | nvarchar | 100 | E-posta |
| `Telephone` | nvarchar | 20 | Telefon |
| `City` | nvarchar | 100 | Şehir |
| `Country` | nvarchar | 3 | Ülke kodu |
| `validFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TargetCode` | [`OTGG`](#otgg) | `TargetCode` = `TargetCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `GroupCode` | [`OCRG`](02-is-ortaklari.md#ocrg) | `GroupCode` = `GroupCode` |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## OCPT

Kampanya türleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | smallint |  | Kod |
| `Name` | nvarchar | 20 | Ad |
| `Descr` | nvarchar | 100 | Açıklama |
| `Type` | char | 1 | Tür |
| `IsDefault` | char | 1 | Varsayılan mı (Y: Evet, N: Hayır) |

## OOAT

Çerçeve (blanket) anlaşmalar

**Birincil anahtar:** `AbsID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsID` | int |  | Anlaşmanın iç numarası |
| `Number` | int |  | Anlaşma numarası |
| `Series` | int |  | Numara serisi |
| `BpCode` | nvarchar | 15 | Muhatap kodu |
| `BpName` | nvarchar | 100 | Muhatap adı |
| `BpType` | char | 1 | Muhatap türü (C: Müşteri, S: Satıcı) |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `Descript` | nvarchar | 254 | Açıklama |
| `Type` | char | 1 | Anlaşma türü (genel veya özel) |
| `Method` | char | 1 | Anlaşma yöntemi (kalem veya tutar) |
| `Status` | char | 1 | Durum (A: Onaylı, F: Beklemede, D: Taslak, T: Sonlandırıldı) * |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `SignDate` | datetime |  | İmza tarihi |
| `TermDate` | datetime |  | Sonlandırma tarihi |
| `Renewal` | char | 1 | Yenilensin mi (Y: Evet, N: Hayır) |
| `RemindVal` | smallint |  | Hatırlatma süresi |
| `RemindUnit` | char | 1 | Hatırlatma birimi |
| `Owner` | int |  | Sahibi çalışan |
| `GroupNum` | smallint |  | Ödeme koşulu |
| `ListNum` | smallint |  | Fiyat listesi numarası |
| `PayMethod` | nvarchar | 15 | Ödeme yöntemi |
| `BPCurr` | nvarchar | 3 | Para birimi |
| `Fulfilled` | char | 1 | Gerçekleşme oranı |
| `Project` | nvarchar | 20 | Proje kodu |
| `Cancelled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `AtchEntry` | int |  | Ek dosyaların kayıt numarası |
| `Remarks` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `BpCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BpCode` = `CardCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `Owner` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `Owner` = `empID` |
| `ListNum` | [`OPLN`](#opln) | `ListNum` = `ListNum` |
| `PayMethod` | [`OPYM`](08-banka.md#opym) | `PayMethod` = `PayMethCod` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OAT1

Çerçeve anlaşma satırları

**Birincil anahtar:** `AgrNo`, `AgrLineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgrNo` | int |  | Anlaşmanın iç numarası |
| `AgrLineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `ItemName` | nvarchar | 100 | Kalem adı |
| `ItemGroup` | smallint |  | Kalem grubu numarası |
| `PlanQty` | numeric | 19,6 | Planlanan miktar |
| `UnitPrice` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `PlanAmtLC` | numeric | 19,6 | Planlanan tutar (yerel para birimi) |
| `PlanAmtFC` | numeric | 19,6 | Planlanan tutar (döviz) |
| `CumQty` | numeric | 19,6 | Gerçekleşen miktar |
| `CumAmntLC` | numeric | 19,6 | Gerçekleşen tutar (yerel para birimi) |
| `CumAmntFC` | numeric | 19,6 | Gerçekleşen tutar (döviz) |
| `UndlvQty` | numeric | 19,6 | Teslim edilmemiş miktar |
| `Discount` | numeric | 19,6 | İndirim (%) |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `WrrtyEnd` | datetime |  | Garanti bitişi |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AgrNo` | [`OOAT`](#ooat) | `AgrNo` = `AbsID` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `ItemGroup` | [`OITB`](05-stok.md#oitb) | `ItemGroup` = `ItmsGrpCod` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OAT2

Çerçeve anlaşmanın teslim planı

**Birincil anahtar:** `AgrNo`, `AgrLnNum`, `AgrEfctNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AgrNo` | int |  | Anlaşmanın iç numarası |
| `AgrLnNum` | int |  | Anlaşma satırının numarası |
| `AgrEfctNum` | int |  | Plan satırının numarası |
| `DatePeriod` | char | 1 | Dönem türü |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Quantity` | numeric | 19,6 | Planlanan miktar |
| `AmountLC` | numeric | 19,6 | Planlanan tutar (yerel para birimi) |
| `ConsumeFCT` | char | 1 | Tahminden düşülsün mü (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AgrNo` | [`OOAT`](#ooat) | `AgrNo` = `AbsID` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
