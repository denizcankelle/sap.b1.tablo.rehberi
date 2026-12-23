# İthalat ve Gümrük Masrafları Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OIPF`](#oipf) | İthalat masrafı (landed cost) başlığı | 34 |
| [`IPF1`](#ipf1) | İthalat masrafı satırları: masrafın kalemlere dağılımı | 25 |
| [`IPF2`](#ipf2) | İthalat masrafı türleri ve tutarları (navlun, sigorta gibi) | 12 |
| [`IPF3`](#ipf3) | İthalat masrafındaki gümrük özeti | 8 |
| [`OALC`](#oalc) | İthalat masrafı türleri | 6 |
| [`OARG`](#oarg) | Gümrük grupları | 10 |
| [`OEXD`](#oexd) | Belgedeki ek masraf türleri (nakliye, ambalaj gibi) | 15 |

## OIPF

İthalat masrafı (landed cost) başlığı

> Navlun, gümrük ve sigorta gibi masrafları mal girişlerinin maliyetine dağıtır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Satıcı kodu |
| `SuppName` | nvarchar | 100 | Satıcı adı |
| `AgentCode` | nvarchar | 15 | Aracı (gümrük müşaviri) kodu |
| `AgentName` | nvarchar | 100 | Aracı adı |
| `AgentNum` | nvarchar | 16 | Dosya numarası |
| `DocStatus` | char | 1 | Belge durumu (O: Açık, C: Kapalı) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `OpenForLaC` | char | 1 | Yeni masraf dağıtımına açık mı |
| `DocCur` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `ExpCustom` | numeric | 19,6 | Öngörülen gümrük vergisi |
| `ActCustom` | numeric | 19,6 | Gerçekleşen gümrük vergisi |
| `ExCustomFC` | numeric | 19,6 | Öngörülen gümrük vergisi (döviz) |
| `incCustom` | char | 1 | Gümrük vergisi maliyete eklensin mi |
| `CostSum` | numeric | 19,6 | Toplam masraf (yerel para birimi) |
| `CostSumFC` | numeric | 19,6 | Toplam masraf (döviz) |
| `BeforeVat` | numeric | 19,6 | Vergi öncesi toplam |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `BillOfLad` | nvarchar | 20 | Konşimento numarası |
| `JdtNum` | int |  | Muhasebe fişinin iç numarası |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `Descr` | nvarchar | 250 | Açıklama |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `AgentCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `AgentCode` = `CardCode` |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | `DocCur` = `CurrCode` |
| `JdtNum` | [`OJDT`](01-finans.md#ojdt) | `JdtNum` = `TransId` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## IPF1

İthalat masrafı satırları: masrafın kalemlere dağılımı

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 100 | Kalem veya hizmet açıklaması |
| `Quantity` | numeric | 19,6 | Miktar |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `OrigLine` | int |  | Kaynak belgenin satır numarası |
| `PriceFOB` | numeric | 19,6 | Kaynak belgedeki birim fiyat |
| `Currency` | nvarchar | 3 | Fiyatın para birimi |
| `Rate` | numeric | 19,6 | Kur |
| `FobValue` | numeric | 19,6 | Kaynak belgedeki satır tutarı (yerel para birimi) |
| `Custom` | numeric | 19,6 | Öngörülen gümrük vergisi |
| `Cost` | numeric | 19,6 | Satıra düşen masraf (yerel para birimi) |
| `CostFC` | numeric | 19,6 | Satıra düşen masraf (döviz) |
| `PriceAtWH` | numeric | 19,6 | Depoya giriş birim fiyatı (masraf dahil) |
| `PricAtWHFC` | numeric | 19,6 | Depoya giriş birim fiyatı (döviz) |
| `TtlExpndLC` | numeric | 19,6 | Birime düşen masraf (yerel para birimi) |
| `LineTotal` | numeric | 19,6 | Satır tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı (döviz) |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `Volume` | numeric | 19,6 | Hacim |
| `Weight1` | numeric | 19,6 | Ağırlık |
| `VarCosts` | numeric | 19,6 | Değişken masraf |
| `ConstCosts` | numeric | 19,6 | Sabit masraf |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIPF`](#oipf) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## IPF2

İthalat masrafı türleri ve tutarları (navlun, sigorta gibi)

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `AlcCode` | nvarchar | 2 | Masraf türü kodu |
| `OhType` | char | 1 | Dağıtım ölçütü (miktar, tutar, ağırlık, hacim gibi) |
| `CostSum` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `CostSumFC` | numeric | 19,6 | Masraf tutarı (döviz) |
| `Factor` | numeric | 19,6 | Dağıtım katsayısı |
| `CostType` | char | 1 | Masraf çeşidi |
| `LaCAllcAcc` | nvarchar | 15 | İthalat masrafı ara hesabı |
| `OpenCost` | numeric | 19,6 | Açık masraf tutarı |
| `OpenCostFC` | numeric | 19,6 | Açık masraf tutarı (döviz) |
| `InCustCalc` | char | 1 | Gümrük hesabına katılsın mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIPF`](#oipf) | `DocEntry` = `DocEntry` |
| `LaCAllcAcc` | [`OACT`](01-finans.md#oact) | `LaCAllcAcc` = `AcctCode` |

## IPF3

İthalat masrafındaki gümrük özeti

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `Dscription` | nvarchar | 100 | Açıklama |
| `CustSum` | numeric | 19,6 | Gümrük tutarı (yerel para birimi) |
| `CustSumFC` | numeric | 19,6 | Gümrük tutarı (döviz) |
| `OpenSum` | numeric | 19,6 | Açık gümrük tutarı |
| `LaCAllcAcc` | nvarchar | 15 | İthalat masrafı ara hesabı |
| `VatGroup` | nvarchar | 8 | KDV grubu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIPF`](#oipf) | `DocEntry` = `DocEntry` |
| `LaCAllcAcc` | [`OACT`](01-finans.md#oact) | `LaCAllcAcc` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |

## OALC

İthalat masrafı türleri

**Birincil anahtar:** `AlcCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AlcCode` | nvarchar | 2 | Masraf türü kodu |
| `AlcName` | nvarchar | 30 | Masraf türü adı |
| `OhType` | char | 1 | Dağıtım ölçütü (miktar, tutar, ağırlık, hacim gibi) |
| `AcctCode` | nvarchar | 15 | Masraf hesabı |
| `LaCAllcAcc` | nvarchar | 15 | İthalat masrafı ara hesabı |
| `CostCateg` | char | 1 | Masraf sınıfı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `LaCAllcAcc` | [`OACT`](01-finans.md#oact) | `LaCAllcAcc` = `AcctCode` |

## OARG

Gümrük grupları

**Birincil anahtar:** `CstGrpCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CstGrpCode` | smallint |  | Gümrük grubu numarası |
| `CstGrpName` | nvarchar | 20 | Gümrük grubu adı |
| `GroupNum` | nvarchar | 20 | Gümrük tarife numarası |
| `Custom` | numeric | 19,6 | Gümrük vergisi oranı (%) |
| `BuyTax` | numeric | 19,6 | Alış vergisi oranı (%) |
| `OtherTax` | numeric | 19,6 | Diğer vergi oranı (%) |
| `TotalTax` | numeric | 19,6 | Toplam oran (%) |
| `cstAllcAcc` | nvarchar | 15 | Gümrük ara hesabı |
| `cstExpAcc` | nvarchar | 15 | Gümrük gider hesabı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `cstAllcAcc` | [`OACT`](01-finans.md#oact) | `cstAllcAcc` = `AcctCode` |
| `cstExpAcc` | [`OACT`](01-finans.md#oact) | `cstExpAcc` = `AcctCode` |

## OEXD

Belgedeki ek masraf türleri (nakliye, ambalaj gibi)

> Satış ve satın alma belgelerine eklenen masraf türleridir. Belgedeki tutarlar 2 ve 3 numaralı alt tablolardadır.

**Birincil anahtar:** `ExpnsCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ExpnsCode` | int |  | Masraf numarası |
| `ExpnsName` | nvarchar | 20 | Masraf adı |
| `RevAcct` | nvarchar | 15 | Gelir hesabı |
| `ExpnsAcct` | nvarchar | 15 | Gider hesabı |
| `TaxLiable` | char | 1 | Vergiye tabi mi (Y: Evet, N: Hayır) |
| `VatGroupI` | nvarchar | 8 | Hesaplanan KDV grubu |
| `VatGroupO` | nvarchar | 8 | İndirilecek KDV grubu |
| `DistrbMthd` | char | 1 | Satırlara dağıtım yöntemi |
| `BaseMethod` | char | 1 | Hedef belgeye aktarma yöntemi |
| `Stock` | char | 1 | Stok maliyetine eklensin mi |
| `RevFixSum` | numeric | 19,6 | Sabit gelir tutarı |
| `ExpFixSum` | numeric | 19,6 | Sabit gider tutarı |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `RevAcct` | [`OACT`](01-finans.md#oact) | `RevAcct` = `AcctCode` |
| `ExpnsAcct` | [`OACT`](01-finans.md#oact) | `ExpnsAcct` = `AcctCode` |
| `VatGroupI` | [`OVTG`](11-vergi.md#ovtg) | `VatGroupI` = `Code` |
| `VatGroupO` | [`OVTG`](11-vergi.md#ovtg) | `VatGroupO` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
