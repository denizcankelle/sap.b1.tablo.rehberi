# Türkiye'ye Özel Bilgiler

[← Ana sayfa](../README.md)

Bu sayfada yalnızca açık kaynaklarda doğrulanabilen bilgiler var. Doğrulanamayanlar en altta ayrıca yazıldı.

## Türkiye yerelleştirmesi

- SAP Business One'ın Türkiye yerelleştirmesi vardır ve hazır hesap planı şablonu `CATR` adını taşır. Bölümlü hesap kodu isteniyorsa hazır plan yerine kendi hesap planınızı tanımlamanız gerekir ([SAP bilgi notu 3729497](https://userapps.support.sap.com/sap/support/knowledge/en/3729497)).
- Şirketinizin hangi ülke yerelleştirmesiyle açıldığı [`CINF`](../moduller/17-yonetim.md#cinf) tablosunun `LawsSet` alanındadır:

```sql
SELECT CompnyName, LawsSet FROM CINF
```

```sql
SELECT "CompnyName", "LawsSet" FROM "SEMA"."CINF"
```

Ülke yerelleştirmesi şirket kurulurken seçilir. Rehberdeki bazı alanlar başka ülkeler içindir ve Türkiye'de boş kalabilir.

## e-Fatura, e-Arşiv ve e-İrsaliye

Türkiye'de bu işler çoğunlukla iş ortaklarının eklentileriyle yapılır; örneğin bir SAP iş ortağı [kendi profilinde](https://www.sap.com/partners/profile/be1-bilisim-teknolojileri-as) e-fatura, e-arşiv, e-irsaliye, banka ve çek eklentileri geliştirdiğini yazar. Eklentiler verilerini genellikle kullanıcı alanlarında (`U_` ile başlar) ve kullanıcı tablolarında (`@` ile başlar) tutar. Alan adları eklentiye göre değiştiği için bu rehberde yer almaz.

Kendi sisteminizdeki adları bulmak için:

1. [Kullanıcı tanımlı alanlar](raporlar/14-kullanici-alanlari.sql) raporunu çalıştırın.
2. `OINV`, `ODLN` ve `OCRD` satırlarına bakın. ETTN (UUID), GİB belge numarası, senaryo ve durum alanları genellikle buradadır.
3. Kullanıcı tablolarını [`OUTB`](../moduller/17-yonetim.md#outb) tablosundan listeleyin.

`EDocNum` ve `EDocStatus` gibi standart elektronik belge alanları bulunur, ama Türkiye eklentilerinin bunları kullanıp kullanmadığı doğrulanamadı.

## Sık aranan bilgiler nerede?

Aşağıdakiler ülkeye özel değildir, Türkiye'deki karşılıklarıyla yazıldı.

| Aradığınız | Tablo ve alan |
|---|---|
| Carinin vergi numarası veya T.C. kimlik numarası | [`OCRD`](../moduller/02-is-ortaklari.md#ocrd)`.LicTradNum` |
| Belge anındaki vergi numarası | [`OINV`](../moduller/03-satis.md#oinv)`.LicTradNum` |
| Şirketin vergi numarası ve vergi dairesi | [`OADM`](../moduller/17-yonetim.md#oadm)`.TaxIdNum`, `RevOffice` |
| İl ve ilçe | [`CRD1`](../moduller/02-is-ortaklari.md#crd1)`.City`, `County`, `State` |
| KDV grupları ve oranları | [`OVTG`](../moduller/11-vergi.md#ovtg), oran geçmişi [`VTG1`](../moduller/11-vergi.md#vtg1) |
| Stopaj kodları | [`OWHT`](../moduller/11-vergi.md#owht); belgedeki tutar [`INV5`](../moduller/03-satis.md#inv5), [`PCH5`](../moduller/04-satin-alma.md#pch5) |
| Alınan ve verilen çekler | [`OCHH`](../moduller/08-banka.md#ochh), [`OCHO`](../moduller/08-banka.md#ocho) |
| Senetler | [`OBOE`](../moduller/08-banka.md#oboe) |
| Döviz kurları | [`ORTT`](../moduller/01-finans.md#ortt) |
| Belge seri ve sıra numarası | [`NNM1`](../moduller/17-yonetim.md#nnm1) |

İl adını `City` alanına mı, `State` alanına mı yazdığınız şirketin kullanımına bağlıdır. Rapor yazmadan önce örnek kayıtlara bakın.

## Doğrulanamayanlar

Şunlar için açık ve güvenilir bir kaynak bulunamadı, bu yüzden bilgi verilmedi:

- KDV tevkifatının KDV grubu, stopaj kodu veya eklenti ile mi izlendiği
- e-Defter dosyasının hangi tablolardan üretildiği
- Muhatabın vergi dairesinin Türkiye kurulumlarında nereye yazıldığı. Adres tablosunda `CRD1.TaxOffice` alanı vardır, ama kullanımı şirkete göre değişebilir
- Türkiye yerelleştirmesine özel eklenmiş tablo listesi

Kendi kurulumunuzda doğruladığınız bir bilgi varsa [bildirin](https://github.com/denizcankelle/sap.b1.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml).
