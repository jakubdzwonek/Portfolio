# Baza danych biblioteki

Prosty projekt szkolny wykonany w SQL i MySQL. Baza przechowuje informacje o książkach, autorach, czytelnikach, kategoriach i wypożyczeniach.

## Pliki projektu

- database.sql – tworzy bazę, tabele i dodaje przykładowe dane.
- queries.sql – zawiera przykładowe zapytania SQL.
- diagram-relacji.md – pokazuje tabele i ich relacje.

## Technologie

- MySQL lub MariaDB
- SQL
- phpMyAdmin (np. w XAMPP)

## Tabele w bazie

| Tabela | Co przechowuje |
|---|---|
| kategorie | Nazwy i opisy kategorii książek |
| autorzy | Imiona, nazwiska i kraje pochodzenia autorów |
| ksiazki | Informacje o książkach, ich autorach i kategoriach |
| czytelnicy | Dane czytelników |
| wypozyczenia | Informacje o wypożyczeniu i zwrocie książek |

Każda książka ma jednego autora i należy do jednej kategorii. Jeden autor może mieć w bazie wiele książek. Jeden czytelnik może mieć wiele wypożyczeń.

## Jak uruchomić projekt?

1. Uruchom MySQL w XAMPP.
2. Otwórz phpMyAdmin.
3. Wybierz zakładkę importowania.
4. Wybierz plik database.sql i zaimportuj go.
5. Otwórz plik queries.sql, aby uruchomić przykładowe zapytania.

## Diagram

Diagram relacji znajduje się w pliku [diagram-relacji.md](diagram-relacji.md). GitHub wyświetla diagram Mermaid w podglądzie tego pliku.

## Ważne informacje

Plik database.sql usuwa i tworzy od nowa tabele projektu, a następnie dodaje przykładowe dane. Nie uruchamiaj go w bazie, w której przechowujesz ważne dane.

Dane czytelników i wypożyczeń są przykładowe. Projekt służy do nauki podstaw SQL, tabel, kluczy głównych i obcych oraz prostych relacji między tabelami.
