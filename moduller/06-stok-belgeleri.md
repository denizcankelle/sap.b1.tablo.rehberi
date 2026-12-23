# Stok Belgeleri Modülü

[← Ana sayfa](../README.md) · 60 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OIGN`](#oign) | Stok girişi başlıkları | 95 |
| [`IGN1`](#ign1) | Stok girişi: kalem ve hizmet satırları | 79 |
| [`IGN2`](#ign2) | Stok girişi: ek masrafın satırlara dağılımı | 16 |
| [`IGN3`](#ign3) | Stok girişi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi) | 23 |
| [`IGN4`](#ign4) | Stok girişi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar) | 18 |
| [`IGN5`](#ign5) | Stok girişi: stopaj satırları | 17 |
| [`IGN6`](#ign6) | Stok girişi: taksitler | 20 |
| [`IGN7`](#ign7) | Stok girişi: sevkiyat paketleri | 6 |
| [`IGN8`](#ign8) | Stok girişi: paketlerin içindeki kalemler | 8 |
| [`IGN9`](#ign9) | Stok girişi: belgeden düşülen avans faturaları | 15 |
| [`IGN10`](#ign10) | Stok girişi: metin ve ara toplam satırları | 7 |
| [`IGN11`](#ign11) | Stok girişi: düşülen avansların KDV grubu bazında ayrıntısı | 18 |
| [`IGN12`](#ign12) | Stok girişi: vergi eki ve parçalı adres bilgileri | 26 |
| [`IGN19`](#ign19) | Stok girişi: satırların raf yeri dağılımı | 12 |
| [`IGN21`](#ign21) | Stok girişi: ilişkili belge referansları | 10 |
| [`OIGE`](#oige) | Stok çıkışı başlıkları | 95 |
| [`IGE1`](#ige1) | Stok çıkışı: kalem ve hizmet satırları | 79 |
| [`IGE2`](#ige2) | Stok çıkışı: ek masrafın satırlara dağılımı | 16 |
| [`IGE3`](#ige3) | Stok çıkışı: belge düzeyindeki ek masraflar (nakliye, sigorta gibi) | 23 |
| [`IGE4`](#ige4) | Stok çıkışı: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar) | 18 |
| [`IGE5`](#ige5) | Stok çıkışı: stopaj satırları | 17 |
| [`IGE6`](#ige6) | Stok çıkışı: taksitler | 20 |
| [`IGE7`](#ige7) | Stok çıkışı: sevkiyat paketleri | 6 |
| [`IGE8`](#ige8) | Stok çıkışı: paketlerin içindeki kalemler | 8 |
| [`IGE9`](#ige9) | Stok çıkışı: belgeden düşülen avans faturaları | 15 |
| [`IGE10`](#ige10) | Stok çıkışı: metin ve ara toplam satırları | 7 |
| [`IGE11`](#ige11) | Stok çıkışı: düşülen avansların KDV grubu bazında ayrıntısı | 18 |
| [`IGE12`](#ige12) | Stok çıkışı: vergi eki ve parçalı adres bilgileri | 26 |
| [`IGE19`](#ige19) | Stok çıkışı: satırların raf yeri dağılımı | 12 |
| [`IGE21`](#ige21) | Stok çıkışı: ilişkili belge referansları | 10 |
| [`OWTR`](#owtr) | Depo transferi başlıkları | 95 |
| [`WTR1`](#wtr1) | Depo transferi: kalem ve hizmet satırları | 79 |
| [`WTR2`](#wtr2) | Depo transferi: ek masrafın satırlara dağılımı | 16 |
| [`WTR3`](#wtr3) | Depo transferi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi) | 23 |
| [`WTR4`](#wtr4) | Depo transferi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar) | 18 |
| [`WTR5`](#wtr5) | Depo transferi: stopaj satırları | 17 |
| [`WTR6`](#wtr6) | Depo transferi: taksitler | 20 |
| [`WTR7`](#wtr7) | Depo transferi: sevkiyat paketleri | 6 |
| [`WTR8`](#wtr8) | Depo transferi: paketlerin içindeki kalemler | 8 |
| [`WTR9`](#wtr9) | Depo transferi: belgeden düşülen avans faturaları | 15 |
| [`WTR10`](#wtr10) | Depo transferi: metin ve ara toplam satırları | 7 |
| [`WTR11`](#wtr11) | Depo transferi: düşülen avansların KDV grubu bazında ayrıntısı | 18 |
| [`WTR12`](#wtr12) | Depo transferi: vergi eki ve parçalı adres bilgileri | 26 |
| [`WTR19`](#wtr19) | Depo transferi: satırların raf yeri dağılımı | 12 |
| [`WTR21`](#wtr21) | Depo transferi: ilişkili belge referansları | 10 |
| [`OWTQ`](#owtq) | Depo transfer talebi başlıkları | 95 |
| [`WTQ1`](#wtq1) | Depo transfer talebi: kalem ve hizmet satırları | 79 |
| [`WTQ2`](#wtq2) | Depo transfer talebi: ek masrafın satırlara dağılımı | 16 |
| [`WTQ3`](#wtq3) | Depo transfer talebi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi) | 23 |
| [`WTQ4`](#wtq4) | Depo transfer talebi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar) | 18 |
| [`WTQ5`](#wtq5) | Depo transfer talebi: stopaj satırları | 17 |
| [`WTQ6`](#wtq6) | Depo transfer talebi: taksitler | 20 |
| [`WTQ7`](#wtq7) | Depo transfer talebi: sevkiyat paketleri | 6 |
| [`WTQ8`](#wtq8) | Depo transfer talebi: paketlerin içindeki kalemler | 8 |
| [`WTQ9`](#wtq9) | Depo transfer talebi: belgeden düşülen avans faturaları | 15 |
| [`WTQ10`](#wtq10) | Depo transfer talebi: metin ve ara toplam satırları | 7 |
| [`WTQ11`](#wtq11) | Depo transfer talebi: düşülen avansların KDV grubu bazında ayrıntısı | 18 |
| [`WTQ12`](#wtq12) | Depo transfer talebi: vergi eki ve parçalı adres bilgileri | 26 |
| [`WTQ19`](#wtq19) | Depo transfer talebi: satırların raf yeri dağılımı | 12 |
| [`WTQ21`](#wtq21) | Depo transfer talebi: ilişkili belge referansları | 10 |

## OIGN

Stok girişi başlıkları

> Üretimden giriş de buraya yazılır; satırda `BaseType = 202` olur.

> Bütün alanların listesi `OINV` tablosundadır; belge başlıklarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Belge türü (I: Kalem, S: Hizmet) |
| `CANCELED` | char | 1 | İptal durumu (N: Geçerli, Y: İptal edilmiş belge, C: İptal eden belge) |
| `DocStatus` | char | 1 | Belge durumu (O: Açık, C: Kapalı) |
| `InvntSttus` | char | 1 | Depo durumu (O: Açık, C: Kapalı) |
| `Handwrtten` | char | 1 | Elle numara verildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırılma durumu (N: Asıl, Y: Kopya, A: Değiştirilmiş) |
| `ObjType` | nvarchar | 20 | Nesne türü (59) |
| `DocSubType` | nvarchar | 2 | Belge alt türü (--: Alt tür yok, DN: Borç dekontu, IE: Vergiden muaf fatura, RI: Ayrılmış fatura gibi) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 200 | Muhatap adı (belge anındaki) |
| `LicTradNum` | nvarchar | 32 | Vergi numarası |
| `NumAtCard` | nvarchar | 200 | Muhatap referans numarası |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `OwnerCode` | int |  | Belge sahibi çalışanın numarası |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Address` | nvarchar | 254 | Fatura adresi (metin) |
| `Address2` | nvarchar | 254 | Teslimat adresi (metin) |
| `ShipToCode` | nvarchar | 50 | Teslimat adresi kodu |
| `PayToCode` | nvarchar | 50 | Fatura adresi kodu |
| `TrnspCode` | smallint |  | Sevkiyat türü |
| `GroupNum` | smallint |  | Ödeme koşulu |
| `PeyMethod` | nvarchar | 15 | Ödeme yöntemi |
| `Installmnt` | smallint |  | Taksit sayısı |
| `DocCur` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `SysRate` | numeric | 19,6 | Sistem para birimi kuru |
| `CurSource` | char | 1 | Gösterilen para birimi (L: Yerel, S: Sistem, C: Muhatap) |
| `DiscPrcnt` | numeric | 19,6 | Belge indirimi (%) |
| `DiscSum` | numeric | 19,6 | Belge indirimi tutarı |
| `DiscSumFC` | numeric | 19,6 | Belge indirimi tutarı (döviz) |
| `VatPercent` | numeric | 19,6 | Belge KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFC` | numeric | 19,6 | KDV tutarı (döviz) |
| `VatSumSy` | numeric | 19,6 | KDV tutarı (sistem para birimi) |
| `TotalExpns` | numeric | 19,6 | Ek masraf toplamı |
| `TotalExpFC` | numeric | 19,6 | Ek masraf toplamı (döviz) |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `RoundDif` | numeric | 19,6 | Yuvarlama farkı |
| `Rounding` | char | 1 | Yuvarlama yapılıyor mu (Y: Evet, N: Hayır) |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Bugüne kadar ödenen veya kapatılan tutar |
| `PaidFC` | numeric | 19,6 | Bugüne kadar ödenen tutar (döviz) |
| `PaidSys` | numeric | 19,6 | Bugüne kadar ödenen tutar (sistem para birimi) |
| `GrosProfit` | numeric | 19,6 | Brüt kâr |
| `DpmAmnt` | numeric | 19,6 | Avans tutarı |
| `DpmPrcnt` | numeric | 19,6 | Avans oranı (%) |
| `DpmAppl` | numeric | 19,6 | Belgeye uygulanan avans tutarı |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 254 | Muhasebe fişi açıklaması |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `ReceiptNum` | int |  | Belgeyle birlikte kaydedilen ödemenin numarası |
| `CtlAccount` | nvarchar | 15 | Muhatabın kontrol hesabı |
| `Project` | nvarchar | 20 | Proje kodu |
| `Indicator` | nvarchar | 2 | Gösterge |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `PIndicator` | nvarchar | 10 | Dönem göstergesi |
| `Confirmed` | char | 1 | Onaylı mı (Y: Evet, N: Hayır) |
| `WddStatus` | char | 1 | Onay süreci durumu (-: Onaysız, W: Bekliyor, Y: Onaylandı, N: Reddedildi, P: Belge oluşturuldu, A: Onaylayan oluşturdu, C: İptal) |
| `draftKey` | int |  | Kaynak taslağın iç numarası |
| `isIns` | char | 1 | Ayrılmış (stok çıkışsız) fatura mı (Y: Evet, N: Hayır) |
| `UpdInvnt` | char | 1 | Depo güncelleme türü |
| `PartSupply` | char | 1 | Kısmi teslimata izin var mı (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `ReqDate` | datetime |  | İstenen tarih |
| `CancelDate` | datetime |  | İptal tarihi |
| `FromDate` | datetime |  | Dönem başlangıcı |
| `ToDate` | datetime |  | Dönem bitişi |
| `LangCode` | int |  | Belge dili |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `FolioPref` | nvarchar | 4 | Folyo ön eki |
| `FolioNum` | int |  | Folyo numarası |
| `EDocNum` | nvarchar | 50 | Elektronik belge numarası |
| `EDocStatus` | char | 1 | Elektronik belge durumu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `DocTime` | smallint |  | Kayıt saati (SSDD biçiminde sayı) |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | `TrnspCode` = `TrnspCode` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | `PeyMethod` = `PayMethCod` |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | `DocCur` = `CurrCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | `CtlAccount` = `AcctCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | `Indicator` = `Code` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | `draftKey` = `DocEntry` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## IGN1

Stok girişi: kalem ve hizmet satırları

> `LineTotal` satır indiriminden sonraki, belge indiriminden önceki KDV hariç tutardır.

> Bütün alanların listesi `INV1` tablosundadır; belge satırlarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası (0'dan başlar, silinen satırlarda boşluk kalır) |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 200 | Kalem veya hizmet açıklaması |
| `SubCatNum` | nvarchar | 50 | Muhatabın katalog numarası |
| `CodeBars` | nvarchar | 254 | Barkod |
| `Quantity` | numeric | 19,6 | Miktar |
| `OpenQty` | numeric | 19,6 | Açık miktar |
| `DelivrdQty` | numeric | 19,6 | Teslim edilen miktar |
| `InvQty` | numeric | 19,6 | Stok ölçü birimiyle miktar |
| `OpenInvQty` | numeric | 19,6 | Stok ölçü birimiyle açık miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `PriceBefDi` | numeric | 19,6 | İndirimden önceki birim fiyat |
| `DiscPrcnt` | numeric | 19,6 | Satır indirimi (%) |
| `Price` | numeric | 19,6 | Birim fiyat (satır indiriminden sonra) |
| `PriceAfVAT` | numeric | 19,6 | KDV dahil birim fiyat |
| `Currency` | nvarchar | 3 | Satır para birimi |
| `Rate` | numeric | 19,6 | Kur |
| `LineTotal` | numeric | 19,6 | Satır tutarı, KDV hariç (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı, KDV hariç (döviz) |
| `TotalSumSy` | numeric | 19,6 | Satır tutarı, KDV hariç (sistem para birimi) |
| `OpenSum` | numeric | 19,6 | Açık tutar (yerel para birimi) |
| `OpenSumFC` | numeric | 19,6 | Açık tutar (döviz) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WtLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `GTotal` | numeric | 19,6 | Satırın vergi dahil toplamı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `FromWhsCod` | nvarchar | 8 | Kaynak depo kodu |
| `ShipDate` | datetime |  | Satır teslim tarihi |
| `ActDelDate` | datetime |  | Gerçekleşen teslim tarihi |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Commission` | numeric | 19,6 | Komisyon oranı (%) |
| `AcctCode` | nvarchar | 15 | Gelir veya gider hesabı |
| `CogsAcct` | nvarchar | 15 | Satılan malın maliyet hesabı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `CogsOcrCod` | nvarchar | 8 | Maliyet kaydının dağıtım kuralı (1. boyut) |
| `Project` | nvarchar | 20 | Proje kodu |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `BaseRef` | nvarchar | 16 | Kaynak belgenin numarası |
| `TargetType` | int |  | Hedef belgenin nesne türü; hedef yoksa -1 |
| `TrgetEntry` | int |  | Hedef belgenin iç numarası |
| `BaseCard` | nvarchar | 15 | Kaynak belgenin muhatabı |
| `TreeType` | char | 1 | Reçete satırı türü (N: Reçete değil, S: Satış, I: Satış reçetesi bileşeni, P: Üretim, A: Montaj) |
| `StockPrice` | numeric | 19,6 | Stok maliyeti (birim) |
| `StockValue` | numeric | 19,6 | Stok değeri |
| `GrossBuyPr` | numeric | 19,6 | Brüt kâr hesabındaki maliyet fiyatı |
| `GrssProfit` | numeric | 19,6 | Satırın brüt kârı |
| `NoInvtryMv` | char | 1 | Stok hareketi yapılmasın mı (Y: Evet, N: Hayır) |
| `DropShip` | char | 1 | Doğrudan teslimat mı (Y: Evet, N: Hayır) |
| `BackOrdr` | char | 1 | Kısmi teslimatta kalan bekletilsin mi (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `PickIdNo` | int |  | Ayırma listesinin numarası |
| `FreeTxt` | nvarchar | 100 | Serbest metin |
| `Text` | ntext |  | Satır metni |
| `LineVendor` | nvarchar | 15 | Satırdaki satıcı |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `AgrLnNum` | int |  | Çerçeve anlaşmanın satır numarası |
| `SerialNum` | nvarchar | 17 | Seri numarası (metin) |
| `CountryOrg` | nvarchar | 3 | Menşe ülke |
| `Weight1` | numeric | 19,6 | Ağırlık |
| `Volume` | numeric | 19,6 | Hacim |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `FinncPriod` | int |  | Mali dönemin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | `FromWhsCod` = `WhsCode` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | `CogsAcct` = `AcctCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | `CogsOcrCod` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BaseCard` = `CardCode` |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | `LineVendor` = `CardCode` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |

## IGN2

Stok girişi: ek masrafın satırlara dağılımı

**Birincil anahtar:** `DocEntry`, `LineNum`, `GroupNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Stock` | char | 1 | Stok maliyetine eklensin mi (Y: Evet, N: Hayır) |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## IGN3

Stok girişi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi)

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `Comments` | nvarchar | 100 | Açıklama |
| `DistrbMthd` | char | 1 | Satırlara dağıtım yöntemi |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLnNum` | int |  | Kaynak masraf satırının numarası |
| `TrgType` | int |  | Hedef belgenin nesne türü |
| `TrgAbsEnt` | int |  | Hedef belgenin iç numarası |
| `PaidToDate` | numeric | 19,6 | Kapatılan masraf tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## IGN4

Stok girişi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Vergi satırının sırası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `RelateType` | int |  | Verginin neye ait olduğu (kalem, masraf veya belge) |
| `StcCode` | nvarchar | 8 | Vergi kodu |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `staType` | int |  | Vergi bileşeni türü |
| `TaxRate` | numeric | 19,6 | Vergi oranı (%) |
| `TaxAcct` | nvarchar | 15 | Vergi hesabı |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |
| `TaxSumSys` | numeric | 19,6 | Vergi tutarı (sistem para birimi) |
| `NonDdctPrc` | numeric | 19,6 | İndirilemeyen vergi oranı (%) |
| `Exempt` | char | 1 | Muaf mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |

## IGN5

Stok girişi: stopaj satırları

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Belgenin iç numarası |
| `LineNum` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `TxblAmntFC` | numeric | 19,6 | Stopaj matrahı (döviz) |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WTAmntSC` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `ApplAmnt` | numeric | 19,6 | Uygulanan stopaj tutarı |
| `Category` | char | 1 | Stopajın uygulanma zamanı (I: Fatura, P: Ödeme) |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `BaseType` | char | 1 | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `Status` | char | 1 | Stopaj satırının durumu (O: Açık, C: Kapalı) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OIGN`](#oign) | `AbsEntry` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## IGN6

Stok girişi: taksitler

**Birincil anahtar:** `DocEntry`, `InstlmntID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `InstlmntID` | smallint |  | Taksit numarası |
| `DueDate` | datetime |  | Taksit vadesi |
| `Status` | char | 1 | Taksit durumu (O: Açık, C: Kapalı) |
| `InstPrcnt` | numeric | 19,6 | Taksit oranı (%) |
| `InsTotal` | numeric | 19,6 | Taksit tutarı (yerel para birimi) |
| `InsTotalFC` | numeric | 19,6 | Taksit tutarı (döviz) |
| `InsTotalSy` | numeric | 19,6 | Taksit tutarı (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Taksitin ödenen kısmı |
| `PaidFC` | numeric | 19,6 | Taksitin ödenen kısmı (döviz) |
| `PaidSys` | numeric | 19,6 | Taksitin ödenen kısmı (sistem para birimi) |
| `VatSum` | numeric | 19,6 | Taksitteki KDV |
| `VatSumFC` | numeric | 19,6 | Taksitteki KDV (döviz) |
| `TotalExpns` | numeric | 19,6 | Taksitteki ek masraf |
| `WTSum` | numeric | 19,6 | Taksitteki stopaj |
| `WTApplied` | numeric | 19,6 | Uygulanan stopaj |
| `DunnLevel` | int |  | İhtar seviyesi |
| `DunDate` | datetime |  | Son ihtar tarihi |
| `TotalBlck` | numeric | 19,6 | Ödemesi bloke tutar |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |

## IGN7

Stok girişi: sevkiyat paketleri

**Birincil anahtar:** `DocEntry`, `PackageNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `PackageTyp` | nvarchar | 30 | Paket türü |
| `Weight` | numeric | 19,6 | Paket ağırlığı |
| `WeightUnit` | smallint |  | Ağırlık birimi |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |

## IGN8

Stok girişi: paketlerin içindeki kalemler

**Birincil anahtar:** `DocEntry`, `PackageNum`, `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Quantity` | numeric | 19,6 | Paketteki miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## IGN9

Stok girişi: belgeden düşülen avans faturaları

> Avans düşülmeyen belgelerde boştur.

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseDocNum` | int |  | Avans faturasının numarası |
| `BsDocDate` | datetime |  | Avans faturasının tarihi |
| `BsDueDate` | datetime |  | Avans faturasının vadesi |
| `BsCardName` | nvarchar | 100 | Avans faturasındaki muhatap adı |
| `DrawnSum` | numeric | 19,6 | Düşülen avans, KDV hariç |
| `DrawnSumFc` | numeric | 19,6 | Düşülen avans, KDV hariç (döviz) |
| `Vat` | numeric | 19,6 | Düşülen avansın KDV'si |
| `VatFc` | numeric | 19,6 | Düşülen avansın KDV'si (döviz) |
| `Gross` | numeric | 19,6 | Düşülen avans, KDV dahil |
| `GrossFc` | numeric | 19,6 | Düşülen avans, KDV dahil (döviz) |
| `Posted` | char | 1 | Muhasebeleşti mi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |

## IGN10

Stok girişi: metin ve ara toplam satırları

> Kalem satırları burada değil, belgenin `1` numaralı tablosundadır.

**Birincil anahtar:** `DocEntry`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineSeq` | int |  | Özel satırın sırası |
| `AftLineNum` | int |  | Hangi kalem satırından sonra geldiği |
| `OrderNum` | int |  | Aynı yerdeki özel satırların sırası |
| `LineType` | char | 1 | Satır türü (metin veya ara toplam) |
| `LineText` | ntext |  | Satır metni |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |

## IGN11

Stok girişi: düşülen avansların KDV grubu bazında ayrıntısı

> Avans düşülmeyen belgelerde boştur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Ayrıntı satırının sırası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseType` | int |  | Avans faturasının nesne türü |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `LineTotal` | numeric | 19,6 | Düşülen net tutar |
| `TotalFrgn` | numeric | 19,6 | Düşülen net tutar (döviz) |
| `VatSum` | numeric | 19,6 | Düşülen KDV |
| `VatSumFrgn` | numeric | 19,6 | Düşülen KDV (döviz) |
| `Gross` | numeric | 19,6 | Düşülen brüt tutar |
| `BaseNet` | numeric | 19,6 | Avans faturasındaki net tutar |
| `BaseVat` | numeric | 19,6 | Avans faturasındaki KDV |
| `BaseGross` | numeric | 19,6 | Avans faturasındaki brüt tutar |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `IsGross` | char | 1 | Tutarlar brüt mü girildi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |

## IGN12

Stok girişi: vergi eki ve parçalı adres bilgileri

> Başlıktaki adres tek metindir; şehir, ilçe veya posta koduna göre rapor için bu tabloyu kullanın. Sonu `S` olan alanlar teslimat, `B` olanlar fatura adresidir.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `StreetS` | nvarchar | 100 | Teslimat adresi: sokak |
| `BlockS` | nvarchar | 100 | Teslimat adresi: mahalle |
| `BuildingS` | ntext |  | Teslimat adresi: bina |
| `CityS` | nvarchar | 100 | Teslimat adresi: şehir |
| `ZipCodeS` | nvarchar | 20 | Teslimat adresi: posta kodu |
| `CountyS` | nvarchar | 100 | Teslimat adresi: ilçe |
| `StateS` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `CountryS` | nvarchar | 3 | Teslimat adresi: ülke |
| `StreetB` | nvarchar | 100 | Fatura adresi: sokak |
| `BlockB` | nvarchar | 100 | Fatura adresi: mahalle |
| `BuildingB` | ntext |  | Fatura adresi: bina |
| `CityB` | nvarchar | 100 | Fatura adresi: şehir |
| `ZipCodeB` | nvarchar | 20 | Fatura adresi: posta kodu |
| `CountyB` | nvarchar | 100 | Fatura adresi: ilçe |
| `StateB` | nvarchar | 3 | Fatura adresi: il veya eyalet |
| `CountryB` | nvarchar | 3 | Fatura adresi: ülke |
| `Incoterms` | nvarchar | 3 | Teslim şekli |
| `Carrier` | nvarchar | 15 | Taşıyıcı |
| `Vehicle` | nvarchar | 10 | Araç |
| `NetWeight` | numeric | 19,6 | Net ağırlık |
| `GrsWeight` | numeric | 19,6 | Brüt ağırlık |
| `PackDesc` | nvarchar | 10 | Paket açıklaması |
| `TaxId0` | nvarchar | 100 | Ülkeye özel vergi kimliği 0 |
| `TaxId1` | nvarchar | 100 | Ülkeye özel vergi kimliği 1 |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |

## IGN19

Stok girişi: satırların raf yeri dağılımı

> Yalnızca raf yönetimi açık depolarda dolar.

**Birincil anahtar:** `DocEntry`, `BinAllocSe`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BinAllocSe` | int |  | Raf dağılım satırının numarası |
| `LineNum` | int |  | Belge satırının numarası |
| `SubLineNum` | int |  | Alt satır numarası |
| `SnBType` | int |  | Seri/parti türü |
| `SnBMDAbs` | int |  | Seri veya partinin iç numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `Quantity` | numeric | 19,6 | Rafa giren veya raftan çıkan miktar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `AllowNeg` | char | 1 | Eksi stoka izin var mı (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | `BinAbs` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## IGN21

Stok girişi: ilişkili belge referansları

**Birincil anahtar:** `DocEntry`, `LineNum` *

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
| `RefAmount` | numeric | 19,6 | Referans tutarı |
| `Remark` | nvarchar | 254 | Açıklama |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGN`](#oign) | `DocEntry` = `DocEntry` |

## OIGE

Stok çıkışı başlıkları

> Üretime çıkış da buraya yazılır; satırda `BaseType = 202` olur.

> Bütün alanların listesi `OINV` tablosundadır; belge başlıklarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Belge türü (I: Kalem, S: Hizmet) |
| `CANCELED` | char | 1 | İptal durumu (N: Geçerli, Y: İptal edilmiş belge, C: İptal eden belge) |
| `DocStatus` | char | 1 | Belge durumu (O: Açık, C: Kapalı) |
| `InvntSttus` | char | 1 | Depo durumu (O: Açık, C: Kapalı) |
| `Handwrtten` | char | 1 | Elle numara verildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırılma durumu (N: Asıl, Y: Kopya, A: Değiştirilmiş) |
| `ObjType` | nvarchar | 20 | Nesne türü (60) |
| `DocSubType` | nvarchar | 2 | Belge alt türü (--: Alt tür yok, DN: Borç dekontu, IE: Vergiden muaf fatura, RI: Ayrılmış fatura gibi) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 200 | Muhatap adı (belge anındaki) |
| `LicTradNum` | nvarchar | 32 | Vergi numarası |
| `NumAtCard` | nvarchar | 200 | Muhatap referans numarası |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `OwnerCode` | int |  | Belge sahibi çalışanın numarası |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Address` | nvarchar | 254 | Fatura adresi (metin) |
| `Address2` | nvarchar | 254 | Teslimat adresi (metin) |
| `ShipToCode` | nvarchar | 50 | Teslimat adresi kodu |
| `PayToCode` | nvarchar | 50 | Fatura adresi kodu |
| `TrnspCode` | smallint |  | Sevkiyat türü |
| `GroupNum` | smallint |  | Ödeme koşulu |
| `PeyMethod` | nvarchar | 15 | Ödeme yöntemi |
| `Installmnt` | smallint |  | Taksit sayısı |
| `DocCur` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `SysRate` | numeric | 19,6 | Sistem para birimi kuru |
| `CurSource` | char | 1 | Gösterilen para birimi (L: Yerel, S: Sistem, C: Muhatap) |
| `DiscPrcnt` | numeric | 19,6 | Belge indirimi (%) |
| `DiscSum` | numeric | 19,6 | Belge indirimi tutarı |
| `DiscSumFC` | numeric | 19,6 | Belge indirimi tutarı (döviz) |
| `VatPercent` | numeric | 19,6 | Belge KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFC` | numeric | 19,6 | KDV tutarı (döviz) |
| `VatSumSy` | numeric | 19,6 | KDV tutarı (sistem para birimi) |
| `TotalExpns` | numeric | 19,6 | Ek masraf toplamı |
| `TotalExpFC` | numeric | 19,6 | Ek masraf toplamı (döviz) |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `RoundDif` | numeric | 19,6 | Yuvarlama farkı |
| `Rounding` | char | 1 | Yuvarlama yapılıyor mu (Y: Evet, N: Hayır) |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Bugüne kadar ödenen veya kapatılan tutar |
| `PaidFC` | numeric | 19,6 | Bugüne kadar ödenen tutar (döviz) |
| `PaidSys` | numeric | 19,6 | Bugüne kadar ödenen tutar (sistem para birimi) |
| `GrosProfit` | numeric | 19,6 | Brüt kâr |
| `DpmAmnt` | numeric | 19,6 | Avans tutarı |
| `DpmPrcnt` | numeric | 19,6 | Avans oranı (%) |
| `DpmAppl` | numeric | 19,6 | Belgeye uygulanan avans tutarı |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 254 | Muhasebe fişi açıklaması |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `ReceiptNum` | int |  | Belgeyle birlikte kaydedilen ödemenin numarası |
| `CtlAccount` | nvarchar | 15 | Muhatabın kontrol hesabı |
| `Project` | nvarchar | 20 | Proje kodu |
| `Indicator` | nvarchar | 2 | Gösterge |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `PIndicator` | nvarchar | 10 | Dönem göstergesi |
| `Confirmed` | char | 1 | Onaylı mı (Y: Evet, N: Hayır) |
| `WddStatus` | char | 1 | Onay süreci durumu (-: Onaysız, W: Bekliyor, Y: Onaylandı, N: Reddedildi, P: Belge oluşturuldu, A: Onaylayan oluşturdu, C: İptal) |
| `draftKey` | int |  | Kaynak taslağın iç numarası |
| `isIns` | char | 1 | Ayrılmış (stok çıkışsız) fatura mı (Y: Evet, N: Hayır) |
| `UpdInvnt` | char | 1 | Depo güncelleme türü |
| `PartSupply` | char | 1 | Kısmi teslimata izin var mı (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `ReqDate` | datetime |  | İstenen tarih |
| `CancelDate` | datetime |  | İptal tarihi |
| `FromDate` | datetime |  | Dönem başlangıcı |
| `ToDate` | datetime |  | Dönem bitişi |
| `LangCode` | int |  | Belge dili |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `FolioPref` | nvarchar | 4 | Folyo ön eki |
| `FolioNum` | int |  | Folyo numarası |
| `EDocNum` | nvarchar | 50 | Elektronik belge numarası |
| `EDocStatus` | char | 1 | Elektronik belge durumu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `DocTime` | smallint |  | Kayıt saati (SSDD biçiminde sayı) |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | `TrnspCode` = `TrnspCode` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | `PeyMethod` = `PayMethCod` |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | `DocCur` = `CurrCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | `CtlAccount` = `AcctCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | `Indicator` = `Code` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | `draftKey` = `DocEntry` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## IGE1

Stok çıkışı: kalem ve hizmet satırları

> `LineTotal` satır indiriminden sonraki, belge indiriminden önceki KDV hariç tutardır.

> Bütün alanların listesi `INV1` tablosundadır; belge satırlarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası (0'dan başlar, silinen satırlarda boşluk kalır) |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 200 | Kalem veya hizmet açıklaması |
| `SubCatNum` | nvarchar | 50 | Muhatabın katalog numarası |
| `CodeBars` | nvarchar | 254 | Barkod |
| `Quantity` | numeric | 19,6 | Miktar |
| `OpenQty` | numeric | 19,6 | Açık miktar |
| `DelivrdQty` | numeric | 19,6 | Teslim edilen miktar |
| `InvQty` | numeric | 19,6 | Stok ölçü birimiyle miktar |
| `OpenInvQty` | numeric | 19,6 | Stok ölçü birimiyle açık miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `PriceBefDi` | numeric | 19,6 | İndirimden önceki birim fiyat |
| `DiscPrcnt` | numeric | 19,6 | Satır indirimi (%) |
| `Price` | numeric | 19,6 | Birim fiyat (satır indiriminden sonra) |
| `PriceAfVAT` | numeric | 19,6 | KDV dahil birim fiyat |
| `Currency` | nvarchar | 3 | Satır para birimi |
| `Rate` | numeric | 19,6 | Kur |
| `LineTotal` | numeric | 19,6 | Satır tutarı, KDV hariç (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı, KDV hariç (döviz) |
| `TotalSumSy` | numeric | 19,6 | Satır tutarı, KDV hariç (sistem para birimi) |
| `OpenSum` | numeric | 19,6 | Açık tutar (yerel para birimi) |
| `OpenSumFC` | numeric | 19,6 | Açık tutar (döviz) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WtLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `GTotal` | numeric | 19,6 | Satırın vergi dahil toplamı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `FromWhsCod` | nvarchar | 8 | Kaynak depo kodu |
| `ShipDate` | datetime |  | Satır teslim tarihi |
| `ActDelDate` | datetime |  | Gerçekleşen teslim tarihi |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Commission` | numeric | 19,6 | Komisyon oranı (%) |
| `AcctCode` | nvarchar | 15 | Gelir veya gider hesabı |
| `CogsAcct` | nvarchar | 15 | Satılan malın maliyet hesabı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `CogsOcrCod` | nvarchar | 8 | Maliyet kaydının dağıtım kuralı (1. boyut) |
| `Project` | nvarchar | 20 | Proje kodu |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `BaseRef` | nvarchar | 16 | Kaynak belgenin numarası |
| `TargetType` | int |  | Hedef belgenin nesne türü; hedef yoksa -1 |
| `TrgetEntry` | int |  | Hedef belgenin iç numarası |
| `BaseCard` | nvarchar | 15 | Kaynak belgenin muhatabı |
| `TreeType` | char | 1 | Reçete satırı türü (N: Reçete değil, S: Satış, I: Satış reçetesi bileşeni, P: Üretim, A: Montaj) |
| `StockPrice` | numeric | 19,6 | Stok maliyeti (birim) |
| `StockValue` | numeric | 19,6 | Stok değeri |
| `GrossBuyPr` | numeric | 19,6 | Brüt kâr hesabındaki maliyet fiyatı |
| `GrssProfit` | numeric | 19,6 | Satırın brüt kârı |
| `NoInvtryMv` | char | 1 | Stok hareketi yapılmasın mı (Y: Evet, N: Hayır) |
| `DropShip` | char | 1 | Doğrudan teslimat mı (Y: Evet, N: Hayır) |
| `BackOrdr` | char | 1 | Kısmi teslimatta kalan bekletilsin mi (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `PickIdNo` | int |  | Ayırma listesinin numarası |
| `FreeTxt` | nvarchar | 100 | Serbest metin |
| `Text` | ntext |  | Satır metni |
| `LineVendor` | nvarchar | 15 | Satırdaki satıcı |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `AgrLnNum` | int |  | Çerçeve anlaşmanın satır numarası |
| `SerialNum` | nvarchar | 17 | Seri numarası (metin) |
| `CountryOrg` | nvarchar | 3 | Menşe ülke |
| `Weight1` | numeric | 19,6 | Ağırlık |
| `Volume` | numeric | 19,6 | Hacim |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `FinncPriod` | int |  | Mali dönemin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | `FromWhsCod` = `WhsCode` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | `CogsAcct` = `AcctCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | `CogsOcrCod` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BaseCard` = `CardCode` |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | `LineVendor` = `CardCode` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |

## IGE2

Stok çıkışı: ek masrafın satırlara dağılımı

**Birincil anahtar:** `DocEntry`, `LineNum`, `GroupNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Stock` | char | 1 | Stok maliyetine eklensin mi (Y: Evet, N: Hayır) |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## IGE3

Stok çıkışı: belge düzeyindeki ek masraflar (nakliye, sigorta gibi)

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `Comments` | nvarchar | 100 | Açıklama |
| `DistrbMthd` | char | 1 | Satırlara dağıtım yöntemi |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLnNum` | int |  | Kaynak masraf satırının numarası |
| `TrgType` | int |  | Hedef belgenin nesne türü |
| `TrgAbsEnt` | int |  | Hedef belgenin iç numarası |
| `PaidToDate` | numeric | 19,6 | Kapatılan masraf tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## IGE4

Stok çıkışı: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Vergi satırının sırası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `RelateType` | int |  | Verginin neye ait olduğu (kalem, masraf veya belge) |
| `StcCode` | nvarchar | 8 | Vergi kodu |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `staType` | int |  | Vergi bileşeni türü |
| `TaxRate` | numeric | 19,6 | Vergi oranı (%) |
| `TaxAcct` | nvarchar | 15 | Vergi hesabı |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |
| `TaxSumSys` | numeric | 19,6 | Vergi tutarı (sistem para birimi) |
| `NonDdctPrc` | numeric | 19,6 | İndirilemeyen vergi oranı (%) |
| `Exempt` | char | 1 | Muaf mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |

## IGE5

Stok çıkışı: stopaj satırları

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Belgenin iç numarası |
| `LineNum` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `TxblAmntFC` | numeric | 19,6 | Stopaj matrahı (döviz) |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WTAmntSC` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `ApplAmnt` | numeric | 19,6 | Uygulanan stopaj tutarı |
| `Category` | char | 1 | Stopajın uygulanma zamanı (I: Fatura, P: Ödeme) |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `BaseType` | char | 1 | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `Status` | char | 1 | Stopaj satırının durumu (O: Açık, C: Kapalı) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OIGE`](#oige) | `AbsEntry` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## IGE6

Stok çıkışı: taksitler

**Birincil anahtar:** `DocEntry`, `InstlmntID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `InstlmntID` | smallint |  | Taksit numarası |
| `DueDate` | datetime |  | Taksit vadesi |
| `Status` | char | 1 | Taksit durumu (O: Açık, C: Kapalı) |
| `InstPrcnt` | numeric | 19,6 | Taksit oranı (%) |
| `InsTotal` | numeric | 19,6 | Taksit tutarı (yerel para birimi) |
| `InsTotalFC` | numeric | 19,6 | Taksit tutarı (döviz) |
| `InsTotalSy` | numeric | 19,6 | Taksit tutarı (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Taksitin ödenen kısmı |
| `PaidFC` | numeric | 19,6 | Taksitin ödenen kısmı (döviz) |
| `PaidSys` | numeric | 19,6 | Taksitin ödenen kısmı (sistem para birimi) |
| `VatSum` | numeric | 19,6 | Taksitteki KDV |
| `VatSumFC` | numeric | 19,6 | Taksitteki KDV (döviz) |
| `TotalExpns` | numeric | 19,6 | Taksitteki ek masraf |
| `WTSum` | numeric | 19,6 | Taksitteki stopaj |
| `WTApplied` | numeric | 19,6 | Uygulanan stopaj |
| `DunnLevel` | int |  | İhtar seviyesi |
| `DunDate` | datetime |  | Son ihtar tarihi |
| `TotalBlck` | numeric | 19,6 | Ödemesi bloke tutar |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |

## IGE7

Stok çıkışı: sevkiyat paketleri

**Birincil anahtar:** `DocEntry`, `PackageNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `PackageTyp` | nvarchar | 30 | Paket türü |
| `Weight` | numeric | 19,6 | Paket ağırlığı |
| `WeightUnit` | smallint |  | Ağırlık birimi |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |

## IGE8

Stok çıkışı: paketlerin içindeki kalemler

**Birincil anahtar:** `DocEntry`, `PackageNum`, `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Quantity` | numeric | 19,6 | Paketteki miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## IGE9

Stok çıkışı: belgeden düşülen avans faturaları

> Avans düşülmeyen belgelerde boştur.

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseDocNum` | int |  | Avans faturasının numarası |
| `BsDocDate` | datetime |  | Avans faturasının tarihi |
| `BsDueDate` | datetime |  | Avans faturasının vadesi |
| `BsCardName` | nvarchar | 100 | Avans faturasındaki muhatap adı |
| `DrawnSum` | numeric | 19,6 | Düşülen avans, KDV hariç |
| `DrawnSumFc` | numeric | 19,6 | Düşülen avans, KDV hariç (döviz) |
| `Vat` | numeric | 19,6 | Düşülen avansın KDV'si |
| `VatFc` | numeric | 19,6 | Düşülen avansın KDV'si (döviz) |
| `Gross` | numeric | 19,6 | Düşülen avans, KDV dahil |
| `GrossFc` | numeric | 19,6 | Düşülen avans, KDV dahil (döviz) |
| `Posted` | char | 1 | Muhasebeleşti mi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |

## IGE10

Stok çıkışı: metin ve ara toplam satırları

> Kalem satırları burada değil, belgenin `1` numaralı tablosundadır.

**Birincil anahtar:** `DocEntry`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineSeq` | int |  | Özel satırın sırası |
| `AftLineNum` | int |  | Hangi kalem satırından sonra geldiği |
| `OrderNum` | int |  | Aynı yerdeki özel satırların sırası |
| `LineType` | char | 1 | Satır türü (metin veya ara toplam) |
| `LineText` | ntext |  | Satır metni |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |

## IGE11

Stok çıkışı: düşülen avansların KDV grubu bazında ayrıntısı

> Avans düşülmeyen belgelerde boştur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Ayrıntı satırının sırası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseType` | int |  | Avans faturasının nesne türü |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `LineTotal` | numeric | 19,6 | Düşülen net tutar |
| `TotalFrgn` | numeric | 19,6 | Düşülen net tutar (döviz) |
| `VatSum` | numeric | 19,6 | Düşülen KDV |
| `VatSumFrgn` | numeric | 19,6 | Düşülen KDV (döviz) |
| `Gross` | numeric | 19,6 | Düşülen brüt tutar |
| `BaseNet` | numeric | 19,6 | Avans faturasındaki net tutar |
| `BaseVat` | numeric | 19,6 | Avans faturasındaki KDV |
| `BaseGross` | numeric | 19,6 | Avans faturasındaki brüt tutar |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `IsGross` | char | 1 | Tutarlar brüt mü girildi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |

## IGE12

Stok çıkışı: vergi eki ve parçalı adres bilgileri

> Başlıktaki adres tek metindir; şehir, ilçe veya posta koduna göre rapor için bu tabloyu kullanın. Sonu `S` olan alanlar teslimat, `B` olanlar fatura adresidir.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `StreetS` | nvarchar | 100 | Teslimat adresi: sokak |
| `BlockS` | nvarchar | 100 | Teslimat adresi: mahalle |
| `BuildingS` | ntext |  | Teslimat adresi: bina |
| `CityS` | nvarchar | 100 | Teslimat adresi: şehir |
| `ZipCodeS` | nvarchar | 20 | Teslimat adresi: posta kodu |
| `CountyS` | nvarchar | 100 | Teslimat adresi: ilçe |
| `StateS` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `CountryS` | nvarchar | 3 | Teslimat adresi: ülke |
| `StreetB` | nvarchar | 100 | Fatura adresi: sokak |
| `BlockB` | nvarchar | 100 | Fatura adresi: mahalle |
| `BuildingB` | ntext |  | Fatura adresi: bina |
| `CityB` | nvarchar | 100 | Fatura adresi: şehir |
| `ZipCodeB` | nvarchar | 20 | Fatura adresi: posta kodu |
| `CountyB` | nvarchar | 100 | Fatura adresi: ilçe |
| `StateB` | nvarchar | 3 | Fatura adresi: il veya eyalet |
| `CountryB` | nvarchar | 3 | Fatura adresi: ülke |
| `Incoterms` | nvarchar | 3 | Teslim şekli |
| `Carrier` | nvarchar | 15 | Taşıyıcı |
| `Vehicle` | nvarchar | 10 | Araç |
| `NetWeight` | numeric | 19,6 | Net ağırlık |
| `GrsWeight` | numeric | 19,6 | Brüt ağırlık |
| `PackDesc` | nvarchar | 10 | Paket açıklaması |
| `TaxId0` | nvarchar | 100 | Ülkeye özel vergi kimliği 0 |
| `TaxId1` | nvarchar | 100 | Ülkeye özel vergi kimliği 1 |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |

## IGE19

Stok çıkışı: satırların raf yeri dağılımı

> Yalnızca raf yönetimi açık depolarda dolar.

**Birincil anahtar:** `DocEntry`, `BinAllocSe`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BinAllocSe` | int |  | Raf dağılım satırının numarası |
| `LineNum` | int |  | Belge satırının numarası |
| `SubLineNum` | int |  | Alt satır numarası |
| `SnBType` | int |  | Seri/parti türü |
| `SnBMDAbs` | int |  | Seri veya partinin iç numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `Quantity` | numeric | 19,6 | Rafa giren veya raftan çıkan miktar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `AllowNeg` | char | 1 | Eksi stoka izin var mı (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | `BinAbs` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## IGE21

Stok çıkışı: ilişkili belge referansları

**Birincil anahtar:** `DocEntry`, `LineNum` *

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
| `RefAmount` | numeric | 19,6 | Referans tutarı |
| `Remark` | nvarchar | 254 | Açıklama |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OIGE`](#oige) | `DocEntry` = `DocEntry` |

## OWTR

Depo transferi başlıkları

> Kaynak depo satırdaki `FromWhsCod`, hedef depo `WhsCode` alanındadır.

> Bütün alanların listesi `OINV` tablosundadır; belge başlıklarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Belge türü (I: Kalem, S: Hizmet) |
| `CANCELED` | char | 1 | İptal durumu (N: Geçerli, Y: İptal edilmiş belge, C: İptal eden belge) |
| `DocStatus` | char | 1 | Belge durumu (O: Açık, C: Kapalı) |
| `InvntSttus` | char | 1 | Depo durumu (O: Açık, C: Kapalı) |
| `Handwrtten` | char | 1 | Elle numara verildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırılma durumu (N: Asıl, Y: Kopya, A: Değiştirilmiş) |
| `ObjType` | nvarchar | 20 | Nesne türü (67) |
| `DocSubType` | nvarchar | 2 | Belge alt türü (--: Alt tür yok, DN: Borç dekontu, IE: Vergiden muaf fatura, RI: Ayrılmış fatura gibi) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 200 | Muhatap adı (belge anındaki) |
| `LicTradNum` | nvarchar | 32 | Vergi numarası |
| `NumAtCard` | nvarchar | 200 | Muhatap referans numarası |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `OwnerCode` | int |  | Belge sahibi çalışanın numarası |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Address` | nvarchar | 254 | Fatura adresi (metin) |
| `Address2` | nvarchar | 254 | Teslimat adresi (metin) |
| `ShipToCode` | nvarchar | 50 | Teslimat adresi kodu |
| `PayToCode` | nvarchar | 50 | Fatura adresi kodu |
| `TrnspCode` | smallint |  | Sevkiyat türü |
| `GroupNum` | smallint |  | Ödeme koşulu |
| `PeyMethod` | nvarchar | 15 | Ödeme yöntemi |
| `Installmnt` | smallint |  | Taksit sayısı |
| `DocCur` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `SysRate` | numeric | 19,6 | Sistem para birimi kuru |
| `CurSource` | char | 1 | Gösterilen para birimi (L: Yerel, S: Sistem, C: Muhatap) |
| `DiscPrcnt` | numeric | 19,6 | Belge indirimi (%) |
| `DiscSum` | numeric | 19,6 | Belge indirimi tutarı |
| `DiscSumFC` | numeric | 19,6 | Belge indirimi tutarı (döviz) |
| `VatPercent` | numeric | 19,6 | Belge KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFC` | numeric | 19,6 | KDV tutarı (döviz) |
| `VatSumSy` | numeric | 19,6 | KDV tutarı (sistem para birimi) |
| `TotalExpns` | numeric | 19,6 | Ek masraf toplamı |
| `TotalExpFC` | numeric | 19,6 | Ek masraf toplamı (döviz) |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `RoundDif` | numeric | 19,6 | Yuvarlama farkı |
| `Rounding` | char | 1 | Yuvarlama yapılıyor mu (Y: Evet, N: Hayır) |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Bugüne kadar ödenen veya kapatılan tutar |
| `PaidFC` | numeric | 19,6 | Bugüne kadar ödenen tutar (döviz) |
| `PaidSys` | numeric | 19,6 | Bugüne kadar ödenen tutar (sistem para birimi) |
| `GrosProfit` | numeric | 19,6 | Brüt kâr |
| `DpmAmnt` | numeric | 19,6 | Avans tutarı |
| `DpmPrcnt` | numeric | 19,6 | Avans oranı (%) |
| `DpmAppl` | numeric | 19,6 | Belgeye uygulanan avans tutarı |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 254 | Muhasebe fişi açıklaması |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `ReceiptNum` | int |  | Belgeyle birlikte kaydedilen ödemenin numarası |
| `CtlAccount` | nvarchar | 15 | Muhatabın kontrol hesabı |
| `Project` | nvarchar | 20 | Proje kodu |
| `Indicator` | nvarchar | 2 | Gösterge |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `PIndicator` | nvarchar | 10 | Dönem göstergesi |
| `Confirmed` | char | 1 | Onaylı mı (Y: Evet, N: Hayır) |
| `WddStatus` | char | 1 | Onay süreci durumu (-: Onaysız, W: Bekliyor, Y: Onaylandı, N: Reddedildi, P: Belge oluşturuldu, A: Onaylayan oluşturdu, C: İptal) |
| `draftKey` | int |  | Kaynak taslağın iç numarası |
| `isIns` | char | 1 | Ayrılmış (stok çıkışsız) fatura mı (Y: Evet, N: Hayır) |
| `UpdInvnt` | char | 1 | Depo güncelleme türü |
| `PartSupply` | char | 1 | Kısmi teslimata izin var mı (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `ReqDate` | datetime |  | İstenen tarih |
| `CancelDate` | datetime |  | İptal tarihi |
| `FromDate` | datetime |  | Dönem başlangıcı |
| `ToDate` | datetime |  | Dönem bitişi |
| `LangCode` | int |  | Belge dili |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `FolioPref` | nvarchar | 4 | Folyo ön eki |
| `FolioNum` | int |  | Folyo numarası |
| `EDocNum` | nvarchar | 50 | Elektronik belge numarası |
| `EDocStatus` | char | 1 | Elektronik belge durumu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `DocTime` | smallint |  | Kayıt saati (SSDD biçiminde sayı) |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | `TrnspCode` = `TrnspCode` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | `PeyMethod` = `PayMethCod` |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | `DocCur` = `CurrCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | `CtlAccount` = `AcctCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | `Indicator` = `Code` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | `draftKey` = `DocEntry` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## WTR1

Depo transferi: kalem ve hizmet satırları

> `LineTotal` satır indiriminden sonraki, belge indiriminden önceki KDV hariç tutardır.

> Bütün alanların listesi `INV1` tablosundadır; belge satırlarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası (0'dan başlar, silinen satırlarda boşluk kalır) |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 200 | Kalem veya hizmet açıklaması |
| `SubCatNum` | nvarchar | 50 | Muhatabın katalog numarası |
| `CodeBars` | nvarchar | 254 | Barkod |
| `Quantity` | numeric | 19,6 | Miktar |
| `OpenQty` | numeric | 19,6 | Açık miktar |
| `DelivrdQty` | numeric | 19,6 | Teslim edilen miktar |
| `InvQty` | numeric | 19,6 | Stok ölçü birimiyle miktar |
| `OpenInvQty` | numeric | 19,6 | Stok ölçü birimiyle açık miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `PriceBefDi` | numeric | 19,6 | İndirimden önceki birim fiyat |
| `DiscPrcnt` | numeric | 19,6 | Satır indirimi (%) |
| `Price` | numeric | 19,6 | Birim fiyat (satır indiriminden sonra) |
| `PriceAfVAT` | numeric | 19,6 | KDV dahil birim fiyat |
| `Currency` | nvarchar | 3 | Satır para birimi |
| `Rate` | numeric | 19,6 | Kur |
| `LineTotal` | numeric | 19,6 | Satır tutarı, KDV hariç (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı, KDV hariç (döviz) |
| `TotalSumSy` | numeric | 19,6 | Satır tutarı, KDV hariç (sistem para birimi) |
| `OpenSum` | numeric | 19,6 | Açık tutar (yerel para birimi) |
| `OpenSumFC` | numeric | 19,6 | Açık tutar (döviz) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WtLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `GTotal` | numeric | 19,6 | Satırın vergi dahil toplamı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `FromWhsCod` | nvarchar | 8 | Kaynak depo kodu |
| `ShipDate` | datetime |  | Satır teslim tarihi |
| `ActDelDate` | datetime |  | Gerçekleşen teslim tarihi |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Commission` | numeric | 19,6 | Komisyon oranı (%) |
| `AcctCode` | nvarchar | 15 | Gelir veya gider hesabı |
| `CogsAcct` | nvarchar | 15 | Satılan malın maliyet hesabı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `CogsOcrCod` | nvarchar | 8 | Maliyet kaydının dağıtım kuralı (1. boyut) |
| `Project` | nvarchar | 20 | Proje kodu |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `BaseRef` | nvarchar | 16 | Kaynak belgenin numarası |
| `TargetType` | int |  | Hedef belgenin nesne türü; hedef yoksa -1 |
| `TrgetEntry` | int |  | Hedef belgenin iç numarası |
| `BaseCard` | nvarchar | 15 | Kaynak belgenin muhatabı |
| `TreeType` | char | 1 | Reçete satırı türü (N: Reçete değil, S: Satış, I: Satış reçetesi bileşeni, P: Üretim, A: Montaj) |
| `StockPrice` | numeric | 19,6 | Stok maliyeti (birim) |
| `StockValue` | numeric | 19,6 | Stok değeri |
| `GrossBuyPr` | numeric | 19,6 | Brüt kâr hesabındaki maliyet fiyatı |
| `GrssProfit` | numeric | 19,6 | Satırın brüt kârı |
| `NoInvtryMv` | char | 1 | Stok hareketi yapılmasın mı (Y: Evet, N: Hayır) |
| `DropShip` | char | 1 | Doğrudan teslimat mı (Y: Evet, N: Hayır) |
| `BackOrdr` | char | 1 | Kısmi teslimatta kalan bekletilsin mi (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `PickIdNo` | int |  | Ayırma listesinin numarası |
| `FreeTxt` | nvarchar | 100 | Serbest metin |
| `Text` | ntext |  | Satır metni |
| `LineVendor` | nvarchar | 15 | Satırdaki satıcı |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `AgrLnNum` | int |  | Çerçeve anlaşmanın satır numarası |
| `SerialNum` | nvarchar | 17 | Seri numarası (metin) |
| `CountryOrg` | nvarchar | 3 | Menşe ülke |
| `Weight1` | numeric | 19,6 | Ağırlık |
| `Volume` | numeric | 19,6 | Hacim |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `FinncPriod` | int |  | Mali dönemin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | `FromWhsCod` = `WhsCode` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | `CogsAcct` = `AcctCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | `CogsOcrCod` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BaseCard` = `CardCode` |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | `LineVendor` = `CardCode` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |

## WTR2

Depo transferi: ek masrafın satırlara dağılımı

**Birincil anahtar:** `DocEntry`, `LineNum`, `GroupNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Stock` | char | 1 | Stok maliyetine eklensin mi (Y: Evet, N: Hayır) |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## WTR3

Depo transferi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi)

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `Comments` | nvarchar | 100 | Açıklama |
| `DistrbMthd` | char | 1 | Satırlara dağıtım yöntemi |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLnNum` | int |  | Kaynak masraf satırının numarası |
| `TrgType` | int |  | Hedef belgenin nesne türü |
| `TrgAbsEnt` | int |  | Hedef belgenin iç numarası |
| `PaidToDate` | numeric | 19,6 | Kapatılan masraf tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## WTR4

Depo transferi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Vergi satırının sırası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `RelateType` | int |  | Verginin neye ait olduğu (kalem, masraf veya belge) |
| `StcCode` | nvarchar | 8 | Vergi kodu |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `staType` | int |  | Vergi bileşeni türü |
| `TaxRate` | numeric | 19,6 | Vergi oranı (%) |
| `TaxAcct` | nvarchar | 15 | Vergi hesabı |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |
| `TaxSumSys` | numeric | 19,6 | Vergi tutarı (sistem para birimi) |
| `NonDdctPrc` | numeric | 19,6 | İndirilemeyen vergi oranı (%) |
| `Exempt` | char | 1 | Muaf mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |

## WTR5

Depo transferi: stopaj satırları

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Belgenin iç numarası |
| `LineNum` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `TxblAmntFC` | numeric | 19,6 | Stopaj matrahı (döviz) |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WTAmntSC` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `ApplAmnt` | numeric | 19,6 | Uygulanan stopaj tutarı |
| `Category` | char | 1 | Stopajın uygulanma zamanı (I: Fatura, P: Ödeme) |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `BaseType` | char | 1 | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `Status` | char | 1 | Stopaj satırının durumu (O: Açık, C: Kapalı) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OWTR`](#owtr) | `AbsEntry` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## WTR6

Depo transferi: taksitler

**Birincil anahtar:** `DocEntry`, `InstlmntID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `InstlmntID` | smallint |  | Taksit numarası |
| `DueDate` | datetime |  | Taksit vadesi |
| `Status` | char | 1 | Taksit durumu (O: Açık, C: Kapalı) |
| `InstPrcnt` | numeric | 19,6 | Taksit oranı (%) |
| `InsTotal` | numeric | 19,6 | Taksit tutarı (yerel para birimi) |
| `InsTotalFC` | numeric | 19,6 | Taksit tutarı (döviz) |
| `InsTotalSy` | numeric | 19,6 | Taksit tutarı (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Taksitin ödenen kısmı |
| `PaidFC` | numeric | 19,6 | Taksitin ödenen kısmı (döviz) |
| `PaidSys` | numeric | 19,6 | Taksitin ödenen kısmı (sistem para birimi) |
| `VatSum` | numeric | 19,6 | Taksitteki KDV |
| `VatSumFC` | numeric | 19,6 | Taksitteki KDV (döviz) |
| `TotalExpns` | numeric | 19,6 | Taksitteki ek masraf |
| `WTSum` | numeric | 19,6 | Taksitteki stopaj |
| `WTApplied` | numeric | 19,6 | Uygulanan stopaj |
| `DunnLevel` | int |  | İhtar seviyesi |
| `DunDate` | datetime |  | Son ihtar tarihi |
| `TotalBlck` | numeric | 19,6 | Ödemesi bloke tutar |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |

## WTR7

Depo transferi: sevkiyat paketleri

**Birincil anahtar:** `DocEntry`, `PackageNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `PackageTyp` | nvarchar | 30 | Paket türü |
| `Weight` | numeric | 19,6 | Paket ağırlığı |
| `WeightUnit` | smallint |  | Ağırlık birimi |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |

## WTR8

Depo transferi: paketlerin içindeki kalemler

**Birincil anahtar:** `DocEntry`, `PackageNum`, `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Quantity` | numeric | 19,6 | Paketteki miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## WTR9

Depo transferi: belgeden düşülen avans faturaları

> Avans düşülmeyen belgelerde boştur.

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseDocNum` | int |  | Avans faturasının numarası |
| `BsDocDate` | datetime |  | Avans faturasının tarihi |
| `BsDueDate` | datetime |  | Avans faturasının vadesi |
| `BsCardName` | nvarchar | 100 | Avans faturasındaki muhatap adı |
| `DrawnSum` | numeric | 19,6 | Düşülen avans, KDV hariç |
| `DrawnSumFc` | numeric | 19,6 | Düşülen avans, KDV hariç (döviz) |
| `Vat` | numeric | 19,6 | Düşülen avansın KDV'si |
| `VatFc` | numeric | 19,6 | Düşülen avansın KDV'si (döviz) |
| `Gross` | numeric | 19,6 | Düşülen avans, KDV dahil |
| `GrossFc` | numeric | 19,6 | Düşülen avans, KDV dahil (döviz) |
| `Posted` | char | 1 | Muhasebeleşti mi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |

## WTR10

Depo transferi: metin ve ara toplam satırları

> Kalem satırları burada değil, belgenin `1` numaralı tablosundadır.

**Birincil anahtar:** `DocEntry`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineSeq` | int |  | Özel satırın sırası |
| `AftLineNum` | int |  | Hangi kalem satırından sonra geldiği |
| `OrderNum` | int |  | Aynı yerdeki özel satırların sırası |
| `LineType` | char | 1 | Satır türü (metin veya ara toplam) |
| `LineText` | ntext |  | Satır metni |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |

## WTR11

Depo transferi: düşülen avansların KDV grubu bazında ayrıntısı

> Avans düşülmeyen belgelerde boştur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Ayrıntı satırının sırası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseType` | int |  | Avans faturasının nesne türü |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `LineTotal` | numeric | 19,6 | Düşülen net tutar |
| `TotalFrgn` | numeric | 19,6 | Düşülen net tutar (döviz) |
| `VatSum` | numeric | 19,6 | Düşülen KDV |
| `VatSumFrgn` | numeric | 19,6 | Düşülen KDV (döviz) |
| `Gross` | numeric | 19,6 | Düşülen brüt tutar |
| `BaseNet` | numeric | 19,6 | Avans faturasındaki net tutar |
| `BaseVat` | numeric | 19,6 | Avans faturasındaki KDV |
| `BaseGross` | numeric | 19,6 | Avans faturasındaki brüt tutar |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `IsGross` | char | 1 | Tutarlar brüt mü girildi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |

## WTR12

Depo transferi: vergi eki ve parçalı adres bilgileri

> Başlıktaki adres tek metindir; şehir, ilçe veya posta koduna göre rapor için bu tabloyu kullanın. Sonu `S` olan alanlar teslimat, `B` olanlar fatura adresidir.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `StreetS` | nvarchar | 100 | Teslimat adresi: sokak |
| `BlockS` | nvarchar | 100 | Teslimat adresi: mahalle |
| `BuildingS` | ntext |  | Teslimat adresi: bina |
| `CityS` | nvarchar | 100 | Teslimat adresi: şehir |
| `ZipCodeS` | nvarchar | 20 | Teslimat adresi: posta kodu |
| `CountyS` | nvarchar | 100 | Teslimat adresi: ilçe |
| `StateS` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `CountryS` | nvarchar | 3 | Teslimat adresi: ülke |
| `StreetB` | nvarchar | 100 | Fatura adresi: sokak |
| `BlockB` | nvarchar | 100 | Fatura adresi: mahalle |
| `BuildingB` | ntext |  | Fatura adresi: bina |
| `CityB` | nvarchar | 100 | Fatura adresi: şehir |
| `ZipCodeB` | nvarchar | 20 | Fatura adresi: posta kodu |
| `CountyB` | nvarchar | 100 | Fatura adresi: ilçe |
| `StateB` | nvarchar | 3 | Fatura adresi: il veya eyalet |
| `CountryB` | nvarchar | 3 | Fatura adresi: ülke |
| `Incoterms` | nvarchar | 3 | Teslim şekli |
| `Carrier` | nvarchar | 15 | Taşıyıcı |
| `Vehicle` | nvarchar | 10 | Araç |
| `NetWeight` | numeric | 19,6 | Net ağırlık |
| `GrsWeight` | numeric | 19,6 | Brüt ağırlık |
| `PackDesc` | nvarchar | 10 | Paket açıklaması |
| `TaxId0` | nvarchar | 100 | Ülkeye özel vergi kimliği 0 |
| `TaxId1` | nvarchar | 100 | Ülkeye özel vergi kimliği 1 |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |

## WTR19

Depo transferi: satırların raf yeri dağılımı

> Yalnızca raf yönetimi açık depolarda dolar.

**Birincil anahtar:** `DocEntry`, `BinAllocSe`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BinAllocSe` | int |  | Raf dağılım satırının numarası |
| `LineNum` | int |  | Belge satırının numarası |
| `SubLineNum` | int |  | Alt satır numarası |
| `SnBType` | int |  | Seri/parti türü |
| `SnBMDAbs` | int |  | Seri veya partinin iç numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `Quantity` | numeric | 19,6 | Rafa giren veya raftan çıkan miktar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `AllowNeg` | char | 1 | Eksi stoka izin var mı (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | `BinAbs` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## WTR21

Depo transferi: ilişkili belge referansları

**Birincil anahtar:** `DocEntry`, `LineNum` *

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
| `RefAmount` | numeric | 19,6 | Referans tutarı |
| `Remark` | nvarchar | 254 | Açıklama |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTR`](#owtr) | `DocEntry` = `DocEntry` |

## OWTQ

Depo transfer talebi başlıkları

> Talep stok hareketi yazmaz; hareket transfer (`OWTR`) ile oluşur.

> Bütün alanların listesi `OINV` tablosundadır; belge başlıklarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Belge türü (I: Kalem, S: Hizmet) |
| `CANCELED` | char | 1 | İptal durumu (N: Geçerli, Y: İptal edilmiş belge, C: İptal eden belge) |
| `DocStatus` | char | 1 | Belge durumu (O: Açık, C: Kapalı) |
| `InvntSttus` | char | 1 | Depo durumu (O: Açık, C: Kapalı) |
| `Handwrtten` | char | 1 | Elle numara verildi mi (Y: Evet, N: Hayır) |
| `Printed` | char | 1 | Yazdırılma durumu (N: Asıl, Y: Kopya, A: Değiştirilmiş) |
| `ObjType` | nvarchar | 20 | Nesne türü (1250000001) |
| `DocSubType` | nvarchar | 2 | Belge alt türü (--: Alt tür yok, DN: Borç dekontu, IE: Vergiden muaf fatura, RI: Ayrılmış fatura gibi) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 200 | Muhatap adı (belge anındaki) |
| `LicTradNum` | nvarchar | 32 | Vergi numarası |
| `NumAtCard` | nvarchar | 200 | Muhatap referans numarası |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `OwnerCode` | int |  | Belge sahibi çalışanın numarası |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Address` | nvarchar | 254 | Fatura adresi (metin) |
| `Address2` | nvarchar | 254 | Teslimat adresi (metin) |
| `ShipToCode` | nvarchar | 50 | Teslimat adresi kodu |
| `PayToCode` | nvarchar | 50 | Fatura adresi kodu |
| `TrnspCode` | smallint |  | Sevkiyat türü |
| `GroupNum` | smallint |  | Ödeme koşulu |
| `PeyMethod` | nvarchar | 15 | Ödeme yöntemi |
| `Installmnt` | smallint |  | Taksit sayısı |
| `DocCur` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `SysRate` | numeric | 19,6 | Sistem para birimi kuru |
| `CurSource` | char | 1 | Gösterilen para birimi (L: Yerel, S: Sistem, C: Muhatap) |
| `DiscPrcnt` | numeric | 19,6 | Belge indirimi (%) |
| `DiscSum` | numeric | 19,6 | Belge indirimi tutarı |
| `DiscSumFC` | numeric | 19,6 | Belge indirimi tutarı (döviz) |
| `VatPercent` | numeric | 19,6 | Belge KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFC` | numeric | 19,6 | KDV tutarı (döviz) |
| `VatSumSy` | numeric | 19,6 | KDV tutarı (sistem para birimi) |
| `TotalExpns` | numeric | 19,6 | Ek masraf toplamı |
| `TotalExpFC` | numeric | 19,6 | Ek masraf toplamı (döviz) |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `RoundDif` | numeric | 19,6 | Yuvarlama farkı |
| `Rounding` | char | 1 | Yuvarlama yapılıyor mu (Y: Evet, N: Hayır) |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Bugüne kadar ödenen veya kapatılan tutar |
| `PaidFC` | numeric | 19,6 | Bugüne kadar ödenen tutar (döviz) |
| `PaidSys` | numeric | 19,6 | Bugüne kadar ödenen tutar (sistem para birimi) |
| `GrosProfit` | numeric | 19,6 | Brüt kâr |
| `DpmAmnt` | numeric | 19,6 | Avans tutarı |
| `DpmPrcnt` | numeric | 19,6 | Avans oranı (%) |
| `DpmAppl` | numeric | 19,6 | Belgeye uygulanan avans tutarı |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 254 | Muhasebe fişi açıklaması |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `ReceiptNum` | int |  | Belgeyle birlikte kaydedilen ödemenin numarası |
| `CtlAccount` | nvarchar | 15 | Muhatabın kontrol hesabı |
| `Project` | nvarchar | 20 | Proje kodu |
| `Indicator` | nvarchar | 2 | Gösterge |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `PIndicator` | nvarchar | 10 | Dönem göstergesi |
| `Confirmed` | char | 1 | Onaylı mı (Y: Evet, N: Hayır) |
| `WddStatus` | char | 1 | Onay süreci durumu (-: Onaysız, W: Bekliyor, Y: Onaylandı, N: Reddedildi, P: Belge oluşturuldu, A: Onaylayan oluşturdu, C: İptal) |
| `draftKey` | int |  | Kaynak taslağın iç numarası |
| `isIns` | char | 1 | Ayrılmış (stok çıkışsız) fatura mı (Y: Evet, N: Hayır) |
| `UpdInvnt` | char | 1 | Depo güncelleme türü |
| `PartSupply` | char | 1 | Kısmi teslimata izin var mı (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `VATRegNum` | nvarchar | 32 | Şubenin vergi numarası |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `ReqDate` | datetime |  | İstenen tarih |
| `CancelDate` | datetime |  | İptal tarihi |
| `FromDate` | datetime |  | Dönem başlangıcı |
| `ToDate` | datetime |  | Dönem bitişi |
| `LangCode` | int |  | Belge dili |
| `AtcEntry` | int |  | Ek dosyaların kayıt numarası |
| `FolioPref` | nvarchar | 4 | Folyo ön eki |
| `FolioNum` | int |  | Folyo numarası |
| `EDocNum` | nvarchar | 50 | Elektronik belge numarası |
| `EDocStatus` | char | 1 | Elektronik belge durumu |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `CreateTS` | int |  | Oluşturulma saati (SSDDSN biçiminde sayı) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |
| `UpdateTS` | int |  | Son değişiklik saati (SSDDSN biçiminde sayı) |
| `DocTime` | smallint |  | Kayıt saati (SSDD biçiminde sayı) |
| `UserSign2` | smallint |  | Kaydı son değiştiren kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `OwnerCode` | [`OHEM`](15-insan-kaynaklari.md#ohem) | `OwnerCode` = `empID` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `TrnspCode` | [`OSHP`](02-is-ortaklari.md#oshp) | `TrnspCode` = `TrnspCode` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `PeyMethod` | [`OPYM`](08-banka.md#opym) | `PeyMethod` = `PayMethCod` |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | `DocCur` = `CurrCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `CtlAccount` | [`OACT`](01-finans.md#oact) | `CtlAccount` = `AcctCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `Indicator` | [`OIDC`](02-is-ortaklari.md#oidc) | `Indicator` = `Code` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `draftKey` | [`ODRF`](18-taslak.md#odrf) | `draftKey` = `DocEntry` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `AtcEntry` | [`OATC`](17-yonetim.md#oatc) | `AtcEntry` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## WTQ1

Depo transfer talebi: kalem ve hizmet satırları

> `LineTotal` satır indiriminden sonraki, belge indiriminden önceki KDV hariç tutardır.

> Bütün alanların listesi `INV1` tablosundadır; belge satırlarının yapısı aynıdır.

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası (0'dan başlar, silinen satırlarda boşluk kalır) |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `LineStatus` | char | 1 | Satır durumu (O: Açık, C: Kapalı) |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Dscription` | nvarchar | 200 | Kalem veya hizmet açıklaması |
| `SubCatNum` | nvarchar | 50 | Muhatabın katalog numarası |
| `CodeBars` | nvarchar | 254 | Barkod |
| `Quantity` | numeric | 19,6 | Miktar |
| `OpenQty` | numeric | 19,6 | Açık miktar |
| `DelivrdQty` | numeric | 19,6 | Teslim edilen miktar |
| `InvQty` | numeric | 19,6 | Stok ölçü birimiyle miktar |
| `OpenInvQty` | numeric | 19,6 | Stok ölçü birimiyle açık miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `UomCode` | nvarchar | 20 | Ölçü birimi kodu |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `PriceBefDi` | numeric | 19,6 | İndirimden önceki birim fiyat |
| `DiscPrcnt` | numeric | 19,6 | Satır indirimi (%) |
| `Price` | numeric | 19,6 | Birim fiyat (satır indiriminden sonra) |
| `PriceAfVAT` | numeric | 19,6 | KDV dahil birim fiyat |
| `Currency` | nvarchar | 3 | Satır para birimi |
| `Rate` | numeric | 19,6 | Kur |
| `LineTotal` | numeric | 19,6 | Satır tutarı, KDV hariç (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı, KDV hariç (döviz) |
| `TotalSumSy` | numeric | 19,6 | Satır tutarı, KDV hariç (sistem para birimi) |
| `OpenSum` | numeric | 19,6 | Açık tutar (yerel para birimi) |
| `OpenSumFC` | numeric | 19,6 | Açık tutar (döviz) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WtLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `GTotal` | numeric | 19,6 | Satırın vergi dahil toplamı |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `FromWhsCod` | nvarchar | 8 | Kaynak depo kodu |
| `ShipDate` | datetime |  | Satır teslim tarihi |
| `ActDelDate` | datetime |  | Gerçekleşen teslim tarihi |
| `SlpCode` | int |  | Satış elemanı kodu |
| `Commission` | numeric | 19,6 | Komisyon oranı (%) |
| `AcctCode` | nvarchar | 15 | Gelir veya gider hesabı |
| `CogsAcct` | nvarchar | 15 | Satılan malın maliyet hesabı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `CogsOcrCod` | nvarchar | 8 | Maliyet kaydının dağıtım kuralı (1. boyut) |
| `Project` | nvarchar | 20 | Proje kodu |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseEntry` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `BaseRef` | nvarchar | 16 | Kaynak belgenin numarası |
| `TargetType` | int |  | Hedef belgenin nesne türü; hedef yoksa -1 |
| `TrgetEntry` | int |  | Hedef belgenin iç numarası |
| `BaseCard` | nvarchar | 15 | Kaynak belgenin muhatabı |
| `TreeType` | char | 1 | Reçete satırı türü (N: Reçete değil, S: Satış, I: Satış reçetesi bileşeni, P: Üretim, A: Montaj) |
| `StockPrice` | numeric | 19,6 | Stok maliyeti (birim) |
| `StockValue` | numeric | 19,6 | Stok değeri |
| `GrossBuyPr` | numeric | 19,6 | Brüt kâr hesabındaki maliyet fiyatı |
| `GrssProfit` | numeric | 19,6 | Satırın brüt kârı |
| `NoInvtryMv` | char | 1 | Stok hareketi yapılmasın mı (Y: Evet, N: Hayır) |
| `DropShip` | char | 1 | Doğrudan teslimat mı (Y: Evet, N: Hayır) |
| `BackOrdr` | char | 1 | Kısmi teslimatta kalan bekletilsin mi (Y: Evet, N: Hayır) |
| `PickStatus` | char | 1 | Ayırma (toplama) durumu |
| `PickIdNo` | int |  | Ayırma listesinin numarası |
| `FreeTxt` | nvarchar | 100 | Serbest metin |
| `Text` | ntext |  | Satır metni |
| `LineVendor` | nvarchar | 15 | Satırdaki satıcı |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `AgrLnNum` | int |  | Çerçeve anlaşmanın satır numarası |
| `SerialNum` | nvarchar | 17 | Seri numarası (metin) |
| `CountryOrg` | nvarchar | 3 | Menşe ülke |
| `Weight1` | numeric | 19,6 | Ağırlık |
| `Volume` | numeric | 19,6 | Hacim |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `FinncPriod` | int |  | Mali dönemin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |
| `FromWhsCod` | [`OWHS`](05-stok.md#owhs) | `FromWhsCod` = `WhsCode` |
| `SlpCode` | [`OSLP`](02-is-ortaklari.md#oslp) | `SlpCode` = `SlpCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `CogsAcct` | [`OACT`](01-finans.md#oact) | `CogsAcct` = `AcctCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `CogsOcrCod` | [`OOCR`](01-finans.md#oocr) | `CogsOcrCod` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `BaseCard` | [`OCRD`](02-is-ortaklari.md#ocrd) | `BaseCard` = `CardCode` |
| `LineVendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | `LineVendor` = `CardCode` |
| `AgrNo` | [`OOAT`](07-fiyat.md#ooat) | `AgrNo` = `AbsID` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |

## WTQ2

Depo transfer talebi: ek masrafın satırlara dağılımı

**Birincil anahtar:** `DocEntry`, `LineNum`, `GroupNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Stock` | char | 1 | Stok maliyetine eklensin mi (Y: Evet, N: Hayır) |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## WTQ3

Depo transfer talebi: belge düzeyindeki ek masraflar (nakliye, sigorta gibi)

**Birincil anahtar:** `DocEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `LineTotal` | numeric | 19,6 | Masraf tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Masraf tutarı (döviz) |
| `TotalSumSy` | numeric | 19,6 | Masraf tutarı (sistem para birimi) |
| `Comments` | nvarchar | 100 | Açıklama |
| `DistrbMthd` | char | 1 | Satırlara dağıtım yöntemi |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatSum` | numeric | 19,6 | Masrafın KDV tutarı |
| `VatSumFrgn` | numeric | 19,6 | Masrafın KDV tutarı (döviz) |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `WTLiable` | char | 1 | Stopaja tabi mi (Y: Evet, N: Hayır) |
| `BaseType` | int |  | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLnNum` | int |  | Kaynak masraf satırının numarası |
| `TrgType` | int |  | Hedef belgenin nesne türü |
| `TrgAbsEnt` | int |  | Hedef belgenin iç numarası |
| `PaidToDate` | numeric | 19,6 | Kapatılan masraf tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |
| `Status` | char | 1 | Masraf satırının durumu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## WTQ4

Depo transfer talebi: vergi ayrıntısı (vergi kodu ve vergi dairesi bazında tutarlar)

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Vergi satırının sırası |
| `GroupNum` | int |  | Masraf grubunun sırası |
| `ExpnsCode` | int |  | Ek masraf kodu |
| `RelateType` | int |  | Verginin neye ait olduğu (kalem, masraf veya belge) |
| `StcCode` | nvarchar | 8 | Vergi kodu |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `staType` | int |  | Vergi bileşeni türü |
| `TaxRate` | numeric | 19,6 | Vergi oranı (%) |
| `TaxAcct` | nvarchar | 15 | Vergi hesabı |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFrg` | numeric | 19,6 | Matrah (döviz) |
| `TaxSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `TaxSumFrgn` | numeric | 19,6 | Vergi tutarı (döviz) |
| `TaxSumSys` | numeric | 19,6 | Vergi tutarı (sistem para birimi) |
| `NonDdctPrc` | numeric | 19,6 | İndirilemeyen vergi oranı (%) |
| `Exempt` | char | 1 | Muaf mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
| `GroupNum` | [`OCTG`](02-is-ortaklari.md#octg) | `GroupNum` = `GroupNum` |
| `ExpnsCode` | [`OEXD`](12-ithalat.md#oexd) | `ExpnsCode` = `ExpnsCode` |

## WTQ5

Depo transfer talebi: stopaj satırları

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Belgenin iç numarası |
| `LineNum` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `TxblAmntFC` | numeric | 19,6 | Stopaj matrahı (döviz) |
| `WTAmnt` | numeric | 19,6 | Stopaj tutarı |
| `WTAmntFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `WTAmntSC` | numeric | 19,6 | Stopaj tutarı (sistem para birimi) |
| `ApplAmnt` | numeric | 19,6 | Uygulanan stopaj tutarı |
| `Category` | char | 1 | Stopajın uygulanma zamanı (I: Fatura, P: Ödeme) |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `BaseType` | char | 1 | Kaynak belgenin nesne türü; kaynak yoksa -1 |
| `BaseAbsEnt` | int |  | Kaynak belgenin iç numarası |
| `BaseLine` | int |  | Kaynak belgenin satır numarası |
| `Status` | char | 1 | Stopaj satırının durumu (O: Açık, C: Kapalı) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OWTQ`](#owtq) | `AbsEntry` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## WTQ6

Depo transfer talebi: taksitler

**Birincil anahtar:** `DocEntry`, `InstlmntID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `InstlmntID` | smallint |  | Taksit numarası |
| `DueDate` | datetime |  | Taksit vadesi |
| `Status` | char | 1 | Taksit durumu (O: Açık, C: Kapalı) |
| `InstPrcnt` | numeric | 19,6 | Taksit oranı (%) |
| `InsTotal` | numeric | 19,6 | Taksit tutarı (yerel para birimi) |
| `InsTotalFC` | numeric | 19,6 | Taksit tutarı (döviz) |
| `InsTotalSy` | numeric | 19,6 | Taksit tutarı (sistem para birimi) |
| `PaidToDate` | numeric | 19,6 | Taksitin ödenen kısmı |
| `PaidFC` | numeric | 19,6 | Taksitin ödenen kısmı (döviz) |
| `PaidSys` | numeric | 19,6 | Taksitin ödenen kısmı (sistem para birimi) |
| `VatSum` | numeric | 19,6 | Taksitteki KDV |
| `VatSumFC` | numeric | 19,6 | Taksitteki KDV (döviz) |
| `TotalExpns` | numeric | 19,6 | Taksitteki ek masraf |
| `WTSum` | numeric | 19,6 | Taksitteki stopaj |
| `WTApplied` | numeric | 19,6 | Uygulanan stopaj |
| `DunnLevel` | int |  | İhtar seviyesi |
| `DunDate` | datetime |  | Son ihtar tarihi |
| `TotalBlck` | numeric | 19,6 | Ödemesi bloke tutar |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |

## WTQ7

Depo transfer talebi: sevkiyat paketleri

**Birincil anahtar:** `DocEntry`, `PackageNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `PackageTyp` | nvarchar | 30 | Paket türü |
| `Weight` | numeric | 19,6 | Paket ağırlığı |
| `WeightUnit` | smallint |  | Ağırlık birimi |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |

## WTQ8

Depo transfer talebi: paketlerin içindeki kalemler

**Birincil anahtar:** `DocEntry`, `PackageNum`, `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `PackageNum` | int |  | Paket numarası |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `Quantity` | numeric | 19,6 | Paketteki miktar |
| `UomEntry` | int |  | Ölçü biriminin iç numarası |
| `unitMsr` | nvarchar | 100 | Ölçü birimi adı |
| `NumPerMsr` | numeric | 19,6 | Ölçü birimindeki stok birimi sayısı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `UomEntry` | [`OUOM`](05-stok.md#ouom) | `UomEntry` = `UomEntry` |

## WTQ9

Depo transfer talebi: belgeden düşülen avans faturaları

> Avans düşülmeyen belgelerde boştur.

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseDocNum` | int |  | Avans faturasının numarası |
| `BsDocDate` | datetime |  | Avans faturasının tarihi |
| `BsDueDate` | datetime |  | Avans faturasının vadesi |
| `BsCardName` | nvarchar | 100 | Avans faturasındaki muhatap adı |
| `DrawnSum` | numeric | 19,6 | Düşülen avans, KDV hariç |
| `DrawnSumFc` | numeric | 19,6 | Düşülen avans, KDV hariç (döviz) |
| `Vat` | numeric | 19,6 | Düşülen avansın KDV'si |
| `VatFc` | numeric | 19,6 | Düşülen avansın KDV'si (döviz) |
| `Gross` | numeric | 19,6 | Düşülen avans, KDV dahil |
| `GrossFc` | numeric | 19,6 | Düşülen avans, KDV dahil (döviz) |
| `Posted` | char | 1 | Muhasebeleşti mi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |

## WTQ10

Depo transfer talebi: metin ve ara toplam satırları

> Kalem satırları burada değil, belgenin `1` numaralı tablosundadır.

**Birincil anahtar:** `DocEntry`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineSeq` | int |  | Özel satırın sırası |
| `AftLineNum` | int |  | Hangi kalem satırından sonra geldiği |
| `OrderNum` | int |  | Aynı yerdeki özel satırların sırası |
| `LineType` | char | 1 | Satır türü (metin veya ara toplam) |
| `LineText` | ntext |  | Satır metni |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |

## WTQ11

Depo transfer talebi: düşülen avansların KDV grubu bazında ayrıntısı

> Avans düşülmeyen belgelerde boştur.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `LineSeq` | int |  | Ayrıntı satırının sırası |
| `BaseAbs` | int |  | Avans faturasının iç numarası |
| `BaseType` | int |  | Avans faturasının nesne türü |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `LineTotal` | numeric | 19,6 | Düşülen net tutar |
| `TotalFrgn` | numeric | 19,6 | Düşülen net tutar (döviz) |
| `VatSum` | numeric | 19,6 | Düşülen KDV |
| `VatSumFrgn` | numeric | 19,6 | Düşülen KDV (döviz) |
| `Gross` | numeric | 19,6 | Düşülen brüt tutar |
| `BaseNet` | numeric | 19,6 | Avans faturasındaki net tutar |
| `BaseVat` | numeric | 19,6 | Avans faturasındaki KDV |
| `BaseGross` | numeric | 19,6 | Avans faturasındaki brüt tutar |
| `TaxCode` | nvarchar | 8 | Vergi kodu (vergi kodlu yerelleştirmelerde) |
| `IsGross` | char | 1 | Tutarlar brüt mü girildi (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |

## WTQ12

Depo transfer talebi: vergi eki ve parçalı adres bilgileri

> Başlıktaki adres tek metindir; şehir, ilçe veya posta koduna göre rapor için bu tabloyu kullanın. Sonu `S` olan alanlar teslimat, `B` olanlar fatura adresidir.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `StreetS` | nvarchar | 100 | Teslimat adresi: sokak |
| `BlockS` | nvarchar | 100 | Teslimat adresi: mahalle |
| `BuildingS` | ntext |  | Teslimat adresi: bina |
| `CityS` | nvarchar | 100 | Teslimat adresi: şehir |
| `ZipCodeS` | nvarchar | 20 | Teslimat adresi: posta kodu |
| `CountyS` | nvarchar | 100 | Teslimat adresi: ilçe |
| `StateS` | nvarchar | 3 | Teslimat adresi: il veya eyalet |
| `CountryS` | nvarchar | 3 | Teslimat adresi: ülke |
| `StreetB` | nvarchar | 100 | Fatura adresi: sokak |
| `BlockB` | nvarchar | 100 | Fatura adresi: mahalle |
| `BuildingB` | ntext |  | Fatura adresi: bina |
| `CityB` | nvarchar | 100 | Fatura adresi: şehir |
| `ZipCodeB` | nvarchar | 20 | Fatura adresi: posta kodu |
| `CountyB` | nvarchar | 100 | Fatura adresi: ilçe |
| `StateB` | nvarchar | 3 | Fatura adresi: il veya eyalet |
| `CountryB` | nvarchar | 3 | Fatura adresi: ülke |
| `Incoterms` | nvarchar | 3 | Teslim şekli |
| `Carrier` | nvarchar | 15 | Taşıyıcı |
| `Vehicle` | nvarchar | 10 | Araç |
| `NetWeight` | numeric | 19,6 | Net ağırlık |
| `GrsWeight` | numeric | 19,6 | Brüt ağırlık |
| `PackDesc` | nvarchar | 10 | Paket açıklaması |
| `TaxId0` | nvarchar | 100 | Ülkeye özel vergi kimliği 0 |
| `TaxId1` | nvarchar | 100 | Ülkeye özel vergi kimliği 1 |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |

## WTQ19

Depo transfer talebi: satırların raf yeri dağılımı

> Yalnızca raf yönetimi açık depolarda dolar.

**Birincil anahtar:** `DocEntry`, `BinAllocSe`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `BinAllocSe` | int |  | Raf dağılım satırının numarası |
| `LineNum` | int |  | Belge satırının numarası |
| `SubLineNum` | int |  | Alt satır numarası |
| `SnBType` | int |  | Seri/parti türü |
| `SnBMDAbs` | int |  | Seri veya partinin iç numarası |
| `BinAbs` | int |  | Raf yerinin iç numarası |
| `Quantity` | numeric | 19,6 | Rafa giren veya raftan çıkan miktar |
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `WhsCode` | nvarchar | 8 | Depo kodu |
| `AllowNeg` | char | 1 | Eksi stoka izin var mı (Y: Evet, N: Hayır) |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
| `BinAbs` | [`OBIN`](05-stok.md#obin) | `BinAbs` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `WhsCode` | [`OWHS`](05-stok.md#owhs) | `WhsCode` = `WhsCode` |

## WTQ21

Depo transfer talebi: ilişkili belge referansları

**Birincil anahtar:** `DocEntry`, `LineNum` *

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
| `RefAmount` | numeric | 19,6 | Referans tutarı |
| `Remark` | nvarchar | 254 | Açıklama |
| `ObjectType` | nvarchar | 20 | Nesne türü kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OWTQ`](#owtq) | `DocEntry` = `DocEntry` |
