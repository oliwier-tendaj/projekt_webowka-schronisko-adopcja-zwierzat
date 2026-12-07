# Schronisko – aplikacja do adopcji zwierząt

## Opis projektu

Projekt przedstawia aplikację internetową wspierającą działalność schroniska dla zwierząt. Jej głównym celem jest ułatwienie procesu adopcji, prezentowanie zwierząt oczekujących na nowy dom oraz usprawnienie organizacji pracy schroniska.

Aplikacja umożliwia użytkownikom przeglądanie katalogu dostępnych zwierząt, zapoznawanie się z ich opisami, zdjęciami i historią, a także wypełnianie formularzy adopcyjnych.

Dodatkowo system posiada funkcje przeznaczone dla wolontariuszy, takie jak przeglądanie dostępnych terminów spacerów i zapisywanie się na wybrane terminy.

## Cel projektu

Celem projektu jest stworzenie funkcjonalnej i przejrzystej aplikacji, która ułatwi znalezienie domu dla zwierząt, usprawni proces adopcyjny oraz pomoże w organizacji pracy schroniska i wolontariuszy.

## Funkcjonalności aplikacji

- **Katalog zwierząt** – przeglądanie zwierząt dostępnych do adopcji wraz ze zdjęciami, opisami i podstawowymi informacjami.
- **Filtrowanie i wyszukiwanie** – zawężanie listy według gatunku i statusu adopcji.
- **Karta zwierzęcia** – szczegółowe informacje o zwierzęciu, jego stanie zdrowia oraz historii pobytu w schronisku.
- **Formularz adopcyjny** – wieloetapowy formularz umożliwiający złożenie wniosku o adopcję wybranego zwierzęcia.
- **Panel wolontariusza** – możliwość przeglądania dostępnych aktywności i zarządzania swoimi zapisami.
- **Zapisy na spacery** – wybieranie dostępnych terminów spacerów z psami, zapisywanie się i wypisywanie.
- **Galeria zdjęć** – prezentowanie zdjęć zwierząt w formie interaktywnej galerii z podglądem (lightbox).
- **Walidacja formularzy** – sprawdzanie poprawności danych na każdym kroku formularza (frontend) oraz ponownie po stronie serwera.

## Wykorzystane technologie

### Frontend
- **React 19** – tworzenie interfejsu użytkownika, obsługa katalogu zwierząt, formularzy adopcyjnych oraz panelu wolontariusza.
- **Vite 8.4.1** – narzędzie do budowania i serwer deweloperski (szybkie przeładowanie zmian, proxy do API).
- **TypeScript** – język, w którym napisana jest cała logika aplikacji (frontend i backend).
- **React Router** – nawigacja między stronami aplikacji.
- **HTML5 / CSS3** – struktura i stylowanie stron.
- **jQuery** – efekty wizualne i animacje w galerii zdjęć (używane wyłącznie wewnątrz komponentu galerii).

### Backend
- **Node.js + Express** – REST API, które łączy frontend z bazą danych.
- **pg** – sterownik do PostgreSQL.

### Baza danych
- **PostgreSQL** – relacyjna baza danych przechowująca informacje o zwierzętach, użytkownikach, wolontariuszach, wnioskach adopcyjnych, terminach spacerów, historii zdrowia oraz zdjęciach zwierząt.

## Struktura bazy danych PostgreSQL

| Tabela | Zawartość |
|---|---|
| `animals` | imię, gatunek, rasa, wiek, opis, status adopcji |
| `users` | dane osób korzystających z aplikacji i ich rola |
| `volunteers` | informacje o wolontariuszach (powiązane z `users`) |
| `adoption_applications` | wnioski adopcyjne i ich statusy |
| `walk_slots` | grafik – dostępne terminy spacerów z przypisanym zwierzęciem |
| `walk_signups` | zapisy wolontariuszy na terminy |
| `health_records` | historia zdrowia: szczepienia i leczenie |
| `animal_history` | historia pobytu zwierzęcia w schronisku |
| `animal_photos` | galerie – zdjęcia przypisane do poszczególnych zwierząt |

## Struktura plików

```text
schronisko/
├── README.md
├── database/
│   └── schema.sql                 # struktura bazy danych (same tabele)
├── backend/                       # REST API (Node.js + Express + TypeScript)
│   ├── .env.example               # wzór konfiguracji (adres bazy, port)
│   ├── package.json
│   ├── tsconfig.json
│   └── src/
│       ├── server.ts              # start serwera
│       ├── config/
│       │   └── postgres.ts        # połączenie z PostgreSQL
│       ├── routes/
│       │   ├── animals.routes.ts  # katalog + karta zwierzęcia
│       │   ├── adoptions.routes.ts# wnioski adopcyjne
│       │   └── walks.routes.ts    # grafik i zapisy na spacery
│       └── controllers/
└── frontend/                      # React + Vite
    ├── index.html
    ├── vite.config.ts             # konfiguracja Vite + proxy /api
    ├── package.json
    ├── public/
    │   └── images/                # zdjęcia zwierząt
    └── src/
        ├── main.tsx               # uruchomienie aplikacji
        ├── App.tsx                # główny komponent + routing
        ├── index.css              # style
        ├── components/
        │   ├── Navbar.tsx
        │   ├── AnimalCard.tsx
        │   └── Gallery.tsx        # galeria z jQuery
        ├── pages/
        │   ├── Catalog.tsx        # katalog z filtrowaniem
        │   ├── AnimalDetails.tsx  # karta zwierzęcia
        │   ├── AdoptionForm.tsx   # wieloetapowy formularz
        │   ├── VolunteerPanel.tsx # panel wolontariusza
        │   └── Walks.tsx          # zapisy na spacery
        ├── services/
        │   └── api.ts             # komunikacja z API
        └── types/
            └── animal.ts          # typy TypeScript
```

Krótki opis folderów:
- **database** – pliki związane z bazą PostgreSQL.
- **backend/src/routes** – endpointy API; każdy plik odpowiada jednej części aplikacji.
- **frontend/public/images** – zdjęcia zwierząt.
- **frontend/src/components** – elementy wielokrotnego użytku: menu, karta zwierzęcia, galeria.
- **frontend/src/pages** – poszczególne strony aplikacji.
- **frontend/src/services** – komunikacja z backendem i pobieranie danych.

## Ciekawostki techniczne

- Wieloetapowy formularz adopcyjny w React z walidacją na każdym kroku – nie da się przejść dalej, dopóki bieżący krok zawiera błędy.
- Interaktywna galeria zdjęć z efektami jQuery (stopniowe pojawianie się miniatur, lightbox).
- Relacyjna baza danych PostgreSQL z powiązaniami pomiędzy tabelami.
- Karta zwierzęcia łączy w jednej odpowiedzi API dane z kilku tabel (zdrowie, historia, zdjęcia).
- Możliwość filtrowania i wyszukiwania zwierząt według wybranych kategorii.


