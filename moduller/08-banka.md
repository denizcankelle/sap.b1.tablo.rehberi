# Banka, Kasa, Çek ve Senet Modülü

[← Ana sayfa](../README.md) · 44 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`ORCT`](#orct) | Tahsilat (gelen ödeme) başlığı | 51 |
| [`RCT1`](#rct1) | Tahsilatın çekleri | 17 |
| [`RCT2`](#rct2) | Tahsilatın kapattığı belgeler | 17 |
| [`RCT3`](#rct3) | Tahsilatın kredi kartı ödemeleri | 15 |
| [`RCT4`](#rct4) | Hesaba yapılan tahsilatın satırları | 15 |
| [`RCT6`](#rct6) | Tahsilatın stopaj satırları | 9 |
| [`OVPM`](#ovpm) | Ödeme (giden ödeme) başlığı | 39 |
| [`VPM1`](#vpm1) | Ödemede verilen çekler | 13 |
| [`VPM2`](#vpm2) | Ödemenin kapattığı belgeler | 14 |
| [`VPM3`](#vpm3) | Ödemenin kredi kartı satırları | 9 |
| [`VPM4`](#vpm4) | Hesaba yapılan ödemenin satırları | 14 |
| [`VPM6`](#vpm6) | Ödemenin stopaj satırları | 7 |
| [`OPDF`](#opdf) | Kaydedilmemiş ödeme taslakları | 17 |
| [`PDF1`](#pdf1) | Ödeme taslağının çekleri | 7 |
| [`PDF2`](#pdf2) | Ödeme taslağının kapatacağı belgeler | 6 |
| [`PDF4`](#pdf4) | Ödeme taslağının hesap satırları | 8 |
| [`OCHH`](#ochh) | Alınan çeklerin kartı (çek portföyü) | 25 |
| [`OCHO`](#ocho) | Verilen çekler (ödeme çekleri) | 24 |
| [`CHO1`](#cho1) | Verilen çekin açıklama satırları | 8 |
| [`OBOE`](#oboe) | Senetler ve poliçeler (alınan ve verilen) | 23 |
| [`OBOT`](#obot) | Senet durum değişikliği işlemleri | 8 |
| [`BOT1`](#bot1) | Durumu değiştirilen senetler | 8 |
| [`ODPS`](#odps) | Yatırma işlemleri: çek, nakit, kredi kartı veya senedin bankaya verilmesi | 28 |
| [`DPS1`](#dps1) | Yatırma belgesindeki çekler | 3 |
| [`ODPT`](#odpt) | Vadeli çek yatırma işlemleri | 6 |
| [`OBNK`](#obnk) | Banka ekstresi satırları | 25 |
| [`OBNH`](#obnh) | Banka ekstresi başlıkları | 10 |
| [`BNK1`](#bnk1) | Ekstre satırının eşleştiği belgeler | 7 |
| [`ODSC`](#odsc) | Banka tanımları | 11 |
| [`DSC1`](#dsc1) | Şirketin banka hesapları | 19 |
| [`OCRC`](#ocrc) | Kredi kartı türleri | 7 |
| [`OCRP`](#ocrp) | Kredi kartı ödeme yöntemleri | 9 |
| [`OCRH`](#ocrh) | Kredi kartı slipleri | 17 |
| [`OCRV`](#ocrv) | Kredi kartı sliplerinin taksitleri | 13 |
| [`OCDT`](#ocdt) | Kredi kartı ödeme vadeleri | 4 |
| [`OPYM`](#opym) | Ödeme yöntemleri (toplu ödeme için) | 12 |
| [`PYM1`](#pym1) | Ödeme yönteminin para birimi kısıtları | 4 |
| [`OPYD`](#opyd) | Ödeme koşusu varsayılanları | 7 |
| [`OPWZ`](#opwz) | Ödeme sihirbazı çalıştırmaları | 15 |
| [`PWZ1`](#pwz1) | Ödeme sihirbazında seçilen muhataplar | 5 |
| [`PWZ3`](#pwz3) | Ödeme sihirbazının önerdiği belgeler | 19 |
| [`PWZ4`](#pwz4) | Ödeme sihirbazının oluşturduğu ödemeler | 10 |
| [`OPEX`](#opex) | Ödeme dosyasına aktarılan ödemeler | 15 |
| [`OBTC`](#obtc) | Banka işlem kodları (iç kodlar) | 5 |

## ORCT

Tahsilat (gelen ödeme) başlığı

> Bir tahsilatta nakit, havale, çek ve kredi kartı birlikte olabilir. Tutarlar `CashSum`, `TrsfrSum`, `CheckSum` ve `CreditSum` alanlarına ayrılır.

> Alt tablolardaki `DocNum` alanı, ekrandaki numara değil başlığın `DocEntry` değeridir.

> İptal alanının adı bu tabloda `Canceled`, faturada `CANCELED` yazılır. HANA'da çift tırnak içinde büyük-küçük harf ayrımı vardır.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Karşı taraf türü (C: Müşteri, S: Satıcı, A: Hesap) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `Address` | nvarchar | 254 | Adres |
| `CashAcct` | nvarchar | 15 | Kasa hesabı |
| `CashSum` | numeric | 19,6 | Nakit tutar |
| `CashSumFC` | numeric | 19,6 | Nakit tutar (döviz) |
| `TrsfrAcct` | nvarchar | 15 | Havale hesabı |
| `TrsfrSum` | numeric | 19,6 | Havale tutarı |
| `TrsfrSumFC` | numeric | 19,6 | Havale tutarı (döviz) |
| `TrsfrDate` | datetime |  | Havale tarihi |
| `TrsfrRef` | nvarchar | 27 | Havale referansı |
| `CheckAcct` | nvarchar | 15 | Çek hesabı |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `CheckSumFC` | numeric | 19,6 | Çek tutarı (döviz) |
| `CreditSum` | numeric | 19,6 | Kredi kartı tutarı |
| `CredSumFC` | numeric | 19,6 | Kredi kartı tutarı (döviz) |
| `BoeAcc` | nvarchar | 15 | Senet hesabı |
| `BoeNum` | int |  | Senet numarası |
| `BoeSum` | numeric | 19,6 | Senet tutarı |
| `BoeAbs` | int |  | Senedin iç numarası |
| `DocCurr` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Ödeme toplamı (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Ödeme toplamı (döviz) |
| `DocTotalSy` | numeric | 19,6 | Ödeme toplamı (sistem para birimi) |
| `NoDocSum` | numeric | 19,6 | Hesaba (belgeye bağlanmadan) yatan tutar |
| `NoDocSumFC` | numeric | 19,6 | Hesaba yatan tutar (döviz) |
| `OpenBal` | numeric | 19,6 | Kapanmamış tutar |
| `PayNoDoc` | char | 1 | Hesaba ödeme mi (Y: Evet, N: Hayır) |
| `CounterRef` | nvarchar | 8 | Karşı taraf referansı |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 8 | Referans 2 |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `BPLName` | nvarchar | 100 | Şube adı |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `CntctCode` | int |  | İlgili kişinin iç numarası |
| `AgrNo` | int |  | Çerçeve anlaşma numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CashAcct` | [`OACT`](01-finans.md#oact) | `CashAcct` = `AcctCode` |
| `TrsfrAcct` | [`OACT`](01-finans.md#oact) | `TrsfrAcct` = `AcctCode` |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | `CheckAcct` = `AcctCode` |
| `BoeAbs` | [`OBOE`](#oboe) | `BoeAbs` = `BoeKey` |
| `DocCurr` | [`OCRN`](01-finans.md#ocrn) | `DocCurr` = `CurrCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | `PrjCode` = `PrjCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `CntctCode` | [`OCPR`](02-is-ortaklari.md#ocpr) | `CntctCode` = `CntctCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## RCT1

Tahsilatın çekleri

> Çekin yatırılma ve iptal durumu burada değil `OCHH` tablosundadır; `CheckAbs` ile bağlanır.

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `DueDate` | datetime |  | Çek vadesi |
| `CheckNum` | int |  | Çek numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `CheckAct` | nvarchar | 15 | Çek hesabı |
| `CheckAbs` | int |  | Çek kartının iç numarası |
| `CountryCod` | nvarchar | 3 | Bankanın ülkesi |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `OrigIssdBy` | nvarchar | 254 | Çeki ilk düzenleyen |
| `Endorse` | char | 1 | Ciro edildi mi (Y: Evet, N: Hayır) |
| `FiscalID` | nvarchar | 100 | Çek sahibinin vergi numarası |
| `Details` | nvarchar | 254 | Ayrıntılar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `CheckAct` | [`OACT`](01-finans.md#oact) | `CheckAct` = `AcctCode` |
| `CheckAbs` | [`OCHH`](#ochh) | `CheckAbs` = `CheckKey` |

## RCT2

Tahsilatın kapattığı belgeler

> `DocEntry` kapatılan belgenin, `DocNum` ise tahsilatın iç numarasıdır. Belgeyi `InvType` ile birlikte bağlayın.

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Satır numarası |
| `DocEntry` | int |  | Kapatılan belgenin iç numarası |
| `InvType` | nvarchar | 20 | Kapatılan belgenin nesne türü (13: Fatura, 14: Alacak dekontu, 203: Avans faturası, 30: Muhasebe fişi gibi) |
| `DocLine` | int |  | Kapatılan muhasebe fişinin satır numarası |
| `InstId` | smallint |  | Taksit numarası |
| `SumApplied` | numeric | 19,6 | Kapatılan tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Kapatılan tutar (döviz) |
| `AppliedSys` | numeric | 19,6 | Kapatılan tutar (sistem para birimi) |
| `vatApplied` | numeric | 19,6 | Kapatılan KDV |
| `Dcount` | numeric | 19,6 | Vade indirimi oranı (%) |
| `DcntSum` | numeric | 19,6 | Vade indirimi tutarı |
| `WtAppld` | numeric | 19,6 | Uygulanan stopaj |
| `PaidSum` | numeric | 19,6 | Ödenen tutar |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `DocTransId` | int |  | Kapatılan belgenin muhasebe fişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `DocEntry` | [`OINV`](03-satis.md#oinv) | `DocEntry` = `DocEntry`, InvType = 13 |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `DocTransId` | [`OJDT`](01-finans.md#ojdt) | `DocTransId` = `TransId` |

## RCT3

Tahsilatın kredi kartı ödemeleri

> Kart numarası ve kart sahibi bilgisi hassas veridir; raporlara koymayın.

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `CreditCard` | smallint |  | Kredi kartı türü |
| `CreditAcct` | nvarchar | 15 | Kredi kartı hesabı |
| `CrCardNum` | nvarchar | 64 | Kart numarası (hassas veri) |
| `CardValid` | datetime |  | Kartın son kullanma tarihi |
| `VoucherNum` | nvarchar | 20 | Slip numarası |
| `CrTypeCode` | smallint |  | Kredi kartı ödeme yöntemi |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstDue` | datetime |  | İlk ödeme tarihi |
| `FirstSum` | numeric | 19,6 | İlk ödeme tutarı |
| `AddPmntSum` | numeric | 19,6 | Diğer taksitlerin tutarı |
| `CreditSum` | numeric | 19,6 | Toplam tutar |
| `CreditCur` | nvarchar | 3 | Para birimi |
| `ConfNum` | nvarchar | 20 | Onay numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `CreditCard` | [`OCRC`](#ocrc) | `CreditCard` = `CreditCard` |
| `CreditAcct` | [`OACT`](01-finans.md#oact) | `CreditAcct` = `AcctCode` |
| `CrTypeCode` | [`OCRP`](#ocrp) | `CrTypeCode` = `CrTypeCode` |

## RCT4

Hesaba yapılan tahsilatın satırları

> `ORCT.DocType = 'A'` olan tahsilatlarda dolar.

**Birincil anahtar:** `DocNum`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `LineId` | int |  | Satır numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `Descrip` | nvarchar | 250 | Açıklama |
| `SumApplied` | numeric | 19,6 | Tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Tutar (döviz) |
| `AppliedSys` | numeric | 19,6 | Tutar (sistem para birimi) |
| `GrossAmnt` | numeric | 19,6 | Brüt tutar |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatAmnt` | numeric | 19,6 | KDV tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## RCT6

Tahsilatın stopaj satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Tahsilatın iç numarası (`ORCT.DocEntry`) |
| `InvoiceId` | int |  | Kapatılan belge satırı |
| `Line` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |
| `WTSumFC` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `DueDate` | datetime |  | Vade tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`ORCT`](#orct) | `DocNum` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |

## OVPM

Ödeme (giden ödeme) başlığı

> Yapısı `ORCT` ile aynıdır. Alt tablolardaki `DocNum`, başlığın `DocEntry` değeridir.

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `DocType` | char | 1 | Karşı taraf türü (S: Satıcı, C: Müşteri, A: Hesap) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `Series` | int |  | Numara serisi |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CashAcct` | nvarchar | 15 | Kasa hesabı |
| `CashSum` | numeric | 19,6 | Nakit tutar |
| `CashSumFC` | numeric | 19,6 | Nakit tutar (döviz) |
| `TrsfrAcct` | nvarchar | 15 | Havale hesabı |
| `TrsfrSum` | numeric | 19,6 | Havale tutarı |
| `TrsfrSumFC` | numeric | 19,6 | Havale tutarı (döviz) |
| `TrsfrDate` | datetime |  | Havale tarihi |
| `TrsfrRef` | nvarchar | 27 | Havale referansı |
| `CheckAcct` | nvarchar | 15 | Çek hesabı |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `CheckSumFC` | numeric | 19,6 | Çek tutarı (döviz) |
| `CreditSum` | numeric | 19,6 | Kredi kartı tutarı |
| `BoeSum` | numeric | 19,6 | Senet tutarı |
| `DocCurr` | nvarchar | 3 | Belge para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `DocTotal` | numeric | 19,6 | Ödeme toplamı (yerel para birimi) |
| `DocTotalFC` | numeric | 19,6 | Ödeme toplamı (döviz) |
| `DocTotalSy` | numeric | 19,6 | Ödeme toplamı (sistem para birimi) |
| `NoDocSum` | numeric | 19,6 | Hesaba (belgeye bağlanmadan) ödenen tutar |
| `OpenBal` | numeric | 19,6 | Kapanmamış tutar |
| `CounterRef` | nvarchar | 8 | Karşı taraf referansı |
| `Comments` | nvarchar | 254 | Açıklama |
| `JrnlMemo` | nvarchar | 50 | Muhasebe fişi açıklaması |
| `TransId` | int |  | Muhasebe fişinin iç numarası |
| `PrjCode` | nvarchar | 20 | Proje kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `FinncPriod` | int |  | Mali dönemin iç numarası |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series` | [`NNM1`](17-yonetim.md#nnm1) | `Series` = `Series` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `CashAcct` | [`OACT`](01-finans.md#oact) | `CashAcct` = `AcctCode` |
| `TrsfrAcct` | [`OACT`](01-finans.md#oact) | `TrsfrAcct` = `AcctCode` |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | `CheckAcct` = `AcctCode` |
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |
| `PrjCode` | [`OPRJ`](01-finans.md#oprj) | `PrjCode` = `PrjCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `FinncPriod` | [`OFPR`](01-finans.md#ofpr) | `FinncPriod` = `AbsEntry` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## VPM1

Ödemede verilen çekler

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `DueDate` | datetime |  | Çek vadesi |
| `CheckNum` | int |  | Çek numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `CheckAct` | nvarchar | 15 | Çekin çekildiği hesap |
| `CheckAbs` | int |  | Çek kartının iç numarası |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `ManualChk` | char | 1 | Çek numarası elle mi verildi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `CheckAct` | [`OACT`](01-finans.md#oact) | `CheckAct` = `AcctCode` |
| `CheckAbs` | [`OCHO`](#ocho) | `CheckAbs` = `CheckKey` |

## VPM2

Ödemenin kapattığı belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `InvoiceId` | int |  | Satır numarası |
| `DocEntry` | int |  | Kapatılan belgenin iç numarası |
| `InvType` | nvarchar | 20 | Kapatılan belgenin nesne türü (18: Satıcı faturası, 19: Satıcı alacak dekontu, 204: Avans faturası, 30: Muhasebe fişi gibi) |
| `DocLine` | int |  | Kapatılan muhasebe fişinin satır numarası |
| `InstId` | smallint |  | Taksit numarası |
| `SumApplied` | numeric | 19,6 | Kapatılan tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Kapatılan tutar (döviz) |
| `AppliedSys` | numeric | 19,6 | Kapatılan tutar (sistem para birimi) |
| `vatApplied` | numeric | 19,6 | Kapatılan KDV |
| `Dcount` | numeric | 19,6 | Vade indirimi oranı (%) |
| `DcntSum` | numeric | 19,6 | Vade indirimi tutarı |
| `WtAppld` | numeric | 19,6 | Uygulanan stopaj |
| `DocTransId` | int |  | Kapatılan belgenin muhasebe fişi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `DocEntry` | [`OPCH`](04-satin-alma.md#opch) | `DocEntry` = `DocEntry`, InvType = 18 |

## VPM3

Ödemenin kredi kartı satırları

**Birincil anahtar:** `DocNum`, `LineID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `CreditCard` | smallint |  | Kredi kartı türü |
| `CreditAcct` | nvarchar | 15 | Kredi kartı hesabı |
| `VoucherNum` | nvarchar | 20 | Slip numarası |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstDue` | datetime |  | İlk ödeme tarihi |
| `CreditSum` | numeric | 19,6 | Toplam tutar |
| `CreditCur` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `CreditCard` | [`OCRC`](#ocrc) | `CreditCard` = `CreditCard` |

## VPM4

Hesaba yapılan ödemenin satırları

**Birincil anahtar:** `DocNum`, `LineId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `LineId` | int |  | Satır numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `Descrip` | nvarchar | 250 | Açıklama |
| `SumApplied` | numeric | 19,6 | Tutar (yerel para birimi) |
| `AppliedFC` | numeric | 19,6 | Tutar (döviz) |
| `GrossAmnt` | numeric | 19,6 | Brüt tutar |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `VatAmnt` | numeric | 19,6 | KDV tutarı |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `OcrCode2` | nvarchar | 8 | 2. boyutun dağıtım kuralı |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `OcrCode2` | [`OOCR`](01-finans.md#oocr) | `OcrCode2` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## VPM6

Ödemenin stopaj satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Ödemenin iç numarası (`OVPM.DocEntry`) |
| `InvoiceId` | int |  | Kapatılan belge satırı |
| `Line` | int |  | Satır numarası |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `TaxbleAmnt` | numeric | 19,6 | Stopaj matrahı |
| `WTSum` | numeric | 19,6 | Stopaj tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OVPM`](#ovpm) | `DocNum` = `DocEntry` |
| `WTCode` | [`OWHT`](11-vergi.md#owht) | `WTCode` = `WTCode` |

## OPDF

Kaydedilmemiş ödeme taslakları

**Birincil anahtar:** `DocEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocEntry` | int |  | Belgenin iç numarası (kayıt anahtarı) |
| `DocNum` | int |  | Belge numarası (ekranda görünen) |
| `ObjType` | nvarchar | 20 | Taslağın nesne türü (24: Tahsilat, 46: Ödeme) |
| `DocType` | char | 1 | Karşı taraf türü (C: Müşteri, S: Satıcı, A: Hesap) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `DocDate` | datetime |  | Kayıt tarihi (muhasebe tarihi) |
| `DocDueDate` | datetime |  | Vade tarihi |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CashSum` | numeric | 19,6 | Nakit tutar |
| `TrsfrSum` | numeric | 19,6 | Havale tutarı |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `CreditSum` | numeric | 19,6 | Kredi kartı tutarı |
| `DocCurr` | nvarchar | 3 | Belge para birimi |
| `DocTotal` | numeric | 19,6 | Ödeme toplamı (yerel para birimi) |
| `Comments` | nvarchar | 254 | Açıklama |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## PDF1

Ödeme taslağının çekleri

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Taslağın iç numarası (`OPDF.DocEntry`) |
| `LineID` | int |  | Satır numarası |
| `DueDate` | datetime |  | Çek vadesi |
| `CheckNum` | int |  | Çek numarası |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |

## PDF2

Ödeme taslağının kapatacağı belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Taslağın iç numarası (`OPDF.DocEntry`) |
| `InvoiceId` | int |  | Satır numarası |
| `DocEntry` | int |  | Kapatılacak belgenin iç numarası |
| `InvType` | nvarchar | 20 | Kapatılacak belgenin nesne türü |
| `SumApplied` | numeric | 19,6 | Kapatılacak tutar |
| `InstId` | smallint |  | Taksit numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |

## PDF4

Ödeme taslağının hesap satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DocNum` | int |  | Taslağın iç numarası (`OPDF.DocEntry`) |
| `LineId` | int |  | Satır numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Descrip` | nvarchar | 250 | Açıklama |
| `SumApplied` | numeric | 19,6 | Tutar (yerel para birimi) |
| `VatGroup` | nvarchar | 8 | KDV grubu |
| `OcrCode` | nvarchar | 8 | 1. boyutun dağıtım kuralı (masraf merkezi) |
| `Project` | nvarchar | 20 | Proje kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DocNum` | [`OPDF`](#opdf) | `DocNum` = `DocEntry` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `VatGroup` | [`OVTG`](11-vergi.md#ovtg) | `VatGroup` = `Code` |
| `OcrCode` | [`OOCR`](01-finans.md#oocr) | `OcrCode` = `OcrCode` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OCHH

Alınan çeklerin kartı (çek portföyü)

> Portföydeki çekler: `Canceled = 'N' AND Deposited = 'N'`. Ciro edilenleri ayırmak için `Converted` alanına da bakın.

**Birincil anahtar:** `CheckKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Çekin iç numarası |
| `CheckNum` | int |  | Çek numarası |
| `CheckDate` | datetime |  | Çek vadesi |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `CardCode` | nvarchar | 15 | Çeki veren müşteri |
| `CardName` | nvarchar | 100 | Müşteri adı |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `BankCountr` | nvarchar | 3 | Bankanın ülkesi |
| `RcptNum` | int |  | Tahsilatın iç numarası |
| `RcptDate` | datetime |  | Tahsilat tarihi |
| `RcptLineId` | int |  | Tahsilattaki satır numarası |
| `Deposited` | char | 1 | Yatırılma durumu (N: Yatırılmadı, C: Nakit çek olarak yatırıldı, S: Vadeli olarak yatırıldı) * |
| `DpstAbs` | int |  | Yatırma belgesinin iç numarası |
| `BankAcct` | nvarchar | 15 | Çek hesabı |
| `Converted` | char | 1 | Ciro edildi mi (Y: Evet, N: Hayır) |
| `Vendor` | nvarchar | 15 | Ciro edilen satıcı |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `TransNum` | int |  | Muhasebe fişinin iç numarası |
| `OrigIssdBy` | nvarchar | 254 | Çeki ilk düzenleyen |
| `Project` | nvarchar | 20 | Proje kodu |
| `Details` | nvarchar | 20 | Ayrıntılar |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `RcptNum` | [`ORCT`](#orct) | `RcptNum` = `DocEntry` |
| `DpstAbs` | [`ODPS`](#odps) | `DpstAbs` = `DeposId` |
| `BankAcct` | [`OACT`](01-finans.md#oact) | `BankAcct` = `AcctCode` |
| `Vendor` | [`OCRD`](02-is-ortaklari.md#ocrd) | `Vendor` = `CardCode` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |

## OCHO

Verilen çekler (ödeme çekleri)

**Birincil anahtar:** `CheckKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Çekin iç numarası |
| `CheckNum` | int |  | Çek numarası |
| `CheckDate` | datetime |  | Çek tarihi |
| `PmntDate` | datetime |  | Ödeme tarihi |
| `PmntNum` | int |  | Ödemenin iç numarası |
| `CheckSum` | numeric | 19,6 | Çek tutarı |
| `Currency` | nvarchar | 3 | Para birimi |
| `VendorCode` | nvarchar | 15 | Satıcı kodu |
| `VendorName` | nvarchar | 100 | Satıcı adı |
| `CardOrAcct` | char | 1 | Muhataba mı, hesaba mı (C: Muhatap, A: Hesap) |
| `BankNum` | nvarchar | 30 | Banka kodu |
| `BankName` | nvarchar | 250 | Banka adı |
| `Branch` | nvarchar | 50 | Banka şubesi |
| `AcctNum` | nvarchar | 50 | Hesap numarası |
| `CheckAcct` | nvarchar | 15 | Çek hesabı |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |
| `PrnConfrm` | char | 1 | Yazdırma onaylandı mı |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `CancelDate` | datetime |  | İptal tarihi |
| `Trnsfrable` | char | 1 | Ciro edilebilir mi (Y: Evet, N: Hayır) |
| `TransNum` | int |  | Muhasebe fişinin iç numarası |
| `TotalWords` | nvarchar | 254 | Yazıyla tutar |
| `Details` | nvarchar | 50 | Ayrıntılar |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PmntNum` | [`OVPM`](#ovpm) | `PmntNum` = `DocEntry` |
| `VendorCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `VendorCode` = `CardCode` |
| `CheckAcct` | [`OACT`](01-finans.md#oact) | `CheckAcct` = `AcctCode` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## CHO1

Verilen çekin açıklama satırları

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CheckKey` | int |  | Çekin iç numarası |
| `LineId` | int |  | Satır numarası |
| `LineDitail` | nvarchar | 40 | Satır açıklaması |
| `LineMoney` | numeric | 19,6 | Satır tutarı |
| `LineCurr` | nvarchar | 3 | Para birimi |
| `LineAcct` | nvarchar | 15 | Hesap |
| `VatPercent` | numeric | 19,6 | KDV oranı (%) |
| `TotalLine` | numeric | 19,6 | Satır toplamı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CheckKey` | [`OCHO`](#ocho) | `CheckKey` = `CheckKey` |

## OBOE

Senetler ve poliçeler (alınan ve verilen)

**Birincil anahtar:** `BoeKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BoeKey` | int |  | Senedin iç numarası |
| `BoeNum` | int |  | Senet numarası |
| `BoeType` | char | 1 | Yönü (I: Alınan, O: Verilen) |
| `BoeStatus` | char | 1 | Durum (G: Oluşturuldu, S: Gönderildi, D: Yatırıldı, P: Ödendi, C: İptal, L: Kapalı, F: Başarısız, V: Satıcıya verildi) |
| `DueDate` | datetime |  | Senet vadesi |
| `PmntDate` | datetime |  | Ödeme belgesinin tarihi |
| `PmntNum` | int |  | Ödeme veya tahsilat belgesinin iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `Currency` | nvarchar | 3 | Para birimi |
| `BoeSum` | numeric | 19,6 | Senet tutarı (yerel para birimi) |
| `BoeSumFC` | numeric | 19,6 | Senet tutarı (döviz) |
| `BoeSumSC` | numeric | 19,6 | Senet tutarı (sistem para birimi) |
| `BoeAcct` | nvarchar | 15 | Senet hesabı |
| `PayMethCod` | nvarchar | 15 | Ödeme yöntemi kodu |
| `BPBankCod` | nvarchar | 30 | Muhatabın banka kodu |
| `BPBankAct` | nvarchar | 50 | Muhatabın banka hesabı |
| `DepositNum` | int |  | Yatırma belgesinin iç numarası |
| `DepositTyp` | char | 1 | Yatırma türü (C: Tahsile verme, D: İskonto) |
| `TransNum` | int |  | Muhasebe fişinin iç numarası |
| `RefNum` | nvarchar | 254 | Referans numarası |
| `Comments` | nvarchar | 254 | Açıklama |
| `Printed` | char | 1 | Yazdırıldı mı (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `BoeAcct` | [`OACT`](01-finans.md#oact) | `BoeAcct` = `AcctCode` |
| `PayMethCod` | [`OPYM`](#opym) | `PayMethCod` = `PayMethCod` |
| `DepositNum` | [`ODPS`](#odps) | `DepositNum` = `DeposId` |
| `TransNum` | [`OJDT`](01-finans.md#ojdt) | `TransNum` = `TransId` |

## OBOT

Senet durum değişikliği işlemleri

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `StatusFrom` | char | 1 | Önceki durum |
| `StatusTo` | char | 1 | Yeni durum |
| `TranDate` | datetime |  | İşlem tarihi |
| `PostDate` | datetime |  | Kayıt tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `Reconciled` | char | 1 | Mutabakat yapıldı mı (Y: Evet, N: Hayır) |
| `TransId` | int |  | Muhasebe fişinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TransId` | [`OJDT`](01-finans.md#ojdt) | `TransId` = `TransId` |

## BOT1

Durumu değiştirilen senetler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İşlemin iç numarası |
| `BOEAbs` | int |  | Senedin iç numarası |
| `BOENumber` | int |  | Senet numarası |
| `BoeType` | char | 1 | Yönü (I: Alınan, O: Verilen) |
| `DueDate` | datetime |  | Senet vadesi |
| `BPBankCod` | nvarchar | 30 | Muhatabın banka kodu |
| `BPBankAct` | nvarchar | 50 | Muhatabın banka hesabı |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OBOT`](#obot) | `AbsEntry` = `AbsEntry` |
| `BOEAbs` | [`OBOE`](#oboe) | `BOEAbs` = `BoeKey` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## ODPS

Yatırma işlemleri: çek, nakit, kredi kartı veya senedin bankaya verilmesi

**Birincil anahtar:** `DeposId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DeposId` | int |  | Yatırma belgesinin iç numarası |
| `DeposNum` | int |  | Yatırma belgesinin numarası |
| `DeposType` | char | 1 | Yatırılan ödeme aracı (K: Çek, C: Nakit, V: Kredi kartı, B: Senet) * |
| `DeposDate` | datetime |  | Yatırma tarihi |
| `TaxDate` | datetime |  | Belge tarihi (belgenin üzerindeki tarih) |
| `BanckAcct` | nvarchar | 15 | Banka hesabı (ana hesap) |
| `AllocAcct` | nvarchar | 15 | Kaynak hesap (kasa veya çek hesabı) |
| `DeposCurr` | nvarchar | 3 | Para birimi |
| `DocRate` | numeric | 19,6 | Belge kuru |
| `LocTotal` | numeric | 19,6 | Toplam (yerel para birimi) |
| `FcTotal` | numeric | 19,6 | Toplam (döviz) |
| `SysTotal` | numeric | 19,6 | Toplam (sistem para birimi) |
| `Comission` | numeric | 19,6 | Banka komisyonu |
| `ComissAct` | nvarchar | 15 | Komisyon hesabı |
| `ComissDate` | datetime |  | Komisyon tarihi |
| `VatTotal` | numeric | 19,6 | Komisyonun KDV'si |
| `DpsBank` | nvarchar | 30 | Bankanın adı |
| `DpostorNam` | nvarchar | 30 | Yatıran kişi |
| `ChkType` | char | 1 | Çek türü |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `CnclDps` | int |  | İptal eden belgenin iç numarası |
| `TransAbs` | int |  | Muhasebe fişinin iç numarası |
| `Memo` | nvarchar | 250 | Açıklama |
| `Ref1` | nvarchar | 11 | Referans 1 |
| `Ref2` | nvarchar | 11 | Referans 2 |
| `Project` | nvarchar | 20 | Proje kodu |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |
| `UserSign` | smallint |  | Kaydı oluşturan kullanıcının iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BanckAcct` | [`OACT`](01-finans.md#oact) | `BanckAcct` = `AcctCode` |
| `AllocAcct` | [`OACT`](01-finans.md#oact) | `AllocAcct` = `AcctCode` |
| `ComissAct` | [`OACT`](01-finans.md#oact) | `ComissAct` = `AcctCode` |
| `TransAbs` | [`OJDT`](01-finans.md#ojdt) | `TransAbs` = `TransId` |
| `Project` | [`OPRJ`](01-finans.md#oprj) | `Project` = `PrjCode` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |
| `UserSign` | [`OUSR`](17-yonetim.md#ousr) | `UserSign` = `USERID` |

## DPS1

Yatırma belgesindeki çekler

**Birincil anahtar:** `DepositId`, `CheckKey` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DepositId` | int |  | Yatırma belgesinin iç numarası |
| `CheckKey` | int |  | Çekin iç numarası |
| `DepCancel` | char | 1 | Yatırma iptal edildi mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DepositId` | [`ODPS`](#odps) | `DepositId` = `DeposId` |
| `CheckKey` | [`OCHH`](#ochh) | `CheckKey` = `CheckKey` |

## ODPT

Vadeli çek yatırma işlemleri

**Birincil anahtar:** `DeposId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `DeposId` | int |  | Belgenin iç numarası |
| `DeposDate` | datetime |  | Yatırma tarihi |
| `BanckAcct` | nvarchar | 15 | Banka hesabı |
| `LocTotal` | numeric | 19,6 | Toplam (yerel para birimi) |
| `FcTotal` | numeric | 19,6 | Toplam (döviz) |
| `Memo` | nvarchar | 250 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BanckAcct` | [`OACT`](01-finans.md#oact) | `BanckAcct` = `AcctCode` |

## OBNK

Banka ekstresi satırları

**Birincil anahtar:** `AcctCode`, `Sequence`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Ekstrenin iç numarası |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Sequence` | int |  | Satır sırası |
| `AcctName` | nvarchar | 100 | Hesap adı |
| `DueDate` | datetime |  | İşlem tarihi |
| `Ref` | nvarchar | 27 | Referans |
| `Memo` | nvarchar | 254 | Açıklama |
| `Memo2` | nvarchar | 254 | Ek açıklama |
| `DebAmount` | numeric | 19,6 | Borç (yerel para birimi) |
| `CredAmnt` | numeric | 19,6 | Alacak (yerel para birimi) |
| `DebAmntCur` | nvarchar | 3 | Borç (döviz) |
| `CredAmntCu` | nvarchar | 3 | Alacak (döviz) |
| `balance` | numeric | 19,6 | Bakiye |
| `BankMatch` | int |  | Mutabakat numarası |
| `ExternCode` | nvarchar | 30 | Banka işlem kodu |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `StatemNo` | int |  | Ekstre numarası |
| `PaymCreat` | char | 1 | Ödeme belgesi oluşturuldu mu (Y: Evet, N: Hayır) |
| `LineStatus` | char | 1 | Satır durumu |
| `BSLineDate` | datetime |  | Ekstredeki kayıt tarihi |
| `BSValuDate` | datetime |  | Valör tarihi |
| `BPIBAN` | nvarchar | 50 | Muhatabın IBAN'ı |
| `JDTID` | int |  | Muhasebe fişinin iç numarası |
| `PmntID` | int |  | Ödeme belgesinin iç numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | `IdNumber` = `IdNumber` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `JDTID` | [`OJDT`](01-finans.md#ojdt) | `JDTID` = `TransId` |

## OBNH

Banka ekstresi başlıkları

**Birincil anahtar:** `IdNumber` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Ekstrenin iç numarası |
| `ActKey` | int |  | Şirketin banka hesabının iç numarası |
| `BSFileNum` | nvarchar | 50 | Ekstre numarası |
| `BSDate` | datetime |  | Ekstre tarihi |
| `Status` | char | 1 | Ekstre durumu |
| `Currency` | nvarchar | 3 | Para birimi |
| `StrtBlncL` | numeric | 19,6 | Açılış bakiyesi (yerel para birimi) |
| `EndBlncL` | numeric | 19,6 | Kapanış bakiyesi (yerel para birimi) |
| `StrtBlncF` | numeric | 19,6 | Açılış bakiyesi (döviz) |
| `EndBlncF` | numeric | 19,6 | Kapanış bakiyesi (döviz) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ActKey` | [`DSC1`](#dsc1) | `ActKey` = `AbsEntry` |

## BNK1

Ekstre satırının eşleştiği belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Ekstrenin iç numarası |
| `BSLine` | int |  | Ekstre satırının sırası |
| `ListLineID` | smallint |  | Eşleşme satırı |
| `DocID` | nvarchar | 27 | Eşleşen belgenin iç numarası |
| `AmntLC` | numeric | 19,6 | Tutar (yerel para birimi) |
| `AmnFC` | numeric | 19,6 | Tutar (döviz) |
| `IsDebit` | char | 1 | Yönü borç mu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdNumber` | [`OBNH`](#obnh) | `IdNumber` = `IdNumber` |

## ODSC

Banka tanımları

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `BankName` | nvarchar | 250 | Banka adı |
| `CountryCod` | nvarchar | 3 | Bankanın ülkesi |
| `SwiftNum` | nvarchar | 50 | SWIFT kodu |
| `DfltAcct` | nvarchar | 50 | Varsayılan banka hesabı |
| `DfltBranch` | nvarchar | 50 | Varsayılan şube |
| `DfltActKey` | int |  | Varsayılan hesabın iç numarası |
| `NextChckNo` | int |  | Sonraki çek numarası |
| `IBAN` | nvarchar | 50 | Varsayılan hesabın IBAN'ı |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CountryCod` | [`OCRY`](02-is-ortaklari.md#ocry) | `CountryCod` = `Code` |
| `DfltActKey` | [`DSC1`](#dsc1) | `DfltActKey` = `AbsEntry` |

## DSC1

Şirketin banka hesapları

> Banka hesabının muhasebe hesabı `GLAccount` alanındadır. Banka bakiyesi bu hesabın `JDT1` satırlarından gelir.

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `BankCode` | nvarchar | 30 | Banka kodu |
| `Country` | nvarchar | 3 | Bankanın ülkesi |
| `Account` | nvarchar | 50 | Banka hesap numarası |
| `AcctName` | nvarchar | 250 | Hesap adı |
| `Branch` | nvarchar | 50 | Banka şubesi kodu |
| `BranchName` | nvarchar | 50 | Banka şubesi adı |
| `GLAccount` | nvarchar | 15 | Bağlı ana hesap |
| `GLIntriAct` | nvarchar | 15 | Ara (geçici) ana hesap |
| `IBAN` | nvarchar | 50 | IBAN |
| `SwiftNum` | nvarchar | 50 | SWIFT kodu |
| `NextCheck` | int |  | Sonraki çek numarası |
| `MaxChkLine` | smallint |  | Çekteki en fazla satır sayısı |
| `BankCollec` | nvarchar | 15 | Tahsil hesabı |
| `BankDiscou` | nvarchar | 15 | İskonto hesabı |
| `DscntLimit` | numeric | 19,6 | İskonto limiti |
| `City` | nvarchar | 100 | Şehir |
| `Street` | nvarchar | 100 | Sokak, cadde |
| `LockChk` | char | 1 | Çek yazdırma kilitli mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |
| `GLAccount` | [`OACT`](01-finans.md#oact) | `GLAccount` = `AcctCode` |

## OCRC

Kredi kartı türleri

**Birincil anahtar:** `CreditCard`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CreditCard` | smallint |  | Kart türü numarası |
| `CardName` | nvarchar | 30 | Kart türü adı |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Phone` | nvarchar | 20 | Telefon |
| `CompanyId` | nvarchar | 20 | Şirket kimliği |
| `Country` | nvarchar | 3 | Ülke kodu |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |
| `Country` | [`OCRY`](02-is-ortaklari.md#ocry) | `Country` = `Code` |

## OCRP

Kredi kartı ödeme yöntemleri

**Birincil anahtar:** `CrTypeCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `CrTypeCode` | smallint |  | Yöntem numarası |
| `CrTypeName` | nvarchar | 30 | Yöntem adı |
| `CreditCard` | smallint |  | Kart türü numarası |
| `DueTerms` | nvarchar | 8 | Vade koşulu |
| `MinCredit` | numeric | 19,6 | En düşük kredi tutarı |
| `MinToPay` | numeric | 19,6 | En düşük ödeme tutarı |
| `MaxValid` | numeric | 19,6 | Onaysız en yüksek tutar |
| `InstalMent` | char | 1 | Taksit yapılabilir mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |

## OCRH

Kredi kartı slipleri

**Birincil anahtar:** `AbsId`, `Instance`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Slipin iç numarası |
| `Instance` | smallint |  | Örnek numarası |
| `CreditCard` | smallint |  | Kart türü numarası |
| `VoucherNum` | nvarchar | 27 | Slip numarası |
| `PayDate` | datetime |  | Ödeme tarihi |
| `NumOfPmnts` | smallint |  | Taksit sayısı |
| `FirstSum` | numeric | 19,6 | İlk taksit tutarı |
| `AddPmntSum` | numeric | 19,6 | Diğer taksitlerin tutarı |
| `CreditSum` | numeric | 19,6 | Toplam tutar |
| `CreditCurr` | nvarchar | 3 | Para birimi |
| `Deposited` | char | 1 | Bankaya aktarıldı mı |
| `DeposDate` | datetime |  | Aktarma tarihi |
| `RctAbs` | int |  | Tahsilatın iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CreditCard` | [`OCRC`](#ocrc) | `CreditCard` = `CreditCard` |
| `RctAbs` | [`ORCT`](#orct) | `RctAbs` = `DocEntry` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |

## OCRV

Kredi kartı sliplerinin taksitleri

**Birincil anahtar:** `AbsId`, `PayId`, `Instance`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Slipin iç numarası |
| `PayId` | int |  | Taksit sırası |
| `Instance` | smallint |  | Örnek numarası |
| `CreditCard` | smallint |  | Kart türü numarası |
| `VoucherNum` | nvarchar | 27 | Slip numarası |
| `PayDate` | datetime |  | Taksit tarihi |
| `PayAmount` | numeric | 19,6 | Taksit tutarı |
| `CreditCurr` | nvarchar | 3 | Para birimi |
| `Deposited` | char | 1 | Bankaya aktarıldı mı |
| `DepNum` | int |  | Yatırma belgesinin iç numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `AcctCode` | nvarchar | 15 | Ana hesap kodu |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsId` | [`OCRH`](#ocrh) | `AbsId` = `AbsId` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `AcctCode` | [`OACT`](01-finans.md#oact) | `AcctCode` = `AcctCode` |

## OCDT

Kredi kartı ödeme vadeleri

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Vade kodu |
| `Name` | nvarchar | 30 | Vade adı |
| `After_Days` | smallint |  | Eklenen gün |
| `After_Mnth` | smallint |  | Eklenen ay |

## OPYM

Ödeme yöntemleri (toplu ödeme için)

**Birincil anahtar:** `PayMethCod`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PayMethCod` | nvarchar | 15 | Ödeme yöntemi kodu |
| `Descript` | nvarchar | 100 | Açıklama |
| `Type` | char | 1 | Yönü (I: Gelen, O: Giden) * |
| `BankTransf` | char | 1 | Ödeme aracı (çek, havale, senet) |
| `Active` | char | 1 | Etkin mi (Y: Evet, N: Hayır) |
| `MinAmount` | numeric | 19,6 | En düşük tutar |
| `MaxAmount` | numeric | 19,6 | En yüksek tutar |
| `BnkDflt` | nvarchar | 30 | Varsayılan banka kodu |
| `BankCountr` | nvarchar | 3 | Bankanın ülkesi |
| `DflAccount` | nvarchar | 50 | Varsayılan banka hesabı |
| `GLAccount` | nvarchar | 15 | Ana hesap |
| `Format` | nvarchar | 11 | Banka dosyası biçimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `GLAccount` | [`OACT`](01-finans.md#oact) | `GLAccount` = `AcctCode` |

## PYM1

Ödeme yönteminin para birimi kısıtları

**Birincil anahtar:** `PymCode`, `CurrCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `PymCode` | nvarchar | 15 | Ödeme yöntemi kodu |
| `CurrCode` | nvarchar | 3 | Para birimi kodu |
| `CurrName` | nvarchar | 20 | Para birimi adı |
| `Choose` | char | 1 | Seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `CurrCode` | [`OCRN`](01-finans.md#ocrn) | `CurrCode` = `CurrCode` |

## OPYD

Ödeme koşusu varsayılanları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Kod |
| `Name` | nvarchar | 50 | Ad |
| `TolerDays` | smallint |  | Tolerans günü |
| `MinCashDis` | numeric | 19,6 | En düşük vade indirimi (%) |
| `UseMinPay` | char | 1 | En düşük tutar kullanılsın mı |
| `MinPayAR` | numeric | 19,6 | En düşük tahsilat tutarı |
| `MinPayAP` | numeric | 19,6 | En düşük ödeme tutarı |

## OPWZ

Ödeme sihirbazı çalıştırmaları

**Birincil anahtar:** `IdNumber`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdNumber` | int |  | Çalıştırma numarası |
| `WizardName` | nvarchar | 100 | Çalıştırma adı |
| `PmntDate` | datetime |  | Ödeme tarihi |
| `NextDate` | datetime |  | Sonraki ödeme tarihi |
| `OutgoType` | char | 1 | Giden ödemeler dahil mi |
| `IncomType` | char | 1 | Gelen ödemeler dahil mi |
| `CheckPmntM` | char | 1 | Çek yöntemi seçili mi |
| `BnkTrnsPmM` | char | 1 | Havale yöntemi seçili mi |
| `Status` | char | 1 | Durum |
| `Canceled` | char | 1 | İptal edildi mi (Y: Evet, N: Hayır) |
| `TotalOut` | numeric | 19,6 | Ödeme toplamı |
| `TotalIn` | numeric | 19,6 | Tahsilat toplamı |
| `SeriesOut` | int |  | Ödeme serisi |
| `SeriesIn` | int |  | Tahsilat serisi |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## PWZ1

Ödeme sihirbazında seçilen muhataplar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Çalıştırma numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `CardType` | char | 1 | Muhatap türü (C: Müşteri, S: Satıcı) |
| `Checked` | char | 1 | Seçili mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## PWZ3

Ödeme sihirbazının önerdiği belgeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Çalıştırma numarası |
| `Line_ID` | int |  | Satır numarası |
| `PymNum` | int |  | Ödeme numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `PymMeth` | nvarchar | 15 | Ödeme yöntemi |
| `GLAccCode` | nvarchar | 15 | Ana hesap |
| `InvKey` | int |  | Belgenin iç numarası |
| `DocNum` | int |  | Belge numarası |
| `ObjType` | nvarchar | 20 | Belgenin nesne türü |
| `PostDate` | datetime |  | Kayıt tarihi |
| `TotalLoc` | numeric | 19,6 | Belge toplamı (yerel para birimi) |
| `DueBal` | numeric | 19,6 | Kalan tutar (yerel para birimi) |
| `DueBalFC` | numeric | 19,6 | Kalan tutar (döviz) |
| `PayAmount` | numeric | 19,6 | Ödenecek tutar (yerel para birimi) |
| `PayAmntFC` | numeric | 19,6 | Ödenecek tutar (döviz) |
| `DiscSum` | numeric | 19,6 | Vade indirimi tutarı |
| `InstId` | smallint |  | Taksit numarası |
| `Checked` | char | 1 | Seçili mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `PymMeth` | [`OPYM`](#opym) | `PymMeth` = `PayMethCod` |

## PWZ4

Ödeme sihirbazının oluşturduğu ödemeler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `IdEntry` | int |  | Çalıştırma numarası |
| `PymNum` | int |  | Ödeme numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CardName` | nvarchar | 100 | Muhatap adı |
| `PymMeth` | nvarchar | 15 | Ödeme yöntemi |
| `GLAccCode` | nvarchar | 15 | Ana hesap |
| `PymAmount` | numeric | 19,6 | Ödeme tutarı |
| `PymAmntFC` | numeric | 19,6 | Ödeme tutarı (döviz) |
| `RctId` | int |  | Oluşan ödeme veya tahsilatın iç numarası |
| `DocCurr` | nvarchar | 3 | Para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IdEntry` | [`OPWZ`](#opwz) | `IdEntry` = `IdNumber` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## OPEX

Ödeme dosyasına aktarılan ödemeler

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `PayRunDate` | datetime |  | Ödeme çalıştırma tarihi |
| `PaymWizCod` | int |  | Ödeme sihirbazı numarası |
| `VendorNum` | nvarchar | 15 | Satıcı kodu |
| `CustNum` | nvarchar | 15 | Müşteri kodu |
| `PayeeName` | nvarchar | 100 | Alacaklının adı |
| `PaymMethod` | nvarchar | 15 | Ödeme yöntemi |
| `PaymDocNum` | int |  | Ödeme belgesi numarası |
| `PayBnkCode` | nvarchar | 30 | Alıcı bankanın kodu |
| `PayBnkIBAN` | nvarchar | 50 | Alıcının IBAN'ı |
| `PymBnkCode` | nvarchar | 30 | Ödeyen bankanın kodu |
| `PymBnkIBAN` | nvarchar | 50 | Ödeyen hesabın IBAN'ı |
| `PymDocAmnt` | numeric | 19,6 | Ödeme tutarı |
| `PymDocCurr` | nvarchar | 3 | Ödeme para birimi |
| `Status` | char | 1 | Durum |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `PaymWizCod` | [`OPWZ`](#opwz) | `PaymWizCod` = `IdNumber` |

## OBTC

Banka işlem kodları (iç kodlar)

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `InOpCode` | nvarchar | 15 | İç işlem kodu |
| `Descript` | nvarchar | 40 | Açıklama |
| `PstMethod` | char | 1 | Kayıt yöntemi |
| `ActFee` | nvarchar | 15 | Masraf hesabı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ActFee` | [`OACT`](01-finans.md#oact) | `ActFee` = `AcctCode` |
