# OverTheWire çözüm yazıları

[OverTheWire Bandit](https://overthewire.org/wargames/bandit/) seviyelerini çözerken yazdığım notlar. Her level için: hedef, ne denedim, işe yarayan komut ve neden, ne öğrendim, SOC'ta nerede işe yarar.

> **Parola paylaşılmaz.** Bu depoda hiçbir seviyenin parolası ya da private key'i yoktur ([OverTheWire kuralları](https://overthewire.org/rules/)). Çözmeyi düşünüyorsan önce kendin dene.

## Başlamak için

```bash
ssh bandit0@bandit.labs.overthewire.org -p 2220
```

İlk giriş bilgisi [Level 0 sayfasında](https://overthewire.org/wargames/bandit/bandit0.html).

## İlerleme

✅ yazısı hazır · ⬜ sırada

| Level | Konu | Yazı |
| --- | --- | :---: |
| 0 | [SSH ile bağlanmak](https://overthewire.org/wargames/bandit/bandit0.html) | ⬜ |
| 0 → 1 | [Dosya okumak](https://overthewire.org/wargames/bandit/bandit1.html) | ⬜ |
| 1 → 2 | [Alışılmadık dosya adı](https://overthewire.org/wargames/bandit/bandit2.html) | ⬜ |
| 2 → 3 | [Boşluklu dosya adı](https://overthewire.org/wargames/bandit/bandit3.html) | ⬜ |
| 3 → 4 | [Gizli dosya](https://overthewire.org/wargames/bandit/bandit4.html) | ⬜ |
| 4 → 5 | [Dosya türünü ayırt etmek](https://overthewire.org/wargames/bandit/bandit5.html) | ⬜ |
| 5 → 6 | [Özelliklerine göre dosya aramak](https://overthewire.org/wargames/bandit/bandit6.html) | ⬜ |
| 6 → 7 | [Sunucu genelinde arama](https://overthewire.org/wargames/bandit/bandit7.html) | ⬜ |
| 7 → 8 | [Dosya içinde arama](https://overthewire.org/wargames/bandit/bandit8.html) | ⬜ |
| 8 → 9 | [Bir kez geçen satır](https://overthewire.org/wargames/bandit/bandit9.html) | ⬜ |
| 9 → 10 | [Binary dosyada metin](https://overthewire.org/wargames/bandit/bandit10.html) | ⬜ |
| 10 → 11 | [Base64](https://overthewire.org/wargames/bandit/bandit11.html) | ⬜ |
| 11 → 12 | [Harf kaydırma](https://overthewire.org/wargames/bandit/bandit12.html) | ⬜ |
| 12 → 13 | [Hexdump ve sıkıştırma](https://overthewire.org/wargames/bandit/bandit13.html) | ⬜ |
| 13 → 14 | [SSH private key](https://overthewire.org/wargames/bandit/bandit14.html) | ⬜ |
| 14 → 15 | [Porta veri göndermek](https://overthewire.org/wargames/bandit/bandit15.html) | ⬜ |
| 15 → 16 | [SSL/TLS bağlantısı](https://overthewire.org/wargames/bandit/bandit16.html) | ⬜ |
| 16 → 17 | [Port taraması](https://overthewire.org/wargames/bandit/bandit17.html) | ⬜ |
| 17 → 18 | [İki dosyayı karşılaştırmak](https://overthewire.org/wargames/bandit/bandit18.html) | ⬜ |
| 18 → 19 | [Hemen kapanan oturum](https://overthewire.org/wargames/bandit/bandit19.html) | ⬜ |
| 19 → 20 | [setuid binary](https://overthewire.org/wargames/bandit/bandit20.html) | ⬜ |
| 20 → 21 | [setuid ve yerel bağlantı](https://overthewire.org/wargames/bandit/bandit21.html) | ⬜ |
| 21 → 22 | [cron işini incelemek](https://overthewire.org/wargames/bandit/bandit22.html) | ⬜ |
| 22 → 23 | [Başkasının scriptini okumak](https://overthewire.org/wargames/bandit/bandit23.html) | ⬜ |
| 23 → 24 | [İlk shell script](https://overthewire.org/wargames/bandit/bandit24.html) | ⬜ |
| 24 → 25 | [Brute force](https://overthewire.org/wargames/bandit/bandit25.html) | ⬜ |
| 25 → 26 | [Farklı bir shell](https://overthewire.org/wargames/bandit/bandit26.html) | ⬜ |
| 26 → 27 | [Shell aldıktan sonra](https://overthewire.org/wargames/bandit/bandit27.html) | ⬜ |
| 27 → 28 | [Git deposu klonlamak](https://overthewire.org/wargames/bandit/bandit28.html) | ⬜ |
| 28 → 29 | [Git deposu 2](https://overthewire.org/wargames/bandit/bandit29.html) | ⬜ |
| 29 → 30 | [Git deposu 3](https://overthewire.org/wargames/bandit/bandit30.html) | ⬜ |
| 30 → 31 | [Git deposu 4](https://overthewire.org/wargames/bandit/bandit31.html) | ⬜ |
| 31 → 32 | [Git deposu 5](https://overthewire.org/wargames/bandit/bandit32.html) | ⬜ |
| 32 → 33 | [Bir kaçış daha](https://overthewire.org/wargames/bandit/bandit33.html) | ⬜ |

## Düzen

- `bandit/`: her level bir dosya, `level-05.md` = `Level 4 → 5`
- `SABLON.md`: yazı şablonu
- `sifre-tara.ps1`: commit öncesi parola ve private key taraması (resimlerin içini okuyamaz, onlar gözle kontrol edilir)

## Teşekkür

Bu oyunları hazırlayıp herkese açık tutan [OverTheWire](https://overthewire.org/) ekibine teşekkürler.
