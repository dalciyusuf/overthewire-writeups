# Bandit Level 1 → 2: adı `-` olan dosya

Dosyanın adı sadece `-`. `cat -` yazdım, terminal garipleşti: ne yazsam bir daha yazıyordu. `cat` tek tireyi "klavyeden oku" diye anlıyormuş, `Ctrl+C` ile çıktım.

Tırnak içine aldım, yine olmadı. Sonra tam yolu yazmayı denedim. `pwd` ile nerede olduğuma baktım, yolu kopyaladım, oldu:

```bash
pwd
cat /home/bandit1/-
```

Sonradan öğrendiğim kısa yollar:

```bash
cat ./-
cat < -
```
