# Duran Varlıklar Modülü

[← Ana sayfa](../README.md) · 47 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OACS`](#oacs) | Duran varlık sınıfları | 9 |
| [`OAGS`](#oags) | Duran varlık grupları | 2 |
| [`OADG`](#oadg) | Amortisman grupları | 3 |
| [`OADT`](#oadt) | Duran varlık hesap belirleme: hangi işlem hangi ana hesaba yazılır | 15 |
| [`ODPA`](#odpa) | Amortisman alanları (yasal, IFRS gibi ayrı değerleme görünümleri) | 9 |
| [`ODTP`](#odtp) | Amortisman türleri: yöntem, oran ve dönem kuralları | 18 |
| [`DTP1`](#dtp1) | Amortisman türünün kademeleri | 6 |
| [`ODPP`](#odpp) | Amortisman türü havuzları | 2 |
| [`ITM5`](#itm5) | Duran varlığın proje geçmişi | 5 |
| [`ITM6`](#itm6) | Duran varlığın dağıtım kuralı geçmişi | 9 |
| [`ITM7`](#itm7) | Duran varlığın amortisman parametreleri: ömür ve başlangıç tarihi | 12 |
| [`ITM8`](#itm8) | Duran varlığın yıl başı değerleri: maliyet ve birikmiş amortisman | 13 |
| [`ITM13`](#itm13) | Duran varlık öznitelikleri (serbest tanımlı alanlar) | 7 |
| [`ODPV`](#odpv) | Dönem dönem planlanan ve kaydedilen amortisman | 13 |
| [`ODRN`](#odrn) | Amortisman çalıştırması başlığı | 15 |
| [`DRN1`](#drn1) | Amortisman çalıştırmasının muhasebe kayıtları | 11 |
| [`DRN2`](#drn2) | Amortisman çalıştırmasının varlık ayrıntısı | 7 |
| [`OACQ`](#oacq) | Aktifleştirme: belge başlığı | 28 |
| [`ACQ1`](#acq1) | Aktifleştirme: belge satırları | 21 |
| [`OACD`](#oacd) | Aktifleştirme alacak dekontu: belge başlığı | 28 |
| [`ACD1`](#acd1) | Aktifleştirme alacak dekontu: belge satırları | 21 |
| [`OFTR`](#oftr) | Duran varlık transferi: belge başlığı | 28 |
| [`FTR1`](#ftr1) | Duran varlık transferi: belge satırları | 21 |
| [`ORTI`](#orti) | Elden çıkarma: belge başlığı | 28 |
| [`RTI1`](#rti1) | Elden çıkarma: belge satırları | 21 |
| [`OMDP`](#omdp) | Elle amortisman: belge başlığı | 28 |
| [`MDP1`](#mdp1) | Elle amortisman: belge satırları | 21 |
| [`OFAR`](#ofar) | Yeniden değerleme başlığı | 14 |
| [`FAR1`](#far1) | Yeniden değerleme satırları | 7 |
| [`OFIX`](#ofix) | Duran varlık hareketi başlığı: hangi belgeden geldiği | 5 |
| [`FIX1`](#fix1) | Duran varlık hareketleri: maliyet ve amortisman değişimleri | 26 |
| [`ACS1`](#acs1) | Duran varlık sınıfının amortisman alanlarına göre ayarları | 7 |
| [`ITM11`](#itm11) | Duran varlığın alt dönem çarpanları ve kullanım miktarı | 7 |
| [`OFAA`](#ofaa) | Duran varlık öznitelik grupları | 5 |
| [`FAA1`](#faa1) | Öznitelik grubunun alanları | 6 |
| [`OFAC`](#ofac) | Duran varlık parametre değişikliği başlığı | 4 |
| [`FAC1`](#fac1) | Duran varlık parametre değişikliği: ömür, tür ve başlangıç tarihi | 12 |
| [`ACQ2`](#acq2) | Aktifleştirme: amortisman alanı bazında oluşan fişler | 7 |
| [`ACQ3`](#acq3) | Aktifleştirme: satır tutarlarının amortisman alanlarına göre dağılımı | 6 |
| [`ACD2`](#acd2) | Aktifleştirme alacak dekontu: amortisman alanı bazında oluşan fişler | 7 |
| [`ACD3`](#acd3) | Aktifleştirme alacak dekontu: satır tutarlarının amortisman alanlarına göre dağılımı | 6 |
| [`FTR2`](#ftr2) | Duran varlık transferi: amortisman alanı bazında oluşan fişler | 7 |
| [`FTR3`](#ftr3) | Duran varlık transferi: satır tutarlarının amortisman alanlarına göre dağılımı | 6 |
| [`RTI2`](#rti2) | Elden çıkarma: amortisman alanı bazında oluşan fişler | 7 |
| [`RTI3`](#rti3) | Elden çıkarma: satır tutarlarının amortisman alanlarına göre dağılımı | 6 |
| [`MDP2`](#mdp2) | Elle amortisman: amortisman alanı bazında oluşan fişler | 7 |
| [`MDP3`](#mdp3) | Elle amortisman: satır tutarlarının amortisman alanlarına göre dağılımı | 6 |

## OACS

Duran varlık sınıfları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Sınıf kodu |
| `Name` | nvarchar | 100 | Sınıf adı |
| `AssetType` | char | 1 | Duran varlık türü |
| `AttrGrp` | int |  | Öznitelik grubu |
| `LimitFrom` | numeric | 19,6 | Değer alt sınırı |
| `LimitTo` | numeric | 19,6 | Değer üst sınırı |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## OAGS

Duran varlık grupları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Grup kodu |
| `Descr` | nvarchar | 100 | Grup açıklaması |

## OADG

Amortisman grupları

**Birincil anahtar:** `Code` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Amortisman grubu kodu |
| `Descr` | nvarchar | 100 | Açıklama |
| `Group` | nvarchar | 15 | Amortisman grubu |

## OADT

Duran varlık hesap belirleme: hangi işlem hangi ana hesaba yazılır

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Hesap belirleme kodu |
| `Descr` | nvarchar | 100 | Açıklama |
| `BalanceAct` | nvarchar | 15 | Duran varlığın bilanço hesabı |
| `ClrAcqAct` | nvarchar | 15 | Alış ara hesabı |
| `OrdDprAct` | nvarchar | 15 | Olağan amortisman gider hesabı |
| `OrdDprAcc` | nvarchar | 15 | Olağan birikmiş amortisman hesabı |
| `UnpDprAct` | nvarchar | 15 | Plan dışı amortisman gider hesabı |
| `UnpDprAcc` | nvarchar | 15 | Plan dışı birikmiş amortisman hesabı |
| `SpDprAct` | nvarchar | 15 | Özel amortisman gider hesabı |
| `SpDprAcc` | nvarchar | 15 | Özel birikmiş amortisman hesabı |
| `RevResvAct` | nvarchar | 15 | Yeniden değerleme fonu hesabı |
| `RevReAct` | nvarchar | 15 | Elden çıkarma gelir hesabı |
| `SaRevNAct` | nvarchar | 15 | Satış geliri hesabı (net yöntem) |
| `ReExpNAct` | nvarchar | 15 | Elden çıkarma zararı hesabı (net yöntem) |
| `ReRevNAct` | nvarchar | 15 | Elden çıkarma kârı hesabı (net yöntem) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BalanceAct` | [`OACT`](01-finans.md#oact) | `BalanceAct` = `AcctCode` |
| `OrdDprAct` | [`OACT`](01-finans.md#oact) | `OrdDprAct` = `AcctCode` |
| `OrdDprAcc` | [`OACT`](01-finans.md#oact) | `OrdDprAcc` = `AcctCode` |

## ODPA

Amortisman alanları (yasal, IFRS gibi ayrı değerleme görünümleri)

> Aynı varlık her amortisman alanında ayrı değer ve ömür taşıyabilir. Rapor çekerken tek bir alan seçin, yoksa tutarlar katlanır.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Amortisman alanı kodu |
| `Descr` | nvarchar | 100 | Açıklama |
| `AreaType` | char | 1 | Alan türü |
| `MainArea` | char | 1 | Ana kayıt alanı mı |
| `DrvdArea` | nvarchar | 15 | Türetildiği alan |
| `DirectDpr` | char | 1 | Doğrudan amortisman mı |
| `RetMeth` | char | 1 | Elden çıkarma yöntemi |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

## ODTP

Amortisman türleri: yöntem, oran ve dönem kuralları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Amortisman türü kodu |
| `Descr` | nvarchar | 100 | Açıklama |
| `DprMeth` | nvarchar | 2 | Amortisman yöntemi |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `sCalcMeth` | nvarchar | 3 | Normal amortismanda hesaplama yöntemi |
| `sPercent` | numeric | 19,6 | Normal amortisman oranı (%) |
| `dPercent` | numeric | 19,6 | Azalan bakiyeler oranı (%) |
| `dFactor` | numeric | 19,6 | Azalan bakiyeler katsayısı |
| `dAltDprTyp` | nvarchar | 15 | Kendiliğinden geçilecek amortisman türü |
| `DprTo` | numeric | 19,6 | İnilebilecek en düşük değer |
| `InclSalv` | char | 1 | Hurda değer hesaba katılsın mı |
| `SalvPerc` | numeric | 19,6 | Hurda değer oranı (%) |
| `PerAcq` | nvarchar | 2 | Alışta dönem kuralı |
| `PerRet` | nvarchar | 2 | Elden çıkarmada dönem kuralı |
| `PoolID` | nvarchar | 2 | Amortisman türü havuzu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PoolID` | [`ODPP`](#odpp) | `PoolID` = `Code` |

## DTP1

Amortisman türünün kademeleri

**Birincil anahtar:** `Code`, `Level` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 15 | Amortisman türü kodu |
| `Level` | int |  | Kademe numarası |
| `Base` | nvarchar | 3 | Hesaplama tabanı |
| `Years` | int |  | Yıl sayısı |
| `Percentage` | numeric | 19,6 | Oran (%) |
| `Amount` | numeric | 19,6 | Tutar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`ODTP`](#odtp) | `Code` = `Code` |

## ODPP

Amortisman türü havuzları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 2 | Havuz kodu |
| `Descr` | nvarchar | 100 | Açıklama |

## ITM5

Duran varlığın proje geçmişi

**Birincil anahtar:** `ItemCode`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `LineNum` | int |  | Satır numarası |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## ITM6

Duran varlığın dağıtım kuralı geçmişi

**Birincil anahtar:** `ItemCode`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Kalem (stok) kodu |
| `LineNum` | int |  | Satır numarası |
| `ValidFrom` | datetime |  | Geçerlilik başlangıcı |
| `ValidTo` | datetime |  | Geçerlilik bitişi |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |

## ITM7

Duran varlığın amortisman parametreleri: ömür ve başlangıç tarihi

> Mali yıl (`PeriodCat`) ve amortisman alanı başına bir satır vardır.

**Birincil anahtar:** `ItemCode`, `PeriodCat`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `DprStart` | datetime |  | Amortisman başlangıcı |
| `DprEnd` | datetime |  | Amortisman bitişi |
| `UsefulLife` | int |  | Faydalı ömür (ay) |
| `RemainLife` | numeric | 19,6 | Kalan ömür (ay) |
| `RemainDays` | numeric | 19,6 | Kalan ömür (gün) |
| `DprType` | nvarchar | 15 | Amortisman türü |
| `TotalUnits` | int |  | Ömür boyu toplam birim (üretim miktarına göre amortismanda) |
| `RemainUnit` | int |  | Kalan birim |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `PeriodCat` | [`OACP`](01-finans.md#oacp) | `PeriodCat` = `PeriodCat` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `DprType` | [`ODTP`](#odtp) | `DprType` = `Code` |

## ITM8

Duran varlığın yıl başı değerleri: maliyet ve birikmiş amortisman

> Yıl içindeki hareketler `FIX1` tablosundadır; güncel net defter değeri için ikisi birlikte gerekir.

**Birincil anahtar:** `ItemCode`, `PeriodCat`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti |
| `APCHist` | numeric | 19,6 | Geçmiş alış ve üretim maliyeti |
| `Quantity` | numeric | 19,6 | Varlık miktarı |
| `OrDpAcc` | numeric | 19,6 | Birikmiş olağan amortisman |
| `UnDpAcc` | numeric | 19,6 | Birikmiş plan dışı amortisman |
| `SpDpKey1` | nvarchar | 2 | Özel amortisman anahtarı 1 |
| `SpDpAcc1` | numeric | 19,6 | Birikmiş özel amortisman 1 |
| `SalvageVal` | numeric | 19,6 | Hurda değer |
| `WriteUpAcc` | numeric | 19,6 | Birikmiş değer artışı |
| `AppreAcc` | numeric | 19,6 | Birikmiş değer yükselmesi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `PeriodCat` | [`OACP`](01-finans.md#oacp) | `PeriodCat` = `PeriodCat` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## ITM13

Duran varlık öznitelikleri (serbest tanımlı alanlar)

> Alan adları türü gösterir: `Txt` metin, `Int` tam sayı, `Dt` tarih, `Am` tutar, `Pr` fiyat, `QTY` miktar. Toplam 64 öznitelik vardır.

**Birincil anahtar:** `ItemCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `AttriTxt1` | nvarchar | 100 | Metin özniteliği 1; 32'ye kadar devam eder |
| `AttriInt33` | int |  | Tam sayı özniteliği 33 |
| `AttriDt43` | datetime |  | Tarih özniteliği 43 |
| `AttriAm48` | numeric | 19,6 | Tutar özniteliği 48 |
| `AttriPr55` | numeric | 19,6 | Fiyat özniteliği 55 |
| `AttriQTY60` | numeric | 19,6 | Miktar özniteliği 60 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## ODPV

Dönem dönem planlanan ve kaydedilen amortisman

> Amortisman planı raporu için kullanın. Kaydedilmemiş dönemlerde kaydedilen tutar boştur.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `SubPeriod` | int |  | Alt dönem |
| `FromDate` | datetime |  | Dönem başlangıcı |
| `ToDate` | datetime |  | Dönem bitişi |
| `OrdDprPlan` | numeric | 19,6 | Planlanan olağan amortisman |
| `OrdDprPost` | numeric | 19,6 | Kaydedilen olağan amortisman |
| `OrdDprAct` | numeric | 19,6 | Gerçekleşen olağan amortisman |
| `SpDprKey` | nvarchar | 2 | Özel amortisman anahtarı |
| `SpDprPlan` | numeric | 19,6 | Planlanan özel amortisman |
| `SpDprPost` | numeric | 19,6 | Kaydedilen özel amortisman |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## ODRN

Amortisman çalıştırması başlığı

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `Status` | char | 1 | Durum |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `PostPeriod` | int |  | Kaydedilen alt dönem |
| `KeyDate` | datetime |  | Hangi tarihe kadar hesaplandığı |
| `NumOfJEs` | int |  | Oluşan fiş sayısı |
| `SumOfDpr` | numeric | 19,6 | Toplam amortisman |
| `SumByPro` | char | 1 | Projeye göre toplansın mı |
| `SumByDistr` | char | 1 | Dağıtım kuralına göre toplansın mı |
| `Remarks` | nvarchar | 32 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## DRN1

Amortisman çalıştırmasının muhasebe kayıtları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `AcctDtn` | nvarchar | 15 | Hesap belirleme kodu |
| `AssetClass` | nvarchar | 20 | Duran varlık sınıfı |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `OrdDprAct` | nvarchar | 15 | Olağan amortisman gider hesabı |
| `OrdBalAct` | nvarchar | 15 | Olağan amortisman bilanço hesabı |
| `OrdDprAmt` | numeric | 19,6 | Olağan amortisman tutarı |
| `SpDprAct` | nvarchar | 15 | Özel amortisman gider hesabı |
| `SpBalAct` | nvarchar | 15 | Özel amortisman bilanço hesabı |
| `SpDprAmt` | numeric | 19,6 | Özel amortisman tutarı |
| `CancelId` | int |  | İptal fişinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`ODRN`](#odrn) | `DocEntry` = `DocEntry` |
| `AcctDtn` | [`OADT`](#oadt) | `AcctDtn` = `Code` |
| `AssetClass` | [`OACS`](#oacs) | `AssetClass` = `Code` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |

## DRN2

Amortisman çalıştırmasının varlık ayrıntısı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `AcctDtn` | nvarchar | 15 | Hesap belirleme kodu |
| `AssetClass` | nvarchar | 20 | Duran varlık sınıfı |
| `OrdDprAmt` | numeric | 19,6 | Olağan amortisman tutarı |
| `SpDprAmt` | numeric | 19,6 | Özel amortisman tutarı |
| `RevReserve` | numeric | 19,6 | Yeniden değerleme fonu tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`ODRN`](#odrn) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `AcctDtn` | [`OADT`](#oadt) | `AcctDtn` = `Code` |
| `AssetClass` | [`OACS`](#oacs) | `AssetClass` = `Code` |

## OACQ

Aktifleştirme: belge başlığı

> Duran varlığın kullanıma alınma ve değer ekleme kayıtlarıdır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `DocDate` | datetime |  | Belge tarihi |
| `AssetDate` | datetime |  | Duran varlık değer tarihi |
| `DocStatus` | char | 1 | Belge durumu * |
| `DocType` | nvarchar | 15 | Belge türü |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `TransType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `CreatedBy` | int |  | Kaynak belgenin iç numarası |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `CancelDate` | datetime |  | İptal tarihi |
| `Reference` | nvarchar | 32 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## ACQ1

Aktifleştirme: belge satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `NewItemCod` | nvarchar | 50 | Yeni duran varlık kodu (transferde) |
| `NewAstCls` | nvarchar | 20 | Yeni duran varlık sınıfı (transferde) |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `LineTotal` | numeric | 19,6 | Satır tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı (döviz) |
| `TotalSys` | numeric | 19,6 | Satır tutarı (sistem para birimi) |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti |
| `Partial` | char | 1 | Kısmi işlem mi |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransType` | nvarchar | 4 | İşlem türü |
| `Remarks` | nvarchar | 100 | Açıklama |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OACQ`](#oacq) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | `NewItemCod` = `ItemCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OACD

Aktifleştirme alacak dekontu: belge başlığı

> Aktifleştirilen tutarı azaltır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `DocDate` | datetime |  | Belge tarihi |
| `AssetDate` | datetime |  | Duran varlık değer tarihi |
| `DocStatus` | char | 1 | Belge durumu * |
| `DocType` | nvarchar | 15 | Belge türü |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `TransType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `CreatedBy` | int |  | Kaynak belgenin iç numarası |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `CancelDate` | datetime |  | İptal tarihi |
| `Reference` | nvarchar | 32 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## ACD1

Aktifleştirme alacak dekontu: belge satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `NewItemCod` | nvarchar | 50 | Yeni duran varlık kodu (transferde) |
| `NewAstCls` | nvarchar | 20 | Yeni duran varlık sınıfı (transferde) |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `LineTotal` | numeric | 19,6 | Satır tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı (döviz) |
| `TotalSys` | numeric | 19,6 | Satır tutarı (sistem para birimi) |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti |
| `Partial` | char | 1 | Kısmi işlem mi |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransType` | nvarchar | 4 | İşlem türü |
| `Remarks` | nvarchar | 100 | Açıklama |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OACD`](#oacd) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | `NewItemCod` = `ItemCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OFTR

Duran varlık transferi: belge başlığı

> Varlığın sınıfı değişince ya da bir varlıktan diğerine aktarılınca oluşur.

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `DocDate` | datetime |  | Belge tarihi |
| `AssetDate` | datetime |  | Duran varlık değer tarihi |
| `DocStatus` | char | 1 | Belge durumu * |
| `DocType` | nvarchar | 15 | Belge türü |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `TransType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `CreatedBy` | int |  | Kaynak belgenin iç numarası |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `CancelDate` | datetime |  | İptal tarihi |
| `Reference` | nvarchar | 32 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## FTR1

Duran varlık transferi: belge satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `NewItemCod` | nvarchar | 50 | Yeni duran varlık kodu (transferde) |
| `NewAstCls` | nvarchar | 20 | Yeni duran varlık sınıfı (transferde) |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `LineTotal` | numeric | 19,6 | Satır tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı (döviz) |
| `TotalSys` | numeric | 19,6 | Satır tutarı (sistem para birimi) |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti |
| `Partial` | char | 1 | Kısmi işlem mi |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransType` | nvarchar | 4 | İşlem türü |
| `Remarks` | nvarchar | 100 | Açıklama |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OFTR`](#oftr) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | `NewItemCod` = `ItemCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## ORTI

Elden çıkarma: belge başlığı

> Satış veya hurdaya ayırma ile kayıttan düşülen varlıklar.

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `DocDate` | datetime |  | Belge tarihi |
| `AssetDate` | datetime |  | Duran varlık değer tarihi |
| `DocStatus` | char | 1 | Belge durumu * |
| `DocType` | nvarchar | 15 | Belge türü |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `TransType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `CreatedBy` | int |  | Kaynak belgenin iç numarası |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `CancelDate` | datetime |  | İptal tarihi |
| `Reference` | nvarchar | 32 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## RTI1

Elden çıkarma: belge satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `NewItemCod` | nvarchar | 50 | Yeni duran varlık kodu (transferde) |
| `NewAstCls` | nvarchar | 20 | Yeni duran varlık sınıfı (transferde) |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `LineTotal` | numeric | 19,6 | Satır tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı (döviz) |
| `TotalSys` | numeric | 19,6 | Satır tutarı (sistem para birimi) |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti |
| `Partial` | char | 1 | Kısmi işlem mi |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransType` | nvarchar | 4 | İşlem türü |
| `Remarks` | nvarchar | 100 | Açıklama |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`ORTI`](#orti) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | `NewItemCod` = `ItemCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OMDP

Elle amortisman: belge başlığı

> Plan dışı veya özel amortisman kayıtları.

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `DocDate` | datetime |  | Belge tarihi |
| `AssetDate` | datetime |  | Duran varlık değer tarihi |
| `DocStatus` | char | 1 | Belge durumu * |
| `DocType` | nvarchar | 15 | Belge türü |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `TransType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `CreatedBy` | int |  | Kaynak belgenin iç numarası |
| `Currency` | nvarchar | 3 | Para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Belge toplamı, vergi dahil (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Belge toplamı, vergi dahil (döviz) |
| `DocTotalSy` | numeric | 19,6 | Belge toplamı, vergi dahil (sistem para birimi) |
| `CancelDate` | datetime |  | İptal tarihi |
| `Reference` | nvarchar | 32 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `ObjType` | nvarchar | 20 | Nesne türü kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## MDP1

Elle amortisman: belge satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `NewItemCod` | nvarchar | 50 | Yeni duran varlık kodu (transferde) |
| `NewAstCls` | nvarchar | 20 | Yeni duran varlık sınıfı (transferde) |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Quantity` | numeric | 19,6 | Miktar |
| `LineTotal` | numeric | 19,6 | Satır tutarı (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Satır tutarı (döviz) |
| `TotalSys` | numeric | 19,6 | Satır tutarı (sistem para birimi) |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti |
| `Partial` | char | 1 | Kısmi işlem mi |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransType` | nvarchar | 4 | İşlem türü |
| `Remarks` | nvarchar | 100 | Açıklama |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `OcrCode3` | nvarchar | 8 | 3. boyutun dağıtım kuralı |
| `OcrCode4` | nvarchar | 8 | 4. boyutun dağıtım kuralı |
| `OcrCode5` | nvarchar | 8 | 5. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OMDP`](#omdp) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `NewItemCod` | [`OITM`](05-stok.md#oitm) | `NewItemCod` = `ItemCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `OcrCode3` | [`OOCR`](01-finans.md#oocr) | `OcrCode3` = `OcrCode` |
| `OcrCode4` | [`OOCR`](01-finans.md#oocr) | `OcrCode4` = `OcrCode` |
| `OcrCode5` | [`OOCR`](01-finans.md#oocr) | `OcrCode5` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OFAR

Yeniden değerleme başlığı

**Birincil anahtar:** `DocEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `Series` | int |  | Numara serisi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `AssetDate` | datetime |  | Değerleme tarihi |
| `DocDate` | datetime |  | Belge tarihi |
| `Ref` | nvarchar | 32 | Referans |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `RevalPerc` | numeric | 19,6 | Değerleme oranı (%) |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## FAR1

Yeniden değerleme satırları

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `NBV` | numeric | 19,6 | Net defter değeri |
| `New_NBV` | numeric | 19,6 | Yeni net defter değeri |
| `RevalPerc` | numeric | 19,6 | Değerleme oranı (%) |
| `Remarks` | nvarchar | 100 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OFAR`](#ofar) | `DocEntry` = `DocEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## OFIX

Duran varlık hareketi başlığı: hangi belgeden geldiği

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `SrcObjType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `SrcObjAbs` | int |  | Kaynak belgenin iç numarası |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `CancelDate` | datetime |  | İptal tarihi |

## FIX1

Duran varlık hareketleri: maliyet ve amortisman değişimleri

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `PostPeriod` | int |  | Kaydedilen alt dönem |
| `RefDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `TransType` | nvarchar | 4 | Hareket türü (alış, amortisman, transfer, çıkış gibi) |
| `APC` | numeric | 19,6 | Alış ve üretim maliyeti değişimi |
| `OrdDpr` | numeric | 19,6 | Olağan amortisman |
| `UnpDpr` | numeric | 19,6 | Plan dışı amortisman |
| `SpDprKey1` | nvarchar | 2 | Özel amortisman anahtarı 1 |
| `SpDpr1` | numeric | 19,6 | Özel amortisman 1 |
| `Qty` | numeric | 19,6 | Miktar |
| `TransAmnt` | numeric | 19,6 | Hareket tutarı |
| `DprType` | nvarchar | 15 | Yeni amortisman türü |
| `DprDate` | datetime |  | Yeni amortisman başlangıcı |
| `RemLife` | int |  | Yeni kalan ömür |
| `UsefulLife` | int |  | Yeni faydalı ömür |
| `SalvageVal` | numeric | 19,6 | Yeni hurda değer |
| `RecvAsst` | nvarchar | 50 | Alıcı duran varlık kodu (transferde) |
| `RetirDate` | datetime |  | Elden çıkarma tarihi |
| `NewAstCls` | nvarchar | 20 | Yeni duran varlık sınıfı |
| `WriteUp` | numeric | 19,6 | Değer artışı |
| `Appr` | numeric | 19,6 | Değer yükselmesi |
| `Remark` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OFIX`](#ofix) | `AbsEntry` = `AbsEntry` |
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `RecvAsst` | [`OITM`](05-stok.md#oitm) | `RecvAsst` = `ItemCode` |

## ACS1

Duran varlık sınıfının amortisman alanlarına göre ayarları

> Yeni varlık açılırken faydalı ömür ve amortisman türü buradan gelir.

**Birincil anahtar:** `Code`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Sınıf kodu |
| `LineNum` | int |  | Satır numarası |
| `DprAreaID` | nvarchar | 15 | Amortisman alanı |
| `AcctDtn` | nvarchar | 15 | Hesap belirleme kodu |
| `DprTypID` | nvarchar | 15 | Amortisman türü |
| `UseLife` | int |  | Faydalı ömür (ay) |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OACS`](#oacs) | `Code` = `Code` |
| `DprAreaID` | [`ODPA`](#odpa) | `DprAreaID` = `Code` |
| `AcctDtn` | [`OADT`](#oadt) | `AcctDtn` = `Code` |
| `DprTypID` | [`ODTP`](#odtp) | `DprTypID` = `Code` |

## ITM11

Duran varlığın alt dönem çarpanları ve kullanım miktarı

**Birincil anahtar:** `ItemCode`, `PeriodCat`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `PeriodCat` | nvarchar | 10 | Mali yıl (dönem kategorisi) |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `VisOrder` | int |  | Satırın ekrandaki sırası |
| `DprSt` | char | 1 | Amortisman durumu |
| `factor` | numeric | 19,6 | Dönem çarpanı |
| `ActualUnit` | int |  | Gerçekleşen üretim birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## OFAA

Duran varlık öznitelik grupları

**Birincil anahtar:** `Code` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Grup kodu |
| `Name` | nvarchar | 100 | Grup adı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

## FAA1

Öznitelik grubunun alanları

**Birincil anahtar:** `Code`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | int |  | Grup kodu |
| `LineNum` | int |  | Satır numarası |
| `AttrID` | int |  | Öznitelik numarası (`ITM13` tablosundaki alanın sırası) |
| `AttrName` | nvarchar | 100 | Öznitelik adı |
| `FieldType` | char | 1 | Alan türü |
| `DefaultVal` | nvarchar | 100 | Varsayılan değer |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OFAA`](#ofaa) | `Code` = `Code` |

## OFAC

Duran varlık parametre değişikliği başlığı

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ItemCode` | nvarchar | 50 | Duran varlık kodu |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ItemCode` | [`OITM`](05-stok.md#oitm) | `ItemCode` = `ItemCode` |

## FAC1

Duran varlık parametre değişikliği: ömür, tür ve başlangıç tarihi

**Birincil anahtar:** `AbsEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransType` | nvarchar | 4 | İşlem türü |
| `OldDprType` | nvarchar | 15 | Eski amortisman türü |
| `NewDprType` | nvarchar | 15 | Yeni amortisman türü |
| `OldUsfLife` | int |  | Eski faydalı ömür |
| `NewUsfLife` | int |  | Yeni faydalı ömür |
| `OldDprDate` | datetime |  | Eski amortisman başlangıcı |
| `NewDprDate` | datetime |  | Yeni amortisman başlangıcı |
| `OldSalVal` | numeric | 19,6 | Eski hurda değer |
| `NewSalVal` | numeric | 19,6 | Yeni hurda değer |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OFAC`](#ofac) | `AbsEntry` = `AbsEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `OldDprType` | [`ODTP`](#odtp) | `OldDprType` = `Code` |
| `NewDprType` | [`ODTP`](#odtp) | `NewDprType` = `Code` |

## ACQ2

Aktifleştirme: amortisman alanı bazında oluşan fişler

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransNum` | int |  | Oluşan fişin iç numarası |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransNum1` | int |  | İptal fişinin iç numarası |
| `JrnlMemo1` | nvarchar | 50 | İptal fişi açıklaması |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OACQ`](#oacq) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | `TransNum1` = `TransId` |

## ACQ3

Aktifleştirme: satır tutarlarının amortisman alanlarına göre dağılımı

**Birincil anahtar:** `DocEntry`, `ItemLine`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ItemLine` | int |  | Belge satırının numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `Total` | numeric | 19,6 | Tutar (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Tutar (döviz) |
| `TotalSys` | numeric | 19,6 | Tutar (sistem para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OACQ`](#oacq) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## ACD2

Aktifleştirme alacak dekontu: amortisman alanı bazında oluşan fişler

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransNum` | int |  | Oluşan fişin iç numarası |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransNum1` | int |  | İptal fişinin iç numarası |
| `JrnlMemo1` | nvarchar | 50 | İptal fişi açıklaması |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OACD`](#oacd) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | `TransNum1` = `TransId` |

## ACD3

Aktifleştirme alacak dekontu: satır tutarlarının amortisman alanlarına göre dağılımı

**Birincil anahtar:** `DocEntry`, `ItemLine`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ItemLine` | int |  | Belge satırının numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `Total` | numeric | 19,6 | Tutar (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Tutar (döviz) |
| `TotalSys` | numeric | 19,6 | Tutar (sistem para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OACD`](#oacd) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## FTR2

Duran varlık transferi: amortisman alanı bazında oluşan fişler

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransNum` | int |  | Oluşan fişin iç numarası |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransNum1` | int |  | İptal fişinin iç numarası |
| `JrnlMemo1` | nvarchar | 50 | İptal fişi açıklaması |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OFTR`](#oftr) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | `TransNum1` = `TransId` |

## FTR3

Duran varlık transferi: satır tutarlarının amortisman alanlarına göre dağılımı

**Birincil anahtar:** `DocEntry`, `ItemLine`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ItemLine` | int |  | Belge satırının numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `Total` | numeric | 19,6 | Tutar (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Tutar (döviz) |
| `TotalSys` | numeric | 19,6 | Tutar (sistem para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OFTR`](#oftr) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## RTI2

Elden çıkarma: amortisman alanı bazında oluşan fişler

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransNum` | int |  | Oluşan fişin iç numarası |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransNum1` | int |  | İptal fişinin iç numarası |
| `JrnlMemo1` | nvarchar | 50 | İptal fişi açıklaması |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`ORTI`](#orti) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | `TransNum1` = `TransId` |

## RTI3

Elden çıkarma: satır tutarlarının amortisman alanlarına göre dağılımı

**Birincil anahtar:** `DocEntry`, `ItemLine`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ItemLine` | int |  | Belge satırının numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `Total` | numeric | 19,6 | Tutar (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Tutar (döviz) |
| `TotalSys` | numeric | 19,6 | Tutar (sistem para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`ORTI`](#orti) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |

## MDP2

Elle amortisman: amortisman alanı bazında oluşan fişler

**Birincil anahtar:** `DocEntry`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `TransNum` | int |  | Oluşan fişin iç numarası |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransNum1` | int |  | İptal fişinin iç numarası |
| `JrnlMemo1` | nvarchar | 50 | İptal fişi açıklaması |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OMDP`](#omdp) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `TransNum1` | [`OJDT`](01-finans.md#ojdt) | `TransNum1` = `TransId` |

## MDP3

Elle amortisman: satır tutarlarının amortisman alanlarına göre dağılımı

**Birincil anahtar:** `DocEntry`, `ItemLine`, `DprArea` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `ItemLine` | int |  | Belge satırının numarası |
| `DprArea` | nvarchar | 15 | Amortisman alanı |
| `Total` | numeric | 19,6 | Tutar (yerel para birimi) |
| `TotalFrgn` | numeric | 19,6 | Tutar (döviz) |
| `TotalSys` | numeric | 19,6 | Tutar (sistem para birimi) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocEntry` | [`OMDP`](#omdp) | `DocEntry` = `DocEntry` |
| `DprArea` | [`ODPA`](#odpa) | `DprArea` = `Code` |
