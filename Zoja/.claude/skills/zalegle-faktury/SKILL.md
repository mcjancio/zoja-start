---
name: zalegle-faktury
description: Pokazuje faktury sprzedaży po terminie płatności i przygotowuje przypomnienia dla klientów w trzech stopniach. Używaj, gdy właściciel pisze „kto mi zalega”, „zaległe faktury”, „niezapłacone faktury”, „przypomnij o płatności”, „kto nie zapłacił”, „ściągnij należności”.
---

# Zaległe faktury

Cel: lista faktur po terminie z sumą i gotowe szkice przypomnień, które właściciel zatwierdza pojedynczo.

## Skąd bierzesz dane

Sprawdź po kolei i użyj pierwszego źródła, które działa:

1. **Fakturownia podłączona do Claude.** Jeśli masz narzędzia Fakturowni, pobierz faktury sprzedaży nieopłacone i częściowo opłacone. Połączenie Fakturowni działa tylko do odczytu, więc niczego w niej nie zmienisz.
2. **Plik w `teczka/`.** Lista faktur wyeksportowana z programu (ifirma, Fakturownia, wFirma, inFakt, Excel) jako CSV albo XLSX. Polskie programy zapisują CSV zwykle ze średnikiem jako separatorem i przecinkiem w kwotach (1 234,56). Jeśli polskie litery w nazwach wychodzą zniekształcone, przeczytaj plik jeszcze raz w kodowaniu Windows-1250. Weź najnowszy plik. Jeśli jest starszy niż 7 dni, powiedz to i zapytaj, czy pracować na nim, czy właściciel wrzuci świeży.
3. **Lista podana w rozmowie.** Właściciel wkleił albo podyktował faktury (numer, klient, kwota, termin). Traktujesz to jak listę z dnia rozmowy; jako źródło zapisujesz „lista od właściciela z RRRR-MM-DD”. Do `teczka/` jej nie zapisujesz.
4. **Nic z powyższych.** Jeśli na kartach albo w `sprawy/bez-karty.md` są nieopłacone faktury, pokazujesz je z dniem ostatniego zapisu i mówisz, że świeżej listy nie masz; przypomnienia przygotowujesz na zwykłych zasadach. Jeśli nie ma żadnej, powiedz właścicielowi, jak zrobić eksport: w programie do faktur lista faktur sprzedaży, filtr „nieopłacone”, eksport do CSV albo Excela, plik wrzucić do folderu `teczka/`. Może też po prostu wkleić listę w rozmowie. Na tym kończysz.

W pliku szukasz kolumn: numer, nabywca, data wystawienia, termin płatności, kwota brutto, zapłacono albo pozostało, status. Nazwy kolumn bywają różne; jeśli nie masz pewności, która jest która, pokaż trzy pierwsze wiersze i zapytaj.

Zanim pokażesz listę, uzgadniasz karty z danymi (zasada „Faktury i wpłaty” w `CLAUDE.md`): wpłaty i nowe faktury trafiają na karty, a to, co jest tylko na kartach (wpłata częściowa, faktura podana przez właściciela), doliczasz do listy. Nieopłacona faktura klienta bez karty trafia do `sprawy/bez-karty.md` (zasady i wzór linii w `/sprawy`). Gdy właściciel zatwierdza przypomnienie dla takiego klienta albo każe go pominąć („temu nie”), to znaczy, że się nim zajmuje: zakładasz mu kartę z blokiem „Stan”, w linii w `bez-karty.md` zmieniasz tylko stan na `[ma kartę: …]` i dalej postępujesz jak z każdą kartą. W takim bloku: etap `nieustalony`; tytuł „faktura <numer>”, który zmieniasz raz, gdy właściciel powie, czego dotyczyła praca; faktura wpisana w polu „Faktury”; „Wartość: brak”; krok i ruch według punktu 8 niżej, a przy „temu nie” krok „wrócić do zaległej faktury”, ruch `my`, z terminem podanym przez właściciela (gdy go nie poda, pytasz o dzień). W polu „Blokada” zapisujesz powód i dzień powrotu, a jako warunek „decyzja właściciela w tym dniu”. Gdy dzień minie, faktura zostaje w grupie „wstrzymane” z dopiskiem „minął dzień powrotu, zapytać właściciela” i przypomnienia nie dostaje, dopóki właściciel nie zdejmie blokady.

## Co pokazujesz

Tabela posortowana od najstarszej zaległości:

| Klient | Faktura | Termin | Dni po terminie | Do zapłaty brutto |

Zanim pokażesz tabelę, pytasz o przypomnienia zatwierdzone wcześniej i jeszcze niepotwierdzone jako wysłane (punkt 6 w „Przypomnieniach”); od odpowiedzi zależą dopiski. Faktura, o której przypomnienie już istnieje, ma w ostatniej kolumnie jeden z dopisków: „szkic czeka na zgodę”, „zatwierdzone RRRR-MM-DD, czeka na wysłanie”, „napisane od nowa, czeka na zgodę”, „wysłane RRRR-MM-DD, czekamy do RRRR-MM-DD” albo „telefon RRRR-MM-DD”. Dopisek stoi po kwocie. Datę zgody zapisujesz też w pliku w `gotowe/` („zatwierdzone RRRR-MM-DD”).

Pod tabelą: liczba faktur, suma, i jedno zdanie o największej zaległości. Faktury wstrzymane (z blokadą na karcie) stoją pod tabelą osobno, z powodem i dniem powrotu, i nie wchodzą do tej sumy; ich sumę podajesz obok. Faktur, którym termin jeszcze nie minął, nie pokazujesz. Faktury do 2 dni po terminie pokazujesz osobno jako „dopiero co minął termin, jeszcze nie przypominam” (przelew może być w drodze). Do liczby i sumy pod tabelą ich nie wliczasz, ich sumę podajesz obok; szkicu dla nich nie piszesz i nie pytasz o nie w punkcie 1. Tak samo liczysz w `/dzien`: do „Po terminie” wchodzą faktury od 3 dni po terminie, a te świeższe podajesz osobno jednym zdaniem.

Jeśli dane mogą być nieaktualne (plik sprzed kilku dni), mówisz to wprost: ktoś mógł zapłacić wczoraj.

## Przypomnienia

1. Zapytaj, komu przygotować przypomnienia: wszystkim, czy wybranym. Pytasz tylko wtedy, gdy na liście jest faktura, która nie ma jeszcze szkicu ani wysłanego przypomnienia, na które czekamy. Właściciel może kogoś wyłączyć („temu nie, rozmawiałem z nim”); zapisz to w karcie klienta w `sprawy/`.
2. Dla każdej faktury wybierz stopień z `wzory/przypomnienie.md`:
   - 3 do 13 dni: stopień 1,
   - 14 do 29 dni: stopień 2,
   - 30 dni i więcej: stopień 3.
   Sprawdź kartę klienta: jeśli ten stopień już był wysłany, zaproponuj następny albo telefon.
   Po wysłanym przypomnieniu czekasz: następnego o tej samej fakturze nie przygotowujesz, dopóki nie minie termin kroku „sprawdzić wpłatę” na karcie (dzień podany w wysłanej treści, a gdy treść go nie podaje, 7 dni od wysłania). Do tego dnia faktura stoi w tabeli z dopiskiem „wysłane RRRR-MM-DD, czekamy do RRRR-MM-DD”.
   Stopień 3 mówi o wcześniejszych przypomnieniach, więc wolno go użyć tylko wtedy, gdy w karcie klienta jest wpis o wcześniejszym przypomnieniu o tej fakturze ze słowem „wysłane”; wpis „przygotowane” nie wystarcza. Jeśli żadnego wysłanego nie było, użyj stopnia 2, nawet gdy faktura jest 60 dni po terminie.
3. Wypełnij wzór danymi faktury. Numer konta, nazwę i telefon firmy oraz imię i nazwisko właściciela do podpisu bierzesz z `firma/o-firmie.md`. Jeśli ich tam nie ma, pytasz o brakujące jednym pytaniem (nazwiska nie wyprowadzasz z nazwy firmy), zapisujesz odpowiedź w `firma/o-firmie.md` i dopisujesz wiersz w dzienniku; bez numeru konta szkicu nie pokazujesz. Dopasuj formę do `firma/jak-piszemy.md` (jeśli plik jej nie podaje, przyjmij „Pan/Pani”, podpis złóż z imienia i nazwiska właściciela, nazwy i telefonu firmy z `firma/o-firmie.md` i zaznacz to pod szkicem), a rodzaj gramatyczny („będę musiał” albo „będę musiała”) do właściciela. Przy częściowej wpłacie podaj kwotę, która została do zapłaty, zapisem ze wzoru („do zapłaty zostało … zł brutto z … zł brutto”). Kilka faktur jednego klienta łączysz w jedno przypomnienie z listą.
4. Adres e-mail klienta weź z programu do faktur, z karty klienta albo z poczty. Jeśli go nie masz, zapytaj.
5. Zapisz szkice w jednym pliku `gotowe/RRRR-MM-DD-przypomnienia-o-platnosci.md` (dla każdego: adres, temat, treść, dopisek „czeka na zgodę”) i pokaż każdy w rozmowie: do kogo, temat, treść.
6. Po „tak” dla danego szkicu zmień w pliku dopisek na „zatwierdzone” i:
   - jeśli poczta jest podłączona, zapisz go jako wersję roboczą w skrzynce właściciela albo wyślij, jeśli właściciel wyraźnie powiedział „wyślij”;
   - jeśli poczty nie ma, podaj właścicielowi treść do skopiowania.
   Szkic, na który właściciel się nie zgodził, usuń z pliku.
   Szkic bez odpowiedzi zostaje z dopiskiem „czeka na zgodę”. Nie zakładasz mu wątku w `firma/watki.md`: w `/koniec` dostaje wiersz `DO DOKOŃCZENIA:`, a wraca przy następnym `/zalegle-faktury`. Wtedy nie piszesz go drugi raz, tylko przenosisz do nowego pliku i pokazujesz ponownie. Liczbę dni poprawiasz w nagłówku wpisu, a w treści tam, gdzie wzór ją podaje (razem z nowym terminem). W starym pliku zostaje po nim jedna linia „przeniesione do …”. Jeśli faktura przeszła w tym czasie do wyższego stopnia, piszesz szkic w nowym stopniu, a stary usuwasz.
   Szkic zatwierdzony, o którym właściciel nie powiedział jeszcze, że go wysłał: przy następnym `/zalegle-faktury` nie piszesz nowego. Pytasz jednym zdaniem o wszystkie takie szkice naraz, czy wyszły. Ten, który wyszedł, zapisujesz jako „wysłane” (punkt 8). Ten, który nie wyszedł, zostaje w swoim pliku, a fakturę pokazujesz w tabeli z dopiskiem „zatwierdzone RRRR-MM-DD, czeka na wysłanie”, o ile jego treść jest nadal prawdziwa. Przestaje być prawdziwa, gdy podaje liczbę dni albo nowy termin (stopień 2 i 3) i minął już dzień, w którym powstał, albo gdy faktura przeszła do wyższego stopnia. Wtedy piszesz go od nowa w dzisiejszym pliku z dopiskiem „czeka na zgodę”, stary usuwasz i mówisz dlaczego: zgoda dotyczyła innej treści. Od nowa piszesz najwyżej raz. Gdy i ten szkic został zatwierdzony, a nie wyszedł, trzeciego nie piszesz: pytasz jednym zdaniem, czy właściciel chce to przypomnienie wysłać dziś, woli zadzwonić do klienta, czy je odpuszcza, i dopiero po odpowiedzi robisz następny krok. „Wyślę dziś”: poprawiasz w szkicu liczbę dni i termin na dzisiejsze (zgoda na wysyłkę dziś obejmuje tę poprawkę), podajesz treść do skopiowania, a dopisek w pliku dostaje dzisiejszą datę. „Zadzwonię”: szkic usuwasz z pliku, na karcie wpisujesz krok „zadzwonić w sprawie faktury”, ruch `my`, termin podany przez właściciela (gdy go nie poda, jutro), dopisujesz wpis w historii i wiersz w dzienniku; do tego dnia przypomnienia o tej fakturze nie piszesz i o nic nie pytasz, a w tabeli stoi dopisek „telefon RRRR-MM-DD”. Gdy ten dzień minie bez wpłaty, faktura wraca na zwykłą listę. „Odpuszczam”: postępujesz jak przy „temu nie”.
7. Stopień 3 zawsze pokazujesz osobno z pytaniem, czy na pewno w tej formie, i przypominasz, że dalsze kroki warto omówić z prawnikiem.
8. W karcie klienta dopisz wpis w historii z nagłówkiem „przypomnienie o zapłacie”: faktura, stopień, „przygotowane” albo „wysłane”. Z tych wpisów sprawdzasz potem, który stopień już był. W bloku „Stan” tej sprawy etapu nie zmieniasz, rozliczenie zostaje `do zapłaty`. Gdy właściciel wysyła sam i jeszcze tego nie potwierdził, krok brzmi „wysłać przypomnienie o zapłacie”, ruch `my`, termin dzisiejszy (zostaje taki także wtedy, gdy szkic trzeba napisać od nowa; po nowym „tak” termin zmieniasz na dzień tej zgody); po wysłaniu „sprawdzić wpłatę”, ruch `klient`, termin: dzień podany w wysłanej treści, a gdy treść go nie podaje, 7 dni od dnia wysłania. W pliku w `gotowe/` dopisek zmieniasz wtedy na „wysłane RRRR-MM-DD”. Dopisz wiersz do dziennika.

## Zasady

- W programie do faktur niczego nie zmieniasz. Na kartach oznaczasz wpłatę tylko wtedy, gdy masz podstawę z tabeli w `/sprawy` (program, aktualna lista, właściciel widzi wpłatę na koncie); sam upływ czasu ani mail klienta nią nie są.
- Nie doliczasz odsetek ani opłat i nie grozisz. Tylko to, co jest we wzorze.
- Do osoby prywatnej piszesz tylko na adres, który sama podała firmie właściciela (jest na fakturze, na karcie albo w jej mailu). Adresu znalezionego gdzie indziej nie używasz.
- Przed pokazaniem listy sprawdź w poczcie (jeśli jest podłączona), czy klient nie napisał w ostatnich dniach o płatności. Jeśli napisał, zaznacz to przy fakturze.
- Jeden klient dostaje jedno przypomnienie naraz.
- **Spór wstrzymuje przypomnienie.** Jeśli z karty klienta albo z poczty wynika reklamacja, spór o kwotę, uzgodnione raty albo obietnica zapłaty z datą, która jeszcze nie minęła, nie przygotowujesz przypomnienia. Pokazujesz fakturę osobno jako „wstrzymana” i, jeśli na karcie nie ma jeszcze blokady, pytasz właściciela, co ustalono. Każde wstrzymanie zapisujesz w polu „Blokada” sprawy jednym zdaniem z trzema rzeczami: powód, dzień, w którym wracasz do tematu, i warunek, po którym przypomnienia ruszają znowu (na przykład „rata 2 000 zł do 15.12; gdy nie wpłynie, wracamy do przypomnień”). Słów „do wyjaśnienia” tu nie używasz: w polu „Rozliczenie” znaczą co innego (kwoty się nie zgadzają). Wstrzymania bez daty nie zapisujesz: pytasz o nią. Gdy dzień minął, a pieniędzy nie ma: faktura z obietnicą zapłaty albo ratą wraca na zwykłą listę z dopiskiem, co było ustalone. Faktura wstrzymana reklamacją albo sporem na zwykłą listę nie wraca i przypomnienia nie dostaje, dopóki właściciel nie zdejmie blokady: zostaje w grupie „wstrzymane” z dopiskiem „minął dzień powrotu, wrócić do sporu” (tak samo jak w `/sprawy`, gdzie przechodzi do „Twojego ruchu”). W sumie należności jest zawsze, osobnym wierszem.
- **Sprawdzenie tuż przed wyjściem.** Zanim zapiszesz wersję roboczą albo wyślesz przypomnienie, odczytaj status tej faktury jeszcze raz w programie do faktur. Jeśli pracujesz na pliku, a nie na programie, zapytaj właściciela jednym zdaniem, czy od dnia eksportu ten klient nie zapłacił. Bez tej odpowiedzi przypomnienie zostaje szkicem w `gotowe/`. Gdy właściciel wysyła sam, nie pytasz osobno: pod zatwierdzonym szkicem dodajesz zdanie „zanim wyślesz, sprawdź na koncie, czy wpłata nie przyszła po …” z dniem danych.
- Listę zaczynasz od zdania, z jakiego dnia i z jakiego źródła są dane.
