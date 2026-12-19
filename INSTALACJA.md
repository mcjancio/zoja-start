# Instalacja Zoi Start

Trzy kroki, około 5 minut. Resztę (kopię zapasową, pocztę, listę faktur, rozmowę o firmie) prowadzi sama Zoja w rozmowie, krok po kroku, w około 25 minut.

Wymagania: komputer z Windows 10 albo 11 i konto Claude z płatnym abonamentem.

## 1. Aplikacja Claude

Program instalacyjny pobierzesz z claude.ai/download. Po instalacji zaloguj się kontem, na którym masz abonament. Starszą aplikację najpierw zaktualizuj.

## 2. Folder Zoja

Rozpakuj pobrany plik ZIP. W środku jest folder `Zoja` z plikiem `CLAUDE.md`. Przenieś go tam, gdzie zostanie na lata, na przykład do `Dokumenty`: z `Pobrane` łatwo go skasować przy porządkach. Nie zmieniaj nazw plików ani folderów w środku.

## 3. Dzień dobry

1. W aplikacji Claude przejdź do zakładki do pracy na plikach (Cowork albo Code, zależnie od wersji aplikacji) i wybierz folder `Zoja` jako folder roboczy.
2. Gdy aplikacja zapyta, czy ufasz temu folderowi, potwierdź. Folder zawiera plik ustawień `.claude/settings.json`. Ten plik każe aplikacji pytać Cię o zgodę przed wysyłką, usuwaniem i łączeniem z internetem, robi kopię przed zapisem pliku i na początku rozmowy sprawdza, czy wdrożenie jest dokończone. Możesz go wcześniej przeczytać w Notatniku.
3. Napisz `dzień dobry`. Zoja się przedstawi i zaproponuje kreator `/wdrozenie`. Od tej chwili prowadzi Cię sama: prosi o jedną rzecz naraz i sprawdza, czy działa. Możesz przerwać w każdej chwili i wrócić innego dnia.

Dwie uwagi:

- Jeśli Zoja odpowiada jak zwykły Claude i nie wie, że jest Zoją, folder roboczy jest ustawiony o poziom za wysoko albo za nisko. Wybierz ten folder, w którym bezpośrednio leży `CLAUDE.md`.
- Aplikacja ma kilka trybów pracy. Zoja jest pomyślana pod ten, w którym przed wysyłką, usuwaniem i wyjściem do internetu pojawia się okienko z pytaniem. W trybie bez pytań to zabezpieczenie znika, więc go nie włączaj.

## Co zobaczysz po drodze

- Przy pierwszej kopii aplikacja może zapytać o zgodę na polecenie `powershell … narzedzia\kopia.ps1`. To skrypt z tego folderu, który pakuje folder Zoja do pliku ZIP w miejscu kopii. Niczego nie wysyła do internetu.
- Haseł nie podajesz w rozmowie. Do poczty logujesz się sam, w oknie aplikacji.
- Żeby Zoja wiedziała, kto zalega, poprosi o listę faktur wyeksportowaną z programu do faktur (CSV albo Excel) i wrzuconą do folderu `teczka`. Powie, czego szukać w Twoim programie.

## Aktualizacja do nowszej wersji

Od wersji 0.21.0 wystarczy napisać `/aktualizuj`: Zoja zapyta GitHuba o najnowsze wydanie, pokaże, co się zmieni, sprawdzi sumę pobranego pliku i po Twoim „tak” podmieni swoje instrukcje. Dane firmy zostają, a poprzednia wersja czeka w `narzedzia\poprzednia-wersja.zip` („cofnij aktualizację”).

Z wersji starszej niż 0.21.0 pierwszą aktualizację robisz ręcznie. Twoje dane są w folderach `firma`, `sprawy`, `dziennik`, `gotowe`, `teczka`. Zrób najpierw kopię (`/koniec`), a z nowej paczki skopiuj tylko: `CLAUDE.md`, `CZYTAJ.md`, `WERSJA.txt`, folder `.claude` i folder `narzedzia`. Folderów z danymi nie nadpisuj. Jeśli w folderze `firma` nie masz pliku `rachunki.md`, skopiuj go z nowej paczki.

Jeśli masz wersję 0.10.0: przed aktualizacją zmień nazwę folderu `szuflada` na `teczka`, a pliku `narzedzia\kopia-szuflady.txt` (jeśli istnieje) na `kopia-teczki.txt`. Nowe wiersze dziennika mają datę w nawiasie kwadratowym; starych nie trzeba poprawiać.

## Usunięcie

Usuń folder `Zoja` i kopie zapasowe. Nic więcej nie jest instalowane w systemie.
