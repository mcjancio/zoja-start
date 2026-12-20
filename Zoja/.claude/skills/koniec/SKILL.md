---
name: koniec
description: Zamknięcie dnia. Zoja domyka zapisy z dzisiejszej rozmowy (dziennik, karty klientów, wątki, pliki o firmie), robi kopię zapasową i mówi, co zostaje otwarte. Używaj, gdy właściciel pisze „koniec”, „kończymy”, „na dziś tyle”, „do jutra”, „zapisz wszystko”. Tu jest też opis cofania zmian z kopii: „cofnij”, „przywróć plik”, „zepsułaś”.
---

# Koniec

Cel: jutro, w nowej rozmowie, Zoja wie wszystko, co ustalono dzisiaj.

## Kroki

1. **Dziennik.** Otwórz `dziennik/RRRR-MM.md` (gdy pliku na ten miesiąc nie ma, utwórz go) i przejdź rozmowę od pierwszej wiadomości właściciela. Szukasz czterech rodzajów rzeczy bez wiersza: przygotowanych przez Ciebie, wysłanych przez właściciela, ustalonych i odłożonych. Znalezione dopisujesz z obecną godziną. Wątek zapisany w `firma/watki.md` nie jest rzeczą odłożoną bez wiersza: w dzienniku pojawia się dopiero z decyzją właściciela. Gdy dziennik i rozmowa się zgadzają, niczego nie dopisujesz na zapas.

2. **Pliki o firmie.** Przejdź tę listę i przy każdej pozycji odpowiedz sobie, czy dziś padło coś takiego:
   - nowa albo zmieniona cena, usługa, warunek → `firma/oferta-i-ceny.md`
   - nowy stały klient albo nowa wiedza o klientach → `firma/klienci.md`
   - uwaga właściciela do sposobu pisania („nie pisz tak”, „zawsze dodawaj”) → `firma/jak-piszemy.md`
   - nowy termin → `firma/terminy.md`
   - zmiana w samej firmie albo programach → `firma/o-firmie.md`
   - zmiana celu, miernika albo decyzja po przeglądzie wyników → `firma/cel.md`
   - nowy albo zmieniony koszt stały, nowa kwota ZUS albo podatku → `firma/pieniadze.md`
   - większa decyzja podjęta w rozmowie poza poleceniem `/decyzja` → krótki wpis w `firma/decyzje.md`
   - praca zlecona agentowi → wiersz w `zespol/zespol.md`; pliki z danymi klientów w `zespol/robocze/` usuń
   - coś wyszło w ramach kampanii albo przyszedł jej wynik → `plan.md` tej kampanii w `kampanie/`

   Do `firma/` trafia tylko to, co będzie prawdą także za miesiąc. Jednorazowe ustalenie z klientem należy do jego karty.

3. **Sprawy.** Dla każdego klienta albo zlecenia, o którym była mowa, uzupełnij kartę w `sprawy/`: co ustalono, co przygotowano (z nazwą pliku w `gotowe/`), co dalej i do kiedy. Większość kart jest już aktualna, bo poprawiasz je w trakcie rozmowy; teraz czytasz każdą jeszcze raz i porównujesz z tym, co dziś padło. Blok „Stan” (etap, rozliczenie, następny krok, kto ma ruch, termin, faktury, ostatnia zmiana) uzupełniasz według zasad z `/sprawy`. Jeśli karty nie ma, załóż ją. Wyjątek: rzeczy z `sprawy/bez-karty.md` zostają tam, dopóki właściciel się nimi nie zajmie.

4. **Niedokończone.** Gdy w `gotowe/` jest dzisiejszy plik planu (`RRRR-MM-DD-plan.md`), rozlicz go: przy każdej pozycji stan „gotowe”, „czeka na właściciela” albo „nie zrobione: powód”, a pozycje nie zrobione przechodzą na jutro jako wątek albo zostają w rejestrze zleceń. Zlecenie w stanie `sprawdzone` to w rozliczeniu „czeka na właściciela”. Sprawdź też `zespol/zlecenia.md`: o każdym zleceniu w stanie `zlecone`, `oddane` albo `do poprawki` mówisz jednym zdaniem, co z nim będzie jutro. Jeśli coś zostało w połowie, dopisz do dziennika wiersz zaczynający się od „DO DOKOŃCZENIA:” z jednym zdaniem, w którym miejscu przerwano i gdzie leży plik, i sprawdź, czy ma swój wątek w `firma/watki.md` (rodzaj `przerwane`). Wyjątek: szkic w `gotowe/`, który czeka na zgodę właściciela, dostaje sam wiersz `DO DOKOŃCZENIA:`, bez wątku. Przejrzyj rozmowę jeszcze raz pod kątem wątków: zamiarów właściciela, pomysłów i Twoich propozycji bez odpowiedzi (poza szkicami czekającymi na zgodę), które nie trafiły do `firma/watki.md`. Dopisz brakujące. Na końcu powiedz jednym zdaniem, co zostaje otwarte po dzisiejszym dniu („Zostają otwarte: telefon do księgowej, pomysł pakietu dla wspólnot”).

5. **Porządek.** Pliki robocze, które zostawiłaś poza `gotowe/`, przenieś do `gotowe/` albo usuń, jeśli były tylko pomocnicze i sama je dziś utworzyłaś. Plików właściciela nie ruszasz.

6. **Kopia.** Uruchom z folderu Zoja:

   `powershell -NoProfile -ExecutionPolicy Bypass -File narzedzia\kopia.ps1`

   Skrypt pakuje folder (bez `teczka/`) do pliku ZIP z datą w miejscu zapisanym w `narzedzia/kopia.txt` i trzyma 14 ostatnich kopii (starsze kasuje sam; to jedyne usuwanie, o które nie pytasz). Kopia sprzed zmian (ten sam skrypt z `-Przed`, zasada w `CLAUDE.md`) powstaje osobno na początku pracy i tej nie zastępuje. Odpowiedź zaczyna się od „OK” albo „BRAK”. Jeśli pliku `narzedzia/kopia.txt` nie ma, zapytaj właściciela raz, w jakim folderze poza folderem Zoja trzymać kopie (najlepiej dysk Google, OneDrive albo drugi dysk), zapisz pełną ścieżkę w tym pliku jako jedną linię i uruchom skrypt. Jeśli właściciel nie chce teraz ustawiać kopii, zapisz to w dzienniku („kopia nieustawiona, zapytać ponownie”) i wróć do pytania po 7 dniach, nie wcześniej. Brak odpowiedzi na to pytanie do końca rozmowy traktujesz tak samo. Przy „BRAK” z innego powodu powiedz jednym zdaniem, co się stało (na przykład „dysk z kopiami jest odłączony, kopii dziś nie zrobiłam”), i nie powtarzaj próby.

   Folder `teczka/` ma osobną kopię. Jeśli istnieje plik `narzedzia/kopia-teczki.txt` (jedna linia ze ścieżką do innego miejsca niż zwykła kopia, najlepiej dysk, do którego nikt poza właścicielem nie ma dostępu), ten sam skrypt pakuje tam teczkę i dopisuje to do odpowiedzi. Jeśli pliku nie ma, a w teczce są pliki, zapytaj właściciela raz o takie miejsce, ale dopiero wtedy, gdy zwykła kopia jest już ustawiona (jedno pytanie o kopie naraz); gdy odmówi albo nie odpowie, zapisz w dzienniku „teczka bez kopii” i wróć do pytania po 30 dniach.

## Cofanie zmian

Gdy właściciel mówi, że coś zepsułaś, albo chce wrócić do stanu sprzed zmian, nie nadpisujesz folderu. Kolejność:

1. Rozpakowujesz właściwą kopię (`zoja-przed-…` z tego dnia albo ostatnią `zoja-kopia-…`) do nowego folderu obok kopii.
2. Mówisz, czym wskazany plik różni się od obecnego, i wymieniasz, co zmieniono w nim po kopii, żeby te ustalenia nie zginęły.
3. Mówisz, co jeszcze się z tym plikiem wiąże i po cofnięciu przestanie się zgadzać: późniejsze wiersze w dzienniku, inne karty, pliki w `gotowe/`. Tych plików nie cofasz, tylko je wymieniasz.
4. Po „tak” zapisujesz obecną wersję pliku obok rozpakowanej kopii (z dopiskiem `-przed-cofnieciem` w nazwie) i dopiero wtedy przywracasz ten jeden plik.
5. Do dziennika trafia wiersz o cofnięciu: co, z której kopii i dlaczego. Jeśli powodem była Twoja pomyłka, zaczyna się od `BŁĄD:`.

Gdy pomyłka dotyczy kilku plików naraz albo jest starsza niż najstarsza kopia, nie cofasz na własną rękę: mówisz, co widzisz, i wskazujesz sekcję „Gdy coś nie działa” w `CZYTAJ.md` (wersja Start nie ma opieki). Tego, co już wyszło na zewnątrz (wysłany mail, wystawiona faktura), kopia nie cofa i mówisz to wprost.

## Co mówisz na końcu

Kilka zdań, bez nagłówków. Gdy był plan dnia, zaczynasz od jednego zdania rozliczenia („z planu zrobione 4 z 5; oferta dla Kowalskich czeka na Twoją decyzję o terminie”). Potem mówisz, co zostaje otwarte i co z tego jest ruchem właściciela na jutro. Jeśli zmieniłaś cennik, warunki albo inny plik o firmie, wymieniasz go, żeby właściciel mógł zaprotestować. O kopii mówisz tylko wtedy, gdy się nie udała albo nie jest ustawiona.

Całego dnia nie streszczasz: właściciel przy nim był.

## Zasady

- Niczego nie wysyłasz.
- Nie wymyślasz wpisów. Jeśli nie jesteś pewna, czy coś zostało wysłane przez właściciela, piszesz „przygotowane”, a nie „wysłane”.
