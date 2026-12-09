> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Namuna olish dalolatnomasini server id bo'yicha o'qish**

```
GET [base]/ServiceRequest/[id]
```

**Qidiruv**

```
GET [base]/ServiceRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act%7C[value]
GET [base]/ServiceRequest?subject=Location/[id]&status=active
GET [base]/ServiceRequest?performer=Organization/[id]&authored=ge2026-12-01
```

**Namuna olish dalolatnomasini namunalari va bayonnomasi bilan olish**

```
GET [base]/ServiceRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act%7C[value]&_include=ServiceRequest:specimen&_revinclude=DiagnosticReport:based-on
```

**Namuna olish dalolatnomasini yaratish**

```
POST [base]/ServiceRequest
```

**Namuna olish dalolatnomasini yangilash** (masalan, laborantni qo'shish yoki `status` ni `completed` yoki `revoked` ga o'rnatish)

```
PUT [base]/ServiceRequest/[id]
If-Match: W/"2"
```

Yangilashda `If-Match` da serverdan olingan versiyani ko'rsating. Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html#ServiceRequest1-13) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core ServiceRequest](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-servicerequest.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html)
- [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) &middot; [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html) &middot; [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html)
- [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html) &middot; [Namuna olish dalolatnomasi raqami](NamingSystem-sanitary-sampling-act-number-system.html) &middot; [Sanitariya-epidemiologiya shakllari](forms-volume-11-sanitary-epidemiology.html)
