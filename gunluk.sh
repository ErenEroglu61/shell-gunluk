#!/usr/bin/env bash
# gunluk.sh - Tarihli metin dosyalarına not ekleyen mini günlük uygulaması

GUNLUK_DIR="${GUNLUK_DIR:-$HOME/gunluk}"
mkdir -p "$GUNLUK_DIR"

bugun() {
    date +%F            # 2026-12-02 biçiminde bugünün tarihi
}

# Tarihi doğrular ve dosya yolunu üretir.
# Format kontrolü, "../" gibi girdilerle dosya dışına çıkılmasını da engeller.
dosya_yolu() {
    if [[ ! "$1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
        echo "Hata: tarih YYYY-MM-DD formatında olmalı (girilen: '$1')" >&2
        return 1
    fi
    echo "$GUNLUK_DIR/$1.txt"
}

yaz() {
    local tarih="${1:-$(bugun)}"
    local dosya
    dosya=$(dosya_yolu "$tarih") || return 1

    echo "Notunuzu yazın. Bitirmek için tek başına '.' yazıp Enter'a basın."
    local satir icerik=""
    while IFS= read -r satir; do
        [[ "$satir" == "." ]] && break
        icerik+="$satir"$'\n'
    done

    if [[ -z "$icerik" ]]; then
        echo "Boş not, kaydedilmedi."
        return 1
    fi

    {
        echo "[$(date +%H:%M)]"
        printf '%s' "$icerik"
        echo
    } >> "$dosya"

    echo "Kaydedildi: $dosya"
}

oku() {
    local tarih="${1:-$(bugun)}"
    local dosya
    dosya=$(dosya_yolu "$tarih") || return 1

    if [[ -f "$dosya" ]]; then
        cat "$dosya"
    else
        echo "$tarih için not yok."
    fi
}

listele() {
    local f found=0
    for f in "$GUNLUK_DIR"/*.txt; do
        [[ -e "$f" ]] || break
        basename "$f" .txt
        found=1
    done
    (( found )) || echo "Henüz not yok."
}

ara() {
    if [[ -z "$1" ]]; then
        echo "Kullanım: $(basename "$0") ara <kelime>"
        return 1
    fi
    grep -i -n -- "$1" "$GUNLUK_DIR"/*.txt 2>/dev/null || echo "Eşleşme bulunamadı."
}

kullanim() {
    cat <<USAGE
Kullanım: $(basename "$0") <komut> [argüman]

  yaz [YYYY-MM-DD]   Yeni not ekle (varsayılan: bugün)
  oku [YYYY-MM-DD]   Notları göster (varsayılan: bugün)
  listele            Notu olan tüm günleri listele
  ara <kelime>       Tüm notlarda kelime ara
USAGE
}

case "${1:-}" in
    yaz)     yaz "$2" ;;
    oku)     oku "$2" ;;
    listele) listele ;;
    ara)     ara "$2" ;;
    *)       kullanim ;;
esac
