-- =========================================================
-- BAZA DANYCH BIBLIOTEKI
-- Projekt edukacyjny: SQL / MySQL
-- Wymagany MySQL 8.0.16 lub nowszy (ograniczenia CHECK)
--
-- UWAGA: skrypt usuwa i tworzy od nowa tabele o tych nazwach.
-- Nie uruchamiaj go na bazie zawierajacej wazne dane.
-- =========================================================

CREATE DATABASE IF NOT EXISTS biblioteka_demo
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_polish_ci;

USE biblioteka_demo;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS wypozyczenia;
DROP TABLE IF EXISTS ksiazki_autorzy;
DROP TABLE IF EXISTS czytelnicy;
DROP TABLE IF EXISTS ksiazki;
DROP TABLE IF EXISTS autorzy;
DROP TABLE IF EXISTS kategorie;

SET FOREIGN_KEY_CHECKS = 1;

-- Kategorie ksiazek
CREATE TABLE kategorie (
  kategoria_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nazwa VARCHAR(60) NOT NULL UNIQUE,
  opis VARCHAR(255)
) ENGINE=InnoDB;

-- Autorzy
CREATE TABLE autorzy (
  autor_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  imie VARCHAR(60) NOT NULL,
  nazwisko VARCHAR(80) NOT NULL,
  kraj_pochodzenia VARCHAR(60)
) ENGINE=InnoDB;

-- Ksiazki
CREATE TABLE ksiazki (
  ksiazka_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  tytul VARCHAR(180) NOT NULL,
  isbn VARCHAR(17) NOT NULL UNIQUE,
  rok_wydania SMALLINT UNSIGNED,
  liczba_egzemplarzy TINYINT UNSIGNED NOT NULL DEFAULT 1,
  kategoria_id INT UNSIGNED NOT NULL,
  CONSTRAINT chk_liczba_egzemplarzy CHECK (liczba_egzemplarzy > 0),
  CONSTRAINT fk_ksiazki_kategorie
    FOREIGN KEY (kategoria_id) REFERENCES kategorie(kategoria_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  INDEX idx_ksiazki_kategoria (kategoria_id)
) ENGINE=InnoDB;

-- Relacja wiele-do-wielu: jedna ksiazka moze miec kilku autorow,
-- a jeden autor moze napisac wiele ksiazek.
CREATE TABLE ksiazki_autorzy (
  ksiazka_id INT UNSIGNED NOT NULL,
  autor_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (ksiazka_id, autor_id),
  CONSTRAINT fk_ka_ksiazki
    FOREIGN KEY (ksiazka_id) REFERENCES ksiazki(ksiazka_id)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_ka_autorzy
    FOREIGN KEY (autor_id) REFERENCES autorzy(autor_id)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- Czytelnicy
CREATE TABLE czytelnicy (
  czytelnik_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  imie VARCHAR(60) NOT NULL,
  nazwisko VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  telefon VARCHAR(20),
  data_rejestracji DATE NOT NULL
) ENGINE=InnoDB;

-- Wypozyczenia
CREATE TABLE wypozyczenia (
  wypozyczenie_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ksiazka_id INT UNSIGNED NOT NULL,
  czytelnik_id INT UNSIGNED NOT NULL,
  data_wypozyczenia DATE NOT NULL,
  termin_zwrotu DATE NOT NULL,
  data_zwrotu DATE DEFAULT NULL,
  CONSTRAINT chk_termin_zwrotu
    CHECK (termin_zwrotu >= data_wypozyczenia),
  CONSTRAINT chk_data_zwrotu
    CHECK (data_zwrotu IS NULL OR data_zwrotu >= data_wypozyczenia),
  CONSTRAINT fk_wyp_ksiazki
    FOREIGN KEY (ksiazka_id) REFERENCES ksiazki(ksiazka_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_wyp_czytelnicy
    FOREIGN KEY (czytelnik_id) REFERENCES czytelnicy(czytelnik_id)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  INDEX idx_wypozyczenia_aktywne (data_zwrotu, termin_zwrotu),
  INDEX idx_wypozyczenia_czytelnik (czytelnik_id)
) ENGINE=InnoDB;

-- =========================================================
-- DANE PRZYKLADOWE
-- =========================================================

INSERT INTO kategorie (kategoria_id, nazwa, opis) VALUES
(1, 'Literatura klasyczna', 'Klasyczne powiesci i utwory literackie'),
(2, 'Fantasy', 'Literatura fantasy i przygodowa'),
(3, 'Historyczna', 'Powieści i opowiesci historyczne'),
(4, 'Science fiction', 'Fantastyka naukowa'),
(5, 'Kryminal', 'Kryminaly i powiesci detektywistyczne');

INSERT INTO autorzy (autor_id, imie, nazwisko, kraj_pochodzenia) VALUES
(1, 'George', 'Orwell', 'Wielka Brytania'),
(2, 'J.R.R.', 'Tolkien', 'Wielka Brytania'),
(3, 'Henryk', 'Sienkiewicz', 'Polska'),
(4, 'Stanislaw', 'Lem', 'Polska'),
(5, 'Agatha', 'Christie', 'Wielka Brytania'),
(6, 'J.K.', 'Rowling', 'Wielka Brytania'),
(7, 'Boleslaw', 'Prus', 'Polska'),
(8, 'Adam', 'Mickiewicz', 'Polska'),
(9, 'Frank', 'Herbert', 'USA'),
(10, 'Arthur Conan', 'Doyle', 'Wielka Brytania');

INSERT INTO ksiazki
(ksiazka_id, tytul, isbn, rok_wydania, liczba_egzemplarzy, kategoria_id) VALUES
(1, 'Rok 1984', '9780451524935', 1949, 3, 1),
(2, 'Folwark zwierzecy', '9780451526342', 1945, 2, 1),
(3, 'Hobbit', '9780261102217', 1937, 4, 2),
(4, 'Wladca Pierscieni: Druzyna Pierscienia', '9780261103573', 1954, 3, 2),
(5, 'Quo vadis', '9780140449136', 1896, 2, 3),
(6, 'Solaris', '9780156027601', 1961, 3, 4),
(7, 'Morderstwo w Orient Expressie', '9780062693662', 1934, 2, 5),
(8, 'I nie bylo juz nikogo', '9780062073488', 1939, 2, 5),
(9, 'Harry Potter i Kamien Filozoficzny', '9780747532699', 1997, 4, 2),
(10, 'Harry Potter i Komnata Tajemnic', '9780747538493', 1998, 3, 2),
(11, 'Lalka', '9788307032112', 1890, 3, 1),
(12, 'Pan Tadeusz', '9788377790007', 1834, 2, 1),
(13, 'Diuna', '9780441172719', 1965, 3, 4),
(14, 'Kongres futurologiczny', '9780156027731', 1971, 2, 4),
(15, 'Pies Baskerville''ow', '9780451528018', 1902, 2, 5);

INSERT INTO ksiazki_autorzy (ksiazka_id, autor_id) VALUES
(1, 1), (2, 1),
(3, 2), (4, 2),
(5, 3),
(6, 4), (14, 4),
(7, 5), (8, 5),
(9, 6), (10, 6),
(11, 7),
(12, 8),
(13, 9),
(15, 10);

INSERT INTO czytelnicy
(czytelnik_id, imie, nazwisko, email, telefon, data_rejestracji) VALUES
(1, 'Anna', 'Kowalska', 'anna.kowalska@example.com', '501100101', '2025-09-02'),
(2, 'Piotr', 'Nowak', 'piotr.nowak@example.com', '501100102', '2025-09-05'),
(3, 'Maria', 'Wisniewska', 'maria.wisniewska@example.com', '501100103', '2025-09-12'),
(4, 'Jan', 'Wojcik', 'jan.wojcik@example.com', '501100104', '2025-10-01'),
(5, 'Katarzyna', 'Kaminska', 'katarzyna.kaminska@example.com', '501100105', '2025-10-08'),
(6, 'Tomasz', 'Lewandowski', 'tomasz.lewandowski@example.com', '501100106', '2025-10-15'),
(7, 'Julia', 'Zielinska', 'julia.zielinska@example.com', '501100107', '2025-11-03'),
(8, 'Michal', 'Szymanski', 'michal.szymanski@example.com', '501100108', '2025-11-10'),
(9, 'Aleksandra', 'Dabrowska', 'aleksandra.dabrowska@example.com', '501100109', '2025-11-18'),
(10, 'Filip', 'Kozlowski', 'filip.kozlowski@example.com', '501100110', '2025-12-01');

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

-- Koniec skryptu. Baza jest gotowa do sprawdzenia zapytaniami z queries.sql.
