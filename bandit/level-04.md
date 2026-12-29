# Bandit Level 3 → 4: gizli dosya

Parola `inhere` klasöründeki gizli bir dosyada. Adı noktayla başlayan dosyaları düz `ls` göstermiyormuş.

Hangi seçeneğin gösterdiğini `ls --help` çıktısında aradım, küçük bir ipucuyla `-a`'yı buldum:

```bash
cd inhere
ls -a
cat ...Hiding-From-You
```

`ls -A` da oluyor, o sadece `.` ve `..` satırlarını göstermiyor.
