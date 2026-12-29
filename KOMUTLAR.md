# Komutlar ve işaretler

Bandit çözerken öğrendiklerim, arayınca bulmak için.

## Komutlar

| Komut | Ne yapar |
| --- | --- |
| `ssh kullanıcı@adres -p port` | Uzak bilgisayara bağlanır. Kullanıcı yazılmazsa yerel kullanıcı adını gönderir |
| `exit` | Bağlantıdan çıkar |
| `pwd` | Hangi klasörde olduğumu yazar |
| `ls` | Klasördekileri listeler |
| `ls -a` | Gizli dosyalar dahil listeler |
| `ls -A` | `-a` gibi, `.` ve `..` olmadan |
| `cd klasör` | Klasöre girer |
| `cd` | Ev klasörüne döner |
| `cd ..` | Bir üst klasöre çıkar |
| `cat dosya` | Dosyanın içini yazar |
| `file dosya` | Dosyanın türünü söyler: metin mi, veri mi |
| `reset` | Bozulan terminali düzeltir |
| `komut --help` | Seçenekleri gösterir |
| `man komut` | Kılavuzu açar, `q` ile çıkılır |

## İşaretler

| İşaret | Anlamı | Örnek |
| --- | --- | --- |
| `.` | Bulunduğum klasör | `cat ./-` |
| `..` | Bir üst klasör | `cd ..` |
| `/` (başta) | Kök dizin, en tepe | `/home/bandit1` |
| `-` (tek başına) | `cat` için "klavyeden oku" | `cat -` |
| `--` | Seçenekler bitti, sonrası dosya adı. İki yanı boşluklu | `cat -- "--ad"` |
| `" "` | Boşluklu adı tek parça tutar | `cat "iki kelime"` |
| `\` | Hemen arkasındaki tek boşluğu korur | `cat iki\ kelime` |
| `*` | Buradaki her şey | `file ./*` |
| `<` | Dosyayı komuta girdi olarak verir | `cat < -` |

## Tuşlar

- `Tab`: adın gerisini tamamlar
- `Ctrl+C`: çalışan komutu durdurur
- `Ctrl+Shift+C` / `Ctrl+Shift+V`: Kali terminalinde kopyala / yapıştır

## Sık hatalar

- **`No such file or directory`**: ad yanlış, eksik ya da boşluktan bölünmüş.
- **`unexpected argument`**: tireyle başlayan ad seçenek sanılmış. `./` ya da `--` kullan.
- **Yazdığım her şey tekrar ediyor**: `cat` klavyeden okuyor. `Ctrl+C`.
