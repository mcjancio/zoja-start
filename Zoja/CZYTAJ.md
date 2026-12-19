# Zoja Start: jedna strona na początek

Zoja to AI CEO Twojej firmy: pilnuje codziennej pracy, a Ty jesteś jej Radą Nadzorczą. Nie jest w pełni autonomiczna: niczego nie wysyła, nie płaci i nie usuwa bez Twojego „tak”. Jej biurkiem jest ten folder na Twoim komputerze: karty klientów, cennik i dziennik to zwykłe pliki, które możesz sam otworzyć i przeczytać.

To jest wersja Start: bezpłatna i otwarta (licencja Apache 2.0). Ma pięć poleceń, kreator pierwszego uruchomienia i polecenie aktualizacji. Instalujesz ją sam według pliku `INSTALACJA.md`, który leży w pobranej paczce obok folderu Zoja.

## Pierwsza rozmowa

W aplikacji Claude wskaż folder Zoja i przywitaj się (`dzień dobry` wystarczy). Zoja zaproponuje kreator `/wdrozenie`: w około 25 minut przeprowadzi Cię przez kopię zapasową, pocztę, listę faktur i krótką rozmowę o firmie, a na końcu pokaże sprawy, które mogły uciec, i sumę faktur po terminie. Możesz przerwać w każdej chwili; następnym razem Zoja wróci do miejsca, w którym skończyliście. Pełną rozmowę o firmie (`/poznaj-firme`, 30 do 40 minut) da się dokończyć innego dnia.

## O co możesz ją poprosić

Pisz tak, jak napisałbyś do pracownika biura.

| Mówisz | Zoja |
|---|---|
| „Kto mi zalega z płatnością?” | liczy faktury po terminie i przygotowuje przypomnienia do Twojej akceptacji |
| „Co mam otwarte z klientami? Komu miałem odpisać?” | pokazuje sprawy, w których ruch jest po Twojej stronie |
| „Ile wzięliśmy ostatnio od wspólnoty przy Polnej za przegląd?” | szuka w karcie klienta i w dzienniku |
| „Dzwoniła pani Nowak, chce wycenę wymiany pieca do piątku.” | zakłada kartę sprawy z terminem |
| „Muszę zadzwonić do księgowej w sprawie leasingu.” | zapisuje i przypomina po 3 dniach |

Zoja wie tylko to, co jej powiesz albo pokażesz w plikach. Listę faktur z programu do faktur (plik CSV albo Excel) wrzuć do folderu `teczka`.

## Pięć poleceń

| Polecenie | Co robi |
|---|---|
| `/wdrozenie` | kreator pierwszego uruchomienia: prowadzi krok po kroku i sam sprawdza, czy każdy krok działa |
| `/poznaj-firme` | rozmowa o firmie, z której Zoja uczy się Twojej oferty, cen i sposobu pisania |
| `/dzien` | pokazuje, co dziś czeka: sprawy, terminy, faktury po terminie |
| `/sprawy` | wszystkie otwarte sprawy z klientami: co jest Twoim ruchem, na co czekasz, o czym zapomniano |
| `/zalegle-faktury` | lista faktur po terminie i gotowe przypomnienia do wysłania przez Ciebie |
| `/koniec` | zamyka dzień: mówi, co zostaje otwarte na jutro, i robi kopię zapasową |
| `/aktualizuj` | nowa wersja Zoi Start: pokazuje, co się zmieni, sprawdza pobrany plik i po Twoim „tak” podmienia swoje instrukcje; dane firmy zostają |

## Czego Zoja nie zrobi bez Ciebie

Nie wyśle maila, nie wystawi faktury, niczego nie opublikuje i niczego nie usunie, dopóki nie powiesz „tak”. Zawsze najpierw pokazuje szkic. Aplikacja Claude dodatkowo sama zapyta Cię o zgodę, zanim Zoja cokolwiek wyśle, usunie albo połączy się z internetem. Jeśli nie wiesz, o co chodzi w okienku, kliknij „Nie” i zapytaj Zoję.

Zoja nie zastępuje księgowej ani prawnika. Przygotowuje dla nich pytania i dokumenty.

## Niedokończone sprawy i pomysły

Gdy powiesz „muszę zadzwonić do księgowej” albo „a może by tak zrobić pakiet serwisowy”, a nie zrobicie tego od razu, Zoja to zapisze. Po 3 dniach bez ruchu przypomni, po 7 dniach przypomni drugi raz i zapyta: wracamy, przekładamy czy rezygnujemy.

## Gdzie są Twoje dane

Folder Zoja z całą wiedzą o firmie leży na Twoim komputerze i należy do Ciebie. Nikt poza Tobą nie ma jego kopii. Żeby Zoja mogła pracować, treść rozmów i to, co czyta (faktury, pliki, także te z folderu `teczka`), przetwarza Anthropic, producent Claude, na zasadach Twojego abonamentu. Dlatego do folderu nie wrzucaj dokumentacji medycznej ani akt osobowych pracowników.

Kopia zapasowa powstaje przy każdym `/koniec` w miejscu, które wskażesz; Zoja trzyma 14 ostatnich. Do tego raz dziennie, zanim Zoja cokolwiek zmieni, powstaje kopia sprzed zmian (7 ostatnich). Kopia nie cofa tego, co już wyszło z firmy, na przykład wysłanego maila. Kopie najlepiej trzymać na dysku Google, OneDrive albo drugim dysku. Folderu `teczka` w tych kopiach nie ma: ma osobną kopię, jeśli wpiszesz jej miejsce w pliku `narzedzia/kopia-teczki.txt`.

## Co kosztuje

Zoja Start jest bezpłatna. Działa na Claude, programie firmy Anthropic: abonament Claude opłacasz sam, bezpośrednio u Anthropic. IMJ nie jest powiązane z Anthropic.

## Czego w wersji Start nie ma

Pełna Zoja, którą IMJ wdraża u klienta, ma 36 poleceń. Oprócz pięciu z wersji Start są to:

- **klienci:** oferty i wyceny, przygotowanie do spotkania i notatka po nim, skrzynka ze szkicami odpowiedzi, prośby o opinie, klienci, którzy dawno nie kupili, polecenia od klientów,
- **pieniądze:** prognoza na 13 tygodni, stałe koszty i odnowienia, przegląd cen, czytanie umowy przed podpisem, większe decyzje z wariantami,
- **marketing:** kampanie, sprzedaż z datą, stałe treści (posty, newsletter, blog na WordPressie), serie maili, materiał za adres mailowy, prowadzenie i test strony firmy,
- **liczby:** cel firmy z cotygodniowym przeglądem, analiza sprzedaży, mediów społecznościowych, reklam i rynku,
- **firma:** instrukcje dla pracowników, zatrudnienie pracownika, własne umiejętności firmy, zespół pomocników, cykliczne pilnowanie zadań, notatki między rozmowami.

Do tego połączenie z pocztą na własnym hostingu i z formularzem strony, ustawienie pod Twoją firmę na wspólnym spotkaniu oraz opieka. Opis: sposobnastrone.pl/zoja.

## Gdy coś nie działa

Jeśli Zoja zmieniła coś nie tak, powiedz jej, który plik i jak miał wyglądać. Raz dziennie, przed pierwszą zmianą, powstaje kopia, z której Zoja po Twoim „tak” przywraca pojedynczy plik. Wersja Start nie ma opieki ani gwarancji: korzystasz z niej na własną odpowiedzialność. Błąd w samej paczce zgłoś w repozytorium, z którego ją pobrałeś. Pytania o wdrożenie pełnej Zoi: hello@imjinteractive.com.
