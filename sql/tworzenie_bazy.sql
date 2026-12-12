use master;
go

if db_id(N'PlanerTreningow') is not null
begin
    alter database PlanerTreningow set single_user with rollback immediate;
    drop database PlanerTreningow;
end
go

create database PlanerTreningow collate Polish_CI_AS;
go

use PlanerTreningow;
go

-- Konta użytkowników
create table Uzytkownicy
(
    IdUzytkownika   int identity(1,1) not null,
    Login           nvarchar(50)      not null,
    HasloHash       nvarchar(256)     not null,
    Imie            nvarchar(50)      not null,
    Nazwisko        nvarchar(80)      not null,
    Email           nvarchar(120)     not null,
    DataUrodzenia   date              null,
    Plec            nchar(1)          null,
    WzrostCm        smallint          null,
    DataRejestracji datetime          not null constraint DF_Uzytkownicy_DataRejestracji default getdate(),

    constraint PK_Uzytkownicy primary key (IdUzytkownika),
    constraint UQ_Uzytkownicy_Login unique (Login),
    constraint UQ_Uzytkownicy_Email unique (Email),
    constraint CK_Uzytkownicy_Login check (len(Login) >= 3),
    constraint CK_Uzytkownicy_Email check (Email like N'%_@_%._%'),
    constraint CK_Uzytkownicy_Plec check (Plec in (N'K', N'M')),
    constraint CK_Uzytkownicy_WzrostCm check (WzrostCm between 100 and 250),
    constraint CK_Uzytkownicy_DataUrodzenia check (DataUrodzenia > '1900-01-01')
);
go

-- Kategorie ćwiczeń
create table KategorieCwiczen
(
    IdKategorii int identity(1,1) not null,
    Nazwa       nvarchar(60)      not null,
    Opis        nvarchar(300)     null,

    constraint PK_KategorieCwiczen primary key (IdKategorii),
    constraint UQ_KategorieCwiczen_Nazwa unique (Nazwa)
);
go

-- Katalog ćwiczeń
create table Cwiczenia
(
    IdCwiczenia     int identity(1,1) not null,
    IdKategorii     int               not null,
    Nazwa           nvarchar(100)     not null,
    Opis            nvarchar(500)     null,
    TypCwiczenia    nvarchar(20)      not null,
    PoziomTrudnosci tinyint           not null constraint DF_Cwiczenia_PoziomTrudnosci default 1,

    constraint PK_Cwiczenia primary key (IdCwiczenia),
    constraint UQ_Cwiczenia_Nazwa unique (Nazwa),
    constraint FK_Cwiczenia_KategorieCwiczen foreign key (IdKategorii)
        references KategorieCwiczen (IdKategorii),
    constraint CK_Cwiczenia_TypCwiczenia check (TypCwiczenia in (N'Siłowe', N'Cardio')),
    constraint CK_Cwiczenia_PoziomTrudnosci check (PoziomTrudnosci between 1 and 5)
);
go

-- Sprzęt treningowy
create table Sprzet
(
    IdSprzetu int identity(1,1) not null,
    Nazwa     nvarchar(60)      not null,
    Opis      nvarchar(300)     null,

    constraint PK_Sprzet primary key (IdSprzetu),
    constraint UQ_Sprzet_Nazwa unique (Nazwa)
);
go

-- Ćwiczenia i sprzęt, M:N
create table CwiczeniaSprzet
(
    IdCwiczenia int not null,
    IdSprzetu   int not null,

    constraint PK_CwiczeniaSprzet primary key (IdCwiczenia, IdSprzetu),
    constraint FK_CwiczeniaSprzet_Cwiczenia foreign key (IdCwiczenia)
        references Cwiczenia (IdCwiczenia) on delete cascade,
    constraint FK_CwiczeniaSprzet_Sprzet foreign key (IdSprzetu)
        references Sprzet (IdSprzetu) on delete cascade
);
go

-- Plany treningowe
create table PlanyTreningowe
(
    IdPlanu        int identity(1,1) not null,
    IdUzytkownika  int               not null,
    Nazwa          nvarchar(100)     not null,
    Opis           nvarchar(500)     null,
    DataUtworzenia date              not null constraint DF_PlanyTreningowe_DataUtworzenia default cast(getdate() as date),
    CzyAktywny     bit               not null constraint DF_PlanyTreningowe_CzyAktywny default 0,

    constraint PK_PlanyTreningowe primary key (IdPlanu),
    constraint FK_PlanyTreningowe_Uzytkownicy foreign key (IdUzytkownika)
        references Uzytkownicy (IdUzytkownika),
    constraint UQ_PlanyTreningowe_Uzytkownik_Nazwa unique (IdUzytkownika, Nazwa)
);
go

-- Ćwiczenia w planie
create table PozycjePlanu
(
    IdPozycji       int identity(1,1) not null,
    IdPlanu         int               not null,
    IdCwiczenia     int               not null,
    DzienTygodnia   tinyint           not null,
    Kolejnosc       tinyint           not null,
    LiczbaSerii     tinyint           null,
    LiczbaPowtorzen smallint          null,
    CzasMinuty      smallint          null,

    constraint PK_PozycjePlanu primary key (IdPozycji),
    constraint FK_PozycjePlanu_PlanyTreningowe foreign key (IdPlanu)
        references PlanyTreningowe (IdPlanu) on delete cascade,
    constraint FK_PozycjePlanu_Cwiczenia foreign key (IdCwiczenia)
        references Cwiczenia (IdCwiczenia),
    constraint UQ_PozycjePlanu_Plan_Dzien_Kolejnosc unique (IdPlanu, DzienTygodnia, Kolejnosc),
    constraint CK_PozycjePlanu_DzienTygodnia check (DzienTygodnia between 1 and 7),
    constraint CK_PozycjePlanu_Kolejnosc check (Kolejnosc >= 1),
    constraint CK_PozycjePlanu_LiczbaSerii check (LiczbaSerii > 0),
    constraint CK_PozycjePlanu_LiczbaPowtorzen check (LiczbaPowtorzen > 0),
    constraint CK_PozycjePlanu_CzasMinuty check (CzasMinuty > 0),
    -- siłowe: serie i powtórzenia, cardio: czas
    constraint CK_PozycjePlanu_Parametry check
        ((LiczbaSerii is not null and LiczbaPowtorzen is not null) or CzasMinuty is not null)
);
go

-- Odbyte treningi
create table Treningi
(
    IdTreningu     int identity(1,1) not null,
    IdUzytkownika  int               not null,
    IdPlanu        int               null,
    DataTreningu   datetime          not null,
    CzasTrwaniaMin smallint          not null,
    Samopoczucie   tinyint           null,
    Notatki        nvarchar(500)     null,

    constraint PK_Treningi primary key (IdTreningu),
    constraint FK_Treningi_Uzytkownicy foreign key (IdUzytkownika)
        references Uzytkownicy (IdUzytkownika),
    -- po usunięciu planu trening zostaje jako wolny
    constraint FK_Treningi_PlanyTreningowe foreign key (IdPlanu)
        references PlanyTreningowe (IdPlanu) on delete set null,
    constraint CK_Treningi_CzasTrwaniaMin check (CzasTrwaniaMin between 1 and 600),
    constraint CK_Treningi_Samopoczucie check (Samopoczucie between 1 and 5)
);
go

-- Serie wykonane na treningu
create table WykonaneSerie
(
    IdSerii         int identity(1,1) not null,
    IdTreningu      int               not null,
    IdCwiczenia     int               not null,
    NumerSerii      tinyint           not null,
    LiczbaPowtorzen smallint          null,
    CiezarKg        decimal(6,2)      null,
    CzasSekundy     int               null,

    constraint PK_WykonaneSerie primary key (IdSerii),
    constraint FK_WykonaneSerie_Treningi foreign key (IdTreningu)
        references Treningi (IdTreningu) on delete cascade,
    constraint FK_WykonaneSerie_Cwiczenia foreign key (IdCwiczenia)
        references Cwiczenia (IdCwiczenia),
    constraint UQ_WykonaneSerie_Trening_Cwiczenie_Numer unique (IdTreningu, IdCwiczenia, NumerSerii),
    constraint CK_WykonaneSerie_NumerSerii check (NumerSerii >= 1),
    constraint CK_WykonaneSerie_LiczbaPowtorzen check (LiczbaPowtorzen > 0),
    constraint CK_WykonaneSerie_CiezarKg check (CiezarKg >= 0),
    constraint CK_WykonaneSerie_CzasSekundy check (CzasSekundy > 0),
    -- siłowe: powtórzenia, cardio: czas
    constraint CK_WykonaneSerie_Parametry check (LiczbaPowtorzen is not null or CzasSekundy is not null)
);
go

-- Pomiary ciała
create table PomiaryCiala
(
    IdPomiaru                int identity(1,1) not null,
    IdUzytkownika            int               not null,
    DataPomiaru              date              not null,
    WagaKg                   decimal(5,2)      not null,
    ObwodTaliiCm             decimal(5,1)      null,
    ObwodKlatkiCm            decimal(5,1)      null,
    ObwodRamieniaCm          decimal(5,1)      null,
    ProcentTkankiTluszczowej decimal(4,1)      null,

    constraint PK_PomiaryCiala primary key (IdPomiaru),
    constraint FK_PomiaryCiala_Uzytkownicy foreign key (IdUzytkownika)
        references Uzytkownicy (IdUzytkownika),
    constraint UQ_PomiaryCiala_Uzytkownik_Data unique (IdUzytkownika, DataPomiaru),
    constraint CK_PomiaryCiala_WagaKg check (WagaKg between 20 and 400),
    constraint CK_PomiaryCiala_ObwodTaliiCm check (ObwodTaliiCm > 0),
    constraint CK_PomiaryCiala_ObwodKlatkiCm check (ObwodKlatkiCm > 0),
    constraint CK_PomiaryCiala_ObwodRamieniaCm check (ObwodRamieniaCm > 0),
    constraint CK_PomiaryCiala_ProcentTkanki check (ProcentTkankiTluszczowej between 1 and 70)
);
go

-- Cele treningowe
create table Cele
(
    IdCelu           int identity(1,1) not null,
    IdUzytkownika    int               not null,
    IdCwiczenia      int               null,
    TypCelu          nvarchar(20)      not null,
    WartoscDocelowa  decimal(7,2)      not null,
    DataRozpoczecia  date              not null constraint DF_Cele_DataRozpoczecia default cast(getdate() as date),
    TerminRealizacji date              null,
    Status           nvarchar(20)      not null constraint DF_Cele_Status default N'W trakcie',

    constraint PK_Cele primary key (IdCelu),
    constraint FK_Cele_Uzytkownicy foreign key (IdUzytkownika)
        references Uzytkownicy (IdUzytkownika),
    constraint FK_Cele_Cwiczenia foreign key (IdCwiczenia)
        references Cwiczenia (IdCwiczenia),
    constraint CK_Cele_TypCelu check (TypCelu in (N'Ciężar', N'Powtórzenia', N'Czas', N'Waga ciała')),
    constraint CK_Cele_WartoscDocelowa check (WartoscDocelowa > 0),
    constraint CK_Cele_Status check (Status in (N'W trakcie', N'Osiągnięty', N'Porzucony')),
    constraint CK_Cele_Termin check (TerminRealizacji is null or TerminRealizacji >= DataRozpoczecia),
    -- cel wagowy bez ćwiczenia, pozostałe z ćwiczeniem
    constraint CK_Cele_Cwiczenie check
        ((TypCelu = N'Waga ciała' and IdCwiczenia is null) or (TypCelu <> N'Waga ciała' and IdCwiczenia is not null))
);
go
