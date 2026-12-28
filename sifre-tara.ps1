# Commit öncesi elle çalıştır: .\sifre-tara.ps1
# 32 karakterlik harf-rakam dizisi (Bandit parolası biçimi) ve private key bloğu arar.
# Bulursa çıkış kodu 1. Resimlerin içini okuyamaz.

$kok = $PSScriptRoot
$desenler = [ordered]@{
    '32 karakterlik dizi' = '(?<![A-Za-z0-9])[A-Za-z0-9]{32}(?![A-Za-z0-9])'
    'private key bloğu'   = '-----(BEGIN|END) [A-Z0-9 ]*PRIVATE KEY'
}
$bulunan = 0

function Test-Metin([string]$ad, [string]$metin) {
    $no = 0
    foreach ($satir in ($metin -split "`n")) {
        $no++
        foreach ($d in $desenler.GetEnumerator()) {
            foreach ($m in [regex]::Matches($satir, $d.Value)) {
                # Bulunan değeri ekrana tam basma
                Write-Host "UYARI  ${ad}:$no  $($d.Key): $($m.Value.Substring(0, 4))..." -ForegroundColor Red
                $script:bulunan++
            }
        }
    }
}

# 1) Klasördeki dosyalar (.git hariç)
$resimler = @()
$gitKlasoru = Join-Path $kok '.git'
foreach ($f in Get-ChildItem -LiteralPath $kok -Recurse -File -Force) {
    if ($f.FullName.StartsWith($gitKlasoru + [IO.Path]::DirectorySeparatorChar)) { continue }
    $yol = $f.FullName.Substring($kok.Length + 1)
    if ($f.Extension -match '^\.(png|jpe?g|gif|webp|bmp|pdf|mp4|zip|7z|gz)$') { $resimler += $yol; continue }
    Test-Metin $yol (Get-Content -LiteralPath $f.FullName -Raw)
    Test-Metin "$yol (dosya adı)" $yol
}

# 2) git add ile hazırlanmış hali diskteki dosyadan farklı olabilir
if (Test-Path -LiteralPath $gitKlasoru) {
    foreach ($yol in git -C $kok -c core.quotepath=false diff --cached --name-only --diff-filter=ACMR) {
        Test-Metin "$yol (git add edilmiş hali)" ((git -C $kok show ":$yol") -join "`n")
    }
}

foreach ($r in $resimler) {
    Write-Host "BAK    ${r}: içi taranmadı, gözle kontrol et." -ForegroundColor Yellow
}

if ($bulunan) {
    Write-Host "`n$bulunan uyarı. Commit atma, önce temizle." -ForegroundColor Red
    exit 1
}
Write-Host 'Temiz: parola ya da private key biçiminde bir şey bulunmadı.' -ForegroundColor Green
exit 0
