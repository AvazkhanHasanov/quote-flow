# QuoteFlow

Kunlik ilhomlantiruvchi iqtiboslar ilovasi — **Clean Architecture** namunasi sifatida yozilgan, portfolio uchun to'liq ishlaydigan Flutter loyihasi.

## Loyiha maqsadi

QuoteFlow — shunchaki bitta ilova emas, balki **boshqa loyihalar uchun boilerplate (asos/shablon)** sifatida xizmat qilishga mo'ljallangan. Asosiy g'oya: mustahkam, qayta ishlatiladigan **Clean Architecture** tuzilmasini bir marta to'g'ri qurib qo'yish, so'ngra yangi ilova kerak bo'lganda faqat `feature` qatlamidagi biznes-logikani almashtirish orqali tez va oson yangi loyiha yaratish.

`core` qatlami (auth, theme, locale, connectivity, network client, DI, routing) barcha yangi loyihalarda o'zgarmasdan qayta ishlatiladi — faqat `feature/` ichidagi domain/data/presentation logikasi almashtiriladi. Bu loyiha shu tamoyilni amalda ko'rsatuvchi **Clean Architecture namunasi**.

## Asosiy xususiyatlar

- **Clean Architecture** — data / domain / presentation qatlamlariga aniq ajratilgan tuzilma
- **BLoC / Cubit** — state management uchun
- **Chiroyli, zamonaviy UI/UX** — Lovable'da dizayn qilingan interfeys Flutter'ga to'liq portlangan
- **3 tilli lokalizatsiya** — ilova bir nechta tilni qo'llab-quvvatlaydi
- **Kunduzgi / tungi rejim (Light / Dark theme)** — dinamik mavzu almashtirish
- **Real API integratsiyasi** — server'dan real vaqtda iqtiboslar olib turiladi
- **Sevimlilar (Favorites)** — yoqtirgan iqtiboslarni saqlab qo'yish imkoniyati

## Texnologiyalar

| Qatlam | Texnologiya |
|---|---|
| State management | BLoC / Cubit |
| Dependency Injection | GetIt |
| Navigatsiya | GoRouter |
| Tarmoq (Network) | Dio / Retrofit |
| Modellar | Freezed |
| Arxitektura | Clean Architecture (data / domain / presentation) |
| Til | Dart / Flutter |

## To'liq file strukturasi

```
lib/
├── core/                          # barcha loyihalarda qayta ishlatiladigan asos qatlam
│   ├── bloc/
│   │   ├── auth_cubit.dart
│   │   ├── auth_state.dart
│   │   ├── connectivity_cubit.dart
│   │   ├── locale_cubit.dart
│   │   └── theme_cubit.dart
│   ├── constants/
│   ├── l10n/                      # lokalizatsiya fayllari
│   ├── routing/                   # GoRouter sozlamalari
│   ├── services/
│   ├── utils/
│   ├── widgets/                   # umumiy/qayta ishlatiladigan widget'lar
│   ├── client.dart                # Dio/network client
│   ├── injector.dart              # GetIt dependency injection
│   └── interceptor.dart           # http interceptor (token, log va h.k.)
│
└── feature/                       # har bir feature — almashtiriladigan biznes-logika
    ├── auth/
    │   ├── data/
    │   │   ├── data_sources/
    │   │   ├── model/
    │   │   └── repository/
    │   ├── domain/
    │   │   ├── entities/
    │   │   ├── repositories/
    │   │   └── use_cases/
    │   └── presentation/
    │       ├── bloc/
    │       ├── pages/
    │       └── widgets/
    ├── favorites/                 # auth bilan bir xil data/domain/presentation tuzilmasi
    ├── quotes/                    # auth bilan bir xil data/domain/presentation tuzilmasi
    ├── setting/                   # auth bilan bir xil data/domain/presentation tuzilmasi
    └── splash/                    # auth bilan bir xil data/domain/presentation tuzilmasi
```

Har bir `feature/*` papkasi bir xil ichki tuzilmaga ega: `data → domain → presentation`. Bu bir xillik shuni anglatadiki, yangi feature qo'shish yoki eskisini almashtirish har doim bir xil, bashorat qilinadigan patternga amal qiladi — yangi loyiha yaratishda faqat shu qatlamlar ichini o'zgartirish kifoya, `core` esa tegilmaydi.

## Sahifalar

- **Home** — kunlik va tasodifiy iqtiboslar ro'yxati
- **Quote Detail** — bitta iqtibosning batafsil ko'rinishi
- **Favorites** — saqlangan iqtiboslar
- **Onboarding** — birinchi kirishda tanishtiruv ekranlari
- **Login / Register** — foydalanuvchi autentifikatsiyasi
- **Settings** — til, mavzu va boshqa sozlamalar

## Nega bu loyiha yaratildi

Har yangi ilova uchun auth, theme, til, network qatlamini noldan qayta yozish vaqt yo'qotish. QuoteFlow shu muammoni hal qilish uchun yaratildi: `core` bir marta mustahkam qilib qurilgan, va yangi mahsulot kerak bo'lganda `feature/` ichidagi domain/data/presentation kodini almashtirish orqali ancha tezroq boshlanadi. Shu bilan birga bu — Clean Architecture'ni to'g'ri qo'llash qobiliyatini ko'rsatuvchi portfolio namunasi ham.

## Muallif

Avazkhan Hasanov mobile developer