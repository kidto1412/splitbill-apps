# PRD — SplitBill AI

Version: 1.4
Status: Draft
Platform: Mobile App (Flutter)
Author: Product Team
Date: 2026-05-19

---

# 1. Overview

SplitBill AI adalah aplikasi mobile berbasis Flutter untuk membagi tagihan (split bill) secara otomatis menggunakan scan struk/nota dengan OCR dan AI parsing.

User cukup:

1. Foto/upload struk,
2. Sistem membaca item otomatis,
3. Pilih siapa makan apa,
4. Aplikasi menghitung total termasuk pajak & service charge,
5. Share hasil pembayaran.

Aplikasi dirancang untuk mendukung:

- split bill item berbeda,
- shared item,
- split quantity,
- tax & service allocation,
- group expense tracking.

Fokus utama:

- Mobile-first UX,
- OCR struk Indonesia,
- Split bill yang adil,
- Fast interaction,
- Social sharing.

---

# 2. Problem Statement

Masalah yang sering terjadi:

- Hitung split bill manual ribet,
- Pajak & service charge membingungkan,
- Nota thermal sulit dibaca,
- Setiap orang memesan item berbeda,
- Salah hitung total,
- Tidak ada tracking pembayaran,
- Sulit menentukan siapa bayar apa.

Kebanyakan user masih:

- Menggunakan kalkulator,
- Catatan WhatsApp,
- Spreadsheet,
- Atau split rata yang tidak adil.

---

# 3. Goals

## Primary Goals

- Split bill selesai < 1 menit.
- OCR receipt Indonesia akurat.
- UX mobile cepat & sederhana.
- Mendukung item berbeda & shared item.

## Secondary Goals

- Menjadi social expense app.
- Mendukung payment integration.
- Mendukung group finance tracking.

---

# 4. Target Users

## Primary Users

- Anak kuliah
- Pekerja kantor
- Nongkrong/cafe group
- Trip/travel group
- Kost/apartment mates

## Secondary Users

- Cafe/restoran
- Event organizer
- Komunitas

---

# 5. Platform

## Supported Platform

- Android
- iOS

## Framework

- Flutter

## Minimum Version

- Android 8+
- iOS 14+

---

# 6. Core Features

# 6.1 Receipt Scanner (OCR)

## Description

User dapat scan/upload struk menggunakan kamera atau gallery.

## Input Methods

- Camera capture
- Gallery upload
- PDF upload (future)

## OCR Detection

System mendeteksi:

- Nama toko
- Tanggal
- Item
- Qty
- Harga
- Pajak
- Service charge
- Grand total

## AI Cleanup

AI membantu:

- memperbaiki typo OCR,
- parsing item,
- mendeteksi harga aneh,
- memperbaiki format receipt.

## Supported Receipt Types

- Thermal receipt
- Cafe receipt
- Restaurant receipt
- Minimarket receipt
- Warung receipt

---

# 6.2 Manual Receipt Editor

## Features

- Edit item name
- Edit qty
- Edit price
- Delete item
- Add custom item
- Adjust tax/service charge

## Goal

Mengatasi OCR error atau struk blur.

---

# 6.3 Assign Item to Person

## Description

User dapat memilih item berdasarkan siapa yang membeli/memakan item tersebut.

Fitur ini mendukung:

- split bill item berbeda,
- split sebagian,
- shared item,
- quantity split,
- kombinasi pembayaran kompleks.

---

## Supported Split Types

### 1. Individual Item Split

Setiap item dapat dimiliki oleh orang berbeda.

Example:

```text
Steak      -> Andi
Pasta      -> Budi
Coffee     -> Clara
```

---

### 2. Shared Item Split

Satu item dapat dibagi ke beberapa orang.

Example:

```text
Pizza Large
- Andi 50%
- Budi 50%
```

---

### 3. Quantity-based Split

Item dengan qty > 1 dapat dibagi berdasarkan jumlah.

Example:

```text
Mineral Water x4
- Andi 1
- Budi 1
- Clara 2
```

---

### 4. Percentage Split

User dapat menentukan persentase pembayaran custom.

Example:

```text
Dessert
- Andi 70%
- Clara 30%
```

---

### 5. Equal Split

Digunakan jika semua orang ingin split rata.

Example:

```text
Tax & Service Charge
dibagi rata ke semua participant
```

---

# Smart Split Engine

## Description

System memiliki smart split engine untuk menghitung:

- item ownership,
- shared item,
- qty split,
- tax allocation,
- service allocation,
- rounding.

---

## Calculation Rules

### Item Personal

Hanya dibebankan ke owner item.

### Shared Item

Dibagi sesuai:

- percentage,
- qty,
- atau equal split.

### Tax & Service Charge

Configurable:

- equal split,
- proportional berdasarkan subtotal,
- manual override.

---

# Example Scenario

## Receipt

```text
Steak                 120k
Pasta                  80k
Pizza Large           150k
Mineral Water x4       40k
Tax                    39k
Service                20k
```

---

## Assignment

```text
Andi:
- Steak
- Pizza 50%
- Water 1

Budi:
- Pasta
- Pizza 50%
- Water 1

Clara:
- Water 2
```

---

## Final Calculation

```text
Andi:
120k + 75k + 10k + tax/service

Budi:
80k + 75k + 10k + tax/service

Clara:
20k + tax/service
```

---

# Split Interaction UX

## Features

### Tap to Assign

Tap item → pilih participant.

### Drag & Drop Assignment

Drag item ke avatar user.

### Multi Select

Pilih beberapa item sekaligus.

### Smart Suggestion (Future AI)

AI mencoba mendeteksi:

- grouped item,
- kemungkinan owner item,
- pola pesanan.

---

# Edge Cases

## Supported Cases

- Discount
- Bundle package
- Buy 1 Get 1
- Rounding
- Manual override

---

# 6.4 Auto Calculation

## Features

System otomatis menghitung:

- subtotal per orang,
- tax allocation,
- service allocation,
- total pembayaran.

## Formula

```text
total_user =
(item_total + tax_share + service_share)
```

---

# 6.5 Expense Summary

## Features

- Total per person
- Debt summary
- Who owes whom
- Payment tracking

---

# 6.6 Share Bill

## Share Methods

- WhatsApp
- Telegram
- Copy link
- Share image

## Shared Information

- Total pembayaran
- Detail item
- Transfer amount

---

# 6.7 Group Expense

## Description

Group untuk:

- trip,
- nongkrong,
- kost,
- kantor,
- event.

## Features

- Multiple receipts
- Shared expense
- Balance tracking
- Monthly summary

---

# 6.8 Receipt History

## Features

- Saved receipt
- Expense history
- Search receipt
- Analytics

---

# 7. User Flow

# Receipt Scan Flow

1. User buka aplikasi
2. User foto/upload struk
3. OCR processing
4. AI parsing
5. User review hasil OCR
6. User assign item
7. System calculate
8. Share/payment

---

# 8. UI/UX Requirements

## Design Principles

- Minimalist
- Fast interaction
- One-hand mobile usage
- Clean receipt scanning experience

---

## Important UX

- Camera opening cepat
- OCR loading indicator
- Easy drag/select item
- Smooth animation

---

## Main Screens

- Splash screen
- Login/Register
- Home
- Camera Scanner
- OCR Result
- Assign Bill
- Expense Summary
- History
- Profile

---

# 9. Technical Requirements

## Frontend Mobile

- Flutter

## Backend API

- NestJS

## ORM

- Prisma ORM

## Database

- PostgreSQL

## OCR Service

- Python FastAPI
- PaddleOCR
- Tesseract OCR (fallback)

## AI Parsing

- OpenAI API
- Local LLM (future)

## Queue

- Redis + BullMQ

## Storage

- MinIO / S3 Object Storage

## Communication

- REST API
- JSON response

---

# 10. System Architecture

# High Level Architecture

```text
Flutter Mobile App
        │
        ▼
NestJS API Gateway
        │
 ┌──────┴──────┐
 ▼             ▼
PostgreSQL   OCR Service (Python)
(Prisma ORM)    │
                ▼
          PaddleOCR + AI Parsing
```

---

# Backend Responsibilities

## NestJS Backend

Responsibilities:

- authentication,
- receipt management,
- split calculation,
- expense group,
- user management,
- API validation,
- payment flow,
- business logic.

---

## Python OCR Service

Responsibilities:

- image preprocessing,
- OCR extraction,
- receipt parsing,
- AI cleanup,
- structured data extraction.

---

## PostgreSQL Database

Digunakan untuk:

- users,
- receipts,
- expense groups,
- bill split data,
- payment history,
- analytics.

---

## Prisma ORM

Digunakan untuk:

- database schema,
- migration,
- query builder,
- relation management,
- type-safe database access.

---

# 11. Flutter Architecture

# Architecture Pattern

Application menggunakan:

- Clean Architecture
- Feature-based structure
- Modular architecture

Tujuan:

- scalable,
- mudah maintenance,
- mudah testing,
- mempermudah penambahan fitur baru.

---

# State Management

- GetX

Digunakan untuk:

- State management
- Dependency injection
- Route management

---

# Networking

- Dio

Digunakan untuk:

- HTTP client
- Interceptor
- Logging
- Token handling
- Retry request

---

# Local Storage

Recommended:

- Hive
  OR
- Isar

Digunakan untuk:

- cache receipt,
- offline history,
- token/session.

---

# Architecture Layers

## 1. Presentation Layer

Berisi:

- pages
- widgets
- controllers (GetX)
- state handling

Responsibilities:

- UI rendering
- user interaction
- state listener

---

## 2. Domain Layer

Berisi:

- entities
- repositories contract
- usecases

Responsibilities:

- business rules
- application logic
- abstraction

---

## 3. Data Layer

Berisi:

- models
- datasource
- repository implementation

Responsibilities:

- API call
- local database
- data parsing
- DTO mapping

---

# Recommended Folder Structure

```text
lib/
├── core/
│   ├── constants/
│   ├── config/
│   ├── utils/
│   ├── services/
│   ├── network/
│   ├── errors/
│   ├── widgets/
│   └── theme/
│
├── features/
│   ├── auth/
│   ├── receipt_scan/
│   ├── split_bill/
│   ├── expense_group/
│   ├── history/
│   └── profile/
│
├── routes/
├── bindings/
├── shared/
└── main.dart
```

---

# Dependency Injection

Menggunakan:

- Get.put()
- Get.lazyPut()

---

# Route Management

Menggunakan:

- GetMaterialApp
- GetPage

---

# Dio Configuration

## Features

- Request interceptor
- Response interceptor
- Token refresh
- Logging
- Error handling
- Timeout handling

---

# Error Handling

## Failure Types

- ServerFailure
- NetworkFailure
- UnauthorizedFailure
- ValidationFailure

---

# Offline Support

## Features

- Cache OCR result
- Cache receipt history
- Retry pending upload

---

# Recommended Packages

## Core Packages

```yaml
get:
dio:
hive:
hive_flutter:
image_picker:
camera:
flutter_secure_storage:
permission_handler:
connectivity_plus:
```

---

## OCR Related

```yaml
google_mlkit_text_recognition:
image:
```

---

## Utilities

```yaml
intl:
uuid:
logger:
equatable:
```

---

# Authentication Flow

## Authentication Method

- JWT Authentication

## Token Storage

- Flutter Secure Storage

---

# 12. AI Features

# AI Receipt Parsing

AI membantu:

- memahami receipt random,
- memperbaiki hasil OCR,
- extract structured data.

---

# AI Validation

Mendeteksi:

- total mismatch,
- duplicate item,
- parsing failure.

---

# Future AI Features

## AI Smart Assignment

AI membantu:

- auto assign item,
- detect grouped item,
- memahami combo package,
- suggest kemungkinan owner item.

---

# 13. Non Functional Requirements

## Performance

- OCR processing < 5 detik
- Smooth scrolling
- Fast app startup

---

## Security

- HTTPS only
- Secure JWT storage
- Encrypted receipt storage

---

## Scalability

- Async OCR queue
- CDN image delivery
- Queue worker OCR

---

# 14. Monetization

# Freemium

- 10 scan gratis/bulan

# Premium

- Unlimited scan
- Group expense
- Analytics
- Export PDF

---

# Future Revenue

- QRIS fee
- Cafe partnership
- POS integration

---

# 15. MVP Scope

## Included

- Camera receipt scan
- OCR extraction
- Manual edit
- Individual item split
- Shared item split
- Qty-based split
- Tax/service allocation
- Share result
- Receipt history

---

## Excluded

- QRIS payment
- AI auto assignment
- Social feed
- POS integration

---

# 16. Success Metrics

## Product Metrics

- OCR accuracy
- Average split time
- Daily active users
- Share rate

---

## Business Metrics

- Retention
- Premium conversion
- Cost per OCR
- Revenue per user

---

# 17. Future Roadmap

# Phase 2

- QRIS payment
- AI analytics
- Group settlement
- Smart reminder

---

# Phase 3

- POS integration
- Restaurant partnership
- Loyalty system

---

# Phase 4

- AI finance assistant
- Auto budgeting
- Multi currency

---

# 18. Competitive Advantage

## Localization

- Receipt Indonesia optimized
- Indonesian UX flow
- QRIS ready

---

## AI OCR

- Better thermal receipt parsing
- AI typo correction

---

## Mobile Experience

- Fast scan flow
- Easy split interaction
- Mobile-first UI

---

# 19. Risks

## Technical Risks

- OCR accuracy rendah
- Thermal receipt blur
- OCR cost tinggi

---

## Business Risks

- User hanya pakai sesekali
- Monetisasi lambat
- Kompetitor global

---

# 20. Suggested MVP Stack

## Mobile App

- Flutter
- GetX
- Dio

---

## Backend API

- NestJS
- Prisma ORM

---

## Database

- PostgreSQL

---

## OCR Service

- Python FastAPI
- PaddleOCR
- OpenCV
- Tesseract OCR

---

## Queue

- Redis + BullMQ

---

## Storage

- MinIO / S3

---

## Deployment

- Docker
- Kubernetes

---

# 21. Unique Selling Proposition

“Split bill otomatis khusus struk Indonesia dengan AI OCR yang mendukung item berbeda, shared item, dan pengalaman mobile yang cepat.”

---

# 22. MVP Timeline

## Week 1

- Flutter setup
- NestJS setup
- Prisma schema
- OCR prototype
- Receipt parser

---

## Week 2

- Split bill UI
- Item assignment
- Smart calculation engine

---

## Week 3

- Expense summary
- Share flow
- Receipt history

---

## Week 4

- OCR improvement
- Testing
- Beta launch
