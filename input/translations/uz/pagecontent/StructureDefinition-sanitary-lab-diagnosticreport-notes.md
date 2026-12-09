> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Bayonnomani server id bo'yicha o'qish**

```
GET [base]/DiagnosticReport/[id]
```

**Qidiruv**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]
GET [base]/DiagnosticReport?based-on=ServiceRequest/[id]
GET [base]/DiagnosticReport?subject=Location/[id]&issued=ge2026-12-01
```

**Bayonnomani natijalari bilan olish**

```
GET [base]/DiagnosticReport?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report%7C[value]&_include=DiagnosticReport:result
```

**Bayonnomani natijalari bilan yaratish** (tranzaksiya Bundle)

```
POST [base]
```

**Bayonnomani tuzatish** (tuzatilgan bayonnomani `status` `amended` bilan yuboring)

```
PUT [base]/DiagnosticReport/[id]
If-Match: W/"2"
```

Yangilashda `If-Match` da serverdan olingan versiyani ko'rsating. Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-diagnostic-report.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html)
- [Sanitary Laboratory ServiceRequest](StructureDefinition-sanitary-lab-servicerequest.html) &middot; [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) &middot; [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html)
- [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html) &middot; [Sanitary research types](ValueSet-sanitary-research-type-vs.html) &middot; [Sanitariya laboratoriyasi bayonnoma raqami](NamingSystem-sanitary-lab-report-number-system.html) &middot; [Sanitariya-epidemiologiya shakllari](forms-volume-11-sanitary-epidemiology.html)
