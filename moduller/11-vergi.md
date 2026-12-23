# Vergi, Stopaj ve İhtar Modülü

[← Ana sayfa](../README.md) · 30 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`OVTG`](#ovtg) | KDV grupları (vergi grupları) | 22 |
| [`VTG1`](#vtg1) | KDV gruplarının tarihe göre oranları | 6 |
| [`OWHT`](#owht) | Stopaj kodları | 15 |
| [`WHT1`](#wht1) | Stopaj kodlarının tarihe göre oranları | 4 |
| [`OSTC`](#ostc) | Vergi kodları (vergi kodlu yerelleştirmeler) | 8 |
| [`STC1`](#stc1) | Vergi kodunu oluşturan vergi bileşenleri | 6 |
| [`OSTA`](#osta) | Vergi bileşenleri (vergi daireleri) | 12 |
| [`OSTT`](#ostt) | Vergi bileşeni türleri | 5 |
| [`OTAX`](#otax) | Vergi hareketi başlığı: hangi belgeden geldiği | 4 |
| [`TAX1`](#tax1) | Vergi hareketi satırları: matrah ve vergi | 19 |
| [`OWTX`](#owtx) | Stopaj hareketi başlığı: hangi belgeden geldiği | 4 |
| [`WTX1`](#wtx1) | Stopaj hareketi satırları: matrah ve stopaj | 14 |
| [`ODWZ`](#odwz) | İhtar sihirbazı çalıştırmaları: gecikmiş alacak mektupları | 13 |
| [`DWZ1`](#dwz1) | İhtar sihirbazında seçilen muhataplar | 5 |
| [`DWZ3`](#dwz3) | İhtar sihirbazının önerdiği faiz ve ücretler | 12 |
| [`ORIT`](#orit) | İhtar faiz oranları | 5 |
| [`OWTD`](#owtd) | Stopaj tanımları (tarihli oran yapısı) | 12 |
| [`WTD1`](#wtd1) | Stopaj tanımının tarihe göre oranları | 4 |
| [`OVTR`](#ovtr) | Kaydedilmiş vergi raporları | 15 |
| [`VTR1`](#vtr1) | Vergi raporuna giren belgeler | 6 |
| [`VTR2`](#vtr2) | Vergi raporunun belge türü süzgeci | 5 |
| [`VTR3`](#vtr3) | Vergi raporunun seri süzgeci | 3 |
| [`OBOS`](#obos) | Beyanname kutusu setleri | 6 |
| [`OBOX`](#obox) | Beyanname kutusu tanımları | 11 |
| [`BOX1`](#box1) | Beyanname kutusuna giren KDV grupları ve kutular | 7 |
| [`BOX2`](#box2) | Beyanname kutusuna giren ana hesaplar | 5 |
| [`DUT1`](#dut1) | İhtar koşulunun seviyeleri: gün, ücret ve faiz | 8 |
| [`DWZ2`](#dwz2) | İhtar sihirbazının seçtiği faturalar ve faiz hesabı | 15 |
| [`DWZ5`](#dwz5) | İhtar sihirbazında seçilen şubeler | 2 |
| [`RIT1`](#rit1) | İhtar faizinin gün dilimleri | 6 |

## OVTG

KDV grupları (vergi grupları)

> Oranın tarihe göre geçmişi `VTG1` tablosundadır. Belge satırındaki `VatPrcnt`, kayıt anındaki oranı tutar.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | KDV grubu kodu |
| `Name` | nvarchar | 50 | KDV grubu adı |
| `Category` | char | 1 | Yönü (O: Hesaplanan, I: İndirilecek) |
| `Rate` | numeric | 19,6 | Güncel oran (%) |
| `EffecDate` | datetime |  | Oranın geçerlilik başlangıcı |
| `Account` | nvarchar | 15 | Vergi hesabı |
| `DeferrAcc` | nvarchar | 15 | Ertelenmiş vergi hesabı |
| `NonDedct` | numeric | 19,6 | İndirilemeyen kısmın oranı (%) |
| `NonDedAcc` | nvarchar | 15 | İndirilemeyen vergi hesabı |
| `AcqstnRvrs` | char | 1 | AB içi alım veya ters yükleme mi |
| `AcqsTax` | nvarchar | 15 | AB içi alım vergi hesabı |
| `DpmTaxOAcc` | nvarchar | 15 | Avans vergisi mahsup hesabı |
| `IsEC` | char | 1 | AB işlemi mi (Y: Evet, N: Hayır) |
| `CalcMethod` | char | 1 | Hesaplama yöntemi |
| `TaxType` | char | 1 | Vergi türü (KDV veya damga vergisi) |
| `FixedAmnt` | numeric | 19,6 | Sabit tutar |
| `ReportCode` | nvarchar | 100 | Grup açıklaması |
| `ExtCode` | nvarchar | 10 | Dış kod |
| `SplitPaymt` | char | 1 | Vergi ayrı mı ödeniyor |
| `Inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |
| `DeferrAcc` | [`OACT`](01-finans.md#oact) | `DeferrAcc` = `AcctCode` |
| `NonDedAcc` | [`OACT`](01-finans.md#oact) | `NonDedAcc` = `AcctCode` |

## VTG1

KDV gruplarının tarihe göre oranları

**Birincil anahtar:** `Code`, `EffecDate` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | KDV grubu kodu |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Rate` | numeric | 19,6 | Oran (%) |
| `TaxType` | char | 1 | Vergi türü (KDV veya damga vergisi) |
| `MinAmount` | numeric | 19,6 | En düşük damga vergisi tutarı |
| `FixedAmout` | numeric | 19,6 | Sabit damga vergisi tutarı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`OVTG`](#ovtg) | `Code` = `Code` |

## OWHT

Stopaj kodları

**Birincil anahtar:** `WTCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `WTName` | nvarchar | 50 | Stopaj adı |
| `Rate` | numeric | 19,6 | Güncel oran (%) |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Category` | char | 1 | Uygulanma zamanı (I: Fatura, P: Ödeme) |
| `BaseType` | char | 1 | Matrah türü (N: Net, V: KDV, G: Brüt, U: Ölçü birimi) |
| `PrctBsAmnt` | numeric | 19,6 | Matrahın vergiye giren yüzdesi |
| `OffclCode` | nvarchar | 15 | Resmî kod |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `MinTaxAmt` | numeric | 19,6 | En düşük matrah |
| `Type` | char | 1 | Stopaj türü (V: KDV stopajı, I: Gelir vergisi stopajı) |
| `RoundType` | char | 1 | Yuvarlama türü |
| `WTCurrency` | nvarchar | 3 | Para birimi |
| `Inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## WHT1

Stopaj kodlarının tarihe göre oranları

**Birincil anahtar:** `WTCode`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `LineNum` | int |  | Satır numarası |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Rate` | numeric | 19,6 | Oran (%) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WTCode` | [`OWHT`](#owht) | `WTCode` = `WTCode` |

## OSTC

Vergi kodları (vergi kodlu yerelleştirmeler)

> KDV grubu (`OVTG`) kullanan yerelleştirmelerde boştur. Sizde hangisinin kullanıldığını belge satırındaki dolu alandan anlayın: `VatGroup` veya `TaxCode`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Vergi kodu |
| `Name` | nvarchar | 100 | Vergi kodu adı |
| `Rate` | numeric | 19,6 | Toplam oran (%) |
| `Freight` | char | 1 | Ek masrafa uygulansın mı |
| `ValidForAR` | char | 1 | Satışta geçerli mi (Y: Evet, N: Hayır) |
| `ValidForAP` | char | 1 | Satın almada geçerli mi (Y: Evet, N: Hayır) |
| `Lock` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

## STC1

Vergi kodunu oluşturan vergi bileşenleri

**Birincil anahtar:** `STCCode`, `Line_ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `STCCode` | nvarchar | 8 | Vergi kodu |
| `Line_ID` | int |  | Satır numarası |
| `STACode` | nvarchar | 8 | Vergi bileşeni kodu |
| `STAType` | int |  | Vergi bileşeni türü |
| `EfctivRate` | numeric | 19,6 | Uygulanan oran (%) |
| `FmlId` | int |  | Vergi formülü numarası |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `STCCode` | [`OSTC`](#ostc) | `STCCode` = `Code` |
| `STACode` | [`OSTA`](#osta) | `STACode` = `Code` |

## OSTA

Vergi bileşenleri (vergi daireleri)

**Birincil anahtar:** `Code`, `Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 8 | Vergi bileşeni kodu |
| `Type` | int |  | Vergi bileşeni türü |
| `Name` | nvarchar | 100 | Ad |
| `Rate` | numeric | 19,6 | Oran (%) |
| `EfctDate` | datetime |  | Geçerlilik başlangıcı |
| `SalesTax` | nvarchar | 15 | Satış vergisi hesabı |
| `PurchTax` | nvarchar | 15 | Satın alma vergisi hesabı |
| `UseTax` | nvarchar | 15 | Kullanım vergisi hesabı |
| `deferrAcct` | nvarchar | 15 | Ertelenmiş vergi hesabı |
| `NonDdctPrc` | numeric | 19,6 | İndirilemeyen oran (%) |
| `NonDdctAct` | nvarchar | 15 | İndirilemeyen vergi hesabı |
| `TaxInPrice` | char | 1 | Fiyata dahil mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Type` | [`OSTT`](#ostt) | `Type` = `AbsId` |
| `SalesTax` | [`OACT`](01-finans.md#oact) | `SalesTax` = `AcctCode` |
| `PurchTax` | [`OACT`](01-finans.md#oact) | `PurchTax` = `AcctCode` |

## OSTT

Vergi bileşeni türleri

**Birincil anahtar:** `AbsId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsId` | int |  | Tür numarası |
| `Name` | nvarchar | 40 | Tür adı |
| `IsVat` | char | 1 | KDV mi |
| `Locked` | char | 1 | Kilitli mi (Y: Evet, N: Hayır) |
| `UpdateDate` | datetime |  | Son değişiklik tarihi |

## OTAX

Vergi hareketi başlığı: hangi belgeden geldiği

> KDV beyanı gibi vergi raporları için kaynaktır. Belgeyi `SrcObjType` ve `SrcObjAbs` ile bulun.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `SrcObjType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `SrcObjAbs` | int |  | Kaynak belgenin iç numarası |
| `Cancelled` | char | 1 | İptal edildi mi |

## TAX1

Vergi hareketi satırları: matrah ve vergi

**Birincil anahtar:** `AbsEntry`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LineSeq` | int |  | Satır sırası |
| `SrcLineNum` | int |  | Kaynak belgenin satır numarası |
| `TaxCode` | nvarchar | 8 | KDV grubu veya vergi kodu |
| `StaCode` | nvarchar | 8 | Vergi bileşeni kodu |
| `VatPercent` | numeric | 19,6 | Vergi oranı (%) |
| `NdPercent` | numeric | 19,6 | İndirilemeyen oran (%) |
| `BaseSum` | numeric | 19,6 | Matrah (yerel para birimi) |
| `BaseSumFc` | numeric | 19,6 | Matrah (döviz) |
| `BaseSumSc` | numeric | 19,6 | Matrah (sistem para birimi) |
| `VatSum` | numeric | 19,6 | Vergi tutarı (yerel para birimi) |
| `VatSumFc` | numeric | 19,6 | Vergi tutarı (döviz) |
| `VatSumSc` | numeric | 19,6 | Vergi tutarı (sistem para birimi) |
| `DeductSum` | numeric | 19,6 | İndirilebilen vergi |
| `TaxAcct` | nvarchar | 15 | Vergi hesabı |
| `CrditDebit` | char | 1 | Borç mu, alacak mı |
| `PostingTyp` | char | 1 | Satış mı, satın alma mı |
| `Isdeferred` | char | 1 | Ertelenmiş vergi mi |
| `ValueDate` | datetime |  | Vergi tarihi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OTAX`](#otax) | `AbsEntry` = `AbsEntry` |
| `TaxAcct` | [`OACT`](01-finans.md#oact) | `TaxAcct` = `AcctCode` |

## OWTX

Stopaj hareketi başlığı: hangi belgeden geldiği

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `SrcObjType` | nvarchar | 20 | Kaynak belgenin nesne türü |
| `SrcObjAbs` | int |  | Kaynak belgenin iç numarası |
| `Cancelled` | char | 1 | İptal edildi mi |

## WTX1

Stopaj hareketi satırları: matrah ve stopaj

**Birincil anahtar:** `AbsEntry`, `LineSeq` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LineSeq` | int |  | Satır sırası |
| `SrcLineNum` | int |  | Kaynak belgenin satır numarası |
| `WTaxAbsId` | nvarchar | 8 | Stopaj kodunun numarası |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `Rate` | numeric | 19,6 | Stopaj oranı (%) |
| `BaseNetSum` | numeric | 19,6 | Net matrah |
| `BaseVatSum` | numeric | 19,6 | KDV matrahı |
| `TxblSum` | numeric | 19,6 | Stopaja giren matrah |
| `WTaxSum` | numeric | 19,6 | Stopaj tutarı (yerel para birimi) |
| `WTaxSumFc` | numeric | 19,6 | Stopaj tutarı (döviz) |
| `ApplSum` | numeric | 19,6 | Uygulanan tutar |
| `Category` | char | 1 | Uygulanma zamanı (I: Fatura, P: Ödeme) |
| `PostingTyp` | char | 1 | Satış mı, satın alma mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OWTX`](#owtx) | `AbsEntry` = `AbsEntry` |
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## ODWZ

İhtar sihirbazı çalıştırmaları: gecikmiş alacak mektupları

> İhtar koşulları `ODUT`, mektup metinleri `ODUN` tablosundadır.

**Birincil anahtar:** `WizardId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WizardId` | int |  | Çalıştırma numarası |
| `WizardName` | nvarchar | 100 | Çalıştırma adı |
| `CreateDate` | datetime |  | Oluşturulma tarihi |
| `Status` | char | 1 | Sihirbazın durumu |
| `ToPayDate` | datetime |  | Son ödeme tarihi |
| `DunLevel` | nvarchar | 3 | İhtar seviyesi |
| `DunTerm` | nvarchar | 25 | İhtar koşulu |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `FrmDueDate` | datetime |  | Vade başlangıcı süzgeci |
| `ToDueDate` | datetime |  | Vade bitişi süzgeci |
| `ManualJEs` | char | 1 | Elle girilen fişler dahil mi |
| `Remarks` | nvarchar | 254 | Açıklama |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `DunTerm` | [`ODUT`](02-is-ortaklari.md#odut) | `DunTerm` = `TermCode` |

## DWZ1

İhtar sihirbazında seçilen muhataplar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WizardId` | int |  | Çalıştırma numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `CheckedBP` | char | 1 | Muhatap seçili mi |
| `DunAddr` | nvarchar | 254 | İhtar adresi |
| `Email` | nvarchar | 100 | E-posta |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | `WizardId` = `WizardId` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |

## DWZ3

İhtar sihirbazının önerdiği faiz ve ücretler

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WizardId` | int |  | Çalıştırma numarası |
| `LetterNum` | int |  | Mektup numarası |
| `CardCode` | nvarchar | 15 | Muhatap kodu |
| `IntrAmt` | numeric | 19,6 | Faiz tutarı (yerel para birimi) |
| `IntrAmtFC` | numeric | 19,6 | Faiz tutarı (döviz) |
| `FeeAmt` | numeric | 19,6 | Ücret tutarı (yerel para birimi) |
| `FeeAmtFC` | numeric | 19,6 | Ücret tutarı (döviz) |
| `VatPrcnt` | numeric | 19,6 | KDV oranı (%) |
| `DocAbs` | int |  | Oluşan belgenin iç numarası |
| `DocNum` | int |  | Oluşan belgenin numarası |
| `DocCur` | nvarchar | 3 | Belge para birimi |
| `Executed` | char | 1 | Çalıştırıldı mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | `WizardId` = `WizardId` |
| `CardCode` | [`OCRD`](02-is-ortaklari.md#ocrd) | `CardCode` = `CardCode` |
| `DocCur` | [`OCRN`](01-finans.md#ocrn) | `DocCur` = `CurrCode` |

## ORIT

İhtar faiz oranları

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Faiz kodu |
| `Name` | nvarchar | 50 | Faiz adı |
| `IncPartPay` | char | 1 | Kısmen ödenen faturalar dahil mi |
| `DayInMonth` | int |  | Aydaki gün sayısı |
| `OrigRate` | char | 1 | Belge kuru mu kullanılsın |

## OWTD

Stopaj tanımları (tarihli oran yapısı)

> Bazı yerelleştirmelerde `OWHT` yerine kullanılır.

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `WTCode` | nvarchar | 4 | Stopaj kodu |
| `WTName` | nvarchar | 50 | Stopaj adı |
| `Rate` | numeric | 19,6 | Oran (%) |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Category` | char | 1 | Uygulanma zamanı (I: Fatura, P: Ödeme) |
| `BaseType` | char | 1 | Matrah türü (N: Net, V: KDV, G: Brüt) |
| `BaseMin` | numeric | 19,6 | En düşük matrah |
| `PrctBsAmnt` | numeric | 19,6 | Matrahın vergiye giren yüzdesi |
| `OffclCode` | nvarchar | 15 | Resmî kod |
| `Account` | nvarchar | 15 | Stopaj hesabı |
| `Inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WTCode` | [`OWHT`](#owht) | `WTCode` = `WTCode` |
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## WTD1

Stopaj tanımının tarihe göre oranları

**Birincil anahtar:** `AbsEntry`, `LineNum`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `LineNum` | int |  | Satır numarası |
| `DateFrom` | datetime |  | Geçerlilik başlangıcı |
| `Rate` | numeric | 19,6 | Oran (%) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OWTD`](#owtd) | `AbsEntry` = `AbsEntry` |

## OVTR

Kaydedilmiş vergi raporları

> Kesinleşen vergi raporuna giren belgeler sonraki rapora yeniden girmez.

**Birincil anahtar:** `AbsEntry`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `ReportName` | nvarchar | 50 | Rapor adı |
| `FromDate` | datetime |  | Başlangıç tarihi |
| `ToDate` | datetime |  | Bitiş tarihi |
| `Period` | char | 1 | Dönem türü (ay, çeyrek veya yıl) |
| `Quarter` | int |  | Çeyrek |
| `Year` | int |  | Yıl |
| `Declration` | char | 1 | Beyan türü |
| `DocType` | char | 1 | Satış mı, satın alma mı |
| `CustomerIn` | char | 1 | Müşteriler dahil mi |
| `VendorIn` | char | 1 | Satıcılar dahil mi |
| `AccountIn` | char | 1 | Ana hesaplar dahil mi |
| `CreditMemo` | char | 1 | Alacak dekontları dahil mi |
| `RoundSum` | char | 1 | Tutarlar yuvarlansın mı |
| `RptLayout` | char | 1 | Rapor tasarımı |

## VTR1

Vergi raporuna giren belgeler

**Birincil anahtar:** `AbsEntry`, `ObjectType`, `ObjectCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Raporun iç numarası |
| `ObjectType` | char | 1 | Belgenin nesne türü |
| `ObjectCode` | nvarchar | 30 | Belgenin kodu |
| `Selected` | char | 1 | Seçili mi |
| `Amount` | numeric | 19,6 | Tutar |
| `DispOrder` | int |  | Sıra |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OVTR`](#ovtr) | `AbsEntry` = `AbsEntry` |

## VTR2

Vergi raporunun belge türü süzgeci

**Birincil anahtar:** `AbsEntry`, `ObjectCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Raporun iç numarası |
| `ObjectCode` | nvarchar | 15 | Belgenin nesne türü |
| `FromDocNo` | int |  | Belge numarası başlangıcı |
| `ToDocNo` | int |  | Belge numarası bitişi |
| `Selected` | char | 1 | Seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OVTR`](#ovtr) | `AbsEntry` = `AbsEntry` |

## VTR3

Vergi raporunun seri süzgeci

**Birincil anahtar:** `AbsEntry`, `ObjectCode`, `SeriesCode` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | Raporun iç numarası |
| `ObjectCode` | nvarchar | 15 | Belgenin nesne türü |
| `SeriesCode` | int |  | Numara serisi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `AbsEntry` | [`OVTR`](#ovtr) | `AbsEntry` = `AbsEntry` |
| `SeriesCode` | [`NNM1`](17-yonetim.md#nnm1) | `SeriesCode` = `Series` |

## OBOS

Beyanname kutusu setleri

**Birincil anahtar:** `AbsEntry` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `AbsEntry` | int |  | İç numara (kayıt anahtarı) |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `FileFmtCo` | int |  | Dosya biçimi kodu |
| `ReportType` | char | 1 | Rapor türü |
| `IsUsed` | char | 1 | Kullanıldı mı |
| `IsDeleted` | char | 1 | Silindi mi |

## OBOX

Beyanname kutusu tanımları

**Birincil anahtar:** `BoxCode`, `ReportType`, `BosCode`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BoxCode` | nvarchar | 30 | Kutu kodu |
| `BoxName` | nvarchar | 250 | Kutu adı |
| `BoxType` | char | 1 | Kutu türü |
| `ReportType` | char | 1 | Rapor türü |
| `BosCode` | int |  | Kutu seti kodu |
| `SummayFld` | char | 1 | Toplanan alan (matrah veya vergi) |
| `DbtCrdt` | char | 1 | Borç mu, alacak mı |
| `Formula` | nvarchar | 250 | Formül |
| `SortOrder` | int |  | Sıra |
| `EffecDate` | datetime |  | Geçerlilik başlangıcı |
| `Inactive` | char | 1 | Pasif mi (Y: Evet, N: Hayır) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BosCode` | [`OBOS`](#obos) | `BosCode` = `AbsEntry` |

## BOX1

Beyanname kutusuna giren KDV grupları ve kutular

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BoxCode` | nvarchar | 30 | Kutu kodu |
| `ReportType` | char | 1 | Rapor türü |
| `BosCode` | int |  | Kutu seti kodu |
| `SeqNum` | int |  | Sıra |
| `VATMember` | nvarchar | 8 | KDV grubu |
| `BoxMember` | nvarchar | 30 | Formüle giren kutu |
| `FormulSign` | char | 1 | Formüldeki işaret |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BosCode` | [`OBOS`](#obos) | `BosCode` = `AbsEntry` |
| `VATMember` | [`OVTG`](#ovtg) | `VATMember` = `Code` |

## BOX2

Beyanname kutusuna giren ana hesaplar

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `BoxCode` | nvarchar | 30 | Kutu kodu |
| `ReportType` | char | 1 | Rapor türü |
| `BosCode` | int |  | Kutu seti kodu |
| `SeqNum` | int |  | Sıra |
| `Account` | nvarchar | 15 | Ana hesap kodu |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `BosCode` | [`OBOS`](#obos) | `BosCode` = `AbsEntry` |
| `Account` | [`OACT`](01-finans.md#oact) | `Account` = `AcctCode` |

## DUT1

İhtar koşulunun seviyeleri: gün, ücret ve faiz

**Birincil anahtar:** `TermCode`, `LevelNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `TermCode` | nvarchar | 25 | İhtar koşulu kodu |
| `LevelNum` | int |  | Seviye numarası |
| `EffctAftr` | nvarchar | 3 | Kaç gün sonra geçerli olacağı |
| `LetterFrmt` | nvarchar | 8 | Mektup biçimi |
| `LetterFee` | numeric | 19,6 | Mektup ücreti |
| `FeeCurr` | nvarchar | 3 | Ücretin para birimi |
| `MinBalance` | numeric | 19,6 | En düşük bakiye |
| `CalcIntrst` | char | 1 | Faiz hesaplansın mı |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `TermCode` | [`ODUT`](02-is-ortaklari.md#odut) | `TermCode` = `TermCode` |

## DWZ2

İhtar sihirbazının seçtiği faturalar ve faiz hesabı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WizardId` | int |  | Çalıştırma numarası |
| `LetterNum` | int |  | Mektup numarası |
| `DocType` | int |  | Belgenin nesne türü |
| `DocAbs` | int |  | Belgenin iç numarası |
| `DocNum` | int |  | Belge numarası |
| `InstlmntID` | smallint |  | Taksit numarası |
| `DueDate` | datetime |  | Vade tarihi |
| `OpenSum` | numeric | 19,6 | Açık tutar |
| `OpenCurr` | nvarchar | 3 | Açık tutarın para birimi |
| `IntrstDays` | int |  | Faiz günü |
| `IntrstPC` | numeric | 19,6 | Faiz oranı (%) |
| `IntrstAmnt` | numeric | 19,6 | Faiz tutarı |
| `TotalFee` | numeric | 19,6 | Toplam ücret |
| `LetterLvl` | nvarchar | 3 | Mektubun ihtar seviyesi |
| `ChckLine` | char | 1 | Satır seçili mi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | `WizardId` = `WizardId` |

## DWZ5

İhtar sihirbazında seçilen şubeler

**Birincil anahtar:** `WizardId`, `BPLId` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `WizardId` | int |  | Çalıştırma numarası |
| `BPLId` | int |  | Şube numarası (çok şubeli kurulumda) |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WizardId` | [`ODWZ`](#odwz) | `WizardId` = `WizardId` |
| `BPLId` | [`OBPL`](17-yonetim.md#obpl) | `BPLId` = `BPLId` |

## RIT1

İhtar faizinin gün dilimleri

**Birincil anahtar:** `Code`, `LineNum` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `Code` | nvarchar | 20 | Faiz kodu |
| `LineNum` | int |  | Satır numarası |
| `Days` | smallint |  | Tolerans günü |
| `IntrstPrct` | numeric | 19,6 | Faiz oranı (%) |
| `FixedSum` | numeric | 19,6 | Sabit faiz tutarı |
| `FixSumCurr` | nvarchar | 3 | Sabit tutarın para birimi |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`ORIT`](#orit) | `Code` = `Code` |
