# gunluk

Terminalde çalışan, tarihli metin dosyalarına not ekleyen basit bir shell günlük uygulaması.

Her gün için ayrı bir `.txt` dosyası tutulur. Dosya adı tarihten oluşur (`2026-12-02.txt`), yeni notlar dosyanın sonuna eklenir ve her notun başına saat yazılır.

## Özellikler

- Bugün veya belirli bir tarih için not ekleme
- Bir günün notlarını okuma
- Notu olan günleri listeleme
- Tüm notlarda kelime arama
- Yalnızca Bash ile çalışır, dış bağımlılığı yoktur

## Gereksinimler

- Bash 4 veya üzeri
- `grep`, `date`, `cat` ve `basename` (çoğu Linux ve macOS sisteminde hazır gelir)

## Kurulum

```bash
git clone https://github.com/<kullanici-adiniz>/gunluk.git
cd gunluk
chmod +x gunluk.sh
```

İsterseniz scripti `PATH` üzerinde bir dizine taşıyabilirsiniz:

```bash
sudo cp gunluk.sh /usr/local/bin/gunluk
```

## Kullanım

```bash
./gunluk.sh yaz                 # bugünün dosyasına not ekle
./gunluk.sh yaz 2026-11-30      # belirli bir güne not ekle
./gunluk.sh oku                 # bugünün notlarını göster
./gunluk.sh oku 2026-11-30      # belirli bir günü göster
./gunluk.sh listele             # notu olan tüm günleri listele
./gunluk.sh ara "kelime"        # tüm notlarda ara
```

Not yazarken bir satıra tek başına `.` yazıp Enter'a basarak notu bitirirsiniz.

## Yapılandırma

Notlar varsayılan olarak `~/gunluk/` klasöründe tutulur. Farklı bir klasör için `GUNLUK_DIR` ortam değişkenini kullanın:

```bash
GUNLUK_DIR=~/notlarim ./gunluk.sh yaz
```

## Dosya biçimi

Her gün için bir dosya oluşur, örneğin `~/gunluk/2026-12-02.txt`:

```
[09:14]
Glass classification için RF ve XGBoost karşılaştırması yapıldı.

[17:40]
Robot kinematiği ödevi tamamlandı.
```

## Notlar

- Tarih `YYYY-MM-DD` biçiminde olmalıdır. Diğer girdiler reddedilir.
- Notlar silinmez veya düzenlenmez. Bu özellikler ileride eklenebilir.

## Lisans

MIT
