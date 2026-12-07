# Kopia zapasowa folderu Zoja do pliku ZIP z datą. Folder teczka nie wchodzi do kopii.
# Użycie (z folderu Zoja):  powershell -ExecutionPolicy Bypass -File narzedzia\kopia.ps1
# Miejsce kopii: plik narzedzia\kopia.txt, jedna linia ze ścieżką (np. G:\Mój dysk\Kopie Zoja).
# Trzyma 14 najnowszych kopii, starsze usuwa.
# Z przełącznikiem -Przed: kopia sprzed dzisiejszych zmian (zoja-przed-RRRR-MM-DD.zip), najwyżej jedna dziennie,
# trzyma 7 najnowszych; gdy dzisiejsza już jest, nic nie robi. Teczki nie dotyka.
# Z przełącznikiem -Hak: to samo co -Przed, ale bez żadnej odpowiedzi i zawsze z kodem 0.
# Tak uruchamia skrypt sama aplikacja przed każdym zapisem pliku (.claude\settings.json, hooks).
# Nowa kopia jest sprawdzana (da się otworzyć i ma plik CLAUDE.md), zanim skrypt skasuje najstarsze.
# Teczka: osobna kopia w miejscu z pliku narzedzia\kopia-teczki.txt, jeśli ten plik istnieje.
param([int]$Ile = 14, [switch]$Przed, [switch]$Hak)

if ($Hak) { $Przed = $true }
function Powiedz($tekst) { if (-not $Hak) { Write-Output $tekst } }
function Koniec($kod) { if ($Hak) { exit 0 } else { exit $kod } }
trap { if ($Hak) { exit 0 }; break }

$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$zoja = Split-Path -Parent $PSScriptRoot
$plikCelu = Join-Path $PSScriptRoot "kopia.txt"

if (-not (Test-Path $plikCelu)) {
    Powiedz "BRAK: nie ustawiono miejsca kopii (plik narzedzia\kopia.txt)."
    Koniec 2
}
$cel = (Get-Content $plikCelu -Encoding UTF8 | Where-Object { $_.Trim() -ne "" } | Select-Object -First 1).Trim()
if (-not (Test-Path $cel)) {
    Powiedz "BRAK: miejsce kopii nie istnieje albo dysk jest odłączony: $cel"
    Koniec 2
}
$sep = [System.IO.Path]::DirectorySeparatorChar
$zojaPelna = (Resolve-Path $zoja).Path.TrimEnd($sep) + $sep
$celPelny = (Resolve-Path $cel).Path.TrimEnd($sep) + $sep
if ($celPelny.StartsWith($zojaPelna, [System.StringComparison]::OrdinalIgnoreCase)) {
    Powiedz "BRAK: miejsce kopii nie może leżeć w folderze Zoja."
    Koniec 2
}

$wzor = "zoja-kopia-*.zip"
$nazwa = "zoja-kopia-" + (Get-Date -Format "yyyy-MM-dd-HHmm") + ".zip"
if ($Przed) {
    $Ile = 7
    $wzor = "zoja-przed-*.zip"
    $nazwa = "zoja-przed-" + (Get-Date -Format "yyyy-MM-dd") + ".zip"
    if (Test-Path (Join-Path $cel $nazwa)) {
        Powiedz "OK: kopia sprzed dzisiejszych zmian już jest ($nazwa)."
        Koniec 0
    }
}
$zip = Join-Path $cel $nazwa
$czesc = Join-Path $cel ("czesc-" + $nazwa)
$tymczasowy = Join-Path ([System.IO.Path]::GetTempPath()) ("zoja-kopia-" + [guid]::NewGuid().ToString("N"))

try {
    New-Item -ItemType Directory -Path $tymczasowy | Out-Null
    # robocopy kopiuje wszystko poza teczką; kody 0-7 oznaczają powodzenie
    robocopy $zoja $tymczasowy /E /XD (Join-Path $zoja "teczka") /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "Kopiowanie plików nie powiodło się (kod $LASTEXITCODE)." }
    if (Test-Path $czesc) { Remove-Item $czesc -Confirm:$false }
    Compress-Archive -Path (Join-Path $tymczasowy "*") -DestinationPath $czesc -CompressionLevel Optimal
}
finally {
    if (Test-Path $tymczasowy) { Remove-Item $tymczasowy -Recurse -Force -Confirm:$false }
}

# Sprawdzenie nowej kopii, zanim cokolwiek starego zostanie skasowane
$dobra = $false
try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $arch = [System.IO.Compression.ZipFile]::OpenRead($czesc)
    $dobra = @($arch.Entries | Where-Object { $_.FullName -eq "CLAUDE.md" }).Count -eq 1
    $arch.Dispose()
} catch { $dobra = $false }
if (-not $dobra) {
    if (Test-Path $czesc) { Remove-Item $czesc -Confirm:$false }
    Powiedz "BRAK: kopia nie powstała albo nie da się jej otworzyć. Starszych kopii nie ruszono."
    Koniec 2
}
if (Test-Path $zip) { Remove-Item $zip -Confirm:$false }
Move-Item $czesc $zip

$stare = Get-ChildItem -Path $cel -Filter $wzor | Sort-Object Name -Descending | Select-Object -Skip $Ile
foreach ($s in $stare) { Remove-Item $s.FullName -Confirm:$false }

$rozmiar = [math]::Round((Get-Item $zip).Length / 1KB)
$razem = (Get-ChildItem -Path $cel -Filter $wzor).Count
if ($Przed) {
    Powiedz "OK: $nazwa ($rozmiar KB), kopii sprzed zmian w folderze: $razem"
    Koniec 0
}

# Osobna kopia teczki: miejsce w pliku narzedzia\kopia-teczki.txt (inne niż zwykła kopia).
$teczka = Join-Path $zoja "teczka"
$plikTeczki = Join-Path $PSScriptRoot "kopia-teczki.txt"
$opisTeczki = "teczka: bez kopii (brak pliku narzedzia\kopia-teczki.txt)"
if (Test-Path $plikTeczki) {
    $celS = (Get-Content $plikTeczki -Encoding UTF8 | Where-Object { $_.Trim() -ne "" } | Select-Object -First 1).Trim()
    if (-not (Test-Path $celS)) {
        $opisTeczki = "teczka: BRAK, miejsce nie istnieje albo dysk jest odłączony: $celS"
    }
    elseif (((Resolve-Path $celS).Path.TrimEnd($sep) + $sep).StartsWith($zojaPelna, [System.StringComparison]::OrdinalIgnoreCase)) {
        $opisTeczki = "teczka: BRAK, miejsce kopii nie może leżeć w folderze Zoja"
    }
    else {
        $pliki = Get-ChildItem -Path $teczka -Recurse -File | Where-Object { $_.Name -ne "O-TYM-FOLDERZE.md" }
        if (-not $pliki) { $opisTeczki = "teczka: pusta, nie ma czego kopiować" }
        else {
            $zipS = Join-Path $celS ("zoja-teczka-" + (Get-Date -Format "yyyy-MM-dd-HHmm") + ".zip")
            if (Test-Path $zipS) { Remove-Item $zipS -Confirm:$false }
            Compress-Archive -Path (Join-Path $teczka "*") -DestinationPath $zipS -CompressionLevel Optimal
            $stareS = Get-ChildItem -Path $celS -Filter "zoja-teczka-*.zip" | Sort-Object Name -Descending | Select-Object -Skip $Ile
            foreach ($s in $stareS) { Remove-Item $s.FullName -Confirm:$false }
            $opisTeczki = "teczka: OK, plików " + @($pliki).Count
        }
    }
}

Write-Output "OK: $nazwa ($rozmiar KB), kopii w folderze: $razem; $opisTeczki"
exit 0
