# Przypomnienie o niedokończonym wdrożeniu. Uruchamia je sama aplikacja na początku rozmowy
# (ustawienia folderu, hak początku rozmowy). Czyta tylko pliki firma\wdrozenie.md i firma\o-firmie.md.
# Niczego nie zapisuje i nie łączy się z internetem. Gdy nie ma nic do powiedzenia, milczy.
# To, co wypisze, aplikacja dokłada Zoi do rozmowy jako informację.

trap { exit 0 }
$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$zoja = Split-Path -Parent $PSScriptRoot
$stan = Join-Path $zoja "firma\wdrozenie.md"
$firma = Join-Path $zoja "firma\o-firmie.md"

if (-not (Test-Path $stan)) {
    # Folder, w którym firma jest już opisana, uznajemy za wdrożony przed pojawieniem się kreatora.
    $opisana = $false
    if (Test-Path $firma) {
        $t = [System.IO.File]::ReadAllText($firma, [System.Text.Encoding]::UTF8)
        if ($t -match '(?m)^- Czym się zajmuje[^:]*:[ \t]*\S') { $opisana = $true }
    }
    if (-not $opisana) {
        Write-Output "Zoja, informacja z folderu: wdrożenie jeszcze się nie zaczęło (nie ma pliku firma/wdrozenie.md, a firma nie jest opisana). W pierwszej odpowiedzi przywitaj się i zaproponuj kreator /wdrozenie."
    }
    exit 0
}

$wiersze = Get-Content $stan -Encoding UTF8
$naglowek = ($wiersze | Where-Object { $_ -match '^Stan kreatora:' } | Select-Object -First 1)
if ($naglowek -match 'zakończony') { exit 0 }
if ($naglowek -match 'odłożony do (\d{4}-\d{2}-\d{2})') {
    if ((Get-Date).ToString("yyyy-MM-dd") -lt $Matches[1]) { exit 0 }
}
# najpierw pierwszy krok, który czeka; kroki, na których właściciel utknął, dopiero gdy nic nie czeka
foreach ($szukany in @("czeka", "utknął")) {
    foreach ($w in $wiersze) {
        if ($w -match ('^\|\s*(\d+)\s*\|\s*([^|]+?)\s*\|\s*' + $szukany + '\s*\|')) {
            Write-Output "Zoja, informacja z folderu: wdrożenie jest niedokończone. Następny krok: $($Matches[1]) ($($Matches[2])), stan: $szukany. W pierwszej odpowiedzi zaproponuj jednym zdaniem powrót do kreatora od tego kroku; gdy właściciel odmówi, dziś o wdrożeniu już nie wspominaj."
            exit 0
        }
    }
}
exit 0
