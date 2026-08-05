-- Zadanie 2.4: Baza dannyh Turizm (MS SQL Server)
-- Ekzemplyar: localhost\SQLEXPRESS

USE master;
GO

IF DB_ID(N'turizm') IS NULL
    CREATE DATABASE turizm;
GO

USE turizm;
GO

CREATE TABLE strany (
    id_strany   INT           NOT NULL IDENTITY(1,1),
    nazvanie    NVARCHAR(50)  NOT NULL,
    PRIMARY KEY (id_strany)
);

CREATE TABLE oteli (
    id_otelya         INT           NOT NULL IDENTITY(1,1),
    nazvanie          NVARCHAR(100) NOT NULL,
    id_strany         INT           NOT NULL,
    kolichestvo_zvezd INT           NOT NULL,
    PRIMARY KEY (id_otelya),
    CONSTRAINT fk_oteli_strany
        FOREIGN KEY (id_strany) REFERENCES strany(id_strany)
);

CREATE TABLE tipy_turov (
    id_tipa   INT          NOT NULL IDENTITY(1,1),
    nazvanie  NVARCHAR(50) NOT NULL,
    PRIMARY KEY (id_tipa)
);

CREATE TABLE klienty (
    id_klienta INT           NOT NULL IDENTITY(1,1),
    fio        NVARCHAR(100) NOT NULL,
    telefon    NVARCHAR(20)  NULL,
    PRIMARY KEY (id_klienta)
);

CREATE TABLE bronirovaniya (
    id_broni         INT            NOT NULL IDENTITY(1,1),
    id_klienta       INT            NOT NULL,
    id_otelya        INT            NOT NULL,
    id_tipa          INT            NOT NULL,
    data_nachala     DATE           NOT NULL,
    data_okonchaniya DATE           NOT NULL,
    cena             DECIMAL(10,2)  NOT NULL,
    PRIMARY KEY (id_broni),
    CONSTRAINT fk_broni_klienty
        FOREIGN KEY (id_klienta) REFERENCES klienty(id_klienta),
    CONSTRAINT fk_broni_oteli
        FOREIGN KEY (id_otelya) REFERENCES oteli(id_otelya),
    CONSTRAINT fk_broni_tipy
        FOREIGN KEY (id_tipa) REFERENCES tipy_turov(id_tipa)
);
GO

INSERT INTO strany (nazvanie) VALUES
    (N'Россия'),
    (N'Турция'),
    (N'Греция');

INSERT INTO oteli (nazvanie, id_strany, kolichestvo_zvezd) VALUES
    (N'Отель Море', 2, 4),
    (N'Гостиница Север', 1, 3);

INSERT INTO tipy_turov (nazvanie) VALUES
    (N'пляжный'),
    (N'экскурсионный'),
    (N'горнолыжный');

INSERT INTO klienty (fio, telefon) VALUES
    (N'Иванова Анна', N'+79001234567'),
    (N'Петров Сергей', N'+79007654321');

INSERT INTO bronirovaniya (id_klienta, id_otelya, id_tipa, data_nachala, data_okonchaniya, cena) VALUES
    (1, 1, 1, '2026-07-01', '2026-07-14', 85000.00),
    (2, 2, 2, '2026-08-10', '2026-08-17', 42000.00);
GO
