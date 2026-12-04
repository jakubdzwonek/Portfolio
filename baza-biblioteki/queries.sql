-- =========================================================
-- PRZYKLADOWE ZAPYTANIA DO BAZY biblioteka_demo
-- Uruchamiaj po imporcie pliku database.sql.
-- =========================================================

USE biblioteka_demo;

-- 1. Wszystkie ksiazki wraz z kategoriami
SELECT
  k.ksiazka_id,
  k.tytul,
  k.rok_wydania,
  kat.nazwa AS kategoria,
  k.liczba_egzemplarzy
FROM ksiazki AS k
JOIN kategorie AS kat ON k.kategoria_id = kat.kategoria_id
ORDER BY k.tytul;

-- 2. Lista ksiazek i ich autorow (JOIN kilku tabel)
SELECT
  k.tytul,
  CONCAT(a.imie, ' ', a.nazwisko) AS autor
FROM ksiazki AS k
JOIN ksiazki_autorzy AS ka ON k.ksiazka_id = ka.ksiazka_id
JOIN autorzy AS a ON ka.autor_id = a.autor_id
ORDER BY k.tytul, autor;

-- 3. Ksiazki wybranego autora
SELECT
  k.tytul,
  k.rok_wydania
FROM ksiazki AS k
JOIN ksiazki_autorzy AS ka ON k.ksiazka_id = ka.ksiazka_id
JOIN autorzy AS a ON ka.autor_id = a.autor_id
WHERE a.nazwisko = 'Lem'
ORDER BY k.rok_wydania;

-- 4. Aktualne wypozyczenia wraz z czytelnikiem i tytulem
SELECT
  w.wypozyczenie_id,
  CONCAT(c.imie, ' ', c.nazwisko) AS czytelnik,
  k.tytul,
  w.data_wypozyczenia,
  w.termin_zwrotu
FROM wypozyczenia AS w
JOIN czytelnicy AS c ON w.czytelnik_id = c.czytelnik_id
JOIN ksiazki AS k ON w.ksiazka_id = k.ksiazka_id
WHERE w.data_zwrotu IS NULL
ORDER BY w.termin_zwrotu;

-- 5. Wypozyczenia po terminie
SELECT
  CONCAT(c.imie, ' ', c.nazwisko) AS czytelnik,
  c.email,
  k.tytul,
  w.termin_zwrotu
FROM wypozyczenia AS w
JOIN czytelnicy AS c ON w.czytelnik_id = c.czytelnik_id
JOIN ksiazki AS k ON w.ksiazka_id = k.ksiazka_id
WHERE w.data_zwrotu IS NULL
  AND w.termin_zwrotu < CURDATE()
ORDER BY w.termin_zwrotu;

-- 6. Ksiazki, ktore nigdy nie byly wypozyczone
SELECT
  k.ksiazka_id,
  k.tytul
FROM ksiazki AS k
LEFT JOIN wypozyczenia AS w ON k.ksiazka_id = w.ksiazka_id
WHERE w.wypozyczenie_id IS NULL
ORDER BY k.tytul;

-- 7. Liczba wypozyczen kazdej ksiazki (GROUP BY, COUNT)
SELECT
  k.tytul,
  COUNT(w.wypozyczenie_id) AS liczba_wypozyczen
FROM ksiazki AS k
LEFT JOIN wypozyczenia AS w ON k.ksiazka_id = w.ksiazka_id
GROUP BY k.ksiazka_id, k.tytul
ORDER BY liczba_wypozyczen DESC, k.tytul;

-- 8. Liczba ksiazek w kazdej kategorii
SELECT
  kat.nazwa AS kategoria,
  COUNT(k.ksiazka_id) AS liczba_ksiazek
FROM kategorie AS kat
LEFT JOIN ksiazki AS k ON kat.kategoria_id = k.kategoria_id
GROUP BY kat.kategoria_id, kat.nazwa
ORDER BY liczba_ksiazek DESC;

-- 9. Czytelnicy i liczba wszystkich ich wypozyczen
SELECT
  c.czytelnik_id,
  CONCAT(c.imie, ' ', c.nazwisko) AS czytelnik,
  COUNT(w.wypozyczenie_id) AS liczba_wypozyczen
FROM czytelnicy AS c
LEFT JOIN wypozyczenia AS w ON c.czytelnik_id = w.czytelnik_id
GROUP BY c.czytelnik_id, c.imie, c.nazwisko
ORDER BY liczba_wypozyczen DESC, czytelnik;

-- 10. Czytelnicy, ktorzy aktualnie maja wypozyczone ksiazki
SELECT DISTINCT
  c.czytelnik_id,
  c.imie,
  c.nazwisko,
  c.email
FROM czytelnicy AS c
JOIN wypozyczenia AS w ON c.czytelnik_id = w.czytelnik_id
WHERE w.data_zwrotu IS NULL
ORDER BY c.nazwisko, c.imie;

-- 11. Wyszukiwanie ksiazek po fragmencie tytulu
SELECT ksiazka_id, tytul, rok_wydania
FROM ksiazki
WHERE tytul LIKE '%Harry Potter%'
ORDER BY rok_wydania;

-- 12. Autorzy, ktorzy maja wiecej niz jedna ksiazke w bazie
SELECT
  a.autor_id,
  CONCAT(a.imie, ' ', a.nazwisko) AS autor,
  COUNT(ka.ksiazka_id) AS liczba_ksiazek
FROM autorzy AS a
JOIN ksiazki_autorzy AS ka ON a.autor_id = ka.autor_id
GROUP BY a.autor_id, a.imie, a.nazwisko
HAVING COUNT(ka.ksiazka_id) > 1
ORDER BY liczba_ksiazek DESC;
