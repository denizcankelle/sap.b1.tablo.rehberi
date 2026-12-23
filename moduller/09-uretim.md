# Üretim ve MRP Modülü

[← Ana sayfa](../README.md) · 36 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OITT`](#oitt) | Reçete (ürün ağacı) başlığı | 13 |
| [`ITT1`](#itt1) | Reçete bileşenleri | 20 |
| [`ITT2`](#itt2) | Reçetenin rota aşamaları | 6 |
| [`OWOR`](#owor) | Üretim emri başlığı | 60 |
| [`WOR1`](#wor1) | Üretim emri bileşenleri ve kaynakları | 43 |
| [`WOR2`](#wor2) | Üretim emrinin bağlı olduğu satış siparişleri | 4 |
| [`WOR4`](#wor4) | Üretim emrinin rota aşamaları | 10 |
| [`WOR5`](#wor5) | Üretim emrinin ilişkili belgeleri | 8 |
| [`ORST`](#orst) | Rota aşaması tanımları | 3 |
| [`ORSC`](#orsc) | Kaynaklar: makine, işçilik ve diğer üretim kaynakları | 16 |
| [`RSC1`](#rsc1) | Kaynağın depoları | 3 |
| [`RSC2`](#rsc2) | Kaynağın fiyatları | 4 |
| [`RSC4`](#rsc4) | Kaynağa bağlı çalışanlar | 2 |
| [`RSC6`](#rsc6) | Kaynağın günlük kapasitesi | 8 |
| [`ORSB`](#orsb) | Kaynak grupları | 8 |
| [`ORSG`](#orsg) | Kaynak özelliklerinin adları | 2 |
| [`ORCJ`](#orcj) | Kaynak kapasite hareketleri | 10 |
| [`OWKO`](#owko) | İş talimatları (eski üretim yapısı) | 9 |
| [`WKO1`](#wko1) | İş talimatının kalemleri | 8 |
| [`OMSN`](#omsn) | MRP senaryoları | 16 |
| [`MSN1`](#msn1) | MRP senaryosunun depoları | 4 |
| [`MSN2`](#msn2) | MRP sonucunun dönem toplamları | 8 |
| [`MSN3`](#msn3) | MRP sonucunun kaynak belgeleri (izleme) | 14 |
| [`MSN4`](#msn4) | MRP senaryosundaki kalemlerin planlama verileri | 8 |
| [`MSN5`](#msn5) | MRP senaryosunda seçilen belgeler | 4 |
| [`ORCM`](#orcm) | MRP sipariş önerileri | 9 |
| [`OFCT`](#ofct) | Satış tahminleri başlığı | 6 |
| [`FCT1`](#fct1) | Satış tahmini satırları | 6 |
| [`WOR3`](#wor3) | Üretim emri kapanışında sapmaların stoka dağıtımı | 9 |
| [`RSC3`](#rsc3) | Kaynağa bağlı duran varlıklar | 2 |
| [`RSC5`](#rsc5) | Kaynağın tercih edilen satıcıları | 2 |
| [`ORTL`](#ortl) | Üretim kaynaklarının (makine, işçilik) hareketleri | 16 |
| [`RTL1`](#rtl1) | Kaynak hareketinin maliyet bileşenleri | 7 |
| [`ODRC`](#odrc) | Kaynaklar için gelişmiş hesap belirleme ölçütleri | 6 |
| [`OGRS`](#ogrs) | Kaynaklar için gelişmiş hesap belirleme kuralları | 12 |
| [`ODPH`](#odph) | Talep planlama şablonları | 4 |

## OITT

Reçete (ürün ağacı) başlığı

> Reçetenin kodu ana kalemin kodudur. Başlıktaki miktar alanının adı `Qauntity` biçimindedir; yazım hatası SAP'nin kendi tablosundadır.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 50 | Ana kalemin kodu |
| `Name` | nvarchar | 100 | Reçete adı |
| `TreeType` | char | 1 | Reçete türü (P: Üretim, S: Satış, A: Montaj, T: Şablon) |
| `Qauntity` | numeric | 19,6 | Reçetenin ana kalem miktarı |
| `ToWH` | nvarchar | 8 | Ürünün gireceği depo |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `PlAvgSize` | numeric | 19,6 | Planlanan ortalama üretim miktarı |
| `HideComp` | char | 1 | Bileşenler belgede gizlensin mi (Y: Evet, N: Hayır) |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OITM`](05-stok.md#oitm) | `Code` = `ItemCode` |
| `ToWH` | [`OWHS`](05-stok.md#owhs) | `ToWH` = `WhsCode` |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## ITT1

Reçete bileşenleri

> Birim ihtiyaç: `ITT1.Quantity / OITT.Qauntity`.

**Birincil anahtar:** `Father`, `ChildNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Father` | nvarchar | 50 | Ana kalemin kodu |
| `ChildNum` | int |  | Bileşen satırının numarası |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `Type` | int |  | Bileşen türü (4: Kalem, 290: Kaynak, -18: Metin) * |
| `Code` | nvarchar | 50 | Bileşenin kodu |
| `ItemName` | nvarchar |  | Bileşenin adı |
| `Quantity` | numeric | 19,6 | Bileşen miktarı |
| `AddQuantit` | numeric | 19,6 | Ek miktar |
| `Uom` | nvarchar | 100 | Ölçü birimi |
| `Warehouse` | nvarchar | 8 | Depo kodu |
| `IssueMthd` | char | 1 | Çıkış yöntemi (M: Elle, B: Otomatik düşüm) |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |
| `PriceList` | smallint |  | Fiyat listesi numarası |
| `WipActCode` | nvarchar | 15 | Yarı mamul hesabı |
| `StageId` | int |  | Rota aşaması |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `LineText` | ntext |  | Satır metni |
| `Comment` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Father` | [`OITT`](#oitt) | `Father` = `Code` |
| `Code` | [`OITM`](05-stok.md#oitm) | `Code` = `ItemCode`, Type = 4 |
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | `Warehouse` = `WhsCode` |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |
| `WipActCode` | [`OACT`](01-finans.md#oact) | `WipActCode` = `AcctCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## ITT2

Reçetenin rota aşamaları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Father` | nvarchar | 50 | Ana kalemin kodu |
| `StageId` | int |  | Aşama numarası |
| `SeqNum` | int |  | Aşama sırası |
| `StgEntry` | int |  | Rota aşaması tanımının iç numarası |
| `Name` | nvarchar | 100 | Aşama adı |
| `WaitDays` | numeric | 19,6 | Bekleme süresi (gün) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Father` | [`OITT`](#oitt) | `Father` = `Code` |
| `StgEntry` | [`ORST`](#orst) | `StgEntry` = `AbsEntry` |

## OWOR

Üretim emri başlığı

> Üretime çıkış `OIGE`/`IGE1`, üretimden giriş `OIGN`/`IGN1` belgesiyle yapılır; ikisinde de `BaseType = 202` ve `BaseEntry` üretim emrinin iç numarasıdır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `ItemCode` | nvarchar | 50 | Üretilen kalemin kodu |
| `ProdName` | nvarchar | 100 | Üretilen kalemin adı |
| `Type` | char | 1 | Emir türü (S: Standart, P: Özel, D: Sökme) |
| `Status` | char | 1 | Durum (P: Planlandı, R: Onaylandı, L: Kapandı, C: İptal) |
| `PlannedQty` | numeric | 19,6 | Planlanan miktar |
| `CmpltQty` | numeric | 19,6 | Tamamlanan miktar |
| `RjctQty` | numeric | 19,6 | Reddedilen miktar |
| `PostDate` | datetime |  | Emir tarihi |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `DueDate` | datetime |  | Bitiş (termin) tarihi |
| `RlsDate` | datetime |  | Onay tarihi |
| `CloseDate` | datetime |  | Kapanış tarihi |
| `Warehouse` | nvarchar | 8 | Ürünün gireceği depo |
| `Uom` | nvarchar | 100 | Ölçü birimi |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `OriginType` | char | 1 | Emrin kaynağı (M: Elle, R: MRP, S: Satış siparişi, U: Yükseltme, P: Üretim emri) |
| `OriginAbs` | int |  | Kaynak belgenin iç numarası |
| `OriginNum` | int |  | Kaynak belgenin numarası |
| `CardCode` | nvarchar | 15 | Müşteri kodu |
| `Priority` | smallint |  | Öncelik |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `PickRmrk` | nvarchar | 254 | Ayırma açıklaması |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `LineDirty` | int |  | Satırlar değiştirildi mi |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `PIndicator` | nvarchar | 10 | Dönem göstergesi |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `SeqCode` | smallint |  | Mali sıra kodu (Brezilya) |
| `Serial` | int |  | Mali seri numarası (Brezilya) |
| `SeriesStr` | nvarchar | 3 | Mali seri metni (Brezilya) |
| `SubStr` | nvarchar | 3 | Mali alt seri metni (Brezilya) |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `SupplCode` | nvarchar | 254 | Ek kod |
| `SysCloseDt` | datetime |  | Sistemin kapattığı tarih |
| `SysCloseTm` | smallint |  | Sistemin kapattığı saat |
| `CloseVerNm` | nvarchar | 11 | Kapatan program sürümü |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `RouDatCalc` | char | 1 | Rota tarihlerinin hesaplanma yöntemi |
| `UpdAlloc` | char | 1 | Kaynak ayırma güncellensin mi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `VersionNum` | nvarchar | 11 | Kaydı oluşturan program sürümü |
| `DataSource` | char | 1 | Kaydın kaynağı (I: Arayüz, O: DI API, S: Service Layer, N: Bilinmiyor gibi) |
| `SAPPassprt` | ntext |  | Teknik izleme bilgisi (SAP Passport) |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `Attachment` | ntext |  | Ek dosya yolu |
| `ReopOriDoc` | char |  | İade kaynak siparişi yeniden açsın mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | `Warehouse` = `WhsCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |
| `OriginAbs` | [`ORDR`](03-satis.md#ordr) | `OriginAbs` = `DocEntry`, OriginType = 'S' |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |

## WOR1

Üretim emri bileşenleri ve kaynakları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `ItemType` | int |  | Satır türü (4: Kalem, 290: Kaynak, -18: Metin) * |
| `ItemCode` | nvarchar | 50 | Bileşen veya kaynak kodu |
| `ItemName` | nvarchar |  | Bileşen adı |
| `BaseQty` | numeric | 19,6 | Bir birim ürün için miktar |
| `PlannedQty` | numeric | 19,6 | Planlanan miktar |
| `IssuedQty` | numeric | 19,6 | Çıkışı yapılan miktar |
| `AdditQty` | numeric | 19,6 | Ek miktar |
| `IssueType` | char | 1 | Çıkış yöntemi (M: Elle, B: Otomatik düşüm) |
| `wareHouse` | nvarchar | 8 | Depo kodu |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `StageId` | int |  | Rota aşaması |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `Status` | char | 1 | Satır durumu |
| `WipActCode` | nvarchar | 15 | Yarı mamul hesabı |
| `CompTotal` | numeric | 19,6 | Bileşenin toplam maliyeti |
| `PickStatus` | char | 1 | Ayırma durumu |
| `ReleaseQty` | numeric | 19,6 | Ayırmaya verilen miktar |
| `PickQty` | numeric | 19,6 | Toplanan miktar |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `LineText` | ntext |  | Satır metni |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `LocCode` | int |  | Yer kodu |
| `LogInstanc` | int |  | Geçmiş kaydı numarası |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `PickIdNo` | int |  | Ayırma listesinin numarası |
| `ResAlloc` | char | 1 | Kaynak ayırma yöntemi (S: Başlangıçta, D: Bitişte, F: Başlangıçtan ileri gibi) |
| `BaseQtyNum` | numeric | 19,6 | Temel miktarın payı |
| `BaseQtyDen` | numeric | 19,6 | Temel miktarın paydası |
| `ReqDays` | numeric | 19,6 | Gereken gün sayısı |
| `RtCalcProp` | numeric | 19,6 | Rota hesaplama oranı |
| `PoDocType` | int |  | Bağlı satın alma belgesinin türü |
| `PoDocNum` | int |  | Bağlı satın alma belgesinin numarası |
| `PoDocEntry` | int |  | Bağlı satın alma belgesinin iç numarası |
| `PoLineNum` | int |  | Oluşan satın alma siparişinin satır numarası |
| `PoQuantity` | numeric |  | Bağlı satın alma belgesindeki miktar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode`, ItemType = 4 |
| `wareHouse` | [`OWHS`](05-stok.md#owhs) | `wareHouse` = `WhsCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## WOR2

Üretim emrinin bağlı olduğu satış siparişleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BaseEntry` | int |  | Satış siparişinin iç numarası |
| `BaseNum` | int |  | Satış siparişinin numarası |
| `BaseLine` | int |  | Satış siparişinin satır numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | `DocEntry` = `DocEntry` |
| `BaseEntry` | [`ORDR`](03-satis.md#ordr) | `BaseEntry` = `DocEntry` |

## WOR4

Üretim emrinin rota aşamaları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `StageId` | int |  | Aşama numarası |
| `SeqNum` | int |  | Aşama sırası |
| `StgEntry` | int |  | Rota aşaması tanımının iç numarası |
| `Name` | nvarchar | 100 | Aşama adı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `Status` | char | 1 | Aşama durumu |
| `ReqDays` | numeric | 19,6 | Gereken gün |
| `WaitDays` | numeric | 19,6 | Bekleme süresi (gün) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | `DocEntry` = `DocEntry` |
| `StgEntry` | [`ORST`](#orst) | `StgEntry` = `AbsEntry` |

## WOR5

Üretim emrinin ilişkili belgeleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `RefDocEntr` | int |  | Referans belgenin iç numarası |
| `RefDocNum` | int |  | Referans belgenin numarası |
| `RefObjType` | nvarchar | 20 | Referans belgenin nesne türü |
| `ExtDocNum` | nvarchar | 100 | Dış belge numarası |
| `IssueDate` | datetime |  | Referans belgenin tarihi |
| `Remark` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | `DocEntry` = `DocEntry` |

## ORST

Rota aşaması tanımları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `Code` | nvarchar | 50 | Kod |
| `Desc` | nvarchar | 100 | Açıklama |

## ORSC

Kaynaklar: makine, işçilik ve diğer üretim kaynakları

**Birincil anahtar:** `ResCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `VisResCode` | nvarchar | 50 | Ekranda görünen kaynak kodu |
| `ResName` | nvarchar | 100 | Kaynak adı |
| `FrgnName` | nvarchar | 100 | Yabancı dildeki ad |
| `ResType` | char | 1 | Kaynak türü (M: Makine, L: İşçilik, O: Diğer) * |
| `ResGrpCod` | smallint |  | Kaynak grubu numarası |
| `UnitOfMsr` | nvarchar | 100 | Ölçü birimi |
| `CodeBars` | nvarchar | 254 | Barkod |
| `IssueMthd` | char | 1 | Çıkış yöntemi (M: Elle, B: Otomatik düşüm) |
| `StdCost1` | numeric | 19,6 | 1. standart maliyet |
| `StdCost2` | numeric | 19,6 | 2. standart maliyet |
| `StdCost3` | numeric | 19,6 | 3. standart maliyet |
| `DfltWH` | nvarchar | 8 | Varsayılan depo |
| `CardCode` | nvarchar | 15 | Tercih edilen satıcı |
| `validFor` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `frozenFor` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResGrpCod` | [`ORSB`](#orsb) | `ResGrpCod` = `ResGrpCod` |
| `DfltWH` | [`OWHS`](05-stok.md#owhs) | `DfltWH` = `WhsCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## RSC1

Kaynağın depoları

**Birincil anahtar:** `ResCode`, `WhsCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## RSC2

Kaynağın fiyatları

**Birincil anahtar:** `ResCode`, `PriceList` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `PriceList` | int |  | Fiyat listesi numarası |
| `Price` | numeric | 19,6 | Birim fiyat |
| `Currency` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `PriceList` | [`OPLN`](07-fiyat.md#opln) | `PriceList` = `ListNum` |

## RSC4

Kaynağa bağlı çalışanlar

**Birincil anahtar:** `ResCode`, `EmpID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `EmpID` | nvarchar | 11 | Çalışan numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `EmpID` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `EmpID` = `empID` |

## RSC6

Kaynağın günlük kapasitesi

**Birincil anahtar:** `ResCode`, `WeekDay` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `WeekDay` | int |  | Haftanın günü |
| `CapFactor1` | numeric | 19,6 | 1. kapasite çarpanı |
| `CapFactor2` | numeric | 19,6 | 2. kapasite çarpanı |
| `CapFactor3` | numeric | 19,6 | 3. kapasite çarpanı |
| `CapFactor4` | numeric | 19,6 | 4. kapasite çarpanı |
| `CapTotal` | numeric | 19,6 | Günlük toplam kapasite |
| `SngRunCap` | numeric | 19,6 | Tek çalışmadaki kapasite |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |

## ORSB

Kaynak grupları

**Birincil anahtar:** `ResGrpCod`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResGrpCod` | smallint |  | Kaynak grubu numarası |
| `ResGrpNam` | nvarchar | 20 | Kaynak grubu adı |
| `ResType` | char | 1 | Kaynak türü (M: Makine, L: İşçilik, O: Diğer) * |
| `CostName1` | nvarchar | 254 | 1. standart maliyetin adı |
| `CostVal1` | numeric | 19,6 | 1. standart maliyetin tutarı |
| `CostName2` | nvarchar | 254 | 2. standart maliyetin adı |
| `CostVal2` | numeric | 19,6 | 2. standart maliyetin tutarı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## ORSG

Kaynak özelliklerinin adları

**Birincil anahtar:** `ResTypCod`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResTypCod` | smallint |  | Özellik numarası |
| `ResGrpNam` | nvarchar | 50 | Özellik adı |

## ORCJ

Kaynak kapasite hareketleri

**Birincil anahtar:** `Id` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Id` | int |  | Hareketin iç numarası |
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `CapDate` | datetime |  | Kapasite tarihi |
| `CapType` | char | 1 | Kapasite türü (iç, sipariş, ayrılan, tüketilen gibi) |
| `Capacity` | numeric | 19,6 | Kapasite miktarı |
| `SrcObjType` | int |  | Kaynak belgenin nesne türü |
| `SrcAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `SrcLine` | int |  | Kaynak belgenin satır numarası |
| `Memo` | ntext |  | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## OWKO

İş talimatları (eski üretim yapısı)

> Üretim emrinden önceki eski yapıdır. Yeni kayıtlar `OWOR` tablosundadır.

**Birincil anahtar:** `OrderNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderNum` | int |  | İş talimatı numarası |
| `Status` | char | 1 | Durum |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `OrderDate` | datetime |  | Talimat tarihi |
| `ProdctDate` | datetime |  | Üretim tarihi |
| `ExpFinishD` | datetime |  | Beklenen bitiş tarihi |
| `FinishDate` | datetime |  | Bitiş tarihi |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `Memo` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## WKO1

İş talimatının kalemleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `OrderNum` | int |  | İş talimatı numarası |
| `LineID` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Descript` | nvarchar | 100 | Açıklama |
| `Quantity` | numeric | 19,6 | Miktar |
| `Price` | numeric | 19,6 | Birim fiyat |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `ProdUpgNum` | int |  | Dönüştürüldüğü üretim emri * |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `OrderNum` | [`OWKO`](#owko) | `OrderNum` = `OrderNum` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## OMSN

MRP senaryoları

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `MsnCode` | nvarchar | 30 | Senaryo kodu |
| `Descr` | nvarchar | 100 | Senaryo adı |
| `StartDate` | datetime |  | Planlama başlangıcı |
| `EndDate` | datetime |  | Planlama bitişi |
| `GrpPeriods` | char | 1 | Planlama dönemi (gün, hafta, ay) |
| `PeriodsLen` | int |  | Dönem uzunluğu |
| `MaxLdTime` | int |  | En uzun tedarik süresi |
| `ExistStock` | char | 1 | Eldeki stok hesaba katılsın mı (Y: Evet, N: Hayır) |
| `PurchOrder` | char | 1 | Satın alma siparişleri katılsın mı (Y: Evet, N: Hayır) |
| `SalesOrder` | char | 1 | Satış siparişleri katılsın mı (Y: Evet, N: Hayır) |
| `WorkOrder` | char | 1 | Üretim emirleri katılsın mı (Y: Evet, N: Hayır) |
| `MinStckLvl` | char | 1 | En düşük stok seviyesi katılsın mı (Y: Evet, N: Hayır) |
| `FCTAbs` | int |  | Tahminin iç numarası |
| `Simulation` | char | 1 | Simülasyon mu (Y: Evet, N: Hayır) |
| `LastExecDa` | datetime |  | Son çalıştırma tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FCTAbs` | [`OFCT`](#ofct) | `FCTAbs` = `AbsID` |

## MSN1

MRP senaryosunun depoları

**Birincil anahtar:** `AbsEntry`, `WhsCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Senaryonun iç numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `ReqSel` | char | 1 | İhtiyaç için seçili mi (Y: Evet, N: Hayır) |
| `InvtSel` | char | 1 | Stok için seçili mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | `AbsEntry` = `AbsEntry` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## MSN2

MRP sonucunun dönem toplamları

**Birincil anahtar:** `AbsEntry`, `ItemCode`, `PeriodID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Senaryonun iç numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `PeriodID` | int |  | Dönem numarası |
| `Initial` | numeric | 19,6 | Dönem başı stoku |
| `InStock` | numeric | 19,6 | Dönem girişleri |
| `OutStock` | numeric | 19,6 | Dönem çıkışları |
| `Requests` | numeric | 19,6 | Önerilen miktar |
| `Final` | numeric | 19,6 | Dönem sonu stoku |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | `AbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## MSN3

MRP sonucunun kaynak belgeleri (izleme)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Senaryonun iç numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `PeriodID` | int |  | Dönem numarası |
| `LineID` | int |  | Satır numarası |
| `Quantity` | numeric | 19,6 | Miktar |
| `BaseObj` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `BaseDocNum` | nvarchar | 16 | Kaynak belgenin numarası |
| `BaseDue` | datetime |  | Kaynak belgenin tarihi |
| `ParentCode` | nvarchar | 50 | Üst kalemin kodu |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `WhsCode` | nvarchar | 8 | Depo kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | `AbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## MSN4

MRP senaryosundaki kalemlerin planlama verileri

**Birincil anahtar:** `AbsEntry`, `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Senaryonun iç numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Selected` | char | 1 | Seçili mi (Y: Evet, N: Hayır) |
| `Interval` | smallint |  | Sipariş aralığı |
| `Multiple` | numeric | 19,6 | Sipariş katı |
| `MinORdrQty` | numeric | 19,6 | En düşük sipariş miktarı |
| `LeadTime` | int |  | Tedarik süresi (gün) |
| `prcrmntMtd` | char | 1 | Tedarik yöntemi (B: Satın alma, M: Üretim) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | `AbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## MSN5

MRP senaryosunda seçilen belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Senaryonun iç numarası |
| `DocType` | nvarchar | 20 | Belgenin nesne türü |
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `Selected` | char | 1 | Seçili mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OMSN`](#omsn) | `AbsEntry` = `AbsEntry` |

## ORCM

MRP sipariş önerileri

> MRP sihirbazında kaydedilen öneriler. Siparişe dönüştürülenler `Status` alanından anlaşılır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Quantity` | numeric | 19,6 | Önerilen miktar |
| `Warehouse` | nvarchar | 8 | Depo kodu |
| `OrderType` | char | 1 | Önerilen belge türü (P: Satın alma siparişi, R: Üretim emri gibi) * |
| `ReleasDate` | datetime |  | Sipariş verme tarihi |
| `DueDate` | datetime |  | İhtiyaç tarihi |
| `Status` | char | 1 | Durum |
| `CardCode` | nvarchar | 15 | Satıcı kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `Warehouse` | [`OWHS`](05-stok.md#owhs) | `Warehouse` = `WhsCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## OFCT

Satış tahminleri başlığı

**Birincil anahtar:** `AbsID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsID` | int |  | Tahminin iç numarası |
| `Code` | nvarchar | 16 | Tahmin kodu |
| `Name` | nvarchar | 100 | Tahmin adı |
| `StartDate` | datetime |  | Başlangıç tarihi |
| `EndDate` | datetime |  | Bitiş tarihi |
| `FormView` | char | 1 | Görünüm (günlük, haftalık, aylık) |

## FCT1

Satış tahmini satırları

**Birincil anahtar:** `AbsID`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsID` | int |  | Tahminin iç numarası |
| `LineID` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Date` | datetime |  | Tahmin tarihi |
| `Quantity` | numeric | 19,6 | Tahmin miktarı |
| `WhsCode` | nvarchar | 8 | Depo kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsID` | [`OFCT`](#ofct) | `AbsID` = `AbsID` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## WOR3

Üretim emri kapanışında sapmaların stoka dağıtımı

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LayerID` | int |  | Stok katmanı numarası |
| `Quantity` | numeric | 19,6 | Miktar |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `RToStock` | numeric | 19,6 | Stoka yazılan tutar |
| `RToStockSc` | numeric | 19,6 | Stoka yazılan tutar (sistem para birimi) |
| `IVLTransSe` | int |  | Stok değerleme hareketinin numarası |
| `SnbAbsEnt` | int |  | Seri veya parti kartının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWOR`](#owor) | `DocEntry` = `DocEntry` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `IVLTransSe` | [`OIVL`](05-stok.md#oivl) | `IVLTransSe` = `TransSeq` |

## RSC3

Kaynağa bağlı duran varlıklar

**Birincil anahtar:** `ResCode`, `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## RSC5

Kaynağın tercih edilen satıcıları

**Birincil anahtar:** `ResCode`, `VendorCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `VendorCode` = `CardCode` |

## ORTL

Üretim kaynaklarının (makine, işçilik) hareketleri

> Kalemlerdeki stok hareketinin kaynak karşılığıdır.

**Birincil anahtar:** `LogEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogEntry` | int |  | Hareket numarası |
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `DocType` | int |  | Belgenin nesne türü |
| `DocEntry` | int |  | Belgenin iç numarası |
| `DocNum` | nvarchar | 11 | Belge numarası |
| `DocLine` | int |  | Belgenin satır numarası |
| `BaseType` | int |  | Kaynak belgenin nesne türü |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `LocCode` | nvarchar | 8 | Depo kodu |
| `PostDate` | datetime |  | Kayıt tarihi |
| `DocQty` | numeric | 19,6 | Miktar |
| `OpenQty` | numeric | 19,6 | Açık miktar |
| `Price` | numeric | 19,6 | Birim maliyet |
| `LineTotal` | numeric | 19,6 | Satır tutarı (yerel para birimi) |
| `StgSeqNum` | int |  | Üretim aşamasının sırası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `LocCode` | [`OWHS`](05-stok.md#owhs) | `LocCode` = `WhsCode` |

## RTL1

Kaynak hareketinin maliyet bileşenleri

**Birincil anahtar:** `LogEntry`, `StdCostNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LogEntry` | int |  | Hareket numarası |
| `StdCostNum` | int |  | Standart maliyet bileşeni numarası |
| `BaseLogEnt` | int |  | Kaynak hareketin numarası |
| `DocQty` | numeric | 19,6 | Miktar |
| `Price` | numeric | 19,6 | Birim maliyet |
| `Total` | numeric | 19,6 | Tutar |
| `OpenTotal` | numeric | 19,6 | Açık tutar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `LogEntry` | [`ORTL`](#ortl) | `LogEntry` = `LogEntry` |

## ODRC

Kaynaklar için gelişmiş hesap belirleme ölçütleri

**Birincil anahtar:** `DmcId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DmcId` | int |  | Ölçüt numarası |
| `DmcAlias` | nvarchar | 100 | Ölçüt alanı |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `Priority` | smallint |  | Öncelik sırası |
| `AdvRulCol` | smallint |  | Kural tablosundaki karşılık alanı |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

## OGRS

Kaynaklar için gelişmiş hesap belirleme kuralları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `RuleCode` | nvarchar | 20 | Kural kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `ResCode` | nvarchar | 50 | Kaynak kodu |
| `ResGrpCod` | smallint |  | Kaynak grubu numarası |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `BPGrpCod` | smallint |  | Muhatap grubu |
| `ShipCountr` | nvarchar | 3 | Teslimat ülkesi |
| `GLMethod` | char | 1 | Hesabın nereden alınacağı |
| `Comments` | nvarchar | 254 | Açıklama |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ResCode` | [`ORSC`](#orsc) | `ResCode` = `ResCode` |
| `ResGrpCod` | [`ORSB`](#orsb) | `ResGrpCod` = `ResGrpCod` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `BPGrpCod` | [`OCRG`](02-is-ortaklari.md#ocrg) | `BPGrpCod` = `GroupCode` |

## ODPH

Talep planlama şablonları

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `TmpltName` | nvarchar | 100 | Şablon adı |
| `TmpltCnt` | ntext |  | Şablon içeriği |
| `CrtDate` | datetime |  | Oluşturulma tarihi |
