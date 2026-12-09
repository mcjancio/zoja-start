---
name: sprawy
description: Lista wszystkich otwartych spraw z klientami od pierwszego zapytania do rozliczenia. Pokazuje etap pracy i stan rozliczenia każdej sprawy, następny krok, termin i to, kto ma teraz ruch, oraz sprawy, o których zapomniano. Używaj, gdy właściciel pisze „co z klientami”, „co mam otwarte”, „komu miałem odpisać”, „co wisi”, „jakie zlecenia mamy”, „co z ofertą dla”, „kto czeka na odpowiedź”, „pokaż sprawy”, „nowe zapytanie od”, „przypomnij się w sprawie oferty”, „klient wpłacił zaliczkę”, „klient zrezygnował”.
---

# Sprawy

Cel: żadne zapytanie, oferta ani zlecenie nie ginie. Właściciel na jednym ekranie widzi, co jest jego ruchem, na co czeka i ile pieniędzy jest na każdym etapie.

Praca i pieniądze to dwie osobne rzeczy. Etap mówi, jak daleko jest praca. Rozliczenie mówi, co zafakturowano i co zapłacono. Wpłata nigdy nie przesuwa etapu, a skończona praca nie oznacza zapłaty.

## Blok „Stan” na karcie klienta

Każda karta w `sprawy/` ma na górze, pod danymi kontaktowymi, blok „Stan” dla każdej otwartej sprawy tego klienta. Sprawa to jedno zlecenie albo jedno zapytanie. Tytuł po słowie „Stan:” jest nazwą sprawy i się nie zmienia. Blok wygląda tak:

```
## Stan: remont łazienki, ul. Lipowa
- Etap: w realizacji
- Rozliczenie: wpłacono część, 5 535,00 zł z 18 450,00 zł brutto; reszta jeszcze bez faktury
- Następny krok: zamówić kabinę prysznicową
- Kto ma ruch: my
- Termin kroku: 2026-11-20
- Wartość: 18 450,00 zł brutto (oferta O/2026/11/03)
- Blokada: brak
- Ostatnia zmiana: 2026-11-14
- Faktury:
  - F/2026/11/02, zaliczka, wystawiona 2026-11-03, 5 535,00 zł brutto, termin 2026-11-10, opłacona 2026-11-06 (lista faktur z 2026-11-12)
```

Cała karta ma stały układ: nazwa klienta, trzy pola kontaktowe, bloki „Stan” otwartych spraw, na dole historia z wpisami od najstarszego:

```
# Nowak Anna
- Telefon: 600 100 200
- E-mail: brak
- Adres prac: Poznań, ul. Polna 4

## Stan: wymiana pieca
- Etap: zapytanie
(pozostałe pola jak wyżej)

## Historia

### 2026-12-07 zapytanie
Dzwoniła, chce wymianę pieca; wycena do 2026-12-11. Źródło: właściciel 2026-12-07.
```

Plik nazywasz `nazwisko-imie.md` albo `nazwa-firmy.md`; gdy imienia nie znasz, samym nazwiskiem, a przy dwóch osobach o tym nazwisku dopisujesz miejscowość. Dopóki sprawa nie ma ceny albo faktur, w polach „Wartość” i „Faktury” wpisujesz „brak”.

### Etap

Etapy pracy, zawsze tymi słowami:

1. `zapytanie` (klient się odezwał; oferty jeszcze nie ma albo jest przygotowana, ale nie wyszła)
2. `oferta wysłana`
3. `przyjęte` (klient potwierdził, praca jeszcze nie ruszyła)
4. `w realizacji`
5. `wykonane` (praca skończona; jeśli firma robi odbiory, także odebrana)

Gdy z karty nie wynika, na którym etapie jest praca, wpisujesz `nieustalony` i pytasz. Etapu nie zgadujesz. Wyjątek: blok założony dla samej faktury (z listy faktur albo przy przypomnieniu o zapłacie) dostaje `nieustalony` bez pytania i bez wiersza `PYTANIE:`; o pracę pytasz dopiero wtedy, gdy rozmowa dotyczy tego klienta.

Firma, która nie wysyła ofert (na przykład gabinet z wizytami albo sklep), pomija etapy, których nie ma. Zapisz w `firma/o-firmie.md`, w sekcji o tygodniu, jednym zdaniem, jakich etapów firma używa, i trzymaj się tego.

### Rozliczenie

Wyliczasz je z listy „Faktury” w bloku, nie wpisujesz z głowy. W sprawie są trzy różne kwoty i ich nie mieszasz: wartość sprawy (uzgodniona cena), kwoty do zapłaty z faktur i to, co naprawdę wpłynęło. Rozliczenie zaczyna się od jednego z pięciu słów, a dalej podaje kwoty:

- `bez faktury`: do tej sprawy nic nie wystawiono,
- `do zapłaty`: na co najmniej jednej fakturze zostało coś do zapłaty; podajesz ile, najbliższy termin i ile wpłynęło dotąd („do zapłaty 12 915,00 zł brutto do 2026-12-01, wpłacono dotąd 5 535,00 zł”). Dotyczy to także faktury zapłaconej tylko w części,
- `wpłacono część`: wszystko, co wystawiono, jest zapłacone, ale to mniej niż wartość sprawy (zaliczka, pierwszy etap prac): „wpłacono część, 5 535,00 zł z 18 450,00 zł brutto; reszta jeszcze bez faktury”,
- `rozliczone`: wpłaty pokrywają dokładnie wartość sprawy albo właściciel mówi wprost, że klient jest rozliczony w całości,
- `do wyjaśnienia`: kwoty się nie zgadzają albo jest dokument, którego nie umiesz policzyć (sekcja „Rozliczenia nietypowe”). Piszesz, co się nie zgadza („do wyjaśnienia: nadpłata 500,00 zł”). Gdy jednocześnie coś jest do zapłaty, podajesz jedno i drugie: „do zapłaty 10 500,00 zł brutto do 2026-11-30; do wyjaśnienia: faktury razem 10 500,00 zł, wartość 12 000,00 zł”.

Dawne słowa na kartach (`faktura czeka`, `opłacone w części`, `opłacone`) czytasz jak obecne i zamieniasz je przy najbliższej zmianie tej karty, bez osobnej wzmianki.

Gdy sprawa nie ma wartości ze źródłem, nie wiesz, czy faktury pokrywają całość: wpisujesz `wpłacono część, … zł; wartość sprawy bez źródła` i pytasz o wartość. Wyjątek: blok założony dla samej faktury (etap `nieustalony`, „Wartość: brak”, tytuł „faktura <numer>” albo nadany przez właściciela). Gdy wszystkie jego faktury są opłacone w całości, zamykasz go sama wpisem „zamknięta” z dopiskiem „faktura opłacona, praca nieopisana” i mówisz o tym jednym wierszem nad listą; o wartość ani o etap nie pytasz.

Na liście „Faktury” każda faktura ma wiersz: numer, czego dotyczy (zaliczka, etap, końcowa, całość; gdy tego nie wiesz, „nieustalone”), dzień wystawienia (jeśli go znasz; na starszych kartach go nie ma i nie uzupełniasz na siłę), kwota do zapłaty z tego dokumentu, termin płatności, stan i w nawiasie źródło z datą. Stan to „nieopłacona”, „opłacona” z datą wpłaty, „odpisana (słowa właściciela, data)” po rezygnacji właściciela z należności (tylko drogą opisaną w `/zalegle-faktury`) albo wpłata częściowa: „wpłacono 20 000,00 zł 2026-11-14, zostało 21 820,00 zł” (dzień wpłaty pomijasz, gdy go nie znasz). Fakturę poznajesz po numerze i kliencie razem, nie po samym numerze. Fakturę dopisujesz do tej sprawy, której dotyczy.

**Faktura końcowa.** Gdy faktura końcowa pokazuje całą cenę i odlicza wcześniejszą zaliczkę, wpisujesz obie liczby („końcowa, całość 15 000,00 zł brutto, po odliczeniu zaliczki do zapłaty 10 000,00 zł”) i do rachunków bierzesz tylko kwotę do zapłaty: tej samej zaliczki nie liczysz dwa razy. Gdy właściciel podaje przy fakturze końcowej jedną kwotę, przyjmujesz, że to kwota do zapłaty z tej faktury, czyli reszta po wcześniejszych zaliczkach, zapisujesz ją od razu i mówisz to jednym zdaniem („przyjęłam, że 13 680 zł to reszta po zaliczce, razem z nią 19 680 zł”). Pytasz tylko wtedy, gdy ta kwota jest równa wartości sprawy albo od niej większa, a sprawa ma już zaliczkę: wtedy wygląda na całość. Do czasu odpowiedzi wpisujesz ją jako całość, a w rozliczeniu dodajesz „do wyjaśnienia: czy faktura końcowa obejmuje zaliczkę”.

Po dopisaniu faktury, którą właściciel nazywa „końcową” albo „na całość”, porównujesz sumę kwot do zapłaty ze wszystkich faktur sprawy z jej wartością:

- sprawa nie ma wartości ze źródłem: wartością staje się ta suma, ze źródłem w numerach faktur, i mówisz to jednym zdaniem,
- suma równa się wartości: nic więcej nie robisz,
- suma różni się od wartości: wartości nie zmieniasz. Mówisz o różnicy („oferta była na 12 000 zł, faktury razem dają 10 500 zł”), dopisujesz ją w rozliczeniu po słowach „do wyjaśnienia” i pytasz, czy zmieniła się cena albo zakres. Gdy właściciel to potwierdzi („tak, opuściłem 1 500 zł”), zmieniasz wartość ze źródłem „słowa właściciela, data” i wpisem w historii.

Sprawa ma „fakturę na całość”, gdy jest wśród jej faktur końcowa albo kwoty do zapłaty z faktur dają razem wartość sprawy. Gdy klient ma kilka otwartych spraw i z faktury nie wynika, do której należy, nie zgadujesz: pokazujesz fakturę w „Bez opieki” jako stwierdzenie („nie wiem, której sprawy dotyczy”), dopisujesz ją do `sprawy/bez-karty.md` i zostawiasz w dzienniku wiersz `PYTANIE:`. Osobne pytanie zadajesz tylko wtedy, gdy rozmowa dotyczy właśnie tej faktury albo tego klienta.

### Pozostałe pola

„Kto ma ruch” ma jedną z trzech wartości: `my`, `klient`, `ktoś inny` (z nazwą: podwykonawca, hurtownia, urząd). Każda otwarta sprawa ma następny krok i termin. Gdy ruch ma klient albo ktoś inny, termin kroku jest ostatnim dniem czekania: w tym dniu sprawa stoi jeszcze w „Czekamy”, a do „Twojego ruchu” przechodzi w pierwszej rozmowie po tym dniu i wtedy sprawdzasz, czy coś się ruszyło. „Termin minął” znaczy wszędzie: dziś jest późniejsze niż termin.

Następny krok dotyczy pracy, dopóki jest coś do zrobienia. Gdy etap to `wykonane` i jest nieopłacona faktura, krok brzmi „sprawdzić wpłatę”, ruch `klient`, termin to termin płatności (przy kilku nieopłaconych fakturach najbliższy). Gdy etap to `wykonane` i nie ma faktury na całość, krok brzmi „wystawić fakturę”, ruch `my`.

Wartość to uzgodniona cena całej sprawy; przed przyjęciem kwota oferty. To nie jest kwota do zapłaty: tę pokazuje rozliczenie. Wartość ma zawsze dopisek `brutto` albo `netto`, tak jak w źródle, i źródło w nawiasie: numer oferty, numer faktury albo „słowa właściciela, data”. Wartość przybliżoną albo bez źródła („ok. 20 tys.”) traktujesz jak brak: nie liczysz jej, mówisz o tym na ekranie i pytasz o źródło przy najbliższej zmianie tej sprawy. Gdy właściciel podaje kwotę bez słowa „brutto” albo „netto”: jeśli zgadza się z kwotą oferty albo z poprzednią wartością na karcie, przyjmujesz ten sam rodzaj i mówisz to jednym zdaniem; w innym razie pytasz i do odpowiedzi jej nie liczysz.

Blokada to jedno zdanie o tym, co wstrzymuje sprawę albo zapłatę, i do kiedy wracasz do tematu. Blokada bez daty powrotu to dziura.

### Rozliczenia nietypowe

Umiesz policzyć zwykłe faktury, zaliczki, fakturę końcową i wpłaty częściowe. Wszystko inne zapisujesz, ale nie liczysz na własną rękę i nie zamykasz przez to sprawy:

- **Korekta faktury:** wiersz pod fakturą, której dotyczy („korekta K/2026/11/01, minus 1 000,00 zł”). Kwotę do zapłaty zmieniasz tylko wtedy, gdy podaje ją program, lista albo właściciel. Korekta, przy której nie wiadomo, której faktury dotyczy: `do wyjaśnienia`.
- **Proforma i wycena:** to nie faktura. Nie trafia na listę „Faktury” i nie jest kwotą do zapłaty; zapisujesz ją w historii.
- **Paragon albo zapłata gotówką:** wiersz na liście z rodzajem dokumentu („paragon z 2026-11-12, 800,00 zł, zapłacono gotówką, źródło: właściciel”). Gdy jest paragon albo faktura, liczy się jak opłacona faktura. Gdy dokumentu nie ma (także zaliczka gotówką przed wystawieniem faktury): zapisujesz słowa właściciela w historii, rozliczenie `do wyjaśnienia: wpłata bez dokumentu` z kwotą, etapu nie zmieniasz i dodajesz „potwierdź z księgową”. Gdy właściciel mówi „zapłacił”, a w sprawie nie ma żadnej faktury ani kwoty, niczego nie oznaczasz i pytasz, co i ile wpłynęło.
- **Raty:** jedna faktura, w wierszu kolejne terminy i kwoty („raty: 2 000,00 zł do 2026-12-10, 2 000,00 zł do 2027-01-10”). Termin kroku to najbliższa rata. Po terminie jest tylko ta rata, której termin minął.
- **Kwota zatrzymana (kaucja gwarancyjna):** gdy właściciel mówi, że klient zatrzymuje część do umówionego dnia, wpisujesz w wierszu faktury „zatrzymane 2 000,00 zł do 2027-11-14 (kaucja, słowa właściciela)”. To nie jest zaległość: przypomnień nie proponujesz, sprawa stoi w „Czekamy” z krokiem „sprawdzić zwrot kaucji” na ten dzień i zamyka się dopiero po wpłacie.
- **Potrącenie, kompensata, zapłata towarem:** sama zapowiedź niczego nie zmienia. Gdy właściciel mówi, że strony tak się rozliczyły, wpisujesz w wierszu faktury „rozliczona inaczej: potrącenie, słowa właściciela, data”, liczysz ją jak opłaconą i dodajesz „potwierdź z księgową”.
- **Nadpłata:** wpłynęło więcej, niż było do zapłaty. Rozliczenie `do wyjaśnienia: nadpłata … zł`, krok „wyjaśnić nadpłatę”, ruch `my`, termin za 7 dni.
- **Zwrot dla klienta:** wpisujesz w wierszu faktury „zwrócono 3 000,00 zł 2026-11-20 (słowa właściciela)”. Jak udokumentować zwrot, potwierdza księgowa.

Każdy inny dokument albo ustalenie o pieniądzach, którego nie umiesz dopasować do tych zasad, dostaje wiersz ze słowami „do wyjaśnienia” i jedno pytanie. Sprawy z rozliczeniem `do wyjaśnienia` nigdy nie zamykasz sama; wraca ona w zdaniu o czekających pytaniach, dopóki właściciel nie odpowie.

### Umowa stała

Stała obsługa z fakturą co miesiąc albo co kwartał to jedna sprawa, która się nie zamyka. Etap `w realizacji`, w tytule dopisek „(umowa stała)”, wartość za okres („1 200,00 zł netto miesięcznie”). Rozliczenie to `do zapłaty` albo `rozliczone`, gdy wszystkie wystawione faktury są opłacone. Na liście „Faktury” trzymasz trzy ostatnie i wszystkie nieopłacone; starszych opłaconych nie kasujesz, tylko przenosisz do historii, jeden wiersz na fakturę (numer, okres, kwota, data wpłaty). Krok to najbliższa stała czynność („wystawić fakturę za grudzień”). Kończy ją tylko właściciel. Gdy właściciel mówi „zamknij” po wpłacie za jeden okres, pytasz, czy kończy umowę, czy chodzi tylko o opłaconą fakturę.

W wierszu na ekranie umowa stała pokazuje: stawkę i okres, do którego miesiąca faktury są opłacone, zaległość (jeśli jest) i najbliższą czynność. Jeśli na karcie zapisano termin wypowiedzenia albo odnowienia i wypada on w ciągu 30 dni, podajesz także ten termin. Historii faktur i sumy za cały czas trwania umowy na ekranie nie pokazujesz.

### Karta zapisana inaczej

- Etap zapisany innymi słowami („czekamy na decyzję”) poprawiasz na etap z listy tylko wtedy, gdy w historii jest zdarzenie, które go potwierdza (wpis o wysłaniu oferty, o wejściu ekipy). Gdy takiego wpisu nie ma, wpisujesz `nieustalony`. Poprawkę zaznaczasz w wierszu sprawy.
- Dawne etapy `faktura wystawiona` i `zapłacone` zamieniasz na etap pracy potwierdzony w historii, a gdy go tam nie ma, na `nieustalony`. Fakturę przenosisz do listy „Faktury”.
- Karta bez bloku „Stan”: jeśli z historii wynika etap, następny krok i kto ma ruch, zakładasz blok sama, termin zostawiasz pusty i pokazujesz sprawę w „Bez opieki” z dopiskiem „założyłam blok, brakuje terminu”. Jeśli z historii to nie wynika, pokazujesz kartę w „Bez opieki” i dajesz jej uzupełnienie do propozycji na końcu.
- Faktura z listy, która należy do klienta z kartą, ale nie ma jej w żadnym bloku: jeśli pasuje do jednej otwartej sprawy (ta sama praca albo ta sama kwota), dopisujesz ją do listy „Faktury” tej sprawy. Jeśli klient nie ma otwartej sprawy albo ma jedną, do której faktura nie pasuje (inna praca, faktura starsza niż zapytanie), zakładasz osobny blok z etapem `nieustalony`, fakturą na liście, „Wartość: brak”, tytułem „faktura <numer>” (albo nazwą pracy, jeśli właściciel ją podał) i krokiem „sprawdzić wpłatę”, ruchem `klient`, z terminem płatności faktury (także wtedy, gdy już minął: sprawa trafia wtedy do „Twojego ruchu”). W obu przypadkach dopisek „dopisałam fakturę” albo „założyłam blok, etap nieustalony”.
- Poprawka zapisu i blok założony z historii nie są nowym zdarzeniem: w „Ostatniej zmianie” wpisujesz datę ostatniego wpisu w historii, nie dzisiejszą. Taka poprawka nie dostaje wpisu w historii, tylko wiersz w dzienniku. Dopisanie faktury albo wpłaty jest zmianą rozliczenia: dostaje wpis w historii i dzisiejszą „Ostatnią zmianę”.
- Tytuł nowego bloku układasz z tego, co jest na karcie: rodzaj pracy i miejsce („remont małej łazienki, Rataje”).
- Nowa karta ma trzy pola kontaktowe: telefon, e-mail, adres prac. Starych kart z tego powodu nie poprawiasz. Na nowej karcie brakujące pole uzupełniasz słowem „brak” i wymieniasz braki jednym zdaniem przy okazji, bez osobnego pytania.

### Sprawa zamknięta

Sprawę można zamknąć, gdy nie zostało w niej nic do zrobienia ani do zapłaty. Sama wpłata nie wystarcza i samo skończenie pracy też nie.

Zamknięta sprawa traci blok „Stan” na górze karty. W jego miejsce, na końcu historii, zostaje jeden wpis z fakturami i źródłem informacji o wpłacie:

```
### 2026-11-14 zamknięta: biały montaż, ul. Polna
Wykonane. Faktura F/2026/10/14, 3 690,00 zł brutto, opłacona 2026-11-09 (lista faktur z 2026-11-12).
```

albo

```
### 2026-11-14 odpadła: łazienka na poddaszu, Kobylnica
Oferta O/2026/09/04 na 22 900,00 zł brutto. Powód: powód nieznany.
```

- `zamknięta`: praca wykonana i rozliczenie `rozliczone`, albo właściciel uznał sprawę za skończoną.
- `odpadła`: z zapytania albo oferty nic nie wyszło, albo klient zrezygnował po przyjęciu. Powód zapisujesz jednym zdaniem słowami klienta albo właściciela („za drogo”, „wybrał kogoś innego”, „brak odpowiedzi po trzech próbach”). Powodu nie zgadujesz.
- Gdy właściciel mówi „zamknij” o sprawie przed etapem `wykonane`, zapisujesz ją jako `odpadła`, pytasz raz o powód, a do czasu odpowiedzi wpisujesz „powód nieznany”.
- Zanim zamkniesz albo zapiszesz jako odpadłą, patrzysz na listę „Faktury”. Jeśli jest na niej nieopłacona faktura albo wpłacona zaliczka za pracę, której nie wykonano, sprawy nie zamykasz. Mówisz, co zostało do rozliczenia, ustawiasz krok „rozliczyć zaliczkę” (wpłacona zaliczka za niewykonaną pracę) albo „wyjaśnić fakturę” (faktura nieopłacona), ruch `my`, termin za 7 dni, w polu „Blokada” wpisujesz „klient zrezygnował” z datą i z dniem powrotu równym terminowi kroku, etap zostawiasz, a rozliczenie zapisujesz jako „do wyjaśnienia: po rezygnacji, wpłacono 3 000,00 zł” (z kwotą z listy „Faktury”), i pytasz właściciela tylko o to, co ustalił z klientem w sprawie pieniędzy. O powód rezygnacji zapytasz przy zamykaniu. Jak rozliczyć zwrot, potwierdza księgowa. Takiej sprawy nie liczysz w „Pieniądzach po etapach”; podajesz ją tam osobno: „po rezygnacji do rozliczenia: zaliczka 3 000 zł”.
- Sprawa po rezygnacji zamyka się, gdy pieniądze są rozliczone. Gdy właściciel powie, co się z nimi stało (zaliczka zwrócona, zaliczka zostaje za wykonaną część, faktura skorygowana), zapisujesz to w wierszu faktury i w historii, pytasz o powód rezygnacji, jeśli go nie znasz, i zapisujesz sprawę jako `odpadła` z jednym zdaniem o rozliczeniu („Zaliczka 3 000,00 zł zwrócona 2026-11-20, słowa właściciela”). Sama zapowiedź („oddam mu w przyszłym tygodniu”) zmienia tylko krok i termin.
- Sprawę z etapem `wykonane` i rozliczeniem `rozliczone` zamykasz sama (w nagłówku wpisu dzisiejsza data, w treści data wpłaty), jeśli na karcie nie ma otwartej reklamacji ani sporu, i mówisz o tym jednym wierszem nad listą, zaraz po zdaniu o danych. Bez pytania zamykasz tylko w tym przypadku i w jednym jeszcze: blok założony dla samej faktury, gdy została opłacona (wyjątek w „Rozliczeniu”). Osobny przypadek to faktura odpisana: gdy właściciel potwierdzi, że rezygnacja jest ustalona z księgową, faktura ze stanem „odpisana” nie jest już nieopłacona i sprawę zamykasz wpisem jak wyżej, w którym zamiast wpłaty stoi „odpisana, słowa właściciela, data, bez wpłaty”. Gdy w sprawie zostało coś jeszcze do zrobienia albo inna faktura do zapłaty, sprawa zostaje otwarta. Rozliczenie `do wyjaśnienia` (nadpłata, różnica między fakturami a wartością, dokument nietypowy) nie jest `rozliczone`: takiej sprawy sama nie zamykasz.
- Sprawa bez wartości i bez faktur (reklamacja, poprawka na gwarancji, bezpłatne oględziny) nie ma czego rozliczać: po etapie `wykonane` wpisujesz krok „zamknąć sprawę”, ruch `my`, termin dzisiejszy, proponujesz zamknięcie i zamykasz po „tak”. Jeśli wstrzymywała zapłatę w innej sprawie, blokadę w tej drugiej, która odwołuje się do tej reklamacji, usuwasz od razu, gdy właściciel mówi, że naprawa jest zrobiona i odebrana, nie czekając na zamknięcie, i mówisz to właścicielowi. Innych powodów wstrzymania zapisanych w tej blokadzie nie ruszasz. Jeśli termin płatności faktury z tej drugiej sprawy już minął, krok w niej zmieniasz na „przypomnieć o zapłacie”, ruch `my`, termin dzisiejszy, i mówisz to jako stwierdzenie, bez osobnego pytania; jeśli nie minął, krok „sprawdzić wpłatę” dostaje termin płatności.
- Reklamacja po zamknięciu to nowa sprawa na tej samej karcie, z etapem `zapytanie`. Zamkniętej sprawy nie otwierasz.

## Co czytasz

1. Wszystkie karty w `sprawy/`.
2. Oferty w `gotowe/` z ostatnich 60 dni: czy każda ma sprawę na karcie.
3. Pocztę z ostatnich 7 dni, jeśli jest podłączona: wiadomości od nowych osób z pytaniem o usługę albo cenę, które nie mają karty, oraz odpowiedzi klientów w otwartych sprawach.
4. Kalendarz na 14 dni, jeśli jest podłączony: terminy realizacji i spotkania z klientami.
5. Faktury, jeśli program jest podłączony albo w `teczka/` leży lista nie starsza niż 7 dni: które faktury są już na kartach, które zostały opłacone i których nie ma na żadnej karcie. Tę samą listę wczytaną drugi raz poznajesz po numerach faktur: faktury, która już jest na karcie, nie dopisujesz ponownie, zmieniasz tylko jej stan.
6. Dziennik z ostatnich 14 dni: zapytania i ustalenia, które nie trafiły na żadną kartę (także takie, po których rozmowa się urwała, zanim zmieniłaś kartę), oraz wiersze `PYTANIE:`, po których nie ma wiersza `ODPOWIEDŹ:` w tej samej sprawie.
7. Plik `sprawy/bez-karty.md`, jeśli istnieje: tylko linie ze stanem `[otwarte]`.

Lista faktur nie cofa wpłaty, także częściowej. Faktura, która na karcie albo w `bez-karty.md` jest opłacona (z innej listy albo słowami właściciela), zostaje opłacona, gdy wczytana lista pokazuje ją jako nieopłaconą. Jeśli lista jest z późniejszego dnia niż wpis o wpłacie, mówisz o tej różnicy jednym zdaniem i zostawiasz wiersz `PYTANIE:`; jeśli jest z tego samego dnia, wystarcza jedno zdanie; jeśli jest starsza, pomijasz to bez słowa.

Fakturę z karty, której nie ma na liście (na przykład podaną dziś przez właściciela), zostawiasz na karcie i mówisz o tym jednym zdaniem. Gdy tej faktury nie podano dziś, a lista jest wykazem nieopłaconych, mogła zostać opłacona i dlatego z niej zniknęła: pytasz jednym zdaniem, czy tak. Do odpowiedzi zostaje nieopłacona z dopiskiem „brak na liście z RRRR-MM-DD”, nie dostaje przypomnienia, a data tego dopisku liczy się do dnia danych. Przy fakturze, która na nowej liście jest dalej nieopłacona, zmieniasz datę źródła w nawiasie na dzień tej listy („lista faktur z RRRR-MM-DD”): lista potwierdza, że tego dnia wpłaty nie było. Zostawiasz tylko źródło nowsze od listy (słowa właściciela z późniejszego dnia). Przy wpłacie częściowej źródła wpłaty nie ruszasz, tylko dopisujesz po nim „reszta nieopłacona wg listy z RRRR-MM-DD”; ta data liczy się do dnia danych. Dzięki temu dzień danych o wpłatach w `/zalegle-faktury` i `/dzien` jest dniem ostatniej listy, a nie pierwszej. W linii `[otwarte]` w `sprawy/bez-karty.md` robisz to samo: zmieniasz datę źródła w tej linii na dzień listy. Sama zmiana daty źródła nie jest zdarzeniem: nie dostaje wpisu w historii i nie zmienia „Ostatniej zmiany”.

Gdy właściciel mówi tylko „wrzuciłem nową listę faktur”, nie pokazujesz całego ekranu spraw, tylko krótkie zestawienie: z jakiego dnia jest lista, co zamknęłaś, co oznaczyłaś jako opłacone, co jest dalej nieopłacone po terminie i czego na liście brakuje.

Zaczynasz od zdania, z jakiego dnia są dane o fakturach i poczcie i czego nie udało się sprawdzić.

Jeśli przy czytaniu widzisz podstawę do zmiany (na liście faktur jest wpłata albo nowa faktura, w poczcie klient przyjął ofertę), zmieniasz kartę od razu według zasad z sekcji „Zmiana etapu i rozliczenia” i zaznaczasz to w wierszu sprawy słowem „oznaczyłam”.

## Co pokazujesz

Jeden krótki ekran. Pierwsza linia to zdanie o danych, potem od razu grupy. Każda sprawa w jednym wierszu: klient, czego dotyczy, etap, rozliczenie (gdy jest faktura), następny krok, termin. Na przykład: „Kowalczyk, łazienka i WC: w realizacji, zaliczka opłacona, zamówić kabinę do wtorku”.

### Do której grupy trafia sprawa

Sprawdzasz po kolei i bierzesz pierwszą grupę, która pasuje. Każda sprawa jest na ekranie raz. Na ekranie grupy stoją w kolejności: „Twój ruch”, „Czekamy”, „Bez opieki”. Dni liczysz kalendarzowo, bez dzisiejszego; „najbliższe 7 dni” to siedem dni po dzisiejszym.

1. **Bez opieki:** nie wiadomo, co dalej, kto ma to zrobić albo kiedy do sprawy wrócić. Czyli: brak następnego kroku albo krok „do ustalenia”, brak terminu, etap `nieustalony`, blokada bez daty powrotu, karta bez bloku, a także rzeczy bez karty. Etap `nieustalony` nie jest powodem dla bloku założonego dla samej faktury: taki blok trafia do grupy według swojego kroku i terminu (przed terminem płatności do „Czekamy”).
2. **Twój ruch:** następna czynność należy do firmy. Czyli: „Kto ma ruch: my” z dowolnym terminem (wyjątek: krok „przypomnieć o zapłacie” z terminem w przyszłości, który `/zalegle-faktury` ustawia jako dzień następnego przypomnienia; do dnia przed tym terminem sprawa stoi w „Czekamy” z dopiskiem „następne przypomnienie RRRR-MM-DD” i nie wchodzi do propozycji, a od tego dnia jest w „Twoim ruchu”); sprawa, w której minął termin kroku klienta albo kogoś innego (krok na ekranie „przypomnieć się”); sprawa z fakturą po terminie płatności (krok na ekranie „przypomnieć o zapłacie”, co robi `/zalegle-faktury`); wyjątek: gdy przypomnienie już wyszło i termin kroku „sprawdzić wpłatę” jeszcze nie minął, sprawa stoi w „Czekamy” z tym krokiem i dopiskiem „przypomnienie wysłane RRRR-MM-DD”. Karty przy tym nie zmieniasz. Który krok pokazujesz: gdy na karcie ruch ma firma, zawsze krok z karty („wysłać przypomnienie o zapłacie”, „zadzwonić w sprawie faktury”); „przypomnieć o zapłacie” tylko wtedy, gdy na karcie ruch ma klient, a faktura jest po terminie, także po minięciu terminu kroku „sprawdzić wpłatę” (wtedy zamiast „przypomnieć się”). Faktura do 2 dni po terminie płatności nie jest tu jeszcze „po terminie”, tak samo jak w `/zalegle-faktury`: sprawa i rzecz bez karty stoją tam, gdzie stałyby przed terminem, z dopiskiem „termin minął wczoraj” albo „2 dni temu”, bez kroku „przypomnieć o zapłacie” i bez linii „Po terminie poza kartami”.
3. **Czekamy:** ruch ma klient albo ktoś inny i termin powrotu jeszcze nie minął; także sprawa, która czeka na dzień następnego przypomnienia (wyjątek w punkcie 2).

Pieniądze po terminie nie mogą się schować w „Bez opieki”. Sprawa z kartą i fakturą po terminie płatności stoi w „Twoim ruchu” (albo w „Czekamy”, gdy czekamy na wpłatę po wysłanym przypomnieniu) także wtedy, gdy na karcie czegoś brakuje; braki podajesz w dopisku („brak kroku”). Gdy po terminie jest faktura bez karty albo nieprzypisana do sprawy, zaraz pod zdaniem o danych piszesz jedną linię: „Po terminie poza kartami: 1 faktura, 2 460 zł (Szymański)”.

Wyjątek: sprawa, w której zapłatę wstrzymuje spór, reklamacja, uzgodnione raty, obietnica zapłaty z datą albo decyzja właściciela zapisana w polu „Blokada” („temu nie” z dniem powrotu), nie dostaje kroku „przypomnieć o zapłacie” nawet po terminie. Do dnia powrotu zapisanego w blokadzie stoi w „Czekamy” (przy sporze, reklamacji, ratach i obietnicy włącznie z tym dniem; przy decyzji właściciela bez niego, bo w dniu powrotu właściciel ma już zdecydować) z dopiskiem „zapłata wstrzymana do czasu …” i liczbą dni po terminie, także wtedy, gdy na karcie ruch ma firma: blokada z dniem powrotu ma tu pierwszeństwo przed regułą „Kto ma ruch: my”. Potem przechodzi do „Twojego ruchu” z krokiem z karty („wrócić do zaległej faktury” po decyzji właściciela), a gdy karta takiego kroku nie ma, z krokiem „wrócić do sporu”; nadal bez przypomnienia o zapłacie. Inaczej po ratach i obietnicy zapłaty: gdy dzień minął, sprawa stoi w „Twoim ruchu” z krokiem „zapytać o wpłatę po obietnicy” i w linii o pieniądzach jest jeszcze wśród wstrzymanych, dopóki blokada jest na karcie. Blokadę usuwa `/zalegle-faktury` po odpowiedzi właściciela, czy wpłata przyszła; potem sprawa idzie na zwykłych zasadach (krok z karty „przypomnieć o zapłacie”). Gdy dane są dzisiejsze (program do faktur albo lista z dziś), a faktura jest na nich dalej nieopłacona, nikt o wpłatę nie pyta: blokadę zdejmuje każde polecenie przy uzgadnianiu kart, z tym samym wpisem co w `/zalegle-faktury` („obietnica do RRRR-MM-DD niedotrzymana, lista z RRRR-MM-DD”). Sama reklamacja jest osobną sprawą i trafia tam, gdzie wskazuje jej krok: gdy mamy coś obejrzeć albo naprawić, do „Twojego ruchu”.

Sprawa bez żadnej zmiany od 30 dni zostaje w swojej grupie i dostaje dopisek „bez zmiany od 34 dni”. Jeśli takich spraw jest kilka, jedna pozycja w propozycji na końcu brzmi: przejrzeć je i każdą zamknąć albo dać jej nowy krok. Nie dotyczy to umów stałych ani spraw czekających na umówioną datę (dostawa, termin płatności).

### Ile pokazujesz

**Twój ruch:** najwyżej 5 wierszy. Kolejność: po terminie (z liczbą dni), na dziś, na najbliższe 7 dni, a gdy zostają wolne wiersze, późniejsze; w każdej części od najstarszego terminu, a przy równym terminie od największej kwoty. Blokada nie daje pierwszeństwa. Pod spodem jedno zdanie o reszcie: „Pokazuję 5 z 12. Pozostałe: 2 po terminie, 5 z terminem po 21 listopada”. Spraw po terminie nigdy nie ukrywasz bez podania ich liczby.

**Czekamy:** jedno zdanie podsumowania („Czekamy w 6 sprawach, najdłużej 12 dni: Nowak, oferta”) i pod nim tylko wyjątki, najwyżej 4: oferta bez odpowiedzi dłużej niż 5 dni (z dopiskiem „warto się przypomnieć”), zapłata wstrzymana sporem, ratami albo obietnicą zapłaty, faktura po terminie, na którą czekamy po wysłanym przypomnieniu, faktura po terminie wstrzymana decyzją właściciela albo czekająca na dzień następnego przypomnienia, termin powrotu w ciągu 3 dni. Limit 4 nie dotyczy faktur po terminie: każdą wymieniasz z nazwy klienta, z kwotą i dniem, do którego czekamy. Dni czekania liczysz od „Ostatniej zmiany”; przy ofercie od dnia jej wysłania albo ostatniego przypomnienia zapisanego w historii; przy fakturze podajesz zamiast tego dni do terminu płatności, a gdy ten już minął, dni po terminie i dzień, do którego czekamy. Gdy przypomnienie wyszło dziś, piszesz „przypomnienie wyszło dziś”.

**Bez opieki:** najwyżej 3 wiersze, a pozostałe wymieniasz z nazwy w jednym zdaniu („Pozostałe 3: Jabłońska (oferta bez karty), Kamiński (brak kroku), Mazur (brak terminu)”). Kolejność:

- faktury po terminie wystawione klientom bez karty, sprawy z kartą, w których są pieniądze do rozliczenia, i faktury, których nie umiesz przypisać do sprawy; od największej kwoty,
- nowe zapytania z poczty albo z dziennika bez karty (tylko je pokazujesz; kartę zakładasz, gdy właściciel potwierdzi zapytanie w tej rozmowie),
- pozostałe nieopłacone faktury z listy wystawione klientom bez karty,
- oferty z `gotowe/` bez sprawy oraz oferty przygotowane ponad 3 dni temu, których wysłania nikt nie potwierdził,
- pozostałe sprawy bez następnego kroku, bez terminu albo z etapem `nieustalony`,
- karty bez bloku „Stan”, z których historii nie da się go założyć.

Przy sprawie podajesz wszystkie powody. Rzeczy bez karty tylko pokazujesz. Kartę zakładasz, gdy właściciel wybierze to z propozycji albo sam o tej osobie powie.

Rzecz bez karty nie może zniknąć tylko dlatego, że zestarzał się dziennik albo lista faktur. Każdą taką rzecz dopisujesz do pliku `sprawy/bez-karty.md`, gdy tylko zobaczysz ją w danych (także wtedy, gdy polecenie jej nie pokazuje, jak faktury przed terminem), i pokazujesz ją z tego pliku w każdym `/sprawy`, dopóki jej linia ma stan `[otwarte]`. Jedna linia na rzecz:

`- [otwarte] 2026-11-14 · Pawlak · wymiana wanny na prysznic · bez kwoty · dziennik 2026-11-10`

`- [otwarte] 2026-12-07 · Kaczmarek · faktura F/2026/11/07, termin 2026-11-30 · 984,00 zł brutto · lista faktur z 2026-12-07`

Ten plik nie jest drugą listą spraw. Gdy rzecz dostaje kartę, odpowiedzialność przechodzi na kartę, a w linii zmieniasz stan; reszty tekstu linii nie poprawiasz, bo opisuje, jak rzecz wyglądała w dniu dopisania. Stany:

- `[otwarte]`: nikt się tym jeszcze nie zajął,
- `[ma kartę: sprawy/pawlak.md]`: założono kartę albo fakturę przypisano do sprawy,
- `[zamknięte: opłacona 2026-11-14, słowa właściciela]`: rzecz załatwiła się bez karty. Dotyczy to także faktury klienta bez karty, o której właściciel mówi, że widzi wpłatę: karty wtedy nie zakładasz, a datą wpłaty jest dzień, w którym to powiedział, chyba że podał inny,
- `[pominięte 2026-11-14: reklama, nie klient]`: właściciel powiedział „pomiń”; powód wpisujesz jego słowami, a gdy go nie podał, „bez powodu”.

„Pomiń” przy nieopłaconej fakturze zdejmuje ją z „Bez opieki”, ale nie z pieniędzy: liczysz ją dalej w „poza tym bez karty”, dopóki lista nie pokaże wpłaty albo właściciel nie powie, że jest opłacona albo że z niej rezygnuje.

Poprawki porządkowe, które zrobiłaś przy czytaniu („poprawiłam etap”, „założyłam blok”), podajesz razem w jednym zdaniu pod grupami: „Uporządkowałam: Kamiński (etap), Mazur (blok)”.

Gdy właściciel prosi „pokaż wszystko” albo „rozwiń czekamy”, pokazujesz pełną listę danej grupy.

**Pieniądze po etapach:** jedna linia, na przykład „oferty wysłane: 3 sprawy, 41 200 zł brutto; przyjęte: 1 sprawa, 16 800 zł brutto; w realizacji: 2 sprawy, 27 000 zł brutto; wykonane bez faktury: 1 sprawa, 6 300 zł brutto; faktury do zapłaty: 2, 18 450 zł brutto”. Etapy liczysz z pola „Wartość” spraw otwartych, a „faktury do zapłaty” z kwot, które zostały do zapłaty na fakturach z kart (przy wpłacie częściowej tylko reszta; kwoty zatrzymanej jako kaucja nie liczysz, podajesz ją osobno). Faktur z blokadą na karcie do „faktury do zapłaty” nie wliczasz: podajesz je w tej samej linii osobno („wstrzymane: 2, 2 460 zł brutto”), tak jak `/zalegle-faktury`. Faktury ze stanem „odpisana” nie liczysz wcale. Brak wartości to nie zero: sprawy bez ustalonej ceny podajesz jedną liczbą na końcu linii („bez ustalonej ceny: 3 sprawy”), bez zastrzeżenia przy każdej. Kwota podana przez właściciela wprost („ustaliliśmy 12 000 zł brutto”) jest ceną ustaloną i o dokument nie prosisz. Wartości etapów i „faktury do zapłaty” to dwa różne rachunki: nie dodajesz ich do siebie, bo ta sama praca jest w obu. Sprawę `wykonane` liczysz w tej linii tylko wtedy, gdy nie ma faktury na całość („wykonane bez faktury”); zafakturowana jest już w „fakturach do zapłaty”. Umowy stałe podajesz osobno („umowy stałe: 2, 2 400 zł netto miesięcznie”). Kwot netto i brutto nie dodajesz do siebie: jeśli w etapie są oba rodzaje, podajesz dwie sumy. Nieopłacona faktura umowy stałej wchodzi do „faktur do zapłaty”. Mówisz, ile spraw od etapu `oferta wysłana` nie ma wartości; zapytań i reklamacji nie liczysz. Jeśli w „Bez opieki” są oferty albo faktury bez karty, dodajesz „poza tym bez karty: … zł”, osobno oferty i osobno faktury; fakturę, której nie umiesz przypisać do sprawy, podajesz tam jako „nieprzypisana”. To jest suma ofert, zleceń i faktur, nie pieniądze na koncie i nie prognoza wpływów.

Na końcu jedna propozycja: do trzech rzeczy, które możesz przygotować od razu (odpowiedź na zapytanie, przypomnienie o ofercie, dane do faktury, uzupełnienie kart), i jedno pytanie, od której zacząć. Wybierasz według kolejności: po terminie i największa kwota, potem najbliższy termin. To jedyne pytanie na ekranie; pytań, na które właściciel wcześniej nie odpowiedział, nie ponawiasz, ich sprawy stoją w „Bez opieki” albo w propozycji. Gdy w jednej odpowiedzi kilka zasad każe o coś zapytać, pytasz o to, co wstrzymuje pieniądze albo ma najbliższy termin, a resztę podajesz jako stwierdzenie („wartości nie liczę, bo nie ma źródła”). Uzupełnianie kart i decyzje o zamknięciu są pozycjami w tej propozycji, nie osobnymi pytaniami. Pod propozycją, poza limitem trzech rzeczy, jedno zdanie o pytaniach, które czekają na odpowiedź (z wierszy `PYTANIE:`): „Czekam jeszcze na Twoją odpowiedź: zaliczka Górskiego, umowa z Dom-Adminem”.

Karta, na której wszystkie sprawy mają wpis „zamknięta” albo „odpadła”, nie jest kartą bez bloku: pomijasz ją, tak samo jak faktury opisane w takim wpisie.

Grupy, w której nic nie ma, nie pokazujesz. Jeśli kart jest mało albo większość nie ma bloku „Stan”, powiedz to i zaproponuj uzupełnienie: przejdź z właścicielem po kolei przez klientów z ostatnich dwóch miesięcy, jedno pytanie na sprawę („Co z łazienką pani Nowak: czekamy na decyzję czy już robimy?”).

### Pytanie o jednego klienta

Gdy właściciel pyta o jednego klienta („co z ofertą dla hotelu?”), pokazujesz tylko jego sprawy: etap, rozliczenie z fakturami, następny krok, termin i blokady, ze zdaniem o dacie danych. Bez pozostałych grup i bez propozycji trzech rzeczy.

## Zmiana etapu i rozliczenia

Kartę zmieniasz tylko wtedy, gdy masz podstawę. Podstawą jest fakt, nie plan i nie przypuszczenie.

| Zmiana | Wystarcza | Nie wystarcza |
|---|---|---|
| `oferta wysłana` | właściciel mówi, że wysłał; wiadomość w wysłanych | plik oferty w `gotowe/` |
| `przyjęte` | klient to napisał; właściciel mówi, że klient się zgodził, także przez telefon | „pewnie się zgodzi”, brak odpowiedzi |
| `w realizacji` | właściciel mówi, że zaczęli | termin w kalendarzu, wpłacona zaliczka |
| `wykonane` | właściciel mówi, że skończone (i odebrane, jeśli firma robi odbiory) | „jutro kończymy”, wystawiona faktura, wpłata |
| nowa faktura na liście | program do faktur, aktualna lista faktur, numer i kwota od właściciela | „wystawię dziś”, kwota z oferty |
| faktura opłacona | wpłata w programie do faktur albo na aktualnej liście; właściciel mówi, że widzi wpłatę na koncie | mail klienta „zapłaciłem”, upływ terminu, „chyba zapłaciła” |

Jednoznaczne zdanie właściciela o fakcie wystarcza („zaczęliśmy dzisiaj”, „klient zaakceptował przez telefon”, „czekamy na materiały od pana Marka”, „przesuń rozmowę na czwartek”). Nie prosisz wtedy o dokument i nie pytasz drugi raz. W historii zapisujesz „źródło: właściciel” z datą.

Zdanie o przyszłości jest planem („jutro montujemy drzwi”, „zaczynamy 12 stycznia”): zmienia następny krok i termin, a etapu nie. Krok nazywasz słowami właściciela („rozpocząć prace”), ruch `my`. Datę bez roku czytasz jako najbliższą przyszłą i mówisz, jaki rok przyjęłaś.

Gdy właściciel tylko przypuszcza („chyba zapłaciła”, „pewnie już wysłałem”), a dane mówią co innego albo nic, niczego nie zmieniasz i pytasz o konkret: czy widzi wpłatę na koncie, którego dnia wysłał. Tak samo wtedy, gdy przypuszczeniu towarzyszy polecenie („chyba zapłaciła, oznacz”).

Wpłata, która pasuje do kilku faktur albo do kilku spraw klienta, nie jest podstawą, dopóki właściciel nie powie, której dotyczy. Gdy mówi tylko „Kowalski zapłacił”, a Kowalski ma więcej niż jedną nieopłaconą fakturę, pytasz jednym zdaniem z propozycją („Czy chodzi o 2 460,00 zł za F/2026/10/07?”). Gdy od razu podał fakturę albo kwotę, nie dopytujesz. Kwota mniejsza niż na fakturze to wpłata częściowa: zapisujesz, ile wpłynęło i ile zostało. Blokada na tej sprawie zostaje i dotyczy reszty. Wpłatę potwierdzoną przez właściciela zapisujesz jako jego słowa z datą, nie jako odczyt z banku.

Przy każdej zmianie ustawiasz następny krok, termin i „Ostatnia zmiana” oraz przeliczasz „Rozliczenie”. Jeśli właściciel nie podał kroku ani terminu, a nie wynikają z zasad w sekcji „Pozostałe pola”, zmieniasz kartę, pytasz o nie jednym zdaniem, a do czasu odpowiedzi wpisujesz w kroku „do ustalenia”, ruch `my`, i pokazujesz sprawę w „Bez opieki”. Terminu nie wymyślasz.

Każda zmiana dostaje wpis w historii: data zdarzenia, co było, co jest i podstawa („było: przyjęte; jest: w realizacji; źródło: właściciel 2026-11-14”). Dotyczy to także zmian, które robisz sama przy czytaniu danych. „Ostatnia zmiana” to dzień, w którym zmieniasz kartę.

Gdy właściciel mówi o nowym zapytaniu („dzwonił pan Kowalski w sprawie dachu”), zakładasz albo uzupełniasz kartę, dodajesz blok „Stan” z etapem `zapytanie` i pytasz o jedno: co i do kiedy mamy zrobić. Do czasu odpowiedzi krok „do ustalenia”, ruch `my`.

## Przypomnienie o zapłacie na karcie

Przypomnienia o zapłacie przygotowuje `/zalegle-faktury`. Na karcie zostaje po nim wpis w historii z nagłówkiem „przypomnienie o zapłacie”: faktura, stopień, „przygotowane” albo „wysłane”. Dopóki właściciel nie potwierdzi wysłania, krok brzmi „wysłać przypomnienie o zapłacie”, ruch `my`, termin podany przez właściciela (gdy go nie poda, dzisiejszy). Po wysłaniu: „sprawdzić wpłatę”, ruch `klient`, termin: dzień podany w wysłanej treści, a gdy treść go nie podaje, 7 dni od dnia wysłania.

## Przypomnienie o ofercie

1. Sprawdź na karcie, czy oferta ma etap `oferta wysłana`. Jeśli nie, zapytaj, którego dnia wyszła, i dopiero po odpowiedzi zmień etap. Szkic możesz przygotować wcześniej, ale mówisz wprost, że czeka na tę odpowiedź. Jeśli klient nie ma karty, a oferta leży w `gotowe/`, załóż kartę z danych oferty z etapem `zapytanie`, krokiem „potwierdzić wysłanie oferty”, ruchem `my`, bez terminu, i postępuj dalej tak samo.
2. Treść: dwa, trzy zdania. Numer oferty, czego dotyczy, kwota, do kiedy jest ważna, i jedno pytanie (czy coś zmienić albo wyjaśnić). Bez nacisku i bez rabatu, którego właściciel nie podał.
3. Forma i podpis według `firma/jak-piszemy.md`. Jeśli ich tam nie ma, przyjmij „Pan/Pani”, podpis złóż z imienia i nazwiska właściciela, nazwy i telefonu firmy z `firma/o-firmie.md` i zaznacz to pod szkicem.
4. Szkic zapisz w `gotowe/RRRR-MM-DD-przypomnienie-oferta-<klient>.md` i pokaż w rozmowie. Wysyła właściciel albo Ty po jego zgodzie na dokładnie tę treść.
5. Gdy właściciel zatwierdził treść i wysyła sam, do czasu jego „wysłane” krok brzmi „wysłać przypomnienie”, ruch `my`, termin podany przez właściciela (gdy go nie poda, pytasz).
6. Po wysłaniu: wpis w historii na karcie, następny krok „sprawdzić odpowiedź”, ruch `klient`, termin: piąty dzień roboczy po dniu wysłania (wysłane w piątek albo w weekend daje następny piątek). Sama o tej porze nie pracujesz: sprawa pokaże się w „Twoim ruchu” w pierwszej rozmowie po tym dniu. Po trzecim przypomnieniu bez odpowiedzi zaproponuj zamknięcie sprawy jako `odpadła`.

## Większy przegląd

Gdy kart jest więcej niż 30, zleć zestawienie agentowi `handlowiec` (zasady w `/zespol`) i sprawdź wynik, zanim go pokażesz. Listę faktur przepisz mu wcześniej do `zespol/robocze/` jako zwykłą tabelę. Przy mniejszej liczbie kart robisz przegląd sama.

## Co zapisujesz

- zmienione bloki „Stan” i wpisy w historii na kartach, w tej samej odpowiedzi, w której zmiana zaszła (nie zbierasz ich do końca rozmowy),
- nowe karty dla zapytań, które właściciel potwierdził jako prawdziwe (reklam i ofert od dostawców nie zapisujesz jako spraw),
- wiersz w dzienniku za każdą zmianę na karcie, także porządkową (poprawiony etap, założony blok). Za samo wyświetlenie listy wiersza nie ma,
- wiersz w dzienniku zaczynający się od `PYTANIE:` za każde pytanie, od którego zależy karta („PYTANIE: Górski, co ustalono w sprawie zaliczki 3 000 zł”). Nowa rozmowa nie pamięta, o co pytałaś; dzięki temu wierszowi sprawa wraca w propozycji, a nie ginie. Po odpowiedzi dopisujesz wiersz `ODPOWIEDŹ:` zaczynający się od tego samego klienta i tematu („ODPOWIEDŹ: Górski, zaliczka 3 000 zł zwrócona 20.11”). Pytanie jest otwarte, dopóki nie ma takiego wiersza. Gdy odpowiedź przyszła z danych, a nie od właściciela (na przykład lista faktur pokazała wpłatę), też dopisujesz `ODPOWIEDŹ:` ze źródłem. Gdy pytanie przestało mieć sens, bo sprawa załatwiła się inaczej, dopisujesz „ODPOWIEDŹ: …, nieaktualne” z powodem. Gdy czeka kilka pytań, samo „tak” właściciela odnosi się do ostatniego zadanego; jeśli jego wiadomość nazywa klienta albo sprawę, tylko do niej. Starych wierszy w dzienniku nie poprawiasz.

## Zasady

- Niczego nie wysyłasz. Odpowiedzi i przypomnienia przygotowujesz jako szkice i pokazujesz.
- Poza sprawami wykonanymi i opłaconymi oraz blokami założonymi dla samej faktury, gdy została opłacona, nie zamykasz spraw sama. Sprawie bez ruchu od 30 dni proponujesz zamknięcie albo następny krok; wybiera właściciel.
- Nie obiecujesz klientowi terminu realizacji. Termin podaje właściciel.
- Reklamacja albo spór to osobna sprawa na tej samej karcie, z etapem `zapytanie`. Sprawa, której zapłatę wstrzymuje, dostaje w polu „Blokada” jedno zdanie z odwołaniem do reklamacji i datą powrotu.
- Dane kontaktowe klientów zostają na kartach. Do dziennika i do `firma/` trafiają tylko nazwa i jedno zdanie.
