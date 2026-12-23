# Hazır Raporlar

[← Ana sayfa](../../README.md)

Her raporun iki sürümü vardır: SQL Server ve SAP HANA. Sonuçları aynıdır.

| Rapor | HANA | Ne gösterir |
|---|---|---|
| [Cari yaşlandırma (vadeye göre)](01-cari-yaslandirma.sql) | [HANA sürümü](01-cari-yaslandirma-hana.sql) | Kapanmamış müşteri borçlarının 30/60/90 günlük gecikme dağılımı |
| [Cari bakiyeleri](02-cari-bakiyeleri.sql) | [HANA sürümü](02-cari-bakiyeleri-hana.sql) | Seçilen tarihe kadar müşteri ve satıcı borç, alacak ve bakiyeleri; karttaki bakiye ile karşılaştırma |
| [Mizan](03-mizan.sql) | [HANA sürümü](03-mizan-hana.sql) | Ana hesap bazında devir, dönem borç, dönem alacak ve bakiye |
| [Stok durumu](04-stok-durumu.sql) | [HANA sürümü](04-stok-durumu-hana.sql) | Depo bazında eldeki, ayrılan, beklenen ve kullanılabilir miktar ile stok değeri |
| [Açık satış siparişleri](05-acik-satis-siparisleri.sql) | [HANA sürümü](05-acik-satis-siparisleri-hana.sql) | Teslim edilmemiş sipariş miktarı, KDV hariç tutarı ve gecikme günü |
| [Açık satın alma siparişleri](06-acik-satin-alma-siparisleri.sql) | [HANA sürümü](06-acik-satin-alma-siparisleri-hana.sql) | Gelmemiş sipariş miktarı, KDV hariç tutarı ve gecikme günü |
| [Aylık satış](07-aylik-satis.sql) | [HANA sürümü](07-aylik-satis-hana.sql) | Ay bazında satış, iade ve net satış; KDV hariç, iptaller dışarıda |
| [En çok satan kalemler](08-en-cok-satanlar.sql) | [HANA sürümü](08-en-cok-satanlar-hana.sql) | Net satış tutarına göre ilk 50 kalem, iadeler düşülmüş |
| [Hareketsiz stoklar](09-hareketsiz-stoklar.sql) | [HANA sürümü](09-hareketsiz-stoklar-hana.sql) | Elde olup uzun süredir satışı veya tüketimi olmayan kalemler |
| [Kasa ve banka bakiyeleri](10-kasa-banka.sql) | [HANA sürümü](10-kasa-banka-hana.sql) | Nakit hesaplarının seçilen tarihteki bakiyesi, banka hesabı eşleşmesiyle |
| [Vadesi gelen çekler](11-vadesi-gelen-cekler.sql) | [HANA sürümü](11-vadesi-gelen-cekler-hana.sql) | Önümüzdeki 30 günde vadesi dolan, portföydeki alınan çekler ve verilen çekler |
| [Satın alma, mal girişi ve fatura farkı](12-satin-alma-mal-girisi-farki.sql) | [HANA sürümü](12-satin-alma-mal-girisi-farki-hana.sql) | Sipariş, gelen, iade edilen ve faturalanan miktarlar; farkı olan satırlar |
| [Faturası gelmemiş mal girişleri](13-faturasiz-mal-girisleri.sql) | [HANA sürümü](13-faturasiz-mal-girisleri-hana.sql) | Malı gelmiş ama satıcı faturası işlenmemiş satırlar ve KDV hariç tutarları |
| [Kullanıcı tanımlı alanlar](14-kullanici-alanlari.sql) | [HANA sürümü](14-kullanici-alanlari-hana.sql) | Sisteminize eklenmiş alanların tablosu, veritabanındaki adı ve seçenekleri |
| [Muhatap kartı değişiklikleri](15-muhatap-kart-degisiklikleri.sql) | [HANA sürümü](15-muhatap-kart-degisiklikleri-hana.sql) | Kart adı, vergi numarası, kredi limiti ve ödeme koşulu ne zaman, kim tarafından değişti |
| [Onay bekleyen belgeler](16-onay-bekleyenler.sql) | [HANA sürümü](16-onay-bekleyenler-hana.sql) | Bekleyen onay kayıtları, kimin onayında olduğu ve kaç gündür beklediği |
| [Son kullanma tarihi yaklaşan partiler](17-son-kullanma-tarihi.sql) | [HANA sürümü](17-son-kullanma-tarihi-hana.sql) | Stokta olup süresi geçen veya 90 gün içinde dolacak partiler |
| [Açık üretim emirleri](18-acik-uretim-emirleri.sql) | [HANA sürümü](18-acik-uretim-emirleri-hana.sql) | Onaylanmış emirlerin planlanan, üretilen ve kalan miktarı ile gecikmesi |
| [Satış elemanı bazında satış](19-satis-elemani-satislari.sql) | [HANA sürümü](19-satis-elemani-satislari-hana.sql) | Satış, iade ve net satış; KDV hariç, iptaller dışarıda |
| [Ürün kârlılığı](20-urun-karliligi.sql) | [HANA sürümü](20-urun-karliligi-hana.sql) | Ürün bazında net satış, maliyet, kâr ve kâr yüzdesi |
| [Stok devir hızı](21-stok-devir-hizi.sql) | [HANA sürümü](21-stok-devir-hizi-hana.sql) | Dönem çıkışının ortalama stoka oranı ve stokta kalma günü |
| [Satınalma performansı](22-satinalma-performansi.sql) | [HANA sürümü](22-satinalma-performansi-hana.sql) | Satıcı bazında zamanında teslim, gecikme ve karşılama oranı |
| [KDV kontrolü](23-kdv-kontrolu.sql) | [HANA sürümü](23-kdv-kontrolu-hana.sql) | Kayıtlı KDV ile orandan hesaplanan KDV arasındaki farklar |

## Çalıştırmadan önce

- SQL Server sorgularını şirket veritabanınızda çalıştırın. HANA sorgularında `SEMA` yazan yere şirket şemanızın adını yazın. [Arama sayfası](https://denizcankelle.github.io/sap.b1.tablo.rehberi/?g=sorgular) bunu sizin yerinize yapar.
- Tarih ve gün sayısı gibi değerleri sorgunun başındaki `P` bölümünden değiştirin.
- Sorguları program içindeki Sorgu Yöneticisi'nde de çalıştırabilirsiniz. Orada kullanıcı yetkileri veri bazında uygulanmaz; sorguyu kimlerin göreceğine dikkat edin.
- Sorgular yalnızca okuma yapar.
- Tutarlar aksi yazılmadıkça yerel para birimindedir.
- Çok şubeli kurulumda belge başlığına `BPLId` koşulu ekleyin.
- `OINM` bir görünümdür ve büyük veritabanında yavaş çalışabilir.
- Sorgular gerçek bir SAP Business One sisteminde değil, uydurma örnek veriyle DuckDB üzerinde sınandı; iki sürüm de elle hesaplanan sonuçları verdi. Kendi verinizde programın raporlarıyla karşılaştırmadan kullanmayın: yaşlandırma, mizan, stok durumu ve satış analizi raporlarının hepsi programda vardır.
