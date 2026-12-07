# Instalacja Zoi Start (około 15 minut)

Wymagania: komputer z Windows 10 albo 11 i konto Claude z płatnym abonamentem.

## 1. Aplikacja Claude

Program instalacyjny pobierzesz z claude.ai/download. Po instalacji zaloguj się kontem, na którym masz abonament. Starszą aplikację najpierw zaktualizuj.

## 2. Folder Zoja

1. Rozpakuj pobrany plik ZIP.
2. W środku jest folder `Zoja` z plikiem `CLAUDE.md`. Przenieś go tam, gdzie zostanie na lata, na przykład do `Dokumenty`: z `Pobrane` łatwo go skasować przy porządkach.
3. Nie zmieniaj nazw plików ani folderów w środku.

## 3. Otwarcie folderu w aplikacji

1. W aplikacji Claude przejdź do zakładki do pracy na plikach (Cowork albo Code, zależnie od wersji aplikacji).
2. Wybierz folder `Zoja` jako folder roboczy.
3. Gdy aplikacja zapyta, czy ufasz temu folderowi, potwierdź. Folder zawiera plik ustawień `.claude/settings.json`, który każe aplikacji pytać Cię o zgodę przed wysyłką, usuwaniem i łączeniem z internetem, oraz uruchamia kopię przed zapisem pliku. Możesz go wcześniej przeczytać w Notatniku.
4. Aplikacja ma kilka trybów pracy. Zoja jest pomyślana pod ten, w którym przed wysyłką, usuwaniem i wyjściem do internetu pojawia się okienko z pytaniem. W trybie bez pytań to zabezpieczenie znika, więc go nie włączaj.

## 4. Pierwsza rozmowa

Napisz `dzień dobry`. Zoja powinna się przedstawić i zaproponować `/poznaj-firme`. Jeśli odpowiada jak zwykły Claude i nie wie, że jest Zoją, folder roboczy jest ustawiony o poziom za wysoko albo za nisko: wybierz ten folder, w którym bezpośrednio leży `CLAUDE.md`.

## 5. Kopia zapasowa

Przy pierwszym `/koniec` Zoja zapyta, gdzie trzymać kopie. Wskaż folder na dysku Google, OneDrive albo na drugim dysku. Kopia na tym samym dysku nie ochroni przed jego awarią.

Przy pierwszym uruchomieniu kopii aplikacja może zapytać o zgodę na polecenie `powershell … narzedzia\kopia.ps1`. To skrypt z tego folderu, który pakuje folder Zoja do pliku ZIP w miejscu kopii. Niczego nie wysyła do internetu.

## 6. Lista faktur

Żeby Zoja wiedziała, kto zalega, wyeksportuj z programu do faktur listę faktur (CSV albo Excel) i wrzuć plik do folderu `teczka`. Potem napisz „kto mi zalega?”.

## Aktualizacja do nowszej wersji

Twoje dane są w folderach `firma`, `sprawy`, `dziennik`, `gotowe`, `teczka`. Przy aktualizacji zrób najpierw kopię (`/koniec`), a z nowej paczki skopiuj tylko: `CLAUDE.md`, `CZYTAJ.md`, `WERSJA.txt`, folder `.claude` i folder `narzedzia`. Folderów z danymi nie nadpisuj.

Jeśli masz wersję 0.10.0: przed aktualizacją zmień nazwę folderu `szuflada` na `teczka`, a pliku `narzedzia\kopia-szuflady.txt` (jeśli istnieje) na `kopia-teczki.txt`. Nowe wiersze dziennika mają datę w nawiasie kwadratowym; starych nie trzeba poprawiać.

## Usunięcie

Usuń folder `Zoja` i kopie zapasowe. Nic więcej nie jest instalowane w systemie.
