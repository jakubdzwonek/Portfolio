# Diagram relacji bazy biblioteki

Diagram przedstawia pięć tabel i ich powiązania w bazie danych biblioteka_demo.

```mermaid
erDiagram
    KATEGORIE ||--o{ KSIAZKI : "ma"
    AUTORZY ||--o{ KSIAZKI : "napisal"
    KSIAZKI ||--o{ WYPOZYCZENIA : "wystepuje w"
    CZYTELNICY ||--o{ WYPOZYCZENIA : "ma"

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
        int rok_wydania
        int liczba_egzemplarzy
        int autor_id FK
        int kategoria_id FK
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

1. **Kategorie – książki (1:N):** jedna kategoria może mieć wiele książek. Każda książka należy do jednej kategorii.
2. **Autorzy – książki (1:N):** jeden autor może napisać wiele książek. Każda książka ma jednego autora.
3. **Książki – wypożyczenia (1:N):** jedna książka może być wypożyczana wiele razy.
4. **Czytelnicy – wypożyczenia (1:N):** jeden czytelnik może mieć wiele wypożyczeń.

PK oznacza klucz główny, FK oznacza klucz obcy, a UK oznacza wartość unikalną.
