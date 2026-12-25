[English](en/README.md)

# SAP Business One Tablo Rehberi

SAP Business One'ın en çok kullanılan tabloları için modüllere ayrılmış Türkçe başvuru kaynağı. 1198 tablo ve 22.316 alan; anahtarları, tipleri, açıklamaları ve ilişkileriyle burada. SQL Server ve SAP HANA sürümleri için geçerlidir.

> **Not:** Açıklamalar yapay zekâ yardımıyla hazırlanmıştır. Bu proje SAP'nin resmî dokümanı değildir ve hata içerebilir. Tablolar sürüme ve ülke yerelleştirmesine göre değişir; kullanmadan önce kendi sisteminizde kontrol edin.

**[Tablo, alan veya hazır sorgu arayın](https://denizcankelle.github.io/sap.b1.tablo.rehberi/)** (telefonda da çalışır; sorguları SQL Server veya HANA söz dizimiyle gösterir)

## Hangi SAP?

SAP Business One küçük ve orta ölçekli şirketler için ayrı bir programdır. Tabloları SAP S/4HANA ve SAP R/3 (ECC) ile ortak değildir. Onlar için: [SAP S/4HANA Tablo Rehberi](https://github.com/denizcankelle/sap.hana.tablo.rehberi), [SAP R/3 Tablo Rehberi](https://github.com/denizcankelle/sap.r3.tablo.rehberi).

## Modüller

| Modül | Tablo sayısı |
|---|---|
| [Finans ve Muhasebe](moduller/01-finans.md) | 60 |
| [İş Ortakları](moduller/02-is-ortaklari.md) | 40 |
| [Satış](moduller/03-satis.md) | 137 |
| [Satın Alma](moduller/04-satin-alma.md) | 147 |
| [Stok ve Depo](moduller/05-stok.md) | 87 |
| [Stok Belgeleri](moduller/06-stok-belgeleri.md) | 60 |
| [Fiyat, İndirim ve Kampanya](moduller/07-fiyat.md) | 19 |
| [Banka, Kasa, Çek ve Senet](moduller/08-banka.md) | 71 |
| [Üretim ve MRP](moduller/09-uretim.md) | 36 |
| [Duran Varlıklar](moduller/10-duran-varlik.md) | 47 |
| [Vergi, Stopaj ve İhtar](moduller/11-vergi.md) | 30 |
| [İthalat ve Gümrük Masrafları](moduller/12-ithalat.md) | 7 |
| [Servis](moduller/13-servis.md) | 24 |
| [Fırsat ve Aktivite (CRM)](moduller/14-crm.md) | 20 |
| [İnsan Kaynakları](moduller/15-insan-kaynaklari.md) | 19 |
| [Proje Yönetimi](moduller/16-proje.md) | 26 |
| [Yönetim, Kullanıcı Alanları ve Onay](moduller/17-yonetim.md) | 94 |
| [Belge Taslakları](moduller/18-taslak.md) | 16 |
| [Rapor, Sorgu ve Entegrasyon](moduller/19-rapor-entegrasyon.md) | 37 |
| [Geçmiş (Değişiklik Kayıtları)](moduller/20-gecmis.md) | 221 |

Satış, satın alma, stok belgeleri ve taslak modüllerinde her belge türünün alt tabloları (`INV1`, `RDR1`, `POR1` gibi) aynı yapıdadır; aradığınız belgeye doğrudan bakabilmeniz için hepsi ayrı ayrı yazıldı. Geçmiş modülündeki tablolar da ana tabloların eski hâlleridir.

## Diğer dosyalar

- [Bütün tabloların listesi](https://denizcankelle.github.io/sap.b1.tablo.rehberi/tablolar.html): her tablo için ayrı sayfa
- [Hızlı başlangıç, nesne türleri (`ObjType`) ve kod listeleri](b1/tablolar.md)
- [Hazır raporlar](b1/raporlar/README.md): yaşlandırma, cari bakiyeleri, mizan, stok, açık siparişler, aylık satış, en çok satanlar, hareketsiz stoklar, kasa ve banka, çekler, satın alma farkları, kart değişiklikleri, onay bekleyenler, son kullanma tarihi, üretim emirleri, satış elemanı satışları, kârlılık, stok devir hızı, satınalma performansı, KDV kontrolü. Her rapor SQL Server ve HANA için ayrı yazıldı.
- Nasıl yapılır? [SAP Business One cari bakiye sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/sap-business-one-cari-bakiye.html), [SAP Business One satış faturası ve satırları sorgusu](https://denizcankelle.github.io/erp.tablo.rehberi/nasil/sap-business-one-satis-faturalari.html)
- [Tablo ilişki şeması](b1/iliski-semasi.md) ([sitede görün](https://denizcankelle.github.io/erp.tablo.rehberi/sema/sap-business-one.html))
- [Sık yapılan hatalar](b1/sik-yapilan-hatalar.md): iptal belgeleri, `DocEntry` ve `DocNum`, avans faturası, HANA'da çift tırnak
- [Türkiye'ye özel bilgiler](b1/turkiye.md)
- [Kendi sisteminizle doğrulama](dogrulama/README.md)
- [Sürüm ve değişiklikler](DEGISIKLIKLER.md)

Birden çok programda arama ve tablo karşılıkları: [ERP Tablo Rehberi](https://denizcankelle.github.io/erp.tablo.rehberi/). Logo kullanıyorsanız: [Tiger](https://github.com/denizcankelle/tiger.tablo.rehberi), [Netsis](https://github.com/denizcankelle/netsis.tablo.rehberi).

Claude gibi yapay zekâ araçları tablo ve alan adlarını doğrudan bu rehberden okuyabilir: [yapay zekâ bağlantısı (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md)

## Okuma notları

- Ana tablolarda (`OCRD`, `OITM`, `OITW`, `OINV`, `INV1`, `ORDR`, `ODLN`, `ORIN`, `OPOR`, `OPDN`, `OPCH` ve satırları, `OJDT`, `JDT1`, `OACT`, `ORCT`, `OVPM`, `OWOR`, `WOR1`, `OWHS`, `OITB`, `OCPR`, `CRD1`) anlamı kaynaklarda bulunan bütün alanlar yazıldı (7307 alandan 6940 tanesi). Diğer tablolarda anahtarlar ve öne çıkan alanlar vardır.
- Önce çok kullanılan alanlar, sonra kalanlar sıralanır. Parantez içinde ülke adı yazan alanlar Türkiye'de boş kalır.
- Bütün alan adları açık bir şema kaynağıyla karşılaştırıldı ve orada bulundu. Tek istisna üç eski yapı görünümüdür (`OINM`, `OIBT`, `OSRI`); onlarda doğrulanamayan alanlar işaretlidir.
- Sonunda `*` olan açıklamalar en az emin olunanlardır: alanın anlamı ya da kod karşılıkları doğrulanamadı (61 alan). Kullanmadan önce kendi sisteminizde kontrol edin.
- `*` olmayan kod listelerinin bir bölümü SAP Help Portal'da görüldü, kalanı yaygın kullanım bilgisine dayanır. Rapor yazmadan önce kendi verinizdeki değerlere bakın.
- Tipler SQL Server içindir. HANA'da metinler `NVARCHAR`, tarihler `TIMESTAMP`, sayılar `DECIMAL` ve `INTEGER`, uzun metinler `NCLOB` olur.
- Metin uzunlukları 9.3 sürümünden alındı; 10.0'da uzadığı görülen birkaç alan güncellendi, uzayan başka alanlar da olabilir. Uzunluğu boş olan metin alanlarının uzunluğu bilinmiyor.
- Alan adlarının büyük ve küçük harfleri tablodan tabloya değişir. HANA'da burada yazıldığı gibi, çift tırnakla kullanın.
- Birincil anahtarı `*` ile biten tablolarda anahtar açık kaynakta görülmedi, tablonun yapısına göre yazıldı (691 tablo; 221 tanesi geçmiş tablosudur ve anahtarı ana tablonunkine `LogInstanc` eklenmiş hâlidir). Anahtarı hiç bilinmeyen 110 tabloda ise belirtilmedi.
- Kullanıcı tanımlı alanlar (`U_`) ve tablolar (`@`) şirkete özeldir; [bu raporla](b1/raporlar/14-kullanici-alanlari.sql) listeleyebilirsiniz.
- Sorgular yalnızca okuma yapar. Tablolara SQL ile yazmayın.

### Tip kısaltmaları

| Tip | Anlamı |
|---|---|
| `nvarchar`, `char` | Metin |
| `int`, `smallint` | Tam sayı |
| `numeric` | Tutar, miktar, fiyat, kur ve oran (6 ondalık) |
| `datetime` | Tarih; saat kısmı boştur, saat ayrı bir sayı alanındadır |
| `ntext` | Uzun metin |
| `-` | Bilinmiyor |

## Kaynaklar

Yalnızca olgu alındı: tablo ve alan adları, tipler, nesne türü numaraları. Açıklamalar bu rehber için Türkçe yazıldı, kaynaklardan metin ve kod alınmadı.

- [KyleLuoma/SNAILS](https://github.com/KyleLuoma/SNAILS), Apache 2.0: tablo ve alan adları, tipler, metin uzunlukları
- [AxionCompany/sapb1-datatypes-tables](https://github.com/AxionCompany/sapb1-datatypes-tables), MIT: nesne türü numaraları ve birincil anahtarlar
- [heitorctm/PROJ-acme_data_pipeline](https://github.com/heitorctm/PROJ-acme_data_pipeline), MIT: `OINM` alanları
- [SAP Help Portal](https://help.sap.com/docs/SAP_BUSINESS_ONE): bazı kod değerlerini doğrulamak için okundu, metin alınmadı

## Katkı

Eksik veya hatalı bir açıklama görürseniz [düzeltme formunu](https://github.com/denizcankelle/sap.b1.tablo.rehberi/issues/new?template=aciklama-duzeltme.yml) doldurun ya da Pull Request açın. Gerçek şirket verisi, şifre veya bağlantı bilgisi paylaşmayın; SAP dokümanından metin kopyalamayın. Modül sayfalarını veya raporları değiştirdikten sonra `python arac/veri_uret.py`, `python arac/sayfa_uret.py` ve `python arac/denetle.py` komutlarını sırayla çalıştırın; aynı denetim GitHub'da da kendiliğinden yapılır. Değişikliği [DEGISIKLIKLER.md](DEGISIKLIKLER.md) dosyasına yazın.

## Lisans

[Apache 2.0](LICENSE). Bildirimler [NOTICE](NOTICE) dosyasındadır.

SAP, SAP Business One, SAP HANA, SAP S/4HANA ve SAP R/3, SAP SE'nin markalarıdır. SQL Server, Microsoft'un markasıdır. Bu proje SAP SE veya Microsoft ile bağlantılı değildir.
