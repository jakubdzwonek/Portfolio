-- BAZA DANYCH BIBLIOTEKI
-- Projekt edukacyjny: SQL i MySQL
--
-- UWAGA: skrypt usuwa i tworzy od nowa tabele o podanych nazwach.
-- Nie uruchamiaj go w bazie, w której masz wazne dane.

CREATE DATABASE IF NOT EXISTS biblioteka_demo CHARACTER SET utf8mb4;
USE biblioteka_demo;

-- Usuwamy tabele w odpowiedniej kolejnosci, aby nie przeszkadzaly klucze obce.
DROP TABLE IF EXISTS wypozyczenia;
DROP TABLE IF EXISTS ksiazki_autorzy;
DROP TABLE IF EXISTS ksiazki;
DROP TABLE IF EXISTS czytelnicy;
DROP TABLE IF EXISTS autorzy;
DROP TABLE IF EXISTS kategorie;

-- Kategorie ksiazek
CREATE TABLE kategorie (
    kategoria_id INT AUTO_INCREMENT PRIMARY KEY,
    nazwa VARCHAR(60) NOT NULL UNIQUE,
    opis VARCHAR(255)
);

-- Autorzy
CREATE TABLE autorzy (
    autor_id INT AUTO_INCREMENT PRIMARY KEY,
    imie VARCHAR(60) NOT NULL,
    nazwisko VARCHAR(80) NOT NULL,
    kraj_pochodzenia VARCHAR(60)
);

-- Ksiazki
-- Dla uproszczenia kazda ksiazka ma jednego autora i jedna kategorie.
CREATE TABLE ksiazki (
    ksiazka_id INT AUTO_INCREMENT PRIMARY KEY,
    tytul VARCHAR(180) NOT NULL,
    isbn VARCHAR(17) NOT NULL UNIQUE,
    rok_wydania INT,
    liczba_egzemplarzy INT NOT NULL DEFAULT 1,
    autor_id INT NOT NULL,
    kategoria_id INT NOT NULL,
    FOREIGN KEY (autor_id) REFERENCES autorzy(autor_id),
    FOREIGN KEY (kategoria_id) REFERENCES kategorie(kategoria_id)
);

-- Czytelnicy
CREATE TABLE czytelnicy (
    czytelnik_id INT AUTO_INCREMENT PRIMARY KEY,
    imie VARCHAR(60) NOT NULL,
    nazwisko VARCHAR(80) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefon VARCHAR(20),
    data_rejestracji DATE NOT NULL
);

-- Wypozyczenia
CREATE TABLE wypozyczenia (
    wypozyczenie_id INT AUTO_INCREMENT PRIMARY KEY,
    ksiazka_id INT NOT NULL,
    czytelnik_id INT NOT NULL,
    data_wypozyczenia DATE NOT NULL,
    termin_zwrotu DATE NOT NULL,
    data_zwrotu DATE,
    FOREIGN KEY (ksiazka_id) REFERENCES ksiazki(ksiazka_id),
    FOREIGN KEY (czytelnik_id) REFERENCES czytelnicy(czytelnik_id)
);

-- Przykladowe kategorie
INSERT INTO kategorie (kategoria_id, nazwa, opis) VALUES
(1, 'Literatura klasyczna', 'Klasyczne powiesci i utwory literackie'),
(2, 'Fantasy', 'Literatura fantasy i przygodowa'),
(3, 'Historyczna', 'Powieści i opowiesci historyczne'),
(4, 'Science fiction', 'Fantastyka naukowa'),
(5, 'Kryminal', 'Kryminaly i powiesci detektywistyczne');

-- Przykladowi autorzy
INSERT INTO autorzy (autor_id, imie, nazwisko, kraj_pochodzenia) VALUES
(1, 'George', 'Orwell', 'Wielka Brytania'),
(2, 'J.R.R.', 'Tolkien', 'Wielka Brytania'),
(3, 'Henryk', 'Sienkiewicz', 'Polska'),
(4, 'Stanisław', 'Lem', 'Polska'),
(5, 'Agatha', 'Christie', 'Wielka Brytania'),
(6, 'J.K.', 'Rowling', 'Wielka Brytania'),
(7, 'Bolesław', 'Prus', 'Polska'),
(8, 'Adam', 'Mickiewicz', 'Polska'),
(9, 'Frank', 'Herbert', 'USA'),
(10, 'Arthur Conan', 'Doyle', 'Wielka Brytania');

-- Przykladowe ksiazki
INSERT INTO ksiazki
(ksiazka_id, tytul, isbn, rok_wydania, liczba_egzemplarzy, autor_id, kategoria_id) VALUES
(1, 'Rok 1984', '9780451524935', 1949, 3, 1, 1),
(2, 'Folwark zwierzęcy', '9780451526342', 1945, 2, 1, 1),
(3, 'Hobbit', '9780261102217', 1937, 4, 2, 2),
(4, 'Władca Pierścieni: Drużyna Pierścienia', '9780261103573', 1954, 3, 2, 2),
(5, 'Quo vadis', '9780140449136', 1896, 2, 3, 3),
(6, 'Solaris', '9780156027601', 1961, 3, 4, 4),
(7, 'Morderstwo w Orient Expressie', '9780062693662', 1934, 2, 5, 5),
(8, 'I nie było już nikogo', '9780062073488', 1939, 2, 5, 5),
(9, 'Harry Potter i Kamień Filozoficzny', '9780747532699', 1997, 4, 6, 2),
(10, 'Harry Potter i Komnata Tajemnic', '9780747538493', 1998, 3, 6, 2),
(11, 'Lalka', '9788307032112', 1890, 3, 7, 1),
(12, 'Pan Tadeusz', '9788377790007', 1834, 2, 8, 1),
(13, 'Diuna', '9780441172719', 1965, 3, 9, 4),
(14, 'Kongres futurologiczny', '9780156027731', 1971, 2, 4, 4),
(15, 'Pies Baskerville''ów', '9780451528018', 1902, 2, 10, 5);

-- Przykladowi czytelnicy
INSERT INTO czytelnicy
(czytelnik_id, imie, nazwisko, email, telefon, data_rejestracji) VALUES
(1, 'Anna', 'Kowalska', 'anna.kowalska@example.com', '501100101', '2025-09-02'),
(2, 'Piotr', 'Nowak', 'piotr.nowak@example.com', '501100102', '2025-09-05'),
(3, 'Maria', 'Wiśniewska', 'maria.wisniewska@example.com', '501100103', '2025-09-12'),
(4, 'Jan', 'Wójcik', 'jan.wojcik@example.com', '501100104', '2025-10-01'),
(5, 'Katarzyna', 'Kamińska', 'katarzyna.kaminska@example.com', '501100105', '2025-10-08'),
(6, 'Tomasz', 'Lewandowski', 'tomasz.lewandowski@example.com', '501100106', '2025-10-15'),
(7, 'Julia', 'Zielińska', 'julia.zielinska@example.com', '501100107', '2025-11-03'),
(8, 'Michał', 'Szymański', 'michal.szymanski@example.com', '501100108', '2025-11-10'),
(9, 'Aleksandra', 'Dąbrowska', 'aleksandra.dabrowska@example.com', '501100109', '2025-11-18'),
(10, 'Filip', 'Kozłowski', 'filip.kozlowski@example.com', '501100110', '2025-12-01');

-- Przykladowe wypozyczenia
INSERT INTO wypozyczenia
(wypozyczenie_id, ksiazka_id, czytelnik_id, data_wypozyczenia, termin_zwrotu, data_zwrotu) VALUES
(1, 3, 2, '2026-09-10', '2026-09-24', '2026-09-20'),
(2, 1, 1, '2026-10-01', '2026-10-15', '2026-10-14'),
(3, 6, 3, '2026-10-05', '2026-10-19', '2026-10-18'),
(4, 7, 4, '2026-10-20', '2026-11-03', NULL),
(5, 9, 5, '2026-11-02', '2026-11-16', NULL),
(6, 11, 6, '2026-11-05', '2026-11-19', '2026-11-15'),
(7, 13, 7, '2026-11-12', '2026-11-26', NULL),
(8, 2, 8, '2026-11-14', '2026-11-28', '2026-11-22'),
(9, 4, 9, '2026-11-18', '2026-12-02', NULL),
(10, 5, 10, '2026-11-20', '2026-12-04', NULL),
(11, 8, 1, '2026-11-25', '2026-12-09', NULL),
(12, 10, 2, '2026-11-26', '2026-12-10', NULL),
(13, 12, 3, '2026-11-28', '2026-12-12', NULL),
(14, 14, 4, '2026-12-01', '2026-12-15', NULL),
(15, 7, 5, '2026-12-02', '2026-12-16', NULL);

-- Baza jest gotowa do sprawdzenia zapytaniami z pliku queries.sql.
