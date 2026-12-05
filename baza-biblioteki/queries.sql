-- Przykladowe zapytania do bazy biblioteka_demo
-- Uruchom ten plik po zaimportowaniu database.sql.

USE biblioteka_demo;

-- 1. Lista ksiazek, autorow i kategorii
SELECT
    ksiazki.tytul,
    autorzy.imie,
    autorzy.nazwisko,
    kategorie.nazwa AS kategoria
FROM ksiazki
JOIN autorzy ON ksiazki.autor_id = autorzy.autor_id
JOIN kategorie ON ksiazki.kategoria_id = kategorie.kategoria_id
ORDER BY ksiazki.tytul;

-- 2. Ksiazki wybranego autora
SELECT
    ksiazki.tytul,
    ksiazki.rok_wydania
FROM ksiazki
JOIN autorzy ON ksiazki.autor_id = autorzy.autor_id
WHERE autorzy.nazwisko = 'Lem'
ORDER BY ksiazki.rok_wydania;

-- 3. Aktualne wypozyczenia
SELECT
    czytelnicy.imie,
    czytelnicy.nazwisko,
    ksiazki.tytul,
    wypozyczenia.data_wypozyczenia,
    wypozyczenia.termin_zwrotu
FROM wypozyczenia
JOIN czytelnicy ON wypozyczenia.czytelnik_id = czytelnicy.czytelnik_id
JOIN ksiazki ON wypozyczenia.ksiazka_id = ksiazki.ksiazka_id
WHERE wypozyczenia.data_zwrotu IS NULL
ORDER BY wypozyczenia.termin_zwrotu;

-- 4. Wypozyczenia po terminie
SELECT
    czytelnicy.imie,
    czytelnicy.nazwisko,
    ksiazki.tytul,
    wypozyczenia.termin_zwrotu
FROM wypozyczenia
JOIN czytelnicy ON wypozyczenia.czytelnik_id = czytelnicy.czytelnik_id
JOIN ksiazki ON wypozyczenia.ksiazka_id = ksiazki.ksiazka_id
WHERE wypozyczenia.data_zwrotu IS NULL
AND wypozyczenia.termin_zwrotu < CURDATE()
ORDER BY wypozyczenia.termin_zwrotu;

-- 5. Wyszukiwanie ksiazek po fragmencie tytulu
SELECT
    tytul,
    rok_wydania
FROM ksiazki
WHERE tytul LIKE '%Harry Potter%'
ORDER BY rok_wydania;

-- 6. Liczba wypozyczen kazdej ksiazki
SELECT
    ksiazki.tytul,
    COUNT(wypozyczenia.wypozyczenie_id) AS liczba_wypozyczen
FROM ksiazki
LEFT JOIN wypozyczenia ON ksiazki.ksiazka_id = wypozyczenia.ksiazka_id
GROUP BY ksiazki.ksiazka_id, ksiazki.tytul
ORDER BY liczba_wypozyczen DESC;

-- 7. Liczba ksiazek w kazdej kategorii
SELECT
    kategorie.nazwa AS kategoria,
    COUNT(ksiazki.ksiazka_id) AS liczba_ksiazek
FROM kategorie
LEFT JOIN ksiazki ON kategorie.kategoria_id = ksiazki.kategoria_id
GROUP BY kategorie.kategoria_id, kategorie.nazwa
ORDER BY liczba_ksiazek DESC;

-- 8. Czytelnicy i liczba ich wypozyczen
SELECT
    czytelnicy.imie,
    czytelnicy.nazwisko,
    COUNT(wypozyczenia.wypozyczenie_id) AS liczba_wypozyczen
FROM czytelnicy
LEFT JOIN wypozyczenia ON czytelnicy.czytelnik_id = wypozyczenia.czytelnik_id
GROUP BY czytelnicy.czytelnik_id, czytelnicy.imie, czytelnicy.nazwisko
ORDER BY liczba_wypozyczen DESC;
