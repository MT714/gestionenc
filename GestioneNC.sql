-- ELIMINAZIONE
DROP TABLE IF EXISTS UtenteAzione, Azioni, NonConformita, Lotti, Utenti, Reparti, Esterni, Prodotti;
-- CREAZIONE
-- CREATE DATABASE GestioneNC;
CREATE TABLE Prodotti (
	codice bigint UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nome varchar(50) NOT NULL,
	descrizione varchar(200) NOT NULL
);
CREATE TABLE Esterni (
	piva char(11) PRIMARY KEY,
	nome varchar(100) NOT NULL,
	telefono char(10) NOT NULL UNIQUE
);
CREATE TABLE Reparti (
	codice bigint UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nome varchar(30) NOT NULL,
	descrizione varchar(200) NOT NULL
);
CREATE TABLE Utenti (
	user varchar(30) PRIMARY KEY,
	psw char(60) NOT NULL,
	autorita enum('UTENTE', 'SUPERVISORE', 'ADMIN') NOT NULL DEFAULT 'UTENTE',
	abilitato boolean NOT NULL DEFAULT true,
	email varchar(50) NOT NULL,
	nome varchar(30) NOT NULL,
	cognome varchar(30) NOT NULL,
	cf char(16) NOT NULL UNIQUE,
	dataNascita date NOT NULL,
	reparto bigint UNSIGNED,
	FOREIGN KEY (reparto) REFERENCES Reparti(codice)
);
CREATE TABLE Lotti (
	codice bigint UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	prodotto bigint UNSIGNED NOT NULL,
	quantita int UNSIGNED NOT NULL DEFAULT 1,
	prezzo decimal(18, 2) UNSIGNED NOT NULL,
	produttore bigint UNSIGNED,
	fornitore char(11),
	FOREIGN KEY (prodotto) REFERENCES Prodotti(codice),
	FOREIGN KEY (produttore) REFERENCES Reparti(codice),
	FOREIGN KEY (fornitore) REFERENCES Esterni(piva)
);
CREATE TABLE NonConformita (
	codice bigint UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	descrizione varchar(200) NOT NULL,
	stato enum('SEGNALAZIONE', 'RIFIUTATA', 'APERTA', 'CHIUSA') NOT NULL DEFAULT 'SEGNALAZIONE',
	dataSegnalazione date NOT NULL,
	dataFineAnalisi date,
	risultatoAnalisi varchar(200),
	lotto bigint UNSIGNED NOT NULL,
	cliente char(11),
	utente varchar(30),
	reparto bigint UNSIGNED,
	FOREIGN KEY (lotto) REFERENCES Lotti(codice),
	FOREIGN KEY (cliente) REFERENCES Esterni(piva),
	FOREIGN KEY (utente) REFERENCES Utenti(user) ON UPDATE CASCADE,
	FOREIGN KEY (reparto) REFERENCES Reparti(codice)
);
CREATE TABLE Azioni (
	codice bigint UNSIGNED AUTO_INCREMENT PRIMARY KEY,
	nc bigint UNSIGNED,
	dataInizio date NOT NULL,
	dataFine date,
	dataScadenza date NOT NULL,
	descrizione varchar(200) NOT NULL,
	risultato varchar(200),
	tipo enum('PREVENTIVA', 'CORRETTIVA', 'VERIFICA') NOT NULL,
	FOREIGN KEY (nc) REFERENCES NonConformita(codice)
);
CREATE TABLE UtenteAzione (
	utente varchar(30),
	azione bigint UNSIGNED,
	PRIMARY KEY (utente, azione),
	FOREIGN KEY (utente) REFERENCES Utenti(user) ON UPDATE CASCADE,
	FOREIGN KEY (azione) REFERENCES Azioni(codice)
);
-- POPOLAMENTO
-- Esterni
INSERT INTO Esterni
VALUES ('16220770438', 'Banco Chilada', '6510056446'),
	('16220770788', 'Cain College', '9159708833'),
	('16220771058', 'La Grande Banter', '1167804030'),
	('16569770438', 'Totem High School', '5060615374'),
	('16559370438', 'BBS High School', '3323216698'),
	('16189208828', 'Manas Hair Club', '6667060125'),
	('16425570438', 'CJs World of Beer', '9421180966'),
	(
		'96220120438',
		'The Club - Dilworth',
		'7089845945'
	),
	(
		'19980470438',
		'Palau Island Green',
		'3323216678'
	),
	('70088570438', 'Stuart Dutton', '9993216698'),
	('33370111438', 'Metal Fondi', '3321236698'),
	('19000008438', 'Stanley srl', '3943716698');
-- Reparti
INSERT INTO Reparti(nome, descrizione)
VALUES ('imballaggio', 'imballaggio della merce'),
	('lavorazioneLegno', 'lavorazione del legno'),
	('lavorazioneMetallo', 'lavorazione del metallo'),
	('assemblaggio', 'assemblaggio della merce'),
	('direzione', 'direzione azienda'),
	('qualita', 'reparto della qualita'),
	('verniciatura', 'verniciatura della merce');
-- Utenti
INSERT INTO Utenti
VALUES
	-- psw: user
	(
		'user',
		'$2a$12$Y4.a8QPRg0HA2/41QHFha.rowbus195fUPrbMaDlb9YGtAm.O4LnS',
		'UTENTE',
		true,
		'user@test.com',
		'nomeUser',
		'cognomeUser',
		'CFCFCFCFCFCFCFCF',
		'2000-01-01',
		1
	),
	-- psw: super
	(
		'super',
		'$2a$12$OoB70fsrJqTYhZXpaybBCOdYQ4MT7wdU.jbsSTGICtivy.8V8sCOG',
		'SUPERVISORE',
		true,
		'super@test.com',
		'nomeSuper',
		'cognomeSuper',
		'CCFFCCFFCCFFCCFF',
		'2000-01-01',
		2
	),
	-- psw: admin
	(
		'admin',
		'$2a$12$CxJlX2HnLJsMNQRxFfhRD.va5oi1W8AaoguUvXK1bSAl9N7v2xULe',
		'ADMIN',
		true,
		'admin@test.com',
		'nomeAdmin',
		'cognomeAdmin',
		'CCCCFFFFCCCCFFFF',
		'2000-01-01',
		3
	),

	-- psw: aaa
	(
		'alessandro1000',
		'$2a$12$VRvMpVMVZDnJDd4vM/ujlObiFj0YQWHS4xEyQXbCi/SA5ewllmMQu',
		'SUPERVISORE',
		true,
		'alessandro@banchi.com',
		'Alessandro',
		'Zuin',
		'ZMJGLV40L15L013E',
		'1985-12-01',
		5
	),
	-- psw: marcoUte
	(
		'marco1001',
		'$2a$12$Q57OcKVpUUkUJk/V2/NbSuZeQqCuVFYNDJMWV5zc6tzxCQsEqpMzK',
		'UTENTE',
		true,
		'marco@banchi.com',
		'Marco',
		'Bruno',
		'BKJVSV80S19M058T',
		'1989-01-30',
		1
	),
	-- psw: davideSup
	(
		'davide1002',
		'$2a$12$knEslrMRVKQjdeDjlIScJeft0gCN0DZ7XdoNJjObWr4hOSeUXWoAi',
		'SUPERVISORE',
		true,
		'davide@banchi.com',
		'Davide',
		'Salmaso',
		'LLNKRC84S59A952R',
		'2000-07-09',
		1
	),
	-- psw: annaUte
	(
		'anna1003',
		'$2a$12$g6L4hTE61SQKqJ0xu5dU/ehD/r9L08rrG.y25xkiYPXpAvQyFUGsW',
		'UTENTE',
		true,
		'anna@banchi.com',
		'Anna',
		'Canton',
		'LDGCHR97T70E241R',
		'1968-10-09',
		4
	),
	-- psw: andreaSup
	(
		'andrea1004',
		'$2a$12$FwbNKgjY0GwD9Nb9SJxG.OIP4AW/ggI8YV.aLNoDBN.9yQ2AgPFE.',
		'SUPERVISORE',
		true,
		'andrea@banchi.com',
		'Andrea',
		'Dalle Fratte',
		'LFCZXM61A41C951V',
		'2001-07-04',
		2
	),
	-- psw: ireneSup
	(
		'irene1005',
		'$2a$12$ph8d532OmVvrwLiUd0dpJuieDiKVcoEVqq2QHl4qdXLhJOBvbMnyy',
		'SUPERVISORE',
		true,
		'irene@banchi.com',
		'Irene',
		'Bellotto',
		'JQBTBV99H03H420U',
		'1999-09-05',
		3
	),
	-- psw: valentinaUte
	(
		'valentina1006',
		'$2a$12$wKEl.oyBYmKyhg9ztV0BSe3E8BN/gpLluTbNoIkPbplW/exyot5R.',
		'UTENTE',
		true,
		'valentina@banchi.com',
		'Valentina',
		'Salvato',
		'NFBDGG79E66G184Y',
		'1999-05-15',
		7
	),
	-- psw: federicoSup
	(
		'federico1007',
		'$2a$12$ccfJPaf6CNpG49yN051ojerj7sI3riDRhvFPTXDG3KkSXX1UNPQL6',
		'SUPERVISORE',
		true,
		'federico@banchi.com',
		'Federico',
		'Cracco',
		'LNGGKH50L09A357K',
		'1989-03-31',
		4
	),
	-- psw: silviaUte
	(
		'silvia1008',
		'$2a$12$QuWMSD1xyGIYL82bSt41BOrLH19QDBGd5ybmuHNScugzIYE0yU8G.',
		'UTENTE',
		true,
		'silvia@banchi.com',
		'Silvia',
		'Lambri',
		'MKVYTU29L64C841Y',
		'1995-10-01',
		2
	),
	-- psw: walidUte
	(
		'walid1009',
		'$2a$12$DIH8F7zQKwYCIDEWrjDrhebpGCOemzlifIay45IWKLqypa6Yfp8ky',
		'UTENTE',
		true,
		'walid@banchi.com',
		'Walid',
		'Moda',
		'PHVWBR65R17D609O',
		'2002-11-13',
		3
	),
	-- psw: danyloSup
	(
		'danylo1010',
		'$2a$12$Py4PUnENuNPwXX5.3ynusOi8bEzKSbA2Lrfhzq1mnylIJ98iTQGS2',
		'SUPERVISORE',
		true,
		'danylo@banchi.com',
		'Danylo',
		'Borysov',
		'TKNNPT73S19L042Y',
		'1968-12-19',
		6
	),
	-- psw: cristianUte
	(
		'cristian1011',
		'$2a$12$v4xhryMZcqJxBGzrFcdCI.vUMxw6stzcZOs/a1gGkrzM1pVkG3DEq',
		'UTENTE',
		true,
		'cristian@banchi.com',
		'Cristian',
		'Francesconi',
		'ROIJZG58C15H9610',
		'1983-11-08',
		5
	),
	-- psw: andreaSup2
	(
		'andrea1012',
		'$2a$12$ROnmSubsqKkW9ahHgNMg6.jFt9wka4wdbUs8oHPeQhw..5Ett3B8a',
		'SUPERVISORE',
		true,
		'andrea2@banchi.com',
		'Andrea',
		'Busolin',
		'ANBJZG98C78H3610',
		'1992-06-19',
		7
	),
	-- psw: massimoUte
	(
		'massimo1013',
		'$2a$12$5EIGjTD/84PhfrI0QUTQg.qpnAi/k2S9apw0eEFYHxYL23tOJMepy',
		'UTENTE',
		true,
		'massimo@banchi.com',
		'Massimo',
		'Pericolo',
		'MSMPRL85C78H2310',
		'1989-05-17',
		7
	),
	-- psw: francescoAd
	(
		'francesco1014',
		'$2a$12$a9ghCYUVxsjU5z422n7piurz6cKjRi2F/.aWq7PVQHW.3rh0y77Da',
		'ADMIN',
		true,
		'francesco@banchi.com',
		'Francesco',
		'Totti',
		'GFDNVS81S02F117Y',
		'1987-12-31',
		5
	),
	-- psw: leonardoUte
	(
		'leonardo1015',
		'$2a$12$yUq1FuwKPVuFzfEAPjYYZuOHC9X/HFWMXx/SAz4dvDyxSfxtN.TqG',
		'UTENTE',
		true,
		'leonardo@banchi.com',
		'Leonardo',
		'Tessari',
		'QDCHZR71M31B511L',
		'1999-10-18',
		2
	),
	-- psw: giovanniUte
	(
		'giovanni1016',
		'$2a$12$Q1E6YJbJHxZ8VxPUWi5LEegzfsF7I4Mn6jWMno.BKfuePolmZZqpW',
		'UTENTE',
		true,
		'giovanni@banchi.com',
		'Giovanni',
		'Ferrarese',
		'TPVMVF39L65L207I',
		'1991-03-27',
		3
	),
	-- psw: riccardoUte
	(
		'riccardo1017',
		'$2a$12$31DtCQIDTuxmKloTJYkwUu.wJTRxM7OoWDtM0XY2FudweVL3b6bhy',
		'UTENTE',
		true,
		'riccardo@banchi.com',
		'Riccardo',
		'Rocco',
		'TTTRBK55M05A782X',
		'1998-09-27',
		4
	),
	-- psw: mattiaUte
	(
		'mattia1018',
		'$2a$12$zCSZOKooyGLT3t5b5yvDn.IA/2as3bWZjZy.CP/7lZL.SoV2ot8.m',
		'UTENTE',
		true,
		'mattia@banchi.com',
		'Mattia',
		'Fagan',
		'BFMBYL64P27I285E',
		'1992-11-24',
		1
	);
-- INSERT Prodotti
INSERT INTO Prodotti(nome, descrizione)
VALUES ('legno01', 'quercia'),
	('legno02', 'noce'),
	(
		'ferramenta',
		'viti, bulloni, dadi per il montaggio'
	),
	(
		'struttura',
		'struttura in ferro per banchi/ tavoli'
	),
	('vernice01', 'vernice per il legno'),
	('vernice02', 'vernice per il metallo'),
	('banco01', 'banco in quercia'),
	('banco02', 'banco in noce'),
	('tavolo01', 'tavolo da cucina'),
	('tavolo02', 'tavolino per soggiorno'),
	(
		'scrivania01',
		'scrivania per ufficio, materiale quercia'
	);
-- Lotti
INSERT INTO Lotti(prodotto, quantita, prezzo, fornitore)
VALUES (1, 50, 96.5, '19980470438'),
	(1, 50, 96.5, '19980470438'),
	(1, 50, 96.5, '19980470438'),
	(1, 50, 96.5, '19980470438'),
	(2, 50, 90.5, '19980470438'),
	(2, 50, 90.5, '19980470438'),
	(2, 50, 90.5, '19980470438'),
	(3, 300, 120, '70088570438'),
	(4, 30, 73, '33370111438'),
	(4, 30, 73, '33370111438'),
	(4, 30, 73, '33370111438'),
	(4, 30, 73, '33370111438'),
	(5, 400, 150, '19000008438'),
	(5, 400, 150, '19000008438'),
	(5, 400, 150, '19000008438'),
	(6, 400, 180, '19000008438'),
	(6, 400, 180, '19000008438'),
	(6, 400, 180, '19000008438');
INSERT INTO Lotti(prodotto, quantita, prezzo, produttore)
VALUES (7, 30, 90.7, 1),
	(7, 30, 90.7, 1),
	(7, 30, 90.7, 1),
	(8, 30, 90.7, 4),
	(8, 30, 90.7, 4),
	(9, 30, 90.7, 4),
	(9, 30, 90.7, 4),
	(10, 30, 90.7, 1),
	(11, 30, 90.7, 1),
	(11, 30, 90.7, 1),
	(9, 30, 90.7, 4),
	(10, 30, 90.7, 2),
	(11, 30, 90.7, 1),
	(8, 30, 90.7, 4),
	(10, 30, 90.7, 1);
-- NonConformita
INSERT INTO NonConformita(
		descrizione,
		stato,
		dataSegnalazione,
		dataFineAnalisi,
		risultatoAnalisi,
		lotto,
		reparto
	)
VALUES (
		'vernice01 troppo densa',
		'CHIUSA',
		'2020-09-12',
		'2020-09-12',
		'Costo rilevato: 90',
		20,
		7
	),
	(
		'legno01 marcio',
		'CHIUSA',
		'2021-01-15',
		'2021-01-16',
		'Costo per il ricambio: 365',
		24,
		2
	),
	(
		'viti e bulloni non filettati',
		'CHIUSA',
		'2021-03-30',
		'2021-03-30',
		'Costo rilevato: 40',
		19,
		4
	),
	(
		'tubi in ferro rovinati',
		'CHIUSA',
		'2021-05-21',
		'2021-05-21',
		'Necessità di cambiare locazione deposito tubi di ferro, costo rilevato: 250',
		30,
		3
	),
	(
		'nc1',
		'CHIUSA',
		'2021-08-07',
		'2021-09-16',
		'Costo per il ricambio: 95',
		29,
		3
	),
	(
		'nc2',
		'CHIUSA',
		'2021-01-12',
		'2021-02-19',
		'Costo rilevato: 125',
		23,
		3
	),
	(
		'nc3',
		'CHIUSA','2021-09-09',
		'2021-10-23',
		'Costo rilevato: 75',
		22,
		3
	),
	(
		'nc3',
		'CHIUSA',
		'2021-09-03',
		'2021-10-28',
		'Costo per il ricambio: 130',
		28,
		3
	),
	(
		'nc4',
		'CHIUSA',
		'2021-07-01',
		'2021-08-11',
		'Costo rilevato: 220',
		31,
		3
	),
	(
		'nc5',
		'CHIUSA',
		'2021-04-05',
		'2021-05-28',
		'Costo per il ricambio: 170',
		32,
		3
	),
	(
		'nc6',
		'CHIUSA',
		'2021-04-24',
		'2021-05-14',
		'Costo rilevato: 115',
		22,
		6
	),
    (
		'nc7',
		'CHIUSA',
		'2021-03-02',
		'2021-05-14',
		'Costo rilevato: 68',
		19,
		5
	);
INSERT INTO NonConformita(
		descrizione,
		stato,
		dataSegnalazione,
		dataFineAnalisi,
		risultatoAnalisi,
		lotto,
		utente
	)
VALUES (
		'gambe dx banco01 più corte di 1 cm rispetto a quelle di sx',
		'CHIUSA',
		'2020-09-19',
		'2020-09-19',
		'Problema col ritaglio gambe, costo: 50',
		21,
		'federico1007'
	),
	(
		'legno non verniciato correttamente del banco02',
		'CHIUSA',
		'2022-01-10',
		'2022-01-11',
		'Componente colore troppo secco, costo: 50',
		25,
		'andrea1012'
	),
	(
		'n8',
		'CHIUSA',
		'2021-02-19',
		'2021-03-06',
		'Problema col la superficie del piano, costo: 80',
		24,
		'mattia1018'
	),
	(
		'n9',
		'CHIUSA',
		'2022-06-10',
		'2022-07-11',
		'Legno rovinato, costo: 80',
		25,
		'andrea1012'
	),
	(
		'n10',
		'CHIUSA',
		'2021-09-14',
		'2021-10-03',
		'Costo rilevato: 85',
		23,
		'massimo1013'
	),
	(
		'n11',
		'CHIUSA',
		'2022-05-13',
		'2022-06-24',
		'Colore errato, costo riverniciatura: 100',
		21,
		'riccardo1017'
	),
	(
		'n12',
		'CHIUSA',
		'2021-04-11',
		'2021-05-24',
		'Componente colore errato, costo: 90',
		22,
		'walid1009'
	),
	(
		'n13',
		'CHIUSA',
		'2020-09-13',
		'2020-10-28',
		'Costo rilevato: 180',
		25,
		'valentina1006'
	);

INSERT INTO NonConformita(
		descrizione,
		stato,
		dataSegnalazione,
		dataFineAnalisi,
		risultatoAnalisi,
		lotto,
		cliente
	)
VALUES (
		'scrivania01 consegnata con superficie rovinata',
		'CHIUSA',
		'2020-10-01',
		'2020-10-01',
		'costo: 400',
		33,
		'16559370438'
	),
	(
		'tavolo01 consegnato con gambe storte',
		'CHIUSA',
		'2021-01-25',
		'2021-01-28',
		'Costo: 300',
		27,
		'16189208828'
	),
	(
		'nc14',
		'CHIUSA',
		'2021-04-01',
		'2021-05-01',
		'costo: 320',
		33,
		'19000008438'
	),
	(
		'nc15',
		'CHIUSA',
		'2022-03-15',
		'2022-02-10',
		'Costo: 195',
		27,
		'70088570438'
	);

INSERT INTO NonConformita(descrizione, stato, dataSegnalazione, lotto, cliente)
VALUES (
		'tavolo02 arrivato graffiato',
		'APERTA',
		'2021-12-29',
		31,
		'16220770788'
	), (
		'nc16',
		'APERTA',
		'2022-05-14',
		26,
		'16425570438'
	);

INSERT INTO NonConformita(descrizione, stato, dataSegnalazione, lotto, utente)
VALUES (
		'usate viti troppo corte per la scrivania01',
		'APERTA',
		'2022-01-15',
		32,
		'cristian1011'
	), (
		'nc17',
		'APERTA',
		'2021-03-07',
		25,
		'silvia1008'
	), (
		'nc18',
		'APERTA',
		'2022-01-17',
		27,
		'davide1002'
	), (
		'nc19',
		'APERTA',
		'2021-10-10',
		28,
		'francesco1014'
	);

-- AzioniCorrettive
INSERT INTO Azioni(nc,dataInizio,dataScadenza,descrizione,risultato,tipo)VALUES
	(1,'2020-09-19','2020-09-27','aggiunto diluente per rendere meno densa la vernice01','vernice01 più liquida','CORRETTIVA'),
	(3,'2021-01-17','2021-01-20','fatto reclamo a PIVA:19980470438','reso e cambio della merce','CORRETTIVA'),
	(4,'2021-03-30','2021-04-05','fatto reclamo a PIVA:70088570438','reso e cambio della merce','CORRETTIVA'),
	(2,'2021-05-21','2021-05-28','fatto reclamo a PIVA:33370111438','reso e cambio della merce','CORRETTIVA'),
	(20,'2020-10-03','2020-10-06','ritirato lotto n°33 non conforme','fatto reso al cliente PIVA:16559370438','CORRETTIVA'),
	(21,'2021-01-30','2021-02-03','ritirato lotto n°27 non conforme','cambio della merce al cliente PIVA:16189208828','CORRETTIVA'),
    (24,'2021-01-30','2021-01-03','descrizione','risulatato','CORRETTIVA'),
	(26,'2021-02-27','2021-02-04','descrizione','risulatato','CORRETTIVA'),
	(15,'2021-03-30','2021-03-03','descrizione','risulatato','CORRETTIVA'),
	(22,'2021-04-30','2021-04-03','descrizione','risulatato','CORRETTIVA'),
	(25,'2021-05-30','2021-05-03','descrizione','risulatato','CORRETTIVA'),
	(10,'2021-06-30','2021-06-03','descrizione','risulatato','CORRETTIVA'),
	(14,'2021-07-30','2021-07-03','descrizione','risulatato','CORRETTIVA'),
	(11,'2021-07-30','2021-07-04','descrizione','risulatato','CORRETTIVA'),
	(12,'2021-07-30','2021-07-05','descrizione','risulatato','CORRETTIVA'),
	(13,'2021-07-30','2021-07-06','descrizione','risulatato','CORRETTIVA'),
	(16,'2021-07-30','2021-07-07','descrizione','risulatato','CORRETTIVA'),
	(17,'2021-07-30','2021-07-08','descrizione','risulatato','CORRETTIVA'),
	(28,'2021-07-30','2021-07-08','descrizione','risulatato','CORRETTIVA'),
	(29,'2021-07-30','2021-07-08','descrizione','risulatato','CORRETTIVA'),
	(27,'2021-10-30','2021-11-08','descrizione','risulatato','CORRETTIVA');
INSERT INTO Azioni(nc, dataInizio, dataScadenza, descrizione, tipo)VALUES 
    (5,'2022-08-10','2022-08-11','descrizione','VERIFICA'),
	(6,'2022-09-10','2022-09-11','descrizione','VERIFICA'),
	(7,'2022-10-10','2022-10-11','descrizione','VERIFICA'),
	(8,'2022-11-10','2022-11-11','descrizione','VERIFICA'),
	(9,'2022-12-10','2022-12-11','descrizione','VERIFICA'),
	(10,'2022-01-12','2022-01-12','descrizione','VERIFICA'),
	(18,'2022-01-12','2022-01-13','descrizione','VERIFICA'),
	(19,'2022-01-12','2022-01-14','descrizione','VERIFICA'),
	(20,'2022-01-12','2022-01-15','descrizione','VERIFICA'),
	(21,'2022-01-12','2022-01-16','descrizione','VERIFICA'),
	(23,'2022-01-12','2022-01-17','descrizione','VERIFICA');
INSERT INTO Azioni(dataInizio, dataScadenza, descrizione, tipo)VALUES 
    ('2021-09-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-01-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-02-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-03-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-04-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-05-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-06-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-07-20','2022-04-15','descriozne','PREVENTIVA'),	
	('2021-08-20','2022-04-15','descriozne','PREVENTIVA');


-- UtenteAzione
INSERT INTO UtenteAzione
VALUES 
	('marco1001', 1),
    ('user', 2),
    ('andrea1004', 3),
    ('anna1003', 4),
    ('riccardo1017', 5),
    ('mattia1018', 6),
    ('davide1002', 7),
    ('marco1001', 8),
	('riccardo1017', 9),
	('user', 10),
    ('mattia1018', 11),
	('federico1007', 12),
	('riccardo1017', 13),
	('anna1003', 14),
	('davide1002', 15),
	('marco1001', 16),
	('riccardo1017', 17),
	('anna1003', 18),
	('federico1007', 19),
	('marco1001', 20),
	('anna1003', 21),
	('federico1007', 22),
	('riccardo1017', 23),
	('riccardo1017', 24),	
	('marco1001', 25),
	('user', 26),
	('anna1003', 27),
	('davide1002', 28),
	('riccardo1017',29),
	('federico1007',30);
