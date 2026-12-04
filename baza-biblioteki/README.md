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

## Import w XAMPP / phpMyAdmin

1. Uruchom XAMPP.
2. Włącz Apache i MySQL.
3. Otwórz phpMyAdmin pod adresem http://localhost/phpmyadmin.
4. Przejdź do zakładki **Import**.
5. Wybierz plik `database.sql` i rozpocznij import.
6. Po imporcie powinna pojawić się baza `biblioteka_demo` z tabelami i danymi.
7. Aby sprawdzić działanie, wybierz bazę `biblioteka_demo`, przejdź do zakładki **SQL** i uruchom zapytania z pliku `queries.sql`.

> Skrypt `database.sql` tworzy bazę `biblioteka_demo` oraz usuwa i odtwarza tabele o nazwach użytych w projekcie. Nie uruchamiaj go na bazie zawierającej ważne dane.

## Przykładowe zagadnienia SQL w projekcie

W pliku `queries.sql` znajdują się przykłady:
- `SELECT`, `WHERE`, `LIKE`, `ORDER BY`;
- `INNER JOIN` i `LEFT JOIN`;
- `GROUP BY`, `COUNT` i `HAVING`;
- wyszukiwanie aktywnych i przeterminowanych wypożyczeń;
- wyszukiwanie książek, które nie zostały jeszcze wypożyczone.

## Diagram

Diagram ERD znajduje się w pliku [diagram-relacji.md](diagram-relacji.md). GitHub wyświetla diagram Mermaid bezpośrednio w podglądzie pliku.

## Ważne

Dane czytelników i wypożyczeń są przykładowe i fikcyjne. Projekt służy do nauki relacyjnych baz danych, kluczy głównych i obcych, relacji oraz zapytań SQL.
