# Bandit Level 4 → 5: okunabilir dosyayı bulmak

`inhere` içinde on dosya var, sadece biri okunabiliyor. Önce `-file00`'ı açtım, parola onda değildi. Hepsini tek tek açmak da istemedim.

`file` komutunu bilmiyordum, ipucuyla öğrendim. Dosyanın içinde ne olduğunu söylüyor:

```bash
cd inhere
file ./*
cat ./-file07
```

Çoğuna `data` dedi. Düz `ASCII text` olan tek dosya `-file07`'ydi, parola oradan çıktı.

Adlar tireyle başladığı için burada da `./` gerekiyor. `file -- *` da aynı işi görüyor.
