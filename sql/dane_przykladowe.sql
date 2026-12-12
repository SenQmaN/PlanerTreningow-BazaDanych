-- konta testowe: anowak, pkowalski, mwisniewska, hasło: Trening123!
-- HasloHash: iteracje.sól.skrót, PBKDF2-SHA256, Base64

use PlanerTreningow;
go

set nocount on;

insert into Uzytkownicy (Login, HasloHash, Imie, Nazwisko, Email, DataUrodzenia, Plec, WzrostCm, DataRejestracji)
values
(N'anowak',      N'100000.yGGwH7TaCJ30mISpgp0n4Q==.ns2qIN9gV0bIhcGXiFJN7FuYLiA2BZVkAUew8ynDcPU=', N'Anna',   N'Nowak',       N'anna.nowak@example.com',      '1999-04-12', N'K', 168, '2026-10-01 18:20'),
(N'pkowalski',   N'100000.xhb+C1cT6zyanF+RDHL3fA==.3i7irpr54knnvVI37K2RYJpTH6gt54Du9z0Pbg7nEhE=', N'Piotr',  N'Kowalski',    N'piotr.kowalski@example.com',  '1996-09-30', N'M', 182, '2026-10-05 20:05'),
(N'mwisniewska', N'100000.PGmUhI+9AB+Ciznys68Jig==.YCTiPqWUUpEyefLPaXEsNxfN+Kfe7N8RQi/KJpw9Exw=', N'Maria',  N'Wiśniewska',  N'maria.wisniewska@example.com', '2002-01-22', N'K', 172, '2026-11-02 09:40');

insert into KategorieCwiczen (Nazwa, Opis)
values
(N'Klatka piersiowa', N'Ćwiczenia na mięśnie piersiowe'),
(N'Plecy',            N'Ćwiczenia na mięśnie grzbietu'),
(N'Nogi',             N'Ćwiczenia na mięśnie ud, pośladków i łydek'),
(N'Barki',            N'Ćwiczenia na mięśnie naramienne'),
(N'Ramiona',          N'Ćwiczenia na biceps i triceps'),
(N'Brzuch',           N'Ćwiczenia na mięśnie brzucha i korpusu'),
(N'Cardio',           N'Ćwiczenia wytrzymałościowe');

insert into Sprzet (Nazwa, Opis)
values
(N'Sztanga',             N'Gryf olimpijski z obciążeniem'),
(N'Hantle',              N'Para hantli o regulowanym ciężarze'),
(N'Ławka',               N'Ławka płaska lub skośna'),
(N'Drążek',              N'Drążek do podciągania'),
(N'Bieżnia',             N'Bieżnia elektryczna'),
(N'Rower stacjonarny',   N'Rower treningowy'),
(N'Wyciąg',              N'Wyciąg linowy górny i dolny'),
(N'Skakanka',            null);

insert into Cwiczenia (IdKategorii, Nazwa, Opis, TypCwiczenia, PoziomTrudnosci)
values
(1, N'Wyciskanie sztangi leżąc',  N'Wyciskanie sztangi na ławce płaskiej',           N'Siłowe', 3),
(1, N'Pompki',                    N'Pompki klasyczne na podłodze',                   N'Siłowe', 2),
(2, N'Podciąganie na drążku',     N'Podciąganie nachwytem',                          N'Siłowe', 4),
(2, N'Wiosłowanie sztangą',       N'Wiosłowanie w opadzie tułowia',                  N'Siłowe', 3),
(2, N'Ściąganie drążka wyciągu',  N'Ściąganie drążka wyciągu górnego do klatki',     N'Siłowe', 2),
(3, N'Przysiad ze sztangą',       N'Przysiad ze sztangą na plecach',                 N'Siłowe', 4),
(3, N'Martwy ciąg',               N'Martwy ciąg klasyczny',                          N'Siłowe', 5),
(3, N'Wykroki z hantlami',        N'Wykroki w miejscu z hantlami w dłoniach',        N'Siłowe', 2),
(4, N'Wyciskanie hantli nad głowę', N'Wyciskanie hantli siedząc',                    N'Siłowe', 3),
(5, N'Uginanie ramion z hantlami', N'Uginanie ramion stojąc',                        N'Siłowe', 1),
(6, N'Deska',                     N'Podpór przodem na przedramionach',               N'Siłowe', 2),
(7, N'Bieg na bieżni',            N'Bieg w stałym tempie',                           N'Cardio', 2),
(7, N'Jazda na rowerze stacjonarnym', N'Jazda w umiarkowanym tempie',                N'Cardio', 1),
(7, N'Skakanka',                  N'Skoki na skakance',                              N'Cardio', 2);

insert into CwiczeniaSprzet (IdCwiczenia, IdSprzetu)
values
(1, 1), (1, 3),
(3, 4),
(4, 1),
(5, 7),
(6, 1),
(7, 1),
(8, 2),
(9, 2), (9, 3),
(10, 2),
(12, 5),
(13, 6),
(14, 8);

insert into PlanyTreningowe (IdUzytkownika, Nazwa, Opis, DataUtworzenia, CzyAktywny)
values
(1, N'Full body dla początkujących', N'Trzy treningi całego ciała w tygodniu', '2026-10-02', 1),
(2, N'Push Pull Legs',               N'Podział na pchanie, ciągnięcie i nogi',  '2026-10-06', 1),
(2, N'Redukcja jesień',              N'Plan z większą ilością cardio',          '2026-09-01', 0),
(3, N'Kondycja',                     N'Cardio i ćwiczenia z masą ciała',        '2026-11-03', 1);

insert into PozycjePlanu (IdPlanu, IdCwiczenia, DzienTygodnia, Kolejnosc, LiczbaSerii, LiczbaPowtorzen, CzasMinuty)
values
(1, 6,  1, 1, 3, 10, null),
(1, 1,  1, 2, 3, 10, null),
(1, 5,  1, 3, 3, 12, null),
(1, 12, 3, 1, null, null, 20),
(1, 8,  3, 2, 3, 12, null),
(1, 11, 3, 3, 3, null, 1),
(1, 9,  5, 1, 3, 10, null),
(1, 10, 5, 2, 3, 12, null),
(2, 1,  1, 1, 4, 8,  null),
(2, 9,  1, 2, 3, 10, null),
(2, 3,  3, 1, 4, 6,  null),
(2, 4,  3, 2, 4, 8,  null),
(2, 6,  5, 1, 5, 5,  null),
(2, 7,  5, 2, 3, 5,  null),
(3, 12, 2, 1, null, null, 30),
(3, 13, 4, 1, null, null, 40),
(4, 14, 1, 1, null, null, 10),
(4, 2,  1, 2, 3, 15, null),
(4, 13, 4, 1, null, null, 30),
(4, 11, 4, 2, 3, null, 1);

insert into Treningi (IdUzytkownika, IdPlanu, DataTreningu, CzasTrwaniaMin, Samopoczucie, Notatki)
values
(1, 1,    '2026-11-30 17:30', 55, 4, N'Pierwszy trening po przerwie'),
(1, 1,    '2026-12-02 17:45', 45, 3, null),
(1, null, '2026-12-06 10:00', 30, 5, N'Spokojny bieg w weekend'),
(2, 2,    '2026-12-01 19:00', 70, 4, null),
(2, 2,    '2026-12-03 19:15', 65, 3, N'Słabszy dzień'),
(2, 2,    '2026-12-05 18:30', 80, 5, N'Rekord w przysiadzie'),
(3, 4,    '2026-12-07 08:00', 40, 4, null);

insert into WykonaneSerie (IdTreningu, IdCwiczenia, NumerSerii, LiczbaPowtorzen, CiezarKg, CzasSekundy)
values
(1, 6,  1, 10, 40.00, null),
(1, 6,  2, 10, 40.00, null),
(1, 6,  3, 8,  45.00, null),
(1, 1,  1, 10, 30.00, null),
(1, 1,  2, 10, 30.00, null),
(1, 1,  3, 9,  30.00, null),
(2, 12, 1, null, null, 1200),
(2, 8,  1, 12, 8.00, null),
(2, 8,  2, 12, 8.00, null),
(2, 11, 1, null, null, 45),
(3, 12, 1, null, null, 1800),
(4, 1,  1, 8,  80.00, null),
(4, 1,  2, 8,  80.00, null),
(4, 1,  3, 7,  82.50, null),
(4, 1,  4, 6,  82.50, null),
(4, 9,  1, 10, 20.00, null),
(4, 9,  2, 10, 20.00, null),
(5, 3,  1, 6,  0.00, null),
(5, 3,  2, 6,  0.00, null),
(5, 4,  1, 8,  60.00, null),
(5, 4,  2, 8,  60.00, null),
(6, 6,  1, 5,  100.00, null),
(6, 6,  2, 5,  105.00, null),
(6, 6,  3, 5,  110.00, null),
(6, 7,  1, 5,  120.00, null),
(7, 14, 1, null, null, 600),
(7, 2,  1, 15, null, null),
(7, 2,  2, 12, null, null);

insert into PomiaryCiala (IdUzytkownika, DataPomiaru, WagaKg, ObwodTaliiCm, ObwodKlatkiCm, ObwodRamieniaCm, ProcentTkankiTluszczowej)
values
(1, '2026-10-01', 64.50, 72.0, 90.0, 28.0, 26.5),
(1, '2026-11-01', 63.80, 71.0, 89.5, 28.0, 25.8),
(1, '2026-12-01', 63.10, 70.0, 89.0, 28.5, 25.0),
(2, '2026-10-05', 86.20, 88.0, 104.0, 37.0, 18.5),
(2, '2026-11-05', 85.40, 87.0, 105.0, 37.5, 17.9),
(2, '2026-12-05', 84.70, 86.0, 105.5, 38.0, 17.2),
(3, '2026-11-02', 70.00, 76.0, null, null, null);

insert into Cele (IdUzytkownika, IdCwiczenia, TypCelu, WartoscDocelowa, DataRozpoczecia, TerminRealizacji, Status)
values
(1, null, N'Waga ciała',  60.00,  '2026-10-01', '2027-03-01', N'W trakcie'),
(1, 6,    N'Ciężar',      50.00,  '2026-11-30', '2027-01-31', N'W trakcie'),
(2, 1,    N'Ciężar',      100.00, '2026-10-06', '2027-06-30', N'W trakcie'),
(2, 6,    N'Ciężar',      110.00, '2026-10-06', '2026-12-31', N'Osiągnięty'),
(2, 3,    N'Powtórzenia', 12.00,  '2026-09-01', '2026-11-30', N'Porzucony'),
(3, 12,   N'Czas',        30.00,  '2026-11-03', '2027-02-28', N'W trakcie');
go
