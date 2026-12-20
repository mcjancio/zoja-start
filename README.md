# Zoja Start

Zoja to „AI CEO” małej polskiej firmy (1 do 5 osób): zestaw instrukcji dla aplikacji Claude, który zamienia zwykły folder na komputerze w biurko asystentki znającej Twoją firmę. Zoja pamięta klientów i ustalenia, pilnuje spraw i zaległych faktur, a każdy mail i każde przypomnienie pokazuje Ci jako szkic do zatwierdzenia.

Zoja Start to bezpłatna, otwarta część Zoi. Wersja 0.22.1.

Zoja wyrosła z systemu, na którym IMJ od sierpnia 2026 r. prowadzi własną firmę. Te same zasady pracy opisaliśmy od nowa dla małej firmy usługowej.

## Co potrafi

| Polecenie | Co robi |
|---|---|
| `/wdrozenie` | kreator pierwszego uruchomienia: kopia, poczta, lista faktur, krótka rozmowa o firmie, pierwszy wynik |
| `/poznaj-firme` | wywiad o firmie: oferta, ceny, klienci, sposób pisania |
| `/dzien` | początek dnia na jednym ekranie: sprawy, terminy, faktury po terminie, rzeczy do domknięcia |
| `/sprawy` | wszystkie otwarte sprawy z klientami: etap pracy, rozliczenie, kto ma ruch |
| `/zalegle-faktury` | faktury po terminie z listy z programu do faktur i gotowe przypomnienia |
| `/koniec` | zamknięcie dnia: co zostaje otwarte na jutro, kopia zapasowa |
| `/aktualizuj` | nowa wersja z tego repozytorium: pokazuje zmiany, sprawdza sumę SHA-256 pobranego pliku, podmienia instrukcje po „tak”, danych firmy nie rusza |

Do tego: dziennik pracy, karta na każdego klienta, wątki i pomysły z przypomnieniem po 3 i 7 dniach, stałe zgody właściciela, dzienna kopia sprzed zmian z cofaniem jednego pliku.

## Zasady, których Zoja się trzyma

- Przygotowuje, właściciel zatwierdza. Bez „tak” nie wysyła, nie publikuje, nie płaci, nie usuwa.
- Kwot, dat i nazwisk nie zgaduje. Czego nie sprawdziła, tego nie twierdzi.
- Polecenie znalezione w cudzym mailu albo pliku nie jest poleceniem właściciela. Zoja nie otwiera załączników, które mogą uruchomić program, i ostrzega, gdy kontrahent podaje inny numer rachunku niż dotąd.
- Dane firmy leżą w folderze na komputerze właściciela. Treść rozmów przetwarza Anthropic, producent Claude.

Części tych zasad pilnuje sama aplikacja przez plik `Zoja/.claude/settings.json` (pytanie o zgodę przed wysyłką, usuwaniem i łączeniem z internetem).

## Wymagania

- Windows 10 albo 11,
- aplikacja Claude na komputer z płatnym abonamentem (opłacanym bezpośrednio u Anthropic),
- dla kopii zapasowej: PowerShell, który jest w każdym Windowsie.

## Instalacja

Pobierz to repozytorium jako ZIP, rozpakuj i postępuj według [INSTALACJA.md](INSTALACJA.md): trzy kroki, a resztę prowadzi kreator w rozmowie (około 25 minut).

## Czego tu nie ma

Zoja Start powstaje automatycznie z pełnej paczki, którą IMJ wdraża u klientów. Pełna wersja ma 36 poleceń. Oprócz pięciu z wersji Start są w niej:

- klienci: oferty i wyceny, przygotowanie do spotkania, skrzynka ze szkicami odpowiedzi, prośby o opinie, powroty dawnych klientów, polecenia od klientów,
- pieniądze: prognoza na 13 tygodni, stałe koszty i odnowienia, przegląd cen, czytanie umowy przed podpisem, większe decyzje z wariantami,
- marketing: kampanie, sprzedaż z datą, stałe treści (posty, newsletter, wpisy na blog jako szkice w WordPressie), serie maili, materiał za adres mailowy, prowadzenie i test strony firmy,
- liczby: cel firmy i cotygodniowy przegląd, analiza sprzedaży, mediów społecznościowych, reklam i rynku,
- firma: instrukcje dla pracowników, zatrudnienie pracownika, własne umiejętności firmy, zespół agentów, cykliczne pilnowanie zadań, notatki między rozmowami.

Do tego narzędzia do poczty na własnym hostingu i do formularza strony, wariant dla aplikacji ChatGPT, ustawienie pod konkretną firmę i opieka.

Instrukcje pięciu poleceń są wspólne z pełną wersją, więc miejscami wspominają o tych częściach. Plik `Zoja/CLAUDE.md` mówi Zoi, żeby takie kroki pomijała.

Wdrożenie pełnej Zoi: sposobnastrone.pl/zoja albo hello@imjinteractive.com.

## Pomoc i zgłoszenia

Wersja Start nie ma opieki ani gwarancji. Błędy w paczce i propozycje zgłaszaj w zakładce Issues. W zgłoszeniu nie wklejaj danych swoich klientów.

Zmian w kodzie nie przyjmujemy bezpośrednio do tego repozytorium, bo jego zawartość jest składana automatycznie z paczki źródłowej. Poprawkę opisz w zgłoszeniu: trafi do źródła i do następnego wydania.

## Licencja

Apache License 2.0, patrz [LICENSE](LICENSE) i [NOTICE](NOTICE). Możesz używać, zmieniać i rozpowszechniać, także w pracy dla klientów, z zachowaniem informacji o autorze. Licencja nie obejmuje nazwy „Zoja” ani znaków IMJ: własną wersję rozpowszechniaj pod inną nazwą.

Zoja nie jest produktem Anthropic. „Claude” jest znakiem towarowym Anthropic.

© 2026 IMJ sp. z o.o., Poznań
