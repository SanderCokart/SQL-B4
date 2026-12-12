-- B4 normalization exercises as a runnable MySQL 8 schema (database "b4").
-- Sources: Oefening 1.xlsx (vet/pets, raw + normalized sheets), Oefening 2.xlsx
-- (inventory: 0NV data + 1NV/2NV/3NV designs), Eindopdracht.xlsx (art dealer,
-- design only, no data rows). Tables are prefixed per exercise (o1_, o2_, eind_).
-- Note: the source sheets disagree on VLEKKIE/MORRISSON types (raw sheet says
-- HOND/KAT, normalized Huisdieren sheet swaps them); the normalized sheet values
-- are preserved below. One raw visit date "31 APRIL 2019" is not a real date and
-- is stored as 2019-04-30.

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `o2_order_regel`;
DROP TABLE IF EXISTS `o2_huisdier_klant`;
DROP TABLE IF EXISTS `o2_rekening`;
DROP TABLE IF EXISTS `o2_huisdier`;
DROP TABLE IF EXISTS `o2_klant`;
DROP TABLE IF EXISTS `o1_afspraken`;
DROP TABLE IF EXISTS `o1_huisdieren`;
DROP TABLE IF EXISTS `o1_procedures`;
DROP TABLE IF EXISTS `o1_dieren`;
DROP TABLE IF EXISTS `o1_klanten`;
DROP TABLE IF EXISTS `eind_aankopen_kunst`;
DROP TABLE IF EXISTS `eind_kunst`;
DROP TABLE IF EXISTS `eind_kunstenaar`;
DROP TABLE IF EXISTS `eind_klant`;
SET FOREIGN_KEY_CHECKS = 1;

-- Oefening 1: vet/pets (normalized sheets Klanten/Huisdieren/Dieren/Afspraken/Procedures)
CREATE TABLE `o1_dieren` (
  `type_nr` int NOT NULL,
  `type` varchar(50) NOT NULL,
  PRIMARY KEY (`type_nr`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o1_dieren` (`type_nr`, `type`) VALUES
(1, 'VOGEL'),
(2, 'HOND'),
(3, 'KAT');

CREATE TABLE `o1_klanten` (
  `klantnr` int NOT NULL,
  `klant_naam` varchar(50) NOT NULL,
  PRIMARY KEY (`klantnr`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o1_klanten` (`klantnr`, `klant_naam`) VALUES
(1, 'SAM KOK'),
(2, 'VERONICA RADIO');

CREATE TABLE `o1_procedures` (
  `procedure_id` int NOT NULL,
  `procedure_naam` varchar(100) NOT NULL,
  PRIMARY KEY (`procedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o1_procedures` (`procedure_id`, `procedure_naam`) VALUES
(1, 'RABIES VACCINATIE'),
(5, 'HARTWORM TEST'),
(8, 'TETANUS VACCINATION'),
(10, 'ONDERZOEK en BEHANDELING WOND'),
(12, 'OGEN SCHOONMAKEN'),
(20, 'JAARLIJKSE CONTROLE');

CREATE TABLE `o1_huisdieren` (
  `huisdier_id` int NOT NULL,
  `huisdier_naam` varchar(50) NOT NULL,
  `type_nr` int NOT NULL,
  `leeftijd` int NOT NULL,
  `klantnr` int NOT NULL,
  PRIMARY KEY (`huisdier_id`),
  KEY `klantnr` (`klantnr`),
  KEY `type_nr` (`type_nr`),
  CONSTRAINT `o1_huisdieren_ibfk_1` FOREIGN KEY (`klantnr`) REFERENCES `o1_klanten` (`klantnr`),
  CONSTRAINT `o1_huisdieren_ibfk_2` FOREIGN KEY (`type_nr`) REFERENCES `o1_dieren` (`type_nr`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o1_huisdieren` (`huisdier_id`, `huisdier_naam`, `type_nr`, `leeftijd`, `klantnr`) VALUES
(246, 'ROVER', 2, 12, 1),
(298, 'VLEKKIE', 3, 2, 2),
(341, 'MORRISSON', 2, 4, 1),
(519, 'TWEEDY', 1, 2, 2);

CREATE TABLE `o1_afspraken` (
  `id` int NOT NULL AUTO_INCREMENT,
  `huisdier_id` int NOT NULL,
  `bezoek_datum` date NOT NULL,
  `procedure_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `huisdier_id` (`huisdier_id`),
  KEY `procedure_id` (`procedure_id`),
  CONSTRAINT `o1_afspraken_ibfk_1` FOREIGN KEY (`huisdier_id`) REFERENCES `o1_huisdieren` (`huisdier_id`),
  CONSTRAINT `o1_afspraken_ibfk_2` FOREIGN KEY (`procedure_id`) REFERENCES `o1_procedures` (`procedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- All 9 visits from the raw "Oefening 1" sheet (the normalized Afspraken sheet
-- in the workbook only lists the first visit per pet).
INSERT INTO `o1_afspraken` (`huisdier_id`, `bezoek_datum`, `procedure_id`) VALUES
(246, '2019-01-13', 1),
(246, '2019-03-27', 10),
(246, '2019-04-02', 5),
(298, '2019-01-21', 8),
(298, '2019-03-10', 5),
(341, '2018-01-23', 1),
(341, '2019-01-13', 1),
(519, '2019-04-30', 20),
(519, '2019-04-30', 12);

-- Oefening 2: inventory/rekening (3NV design, data from the 0NV sheet)
CREATE TABLE `o2_klant` (
  `id` int NOT NULL,
  `naam` varchar(50) NOT NULL,
  `straatnaam` varchar(50) NOT NULL,
  `huisnummer` varchar(10) NOT NULL,
  `postcode` varchar(8) NOT NULL,
  `plaats` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o2_klant` (`id`, `naam`, `straatnaam`, `huisnummer`, `postcode`, `plaats`) VALUES
(1, 'sander', 'vinkeveld', '25', '7827DP', 'emmen');

CREATE TABLE `o2_rekening` (
  `rekening_id` int NOT NULL,
  `datum` date NOT NULL,
  PRIMARY KEY (`rekening_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o2_rekening` (`rekening_id`, `datum`) VALUES
(1, '2020-06-05');

CREATE TABLE `o2_huisdier` (
  `huisdier_id` int NOT NULL,
  `huisdier_naam` varchar(50) NOT NULL,
  PRIMARY KEY (`huisdier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o2_huisdier` (`huisdier_id`, `huisdier_naam`) VALUES
(8, 'snuffie'),
(6, 'dude');

CREATE TABLE `o2_huisdier_klant` (
  `id` int NOT NULL AUTO_INCREMENT,
  `huisdier_id` int NOT NULL,
  `klant_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `huisdier_id` (`huisdier_id`),
  KEY `klant_id` (`klant_id`),
  CONSTRAINT `o2_huisdier_klant_ibfk_1` FOREIGN KEY (`huisdier_id`) REFERENCES `o2_huisdier` (`huisdier_id`),
  CONSTRAINT `o2_huisdier_klant_ibfk_2` FOREIGN KEY (`klant_id`) REFERENCES `o2_klant` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o2_huisdier_klant` (`huisdier_id`, `klant_id`) VALUES
(8, 1),
(6, 1);

CREATE TABLE `o2_order_regel` (
  `id` int NOT NULL AUTO_INCREMENT,
  `procedure` varchar(50) NOT NULL,
  `rekening_id` int NOT NULL,
  `huisdier_id` int NOT NULL,
  `prijs` decimal(7,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `rekening_id` (`rekening_id`),
  KEY `huisdier_id` (`huisdier_id`),
  CONSTRAINT `o2_order_regel_ibfk_1` FOREIGN KEY (`rekening_id`) REFERENCES `o2_rekening` (`rekening_id`),
  CONSTRAINT `o2_order_regel_ibfk_2` FOREIGN KEY (`huisdier_id`) REFERENCES `o2_huisdier` (`huisdier_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `o2_order_regel` (`procedure`, `rekening_id`, `huisdier_id`, `prijs`) VALUES
('iets', 1, 8, 50),
('iets', 1, 6, 25);

-- Eindopdracht: art dealer, 3NV design only (the workbook contains no data rows)
CREATE TABLE `eind_klant` (
  `id` int NOT NULL,
  `naam` varchar(50) NOT NULL,
  `achternaam` varchar(50) NOT NULL,
  `adres` varchar(100) NOT NULL,
  `plaats` varchar(50) NOT NULL,
  `postcode` varchar(8) NOT NULL,
  `klanttelefoonnummer` varchar(15) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `eind_kunstenaar` (
  `id` int NOT NULL,
  `kunstenaar_naam` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `eind_kunst` (
  `id` int NOT NULL,
  `kunstenaar_id` int NOT NULL,
  `kunstwerk` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `kunstenaar_id` (`kunstenaar_id`),
  CONSTRAINT `eind_kunst_ibfk_1` FOREIGN KEY (`kunstenaar_id`) REFERENCES `eind_kunstenaar` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE `eind_aankopen_kunst` (
  `id` int NOT NULL,
  `klant_id` int NOT NULL,
  `kunstenaar_id` int NOT NULL,
  `prijs` decimal(7,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `klant_id` (`klant_id`),
  KEY `kunstenaar_id` (`kunstenaar_id`),
  CONSTRAINT `eind_aankopen_ibfk_1` FOREIGN KEY (`klant_id`) REFERENCES `eind_klant` (`id`),
  CONSTRAINT `eind_aankopen_ibfk_2` FOREIGN KEY (`kunstenaar_id`) REFERENCES `eind_kunstenaar` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
