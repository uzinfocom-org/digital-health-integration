> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Ushbu sahifada sanitariya-epidemiologiya xizmatining laboratoriya axborot tizimi (SEX LIS) DHP ga sanitariya-laboratoriya tekshiruvlarini qanday uzatishi tasvirlangan: SEX xodimlari obyektda oladigan suv, havo, tuproq va oziq-ovqat namunalari, har bir namunada o'lchangan ko'rsatkichlar va sanitariya vrachi tasdiqlaydigan bayonnoma.

### Umumiy ko'rinish {#overview}

Sanitariya-laboratoriya tekshiruvi insonga emas, joyga tegishli. Har bir resurs `subject` da namuna olish obyektini - [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html), masalan suv ta'minoti tarmog'ining iste'molchi kranini ko'rsatadi; bemor yo'q. Obyekt uchun mas'ul tashkilot Location ning `managingOrganization` elementida ko'rsatiladi. SEX LIS faqat obyekt manzilini `subject.display` da yuboradi; keyin PHR menejeri Location va uning tashkilotini topadi yoki yaratadi va natija hamda namunaga havolani qo'shadi. Qo'llanma har bir bosqich uchun bittadan to'rtta profil qo'shadi. Manba qog'oz shakllar [11.0 Sanitariya-epidemiologiya xizmati](forms-volume-11-sanitary-epidemiology.html) sahifasida tasvirlangan.

| Bosqich | Resurs | Profil |
| :--- | :--- | :--- |
| [Namuna olish dalolatnomasini tuzish](#sampling-act) | ServiceRequest | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) |
| [Namunalarni olish va qabul qilish](#samples) | Specimen | [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |
| [Namuna natijasini qayd etish](#results) | Observation | [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html) |
| [Bayonnomani tasdiqlash](#report) | DiagnosticReport | [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html) |
| [Namunani rad etish](#rejection) | ServiceRequest, Specimen | [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html), [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html) |

Ishtirokchilar - [UZ Core PractitionerRole](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-practitioner-role.html): namunalarni oladigan sanitariya vrachi yordamchisi, ko'rsatkichlarni o'lchaydigan laborant va natijalarni tasdiqlaydigan sanitariya vrachi. SEX laboratoriyasi - [UZ Core Organization](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-organization.html).

```mermaid
graph LR
    SR["ServiceRequest<br/>namuna olish dalolatnomasi"]
    SP["Specimen<br/>namuna"]
    OBS["Observation<br/>namuna natijasi,<br/>ko'rsatkichlar component da"]
    DR["DiagnosticReport<br/>bayonnoma"]
    LOC["Location<br/>namuna olish obyekti"]

    SR -->|specimen| SP
    SP -->|request| SR
    OBS -->|basedOn| SR
    OBS -->|specimen| SP
    DR -->|basedOn| SR
    DR -->|specimen| SP
    DR -->|result| OBS
    SR -->|subject| LOC
    SP -->|subject| LOC
    OBS -->|subject| LOC
    DR -->|subject| LOC
```

### Namuna olish dalolatnomasini tuzish {#sampling-act}

Namunalarni oladigan SEX xodimi SEX laboratoriyasiga yo'naltirilgan namuna olish dalolatnomasini - [Public Health Laboratory ServiceRequest](StructureDefinition-public-health-lab-servicerequest.html) ni tuzadi. Namunalar laboratoriyada bo'lganda dalolatnoma `active` holatida bo'ladi, sanitariya vrachi bayonnomani tasdiqlagandan keyin esa `completed` ga o'tadi.

| Qayd etiladigan ma'lumot | Qiymatlar to'plami yoki tizim | Misol | Element |
| :--- | :--- | :--- | :--- |
| Dalolatnoma raqami | [NamingSystem](NamingSystem-sanitary-sampling-act-number-system.html) | tizim `https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act`, qiymat `SA-2026-000247` | `identifier` |
| Laboratoriya protsedurasi | SNOMED CT | `108252007` | `category[dhpCategory]` |
| Tekshiruv turi | [Public health inspection types](ValueSet-public-health-inspection-type-vs.html) | `public-health-inspection-type-cs#sanins-0001-00001` (suvni tekshirish) | `category[inspectionType]` |
| Dalolatnoma shabloni | [Public health sampling act templates](ValueSet-public-health-sampling-act-template-vs.html) | `public-health-sampling-act-template-cs#sanact-0001-00001` (suvdan namuna olish dalolatnomasi) | `code` |
| Laboratoriya bo'limi | [Public health laboratory departments](ValueSet-public-health-lab-department-vs.html) | `public-health-lab-department-cs#sanlab-0001-00001` (sanitariya-gigiyena laboratoriyasi) | `performerType` |
| To'lov turi | UZ Core to'lov turi | `payment-type-cs#paytype-0001-0001` (bepul) | `extension[paymentType]` |
| Namunalar olingan vaqt | - | `2026-12-01T09:30:00+05:00` | `occurrenceDateTime` |
| Kim olgan | - | sanitariya vrachi yordamchisi | `requester` |
| Laboratoriya va laborant | - | SEX laboratoriyasi, keyin qabul qilishda tayinlangan laborant | `performer` |
| Sabab va asos | matn | "Ichimlik suvi sifatini rejali monitoring qilish" | `reason`, `supportingInfo` |

Misol: [ichimlik suvidan namuna olish dalolatnomasi](ServiceRequest-example-public-health-lab-servicerequest.html).

### Namunalarni olish va qabul qilish {#samples}

Har bir namuna - dalolatnomaning `specimen` elementida ko'rsatilgan va `request` da unga havola qiluvchi [Public Health Laboratory Specimen](StructureDefinition-public-health-lab-specimen.html). Namuna raqami - idishdagi QR kod, [namuna raqami](NamingSystem-sanitary-sample-number-system.html) tizimida. `type` dagi namuna nomi [Substance names](ValueSet-substance-names-vs.html) dan olinadi: mos kelsa SNOMED CT moddasi, aks holda milliy [Substance name](CodeSystem-substance-names-cs.html) kodi, SEX LIS dagi nomi `type.text` da. Namunani qabul qilganda laboratoriya `accessionIdentifier` ga [laboratoriyada ro'yxatga olish raqami](NamingSystem-sanitary-lab-accession-number-system.html) tizimida o'z raqamini va `receivedTime` ga qabul qilingan vaqtni qo'shadi.

Misol: [ichimlik suvi namunasi](Specimen-example-public-health-lab-specimen.html).

### Namuna natijasini qayd etish {#results}

Bitta namunaning natijasi - [Public Health Laboratory Result Observation](StructureDefinition-public-health-lab-result-observation.html), namunada o'lchangan har bir ko'rsatkich esa uning `component` laridan biri. `component.code` dagi ko'rsatkich o'zbek, rus va ingliz tillaridagi 3 027 ta SEX LIS ko'rsatkichini o'z ichiga olgan [Public health laboratory indicator](CodeSystem-public-health-lab-indicator-cs.html) kod tizimidan olinadi. Ikkinchi kategoriya [Public health research types](ValueSet-public-health-research-type-vs.html) dan tadqiqot turini beradi: oziq-ovqat, havo, tuproq yoki suv. Ko'rsatkich natijasi Quantity yoki hid, rang kabi organoleptik natijalar uchun satr bo'ladi; natija yo'q yoki yaroqsiz bo'lsa, `component.dataAbsentReason` `not-performed` bo'ladi. Me'yor `component.referenceRange` da, SEX LIS normativining standarti ("Standartlar") `component.referenceRange.text` da uzatiladi: FHIR R5 da component da `method` yo'q.

Har bir ko'rsatkichning SEX LIS moslik holati [moslik holati ConceptMap](ConceptMap-public-health-lab-compliance-status-to-interpretation.html) bo'yicha `component.interpretation` da uzatiladi: `COMPLIANT` → `N`, `BELOW` → `L`, `ABOVE` → `H`, `NON_COMPLIANT` → `A`, `UNCERTAIN` → `IND`; `UNKNOWN` va `NOT_APPLICABLE` uchun interpretatsiya yuborilmaydi.

Misol: me'yordan past qoldiq xlor va me'yor doirasidagi nitratlar bilan [ichimlik suvi natijasi](Observation-example-public-health-lab-result-drinking-water.html).

### Bayonnomani tasdiqlash {#report}

Bitta namunaning bayonnomasi - namuna natijasini `result` da ko'rsatadigan va sanitariya vrachining xulosasini `conclusion` da o'z ichiga olgan [Public Health Laboratory DiagnosticReport](StructureDefinition-public-health-lab-diagnosticreport.html). Vrach `resultsInterpreter` da ko'rsatiladi, `issued` esa tasdiqlangan vaqt. `code` dagi bayonnoma turi [Public health laboratory report types](ValueSet-public-health-lab-report-type-vs.html) dan olinadi: suv, tuproq va oziq-ovqat uchun UZ Core bayonnoma turlari, havo uchun [Public health laboratory report type](CodeSystem-public-health-lab-report-type-cs.html) kod tizimi. Bayonnoma, uning natijalari va `completed` holatidagi namuna olish dalolatnomasini bitta tranzaksiya Bundle da yuboring. Sanitariya vrachi tasdiqlagan bayonnoma SEX LIS da tuzatilmaydi.

Misol: [ichimlik suvi bayonnomasi](DiagnosticReport-example-public-health-lab-diagnosticreport.html).

### Namunani rad etish {#rejection}

Laboratoriya namunalarni qabul qilishda rad etganda, masalan namuna steril bo'lmagan idishda yetkazilgani uchun, namuna olish dalolatnomasi sababi `note` da ko'rsatilgan holda `revoked` ga, har bir namuna esa `unavailable` ga o'tkaziladi. Natijalar va bayonnoma yuborilmaydi. Bo'lim mudiri yoki sanitariya vrachi natijani rad etsa, u SEX LIS ichida laborantga qaytadi va DHP da hech narsa o'zgarmaydi.

Misollar: [rad etilgan namuna olish dalolatnomasi](ServiceRequest-example-public-health-lab-servicerequest-revoked.html), [rad etilgan namuna](Specimen-example-public-health-lab-specimen-rejected.html).

### Identifikatorlar {#identifiers}

| Raqam | NamingSystem | Element |
| :--- | :--- | :--- |
| Namuna olish dalolatnomasi raqami | [sanitary-sampling-act](NamingSystem-sanitary-sampling-act-number-system.html) | `ServiceRequest.identifier` |
| Namuna raqami (QR kod) | [sanitary-sample](NamingSystem-sanitary-sample-number-system.html) | `Specimen.identifier` |
| Laboratoriyada ro'yxatga olish raqami | [public-health-lab-accession](NamingSystem-sanitary-lab-accession-number-system.html) | `Specimen.accessionIdentifier` |
| Natija ID si | [public-health-lab-result](NamingSystem-sanitary-lab-result-number-system.html) | `Observation.identifier` |
| Bayonnoma raqami | [public-health-lab-report](NamingSystem-sanitary-lab-report-number-system.html) | `DiagnosticReport.identifier` |
