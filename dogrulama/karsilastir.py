"""Şema sorgusunun çıktısını (CSV) rehberle karşılaştırır.
Kullanım: python dogrulama/karsilastir.py sema.csv"""
import csv
import io
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "arac"))
from veri_uret import oku

# İki veritabanının tipleri aynı kümeye indirgenir: char ile nvarchar arasındaki fark HANA'da kalkar.
KUME = {"char": "metin", "varchar": "metin", "nchar": "metin", "nvarchar": "metin",
        "int": "tam", "integer": "tam", "smallint": "tam", "tinyint": "tam", "bigint": "tam",
        "numeric": "ondalık", "decimal": "ondalık",
        "date": "tarih", "datetime": "tarih", "datetime2": "tarih", "timestamp": "tarih", "seconddate": "tarih",
        "ntext": "uzun metin", "text": "uzun metin", "nclob": "uzun metin", "clob": "uzun metin",
        "image": "ikili", "varbinary": "ikili", "blob": "ikili"}


def csv_oku(yol):
    ham = Path(yol).read_bytes()
    kodlar = ["utf-8-sig", "cp1254", "latin-1"]
    if ham[:2] in (b"\xff\xfe", b"\xfe\xff"):
        kodlar = ["utf-16"]
    for kod in kodlar:
        try:
            metin = ham.decode(kod)
            break
        except UnicodeDecodeError:
            pass
    ayrac = max(",;\t|", key=metin.split("\n", 1)[0].count)
    satirlar = [{(k or "").strip().upper(): (v or "").strip() for k, v in s.items() if not isinstance(v, list)}
                for s in csv.DictReader(io.StringIO(metin), delimiter=ayrac)]
    if not satirlar or not satirlar[0].get("TABLO") or not satirlar[0].get("ALAN"):
        sys.exit("CSV'de TABLO ve ALAN başlıkları bulunamadı.")
    return satirlar


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    sizde = {}
    for s in csv_oku(sys.argv[1]):
        sizde.setdefault(s["TABLO"].upper(), {})[s["ALAN"].upper()] = s
    rehber = {t[0]: t for _, _, liste in oku() for t in liste}
    ortak = [t for t in rehber if t in sizde]
    yok = [t for t in rehber if t not in sizde]
    tamam, detay = 0, []
    for t in ortak:
        eksik, yazim, tip = [], [], []
        for alan, r_tip, r_uz, _ in rehber[t][2]:
            g = sizde[t].get(alan.upper())
            if not g:
                eksik.append(alan)
                continue
            if g["ALAN"] != alan:
                yazim.append(f"`{alan}` (sizde `{g['ALAN']}`)")
            g_tip, g_uz = g.get("TIP", "").lower(), g.get("UZUNLUK", "")
            if not g_tip or r_tip == "-":
                continue
            kume = KUME.get(r_tip, r_tip)
            if KUME.get(g_tip, g_tip) != kume or (kume == "metin" and r_uz and g_uz and r_uz != g_uz):
                tip.append(f"`{alan}` (rehber {r_tip} {r_uz}, sizde {g_tip} {g_uz})")
        if not (eksik or yazim or tip):
            tamam += 1
            continue
        detay += [f"## {t}", ""]
        for ad, liste in (("Sizde olmayan alanlar", [f"`{a}`" for a in eksik]),
                          ("Büyük/küçük harfi farklı", yazim), ("Tipi veya uzunluğu farklı", tip)):
            if liste:
                detay += [f"{ad}: " + ", ".join(liste), ""]
    ozet = [f"- Karşılaştırılan tablo: {len(ortak)}", f"- Tamamen uyuşan: {tamam}",
            f"- Farklı: {len(ortak) - tamam}", f"- Çıktıda bulunmayan tablo: {len(yok)}"]
    o = ["# Fark Raporu", ""] + ozet + [""]
    if yok:
        o += ["## Çıktıda bulunmayan tablolar", "", ", ".join(f"`{t}`" for t in yok), ""]
    Path("fark-raporu.md").write_text("\n".join(o + detay), encoding="utf-8")
    print("\n".join(ozet) + "\nAyrıntı: fark-raporu.md")


if __name__ == "__main__":
    main()
