# Bandit Level 2 → 3: boşluklu dosya adı

Dosyanın adı `--spaces in this filename--`. Beni en çok uğraştıran bu oldu, ipucu da aldım.

`./` ile denedim, boşluklar yüzünden adı dört ayrı dosya sandı. Tırnağa aldım, bu sefer baştaki `--` yüzünden seçenek sandı. İkisini birlikte yazınca açıldı:

```bash
cat ./"--spaces in this filename--"
```

Çözdükten sonra başka yolları da denedim, ikisinde de boşluğu yanlış yere koyup hata aldım. Doğruları:

```bash
cat -- "--spaces in this filename--"
cat ./--spaces\ in\ this\ filename--
```

İlkinde `--` ile tırnağın arasında boşluk olacak. İkincisinde `\` hemen boşluğun önüne gelecek.
