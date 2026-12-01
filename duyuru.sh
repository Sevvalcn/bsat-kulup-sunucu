#!/bin/bash
KAYNAK="$HOME/bsat-kulup-sunucu/duyurular.txt"
SAYFA="/srv/kulup/index.html"
SAYI=$(cat "$KAYNAK" | wc -l)
ZAMAN=$(date "+%Y-%m-%d %H:%M")

echo "<html><head><meta charset='utf-8'><title>Bilişim Kulübü</title></head><body>" > "$SAYFA"
echo "<h1>Bilişim Kulübü Duyuruları</h1>" >> "$SAYFA"
echo "<p>Son güncelleme: $ZAMAN — $SAYI duyuru</p><ul>" >> "$SAYFA"
while read -r SATIR; do
  [ -n "$SATIR" ] && echo "<li>$SATIR</li>" >> "$SAYFA"
done < "$KAYNAK"
echo "</ul></body></html>" >> "$SAYFA"
