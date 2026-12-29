# gunluk

Terminalde çalışan, tarihli metin dosyalarına not ekleyen basit bir shell günlük uygulaması.

Her gün için ayrı bir `.txt` dosyası tutulur. Dosya adı tarihten oluşur (`2026-12-16.txt`), yeni notlar dosyanın sonuna eklenir ve her notun başına saat yazılır.

## Özellikler

- Bugün veya belirli bir tarih için not ekleme
- Bir günün notlarını okuma
- Notu olan günleri listeleme
- Tüm notlarda kelime arama
- Yalnızca Bash ile çalışır, dış bağımlılığı yoktur

## Gereksinimler

- Bash
- GNU coreutils: `date -d` ve `readlink -f` için (Linux veya WSL)

macOS üzerinde `date -d` ve eski sürümlerde `readlink -f` desteklenmez. Bu ortamda tarih kontrolü çalışmaz, bu yüzden desteklenmiyor olarak kabul edilmelidir.

## Kurulum

```bash
git clone https://github.com/<kullanici-adiniz>/gunluk.git
cd gunluk
chmod +x gunluk.sh
```

## Kullanım

```bash
./gunluk.sh yaz                 # bugünün dosyasına not ekle
./gunluk.sh yaz 2026-11-30      # belirli bir güne not ekle
./gunluk.sh yaz 2026-12-3       # tek haneli ay ve gün de kabul edilir
./gunluk.sh oku                 # bugünün notlarını göster
./gunluk.sh oku 2026-11-30      # belirli bir günü göster
./gunluk.sh listele             # notu olan tüm günleri listele
./gunluk.sh ara "kelime"        # tüm notlarda ara
```

Not yazarken istediğiniz kadar satır yazabilirsiniz. Notu bitirmek için **Ctrl+D** tuşlarına basın. Enter'a iki kez basmak ya da tek başına `.` yazmak notu bitirmez, bu satırlar nota eklenir.

Yalnızca boşluk girilirse not kaydedilmez.

## Not klasörü

Notlar varsayılan olarak `gunluk.sh` dosyasının bulunduğu yerdeki `gunluk/` klasörüne yazılır. Klasör yoksa `yaz` komutu onu oluşturur. Script sembolik bağlantı üzerinden çalıştırılsa bile notlar asıl dosyanın yanındaki `gunluk/` klasörüne gider.

Farklı bir klasör için `GUNLUK_DIR` ortam değişkenini kullanın:

```bash
GUNLUK_DIR=~/notlarim ./gunluk.sh yaz
```

Script `/usr/local/bin` gibi bir dizine kopyalanırsa notlar o dizinin altındaki `gunluk/` klasörüne yazılır. Bu yüzden scripti repo klasöründen çalıştırmanız önerilir.

## Tarih biçimi

Tarih `YYYY-AA-GG` biçiminde girilir. Ay ve gün tek haneli de olabilir, `2026-12-3` otomatik olarak `2026-12-03` olarak kaydedilir. Takvimde olmayan tarihler (`2026-13-45`, `2026-02-30`) reddedilir.

## Dosya biçimi

Her gün için bir dosya oluşur, örneğin `gunluk/2026-12-16.txt`:

```
[09:14]
Glass classification için RF ve XGBoost karşılaştırması yapıldı.

[17:40]
Robot kinematiği ödevi tamamlandı.
```

## Notlar

- `listele` ve `ara` yalnızca `YYYY-AA-GG.txt` biçimindeki dosyaları dikkate alır.
- Ctrl+C ile çıkıldığında o ana kadar yazılan not kaydedilmez.
- Notlar silinmez veya düzenlenmez. Bu özellikler ileride eklenebilir.

