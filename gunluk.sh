#!/usr/bin/env bash

SCRIPT_YOLU="$(readlink -f "${BASH_SOURCE[0]}")"
SCRIPT_DIZINI="$(dirname "$SCRIPT_YOLU")"
GUNLUK_DIR="${GUNLUK_DIR:-$SCRIPT_DIZINI/gunluk}"

bugun() {
    date +%F
}

dosya_yolu() {
    local giris="$1"
    if [[ ! "$giris" =~ ^([0-9]{4})-([0-9]{1,2})-([0-9]{1,2})$ ]]; then
        echo "Hata: tarih YYYY-MM-DD biçiminde olmalı (girilen: '$giris')" >&2
        return 1
    fi
    local tarih
    printf -v tarih '%s-%02d-%02d' "${BASH_REMATCH[1]}" "$((10#${BASH_REMATCH[2]}))" "$((10#${BASH_REMATCH[3]}))"
    if [[ "$(date -d "$tarih" +%F 2>/dev/null)" != "$tarih" ]]; then
        echo "Hata: '$giris' geçerli bir takvim tarihi değil." >&2
        return 1
    fi
    echo "$GUNLUK_DIR/$tarih.txt"
}

yaz() {
    local tarih="${1:-$(bugun)}"
    local dosya
    dosya=$(dosya_yolu "$tarih") || return 1

    echo "Notunuzu yazın. Bitirmek için Ctrl+D'ye basın."
    local icerik
    icerik="$(cat)"

    if [[ -z "${icerik//[[:space:]]/}" ]]; then
        echo "Boş not, kaydedilmedi."
        return 1
    fi

    mkdir -p "$GUNLUK_DIR" || return 1

    {
        echo "[$(date +%H:%M)]"
        printf '%s\n' "$icerik"
        echo
    } >> "$dosya" || { echo "Hata: '$dosya' yazılamadı." >&2; return 1; }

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
    for f in "$GUNLUK_DIR"/[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9].txt; do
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
    grep -i -n -- "$1" "$GUNLUK_DIR"/[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9].txt 2>/dev/null || echo "Eşleşme bulunamadı."
}

kullanim() {
    cat <<USAGE
Kullanım: $(basename "$0") <komut> [argüman]

  yaz [YYYY-MM-DD]   Yeni not ekle (varsayılan: bugün, bitirmek için Ctrl+D)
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
