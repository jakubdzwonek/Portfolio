# Baza danych biblioteki

Projekt edukacyjny wykonany w SQL i MySQL. Baza przechowuje informacje o książkach, autorach, czytelnikach, kategoriach oraz wypożyczeniach.

## Zawartość repozytorium

- `database.sql` — tworzy bazę, tabele, relacje i dodaje przykładowe dane.
- `queries.sql` — zestaw przykładowych zapytań do pracy z bazą.
- `diagram-relacji.md` — diagram ERD i opis powiązań między tabelami.

## Technologie

- MySQL 8.0.16 lub nowszy
- SQL
- phpMyAdmin (do wygodnego importu i przeglądania bazy)

## Struktura bazy

Baza zawiera sześć tabel:

| Tabela | Przeznaczenie |
|---|---|
| `kategorie` | Kategorie książek |
| `autorzy` | Dane autorów |
| `ksiazki` | Dane książek i ich kategorii |
| `ksiazki_autorzy` | Tabela łącząca książki z autorami |
| `czytelnicy` | Dane czytelników biblioteki |
| `wypozyczenia` | Historia i status wypożyczeń |

Relacja między książkami i autorami jest typu wiele-do-wielu. Została zrealizowana przez tabelę pośrednią `ksiazki_autorzy`.

## Diagram

Diagram ERD znajduje się w pliku [diagram-relacji.md](diagram-relacji.md). GitHub wyświetla diagram Mermaid bezpośrednio w podglądzie pliku.

## Ważne

Dane czytelników i wypożyczeń są przykładowe i fikcyjne. Projekt służy do nauki relacyjnych baz danych, kluczy głównych i obcych, relacji oraz zapytań SQL.
