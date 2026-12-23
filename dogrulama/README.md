# Kendi Sisteminizle Doğrulama

[← Ana sayfa](../README.md)

Rehberdeki tablo ve alan adlarını, tipleri kendi SAP Business One sürümünüzle karşılaştırabilirsiniz.

1. SQL Server kullanıyorsanız [semayi-listele.sql](semayi-listele.sql), HANA kullanıyorsanız [semayi-listele-hana.sql](semayi-listele-hana.sql) sorgusunu şirket veritabanınızda çalıştırın. HANA'da `SEMA` yerine şemanızın adını yazın.
2. Sonucu başlıklarıyla CSV olarak kaydedin.
3. Python 3.9 veya üstü yüklüyse karşılaştırın:

```
python dogrulama/karsilastir.py sema.csv
```

Araç; sizde olmayan tablo ve alanları, farklı tip ve metin uzunluklarını `fark-raporu.md` dosyasına yazar. HANA tiplerini SQL Server karşılıklarıyla eşler. Adları doğrular, açıklamaların doğruluğunu göstermez.

## Tek bir alana bakmak için

Programda sistem bilgisi görünümü açıkken (İngilizce arayüzde **View > System Information**) fareyi bir alanın üstüne getirin. Pencerenin altında tablo ve alan adı görünür.

> Sorgular kayıt içeriği okumaz. Yine de CSV'yi herkese açık paylaşmadan önce gözden geçirin.
