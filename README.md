# Bilişim Kulübü Sunucusu (`bsat-kulup-sunucu`)

- **Hazırlayan:** [Şevval Can]
- **Yayın Portu:** `8070`

## Adım Adım Yapılanlar

- **Adım 0 – Depo ve SSH:** GitHub'da `bsat-kulup-sunucu` deposunu açtım, SSH anahtarı ile bağlandım ve çalışma dizini ile `kanitlar/` klasörünü oluşturdum.
- **Adım 1 – Makineyi Tanıma:** Bellek, disk kullanımı, çekirdek sayısı ve ağ/IP bilgilerini kontrol ederek çıktıları `kanitlar/1-makine.txt` dosyasına kaydettim.
- **Adım 2 – Kulüp Klasörü:** `kulup` grubunu oluşturdum, kullanıcımı gruba ekledim, `/srv/kulup` dizinini açtım ve sahiplik ile izinleri ayarlayıp kanıtını `kanitlar/2-klasor.txt` dosyasına aldım.
- **Adım 3 – Web Sunucusu (Nginx):** Nginx kurdum, ayar dosyasında kendi portumu ve `/srv/kulup` kök dizinini tanımladım, servisi etkinleştirip `kanitlar/3-nginx.txt` ve `kanitlar/3-nginx-ayar.txt` dosyalarını oluşturdum.
- **Adım 4 – Duyuru Betiği ve Cron:** `duyurular.txt` dosyasına duyuruları ekledim, `/srv/kulup/index.html` üreten `duyuru.sh` betiğini yazdım ve her 5 dakikada bir çalışacak şekilde `cron`'a tanımlayıp `kanitlar/4-cron.txt` dosyasına kaydettim.
- **Adım 5 – Ağdan Kontrol:** Dinlenen portları ve `http://localhost:8xxx` yanıt başlıklarını test ettim, tarayıcıdan sayfanın açıldığını doğruladım ve çıktıyı `kanitlar/5-ag.txt` dosyasına yazıp gönderdim.
- **Adım 6 – Günlükler:** Nginx servis ve erişim günlüklerinin son satırlarını inceleyip `kanitlar/6-gunluk.txt` dosyasına kaydettim.
- **Adım 7 – Yedek Alma:** Ev dizininde `yedek` klasörü açıp `/srv/kulup` dizinini bugünün tarihiyle `.tar.gz` arşivi olarak sıkıştırdım, içeriğini listeleyip `kanitlar/7-yedek.txt` dosyasına aldım.

## Yapay Zekâ Kullanımı

Komutların ne işe yaradığını netleştirmek, aldığım çıktı ve ekran görüntülerini yorumlamak, adım sıralamasını takip etmek ve `README.md` taslağını düzenlemek için yapay zekâdan destek aldım; çalıştırdığım komutları ve ürettiğim çıktıları kendi adıma kontrol ettim.
