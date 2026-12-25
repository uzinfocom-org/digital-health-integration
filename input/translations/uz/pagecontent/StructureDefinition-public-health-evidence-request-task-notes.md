> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Quick Start {#quick-start}

So'rovlar uchun JWT kirish tokeni kerak. `[base]` — FHIR server bazaviy URL manzili, `%7C` kod tizimi va qiymat orasidagi ajratgichni kodlaydi. Qarang: [UZ Core API'ga kirish](https://dhp.uz/fhir/core/uz/api-access.html).

```http
GET [base]/Task/[id]
GET [base]/Task/[id]/_history
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&status=requested
```

Yaratish:

```http
POST [base]/Task
Content-Type: application/fhir+json
```

Bajarildi deb belgilash yoki bekor qilish: so'rovni o'qing, `status`ni o'zgartiring, `lastModified`ga sanani yozing, `note` yoki `statusReason` qo'shing va qayta yuboring:

```http
PUT [base]/Task/[id]
Content-Type: application/fhir+json
If-Match: W/"[versionId]"
```

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html) da keltirilgan.

### Bog'liq materiallar

- [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-evidence-request-task.html)
