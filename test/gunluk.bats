setup() {
    SCRIPT="$BATS_TEST_DIRNAME/../gunluk.sh"
    DIR="$(mktemp -d)"
}

teardown() {
    rm -rf "$DIR"
}

@test "bosluk ile not kaydedilmez" {
    run bash -c "printf '   \n' | GUNLUK_DIR='$DIR' '$SCRIPT' yaz 2026-12-16"
    [ "$status" -eq 1 ]
    [ ! -f "$DIR/2026-12-16.txt" ]
}

@test "Ctrl+D oncesi yazilan metin kaydedilir" {
    run bash -c "printf 'deneme' | GUNLUK_DIR='$DIR' '$SCRIPT' yaz 2026-12-16"
    [ "$status" -eq 0 ]
    [ -f "$DIR/2026-12-16.txt" ]
    grep -q "deneme" "$DIR/2026-12-16.txt"
}

@test "gecersiz tarih reddedilir" {
    run bash -c "printf 'not' | GUNLUK_DIR='$DIR' '$SCRIPT' yaz 2026-13-45"
    [ "$status" -ne 0 ]
    [ ! -f "$DIR/2026-13-45.txt" ]
}

@test "not yoksa oku bilgi verir" {
    run env GUNLUK_DIR="$DIR" "$SCRIPT" oku 2026-12-16
    [ "$status" -eq 0 ]
    [[ "$output" == *"için not yok"* ]]
}

@test "ara eslesme bulamazsa bildirir" {
    printf 'merhaba\n' | GUNLUK_DIR="$DIR" "$SCRIPT" yaz 2026-12-16 >/dev/null
    run env GUNLUK_DIR="$DIR" "$SCRIPT" ara olmayankelime
    [ "$status" -eq 0 ]
    [[ "$output" == *"Eşleşme bulunamadı"* ]]
}
