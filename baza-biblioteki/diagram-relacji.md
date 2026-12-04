# Diagram relacji (ERD)

Poniższy diagram przedstawia tabele i ich powiązania w bazie `biblioteka_demo`.

```mermaid
erDiagram
    KATEGORIE ||--o{ KSIAZKI : "ma"
    KSIAZKI ||--o{ KSIAZKI_AUTORZY : "jest przypisana"
    AUTORZY ||--o{ KSIAZKI_AUTORZY : "jest autorem"
    KSIAZKI ||--o{ WYPOZYCZENIA : "wystepuje w"
    CZYTELNICY ||--o{ WYPOZYCZENIA : "wykonuje"

    KATEGORIE {
        int kategoria_id PK
        varchar nazwa UK
        varchar opis
    }

    AUTORZY {
        int autor_id PK
        varchar imie
        varchar nazwisko
        varchar kraj_pochodzenia
    }

    KSIAZKI {
        int ksiazka_id PK
        varchar tytul
        varchar isbn UK
        smallint rok_wydania
        tinyint liczba_egzemplarzy
        int kategoria_id FK
    }

    KSIAZKI_AUTORZY {
        int ksiazka_id PK, FK
        int autor_id PK, FK
    }

    CZYTELNICY {
        int czytelnik_id PK
        varchar imie
        varchar nazwisko
        varchar email UK
        varchar telefon
        date data_rejestracji
    }

    WYPOZYCZENIA {
        int wypozyczenie_id PK
        int ksiazka_id FK
        int czytelnik_id FK
        date data_wypozyczenia
        date termin_zwrotu
        date data_zwrotu
    }
```

## Opis relacji

1. **Kategorie → książki (1:N):** jedna kategoria może zawierać wiele książek, a każda książka należy do jednej kategorii.
2. **Książki ↔ autorzy (N:M):** książka może mieć kilku autorów, a autor może napisać wiele książek. Relację obsługuje tabela `ksiazki_autorzy`.
3. **Książki → wypożyczenia (1:N):** jedna książka może pojawiać się w wielu wypożyczeniach w różnym czasie.
4. **Czytelnicy → wypożyczenia (1:N):** jeden czytelnik może mieć wiele wypożyczeń.

`PK` oznacza klucz główny, `FK` klucz obcy, a `UK` ograniczenie unikalności.
