# Wątki do domknięcia

Zadania, pomysły i rzeczy przerwane w połowie, które nie są sprawą klienta. Prowadzi je Zoja: zapisuje od razu, przypomina po 3 i po 7 dniach bez ruchu i pyta: wracamy, przekładamy czy rezygnujemy.

Wzór linii:

    - [otwarty] zadanie · treść jednym zdaniem · dodany RRRR-MM-DD · ruszany RRRR-MM-DD · przypomnienia 0

W zadaniach po treści dopisuje się, kto ma ruch i do kiedy: `· kto: właściciel · termin: RRRR-MM-DD`. Termin jest informacją dla właściciela; przypomnienia liczą się zawsze od pola „ruszany”, także w zadaniu bez terminu.

Po przypomnieniu na końcu linii stoi `· przypomniany RRRR-MM-DD`: dzień ostatniego przypomnienia, ustawiany razem z licznikiem. Wątku z dzisiejszą datą w tym polu tego dnia nie pokazuje się drugi raz, także w nowej rozmowie. Usypia się dopiero wątek z licznikiem 2 i 14 dniami bez ruchu; gdy dni jest dość, a przypomnień było mniej, należy mu się brakujące przypomnienie. Między przypomnieniami tego samego wątku i przed jego uśpieniem mijają co najmniej 3 dni od daty w polu `przypomniany`. Jednego dnia przypomina się najwyżej 3 wątki: gdy trzy linie mają w tym polu dzisiejszą datę, następne czekają do jutra. Data w stanie `[zamknięty: …]` to dzień zamknięcia. Zapisanie wątku nie dostaje wiersza w dzienniku; decyzja właściciela o nim dostaje.

Rodzaje: zadanie, pomysł, przerwane, czekam na właściciela. Stany: `[otwarty]`, `[przełożony do RRRR-MM-DD]`, `[uśpiony]`, `[zamknięty: zrobione RRRR-MM-DD]`, `[zamknięty: rezygnacja RRRR-MM-DD]`, `[zamknięty: powtórzenie RRRR-MM-DD, patrz …]`.

Ostatni przegląd: brak

---
