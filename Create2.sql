USE CoffeeShopDB;
DROP TABLE IF EXISTS Tsalin_Burtgel;
DROP TABLE IF EXISTS Zarlaga;
DROP TABLE IF EXISTS Orlogo;
DROP TABLE IF EXISTS Sanhuu_Medeelel;
DROP TABLE IF EXISTS BaraaZahialgiin_Burtgel;
DROP TABLE IF EXISTS Baraa_Zahialga;
DROP TABLE IF EXISTS Ajiltan_Burtgel;
DROP TABLE IF EXISTS ABurtgel;
DROP TABLE IF EXISTS Zahialgiin_burtgel;
DROP TABLE IF EXISTS Zahialga;
DROP TABLE IF EXISTS Ajiltan;
DROP TABLE IF EXISTS Baraa;
DROP TABLE IF EXISTS Hudaldagch;
DROP TABLE IF EXISTS Salbar;

CREATE TABLE Salbar (
	salbar_code char(3) primary key,
	salbar_ner char(6),
	salbar_hayg varchar(100)
)
CREATE TABLE Hudaldagch (
	hudaldagch_code char(5) primary key ,
	hudaldagch_ner varchar(50)
)
CREATE TABLE Baraa (
	baraa_code varchar(4) primary key ,
	baraa_ner varchar(50),
	baraa_une decimal
)

CREATE TABLE Ajiltan (
	ajiltan_code char(5) primary key,
	ajiltan_ovog char(100),
	register_dugaar char(11),
	alban_tushaal varchar(50),
	ajild_orsonOgnoo char(10),
	undsen_tsalin decimal
)	

CREATE TABLE Zahialga (
	zahialga_dugaar char(4) primary key,
	salbar_code char(3) foreign key references Salbar(salbar_code),
	ajiltan_code char(5) foreign key references Ajiltan(ajiltan_code),
	ognoo char(10)
)

CREATE TABLE Zahialgiin_burtgel (
	zahialga_dugaar char(4) foreign key references Zahialga(zahialga_dugaar),
	baraa_code varchar(4) foreign key references Baraa(baraa_code),
	avsan_too decimal
)	

CREATE TABLE ABurtgel (
	burtgel_code char(12) primary key,
	salbar_code char(3),
	ognoo char(10)
)

CREATE TABLE Ajiltan_Burtgel (
	burtgel_code char(12) foreign key references ABurtgel(burtgel_code),
	ajiltan_code char(5) foreign key references Ajiltan(ajiltan_code),
	ajillasan_tsag decimal,
	ajillah_huvaari varchar(20)
)

CREATE TABLE Baraa_Zahialga (
	baraa_zahialgaDugaar char(11) primary key,
	salbar_code char(3) foreign key references Salbar(salbar_code),
	ognoo char(10)
)

CREATE TABLE BaraaZahialgiin_Burtgel (
	baraa_zahialgaDugaar char(11) foreign key references Baraa_Zahialga(baraa_zahialgaDugaar),
	baraa_code varchar(4) foreign key references Baraa(baraa_code),
	avsan_too decimal
)

CREATE TABLE Sanhuu_Medeelel (
	sanhuu_dugaar varchar(20) primary key,
	salbar_code char(3) foreign key references Salbar(salbar_code),
	ognoo char(10)
)

CREATE TABLE Orlogo (
	sanhuu_dugaar varchar(20) foreign key references Sanhuu_Medeelel(sanhuu_dugaar),
	orlogo_ner varchar (100),
	orlogo_dun decimal
)

CREATE TABLE Zarlaga (
	sanhuu_dugaar varchar(20) foreign key references Sanhuu_Medeelel(sanhuu_dugaar),
	zarlaga_ner varchar (100),
	zarlaga_dun decimal
)

CREATE TABLE Tsalin_Burtgel (
	tsalin_medeelelDugaar char(12) primary key,
	salbar_code char(3) foreign key references Salbar(salbar_code),
	ognoo char(10)
)

INSERT INTO Salbar values ('001', 'NAGA 1', 'BZD 9-r horoo')
INSERT INTO Salbar values ('002', 'NAGA 2', 'BZD 9-r horoo')

INSERT INTO Hudaldagch values ('V2501', 'Anujin')
INSERT INTO Hudaldagch values ('V2502', 'Gerel')
INSERT INTO Hudaldagch values ('V2503', 'Namuunaa')
INSERT INTO Hudaldagch values ('V2504', 'Anunbayr')
INSERT INTO Hudaldagch values ('V2505', 'Hulan')
INSERT INTO Hudaldagch values ('V2506', 'Tumur')
INSERT INTO Hudaldagch values ('T2507', 'Bat')
INSERT INTO Hudaldagch values ('T2508', 'Anu')
INSERT INTO Hudaldagch values ('T2509', 'Manlai')
INSERT INTO Hudaldagch values ('T2510', 'Irmuun')
INSERT INTO Hudaldagch values ('T2511', 'Aminaa')
INSERT INTO Hudaldagch values ('T2512', 'Huslen')
INSERT INTO Hudaldagch values ('T2513', 'Chinguun')
INSERT INTO Hudaldagch values ('T2514', 'Goomaral')


INSERT INTO Baraa values ('C001', 'Mocha', 8000)
INSERT INTO Baraa values ('C002', 'Espresso', 11000)
INSERT INTO Baraa values ('C003', 'Americano', 7000)
INSERT INTO Baraa values ('C004', 'Latte', 9000)
INSERT INTO Baraa values ('C005', 'Cortado', 10000)
INSERT INTO Baraa values ('C006', 'Macchiato', 9000)
INSERT INTO Baraa values ('T001', 'Green tea', 6000)
INSERT INTO Baraa values ('T002', 'Fruit tea', 8000)
INSERT INTO Baraa values ('T003', 'Jasmine tea', 8000)
INSERT INTO Baraa values ('T004', 'White tea', 5000)
INSERT INTO Baraa values ('T005', 'Black tea', 5000)
INSERT INTO Baraa values ('W001', 'Water', 2000)
INSERT INTO Baraa values ('S001', 'Choco cake', 11000)
INSERT INTO Baraa values ('S002', 'Strawberry cake', 10000)
INSERT INTO Baraa values ('R001', 'Sugar', 100)
INSERT INTO Baraa values ('O001', 'Bowl', 7000)
INSERT INTO Baraa values ('S003', 'Peach cake', 10000)
INSERT INTO Baraa values ('S004', 'Coconut cake', 12000)
INSERT INTO Baraa values ('R002', 'Coffee seed', 9000)
INSERT INTO Baraa values ('H001', 'Cup', 8000)
INSERT INTO Baraa values ('H002', 'Fork', 3000)
INSERT INTO Baraa values ('H003', 'Spoon', 4000)

INSERT INTO Ajiltan values ('V2501', 'Uuganbayr', 'UB01111111', 'Undsen ajiltan', '2025-10-10', '2000000')
INSERT INTO Ajiltan values ('V2502', 'Altangerel', 'UB01111112', 'Undsen ajiltan', '2025-10-11', '2000000')
INSERT INTO Ajiltan values ('V2503', 'Batbold', 'UB01111113', 'Undsen ajiltan', '2025-10-13', '2000000')
INSERT INTO Ajiltan values ('V2504', 'Enhsaihan', 'UB01111114', 'Undsen ajiltan', '2025-10-17', '2000000')
INSERT INTO Ajiltan values ('V2505', 'Bataa', 'UB01111115', 'Undsen ajiltan', '2025-10-18', '2000000')
INSERT INTO Ajiltan values ('V2506', 'Hanmongol', 'UB01111116', 'Undsen ajiltan', '2025-11-12', '2000000')
INSERT INTO Ajiltan values ('T2507', 'Ulmaa', 'UB01111117', 'Tsagiin ajiltan', '2025-11-20', '1500000')
INSERT INTO Ajiltan values ('T2508', 'Dulguun', 'UB01111118', 'Tsagiin ajiltan', '2025-11-30', '1500000')
INSERT INTO Ajiltan values ('T2509', 'Saihnaa', 'UB01111119', 'Tsagiin ajiltan', '2025-12-01', '1500000')
INSERT INTO Ajiltan values ('T2510', 'Mendee', 'UB01111120', 'Tsagiin ajiltan', '2025-12-01', '1500000')
INSERT INTO Ajiltan values ('T2511', 'Dorj', 'UB01111121', 'Tsagiin ajiltan', '2025-12-03', '1500000')
INSERT INTO Ajiltan values ('T2512', 'Selenge', 'UB01111122', 'Tsagiin ajiltan', '2025-12-03', '1500000')
INSERT INTO Ajiltan values ('T2513', 'Uhnaa', 'UB01111123', 'Tsagiin ajiltan', '2025-12-03', '1500000')
INSERT INTO Ajiltan values ('T2514', 'Bold', 'UB01111124', 'Tsagiin ajiltan', '2025-12-04', '1500000')

INSERT INTO Zahialga values ('N101','001','V2501','2025-12-12')
INSERT INTO Zahialga values ('N102','001','V2501','2025-12-12')
INSERT INTO Zahialga values ('N103','001','V2502','2025-12-12')
INSERT INTO Zahialga values ('N201','002','V2504','2025-12-12')
INSERT INTO Zahialga values ('N202','002','V2504','2025-12-12')
INSERT INTO Zahialga values ('N106','001','V2502','2025-12-13')
INSERT INTO Zahialga values ('N203','002','T2512','2025-12-12')
INSERT INTO Zahialga values ('N107','001','V2502','2025-12-13')
INSERT INTO Zahialga values ('N108','001','V2501','2025-12-14')
INSERT INTO Zahialga values ('N204','002','V2504','2025-12-12')
INSERT INTO Zahialga values ('N205','002','T2512','2025-12-12')
INSERT INTO Zahialga values ('N206','002','T2512','2025-12-13')
INSERT INTO Zahialga values ('N105','001','V2502','2025-12-14')
INSERT INTO Zahialga values ('N207','002','V2504','2025-12-13')
INSERT INTO Zahialga values ('N110','001','V2501','2025-12-14')
INSERT INTO Zahialga values ('N111','001','V2501','2025-12-15')
INSERT INTO Zahialga values ('N112','001','V2501','2025-12-15')
INSERT INTO Zahialga values ('N113','001','V2502','2025-12-15')
INSERT INTO Zahialga values ('N114','001','T2509','2025-12-12')
INSERT INTO Zahialga values ('N208','002','T2512','2025-12-13')
INSERT INTO Zahialga values ('N209','001','T2509','2025-12-12')
INSERT INTO Zahialga values ('N115','001','T2509','2025-12-12')
INSERT INTO Zahialga values ('N210','001','T2509','2025-12-12')
INSERT INTO Zahialga values ('N211','002','T2512','2025-12-13')

INSERT INTO Zahialgiin_burtgel values ('N101', 'S001', 2)
INSERT INTO Zahialgiin_burtgel values ('N102', 'C006', 1)
INSERT INTO Zahialgiin_burtgel values ('N103', 'T001', 3)
INSERT INTO Zahialgiin_burtgel values ('N201', 'S004', 2)
INSERT INTO Zahialgiin_burtgel values ('N102', 'C001', 4)
INSERT INTO Zahialgiin_burtgel values ('N106', 'T003', 3)
INSERT INTO Zahialgiin_burtgel values ('N203', 'S002', 2)
INSERT INTO Zahialgiin_burtgel values ('N107', 'H003', 1)
INSERT INTO Zahialgiin_burtgel values ('N101', 'W001', 1)
INSERT INTO Zahialgiin_burtgel values ('N204', 'S002', 2)
INSERT INTO Zahialgiin_burtgel values ('N205', 'T004', 4)
INSERT INTO Zahialgiin_burtgel values ('N201', 'C002', 4)
INSERT INTO Zahialgiin_burtgel values ('N102', 'S004', 3)
INSERT INTO Zahialgiin_burtgel values ('N202', 'T003', 1)
INSERT INTO Zahialgiin_burtgel values ('N103', 'C001', 2)
INSERT INTO Zahialgiin_burtgel values ('N101', 'H002', 4)
INSERT INTO Zahialgiin_burtgel values ('N102', 'T001', 2)
INSERT INTO Zahialgiin_burtgel values ('N103', 'C004', 2)
INSERT INTO Zahialgiin_burtgel values ('N106', 'W001', 1)
INSERT INTO Zahialgiin_burtgel values ('N107', 'C006', 3)
INSERT INTO Zahialgiin_burtgel values ('N108', 'S001', 2)

INSERT INTO ABurtgel values ('A20251010001', '001', '2025-10-10')
INSERT INTO ABurtgel values ('A20251011002', '002', '2025-10-11')
INSERT INTO ABurtgel values ('A20251013003', '002', '2025-10-13')
INSERT INTO ABurtgel values ('A20251017004', '002', '2025-10-17')
INSERT INTO ABurtgel values ('A20251018005', '002', '2025-10-18')
INSERT INTO ABurtgel values ('A20251112006', '001', '2025-11-12')
INSERT INTO ABurtgel values ('A20251120007', '002', '2025-11-20')
INSERT INTO ABurtgel values ('A20251130008', '002', '2025-11-30')
INSERT INTO ABurtgel values ('A20251201009', '001', '2025-12-01')
INSERT INTO ABurtgel values ('A20251201010', '002', '2025-12-01')
INSERT INTO ABurtgel values ('A20251203011', '002', '2025-12-03')
INSERT INTO ABurtgel values ('A20251203012', '001', '2025-12-03')
INSERT INTO ABurtgel values ('A20251203013', '001', '2025-12-03')
INSERT INTO ABurtgel values ('A20251204014', '002', '2025-12-04')

INSERT INTO Ajiltan_Burtgel values ('A20251010001', 'V2501', '40','Amarna')
INSERT INTO Ajiltan_Burtgel values ('A20251011002', 'V2502', '36','Udees hoish')
INSERT INTO Ajiltan_Burtgel values ('A20251013003', 'V2503', '45','Udees umnu')
INSERT INTO Ajiltan_Burtgel values ('A20251017004', 'V2504', '40','Udees umnu')
INSERT INTO Ajiltan_Burtgel values ('A20251018005', 'V2505', '38','Amarna')
INSERT INTO Ajiltan_Burtgel values ('A20251112006', 'V2506', '34','Udees hoish')
INSERT INTO Ajiltan_Burtgel values ('A20251120007', 'T2507', '50','Amarna')
INSERT INTO Ajiltan_Burtgel values ('A20251130008', 'T2508', '41','Udees umnu')
INSERT INTO Ajiltan_Burtgel values ('A20251201009', 'T2509', '38','Amarna')
INSERT INTO Ajiltan_Burtgel values ('A20251201010', 'T2510', '37','Udees umnu')
INSERT INTO Ajiltan_Burtgel values ('A20251203011', 'T2511', '34','Udees hoish')
INSERT INTO Ajiltan_Burtgel values ('A20251203012', 'T2512', '44','Udees umnu')
INSERT INTO Ajiltan_Burtgel values ('A20251203013', 'T2513', '40','Amarna')
INSERT INTO Ajiltan_Burtgel values ('A20251204014', 'T2514', '52','Amarna')

INSERT INTO Baraa_Zahialga values ('Z2025120201','001','2025-12-02')
INSERT INTO Baraa_Zahialga values ('Z2025120202','002','2025-12-02')
INSERT INTO Baraa_Zahialga values ('Z2025120203','001','2025-12-02')
INSERT INTO Baraa_Zahialga values ('Z2025120204','001','2025-12-02')
INSERT INTO Baraa_Zahialga values ('Z2025120205','002','2025-12-02')
INSERT INTO Baraa_Zahialga values ('Z2025120301','002','2025-12-03')
INSERT INTO Baraa_Zahialga values ('Z2025120307','002','2025-12-03')
INSERT INTO Baraa_Zahialga values ('Z2025120408','001','2025-12-04')
INSERT INTO Baraa_Zahialga values ('Z2025120409','001','2025-12-04')
INSERT INTO Baraa_Zahialga values ('Z2025120410','002','2025-12-04')
INSERT INTO Baraa_Zahialga values ('Z2025120511','001','2025-12-05')
INSERT INTO Baraa_Zahialga values ('Z2025120512','002','2025-12-05')
INSERT INTO Baraa_Zahialga values ('Z2025120513','001','2025-12-05')
INSERT INTO Baraa_Zahialga values ('Z2025120514','002','2025-12-05')
INSERT INTO Baraa_Zahialga values ('Z2025120515','001','2025-12-05')
INSERT INTO Baraa_Zahialga values ('Z2025120616','002','2025-12-06')
INSERT INTO Baraa_Zahialga values ('Z2025120717','001','2025-12-07')
INSERT INTO Baraa_Zahialga values ('Z2025120718','001','2025-12-07')
INSERT INTO Baraa_Zahialga values ('Z2025120819','002','2025-12-08')
INSERT INTO Baraa_Zahialga values ('Z2025120920','002','2025-12-09')
INSERT INTO Baraa_Zahialga values ('Z2025121021','001','2025-12-10')
INSERT INTO Baraa_Zahialga values ('Z2025121022','002','2025-12-10')
INSERT INTO Baraa_Zahialga values ('Z2025121123','001','2025-12-11')
INSERT INTO Baraa_Zahialga values ('Z2025121124','001','2025-12-11')


INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120201', 'R001', 60)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120202', 'H003', 50)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120203', 'H002', 45)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120204', 'R002', 60)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120205', 'W001', 80)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120301', 'H001', 100)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120307', 'H003', 90)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120408', 'H002', 90)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120409', 'W001', 100)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120410', 'H003', 85)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120511', 'R002', 95)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120512', 'H002', 100)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120513', 'R001', 85)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120514', 'R002', 90)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120515', 'H003', 90) 
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120616', 'W001', 100)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120717', 'R002', 85)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120718', 'H002', 90)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120819', 'W001', 100)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025120920', 'H002', 95)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025121021', 'H003', 85)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025121022', 'R002', 100)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025121123', 'H002', 100)
INSERT INTO BaraaZahialgiin_Burtgel values ('Z2025121124', 'W001', 100)

INSERT INTO Zarlaga values('S20251002001', 'Tognii mungu', '80000')
INSERT INTO Zarlaga values('S20251002002', 'Usnii mungu', '100000')
INSERT INTO Zarlaga values('S20251102001', 'Ersdeliin zardal ', '1000000')
INSERT INTO Zarlaga values('S20251102001', 'Turees', '1500000')
INSERT INTO Zarlaga values('S20251102001', 'Tseverlegeenii zardal', '300000')
INSERT INTO Zarlaga values('S20251102002', 'Tognii mungu', '80000')
INSERT INTO Zarlaga values('S20251102002', 'Usnii mungu', '100000')
INSERT INTO Zarlaga values('S20251102002', 'Turees', '1500000')
INSERT INTO Zarlaga values('S20251202001', 'Turees', '1500000')

INSERT INTO Tsalin_Burtgel values ('T20251010001', '001', '2025-11-02')
INSERT INTO Tsalin_Burtgel values ('T20251112006', '001', '2025-12-02')
INSERT INTO Tsalin_Burtgel values ('T20251201009', '001', '2025-12-02')
INSERT INTO Tsalin_Burtgel values ('T20251011002', '002', '2025-11-02')
INSERT INTO Tsalin_Burtgel values ('T20251013003', '002', '2025-12-02')
INSERT INTO Tsalin_Burtgel values ('T20251018005', '002', '2025-11-02')