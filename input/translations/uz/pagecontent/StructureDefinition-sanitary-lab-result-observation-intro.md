> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Sanitary Laboratory Result Observation - SEX LIS sanitariya laboratoriyasida suv, havo, tuproq yoki oziq-ovqat namunasida o'lchangan bitta ko'rsatkich natijasi, masalan ichimlik suvidagi qoldiq xlor yoki nitratlar. Profil [UZ Core Observation](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-observation.html) asosida tuzilgan. Natija namuna olish obyektiga, [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html), tegishli, [namuna olish dalolatnomasi](StructureDefinition-sanitary-lab-servicerequest.html) va [namuna](StructureDefinition-sanitary-lab-specimen.html)ga havola qiladi va shu namunaning [bayonnomasi](StructureDefinition-sanitary-lab-diagnosticreport.html)ga kiradi. To'rtta profil qanday bog'lanishi [Sanitary Laboratory](sanitary-laboratory.html) sahifasida ko'rsatilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Sanitary Laboratory Result Observation quyidagilarga ega bo'lishi shart

Har bir natijada SEX LIS dagi natija ID si (`identifier`), `status`, `laboratory` kategoriyasi va [Sanitary research types](ValueSet-sanitary-research-type-vs.html) dan tadqiqot turi kategoriyasi (oziq-ovqat, havo, tuproq yoki suv), ko'rsatkich (`code`), namuna olish obyekti (`subject`), namuna olish dalolatnomasi (`basedOn`), namuna (`specimen`), sanitariya vrachi tasdiqlagan vaqt (`issued`) va laboratoriya (`performer`) bo'ladi.

#### Har bir Sanitary Laboratory Result Observation quyidagilarni qo'llab-quvvatlashi shart

- holat: sanitariya vrachi tasdiqlagandan keyin `final`, tuzatishdan keyin `amended`, bekor qilinganda `entered-in-error`;
- [Sanitary laboratory indicator](ValueSet-sanitary-lab-indicator-vs.html) to'plamidan ko'rsatkich, SEX LIS dagi nomi `code.text` da;
- namunada tekshirilayotgan modda yoki mahsulot (`focus`), namuna raqami bilan [UZ Core Substance](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-substance.html);
- namuna olingan vaqt (`effectiveDateTime`) va laborant, ikkinchi `performer` sifatida;
- natija: Quantity yoki organoleptik natijalar uchun satr (`value[x]`), yoki natija yo'q yoki yaroqsiz bo'lsa `dataAbsentReason` `not-performed`;
- me'yorga moslik (`interpretation`);
- tekshiruv usuli standarti, matn sifatida (`method`);
- me'yor: `referenceRange.low`, `referenceRange.high` va `referenceRange.text` dagi normativ hujjat.

### Me'yorga moslik

Natijaning SEX LIS dagi `complianceStatus` ini [moslik holati ConceptMap](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html) yordamida `interpretation` ga moslang:

| SEX LIS `complianceStatus` | `interpretation` ([v3-ObservationInterpretation](http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation)) |
|---|---|
| `COMPLIANT` | `N` Normal |
| `BELOW` | `L` Low |
| `ABOVE` | `H` High |
| `NON_COMPLIANT` | `A` Abnormal |
| `UNCERTAIN` | `IND` Indeterminate, faqat tekshiruv tasniflay olmagan sifat natijasi uchun |
| `UNKNOWN`, `NOT_APPLICABLE` yoki bo'sh | interpretatsiya yuborilmaydi |

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxalar - [me'yordan past qoldiq xlor](Observation-example-sanitary-lab-result-residual-chlorine.html) va [me'yor doirasidagi nitratlar](Observation-example-sanitary-lab-result-nitrates.html).

#### Eng kichik natija

Natija ID si qat'iy belgilangan [sanitariya laboratoriyasi natija raqami](NamingSystem-sanitary-lab-result-number-system.html) tizimida uzatiladi:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-result-observation"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "R-2026-000247-2" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-indicator-cs",
    "code": "sanind-0001-00070"
  } ] },
  "subject": { "reference": "Location/[id]" },
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "specimen": { "reference": "Specimen/[id]" },
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "valueQuantity": { "value": 12.4, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" }
}
```

#### Me'yordan past natija

Laborant, me'yor, usul va interpretatsiyani qo'shing. 0,3-0,5 mg/l me'yorda 0,2 mg/l qoldiq xlorning `complianceStatus` i `BELOW` bo'lib, `L` sifatida yuboriladi:

```json
{
  "resourceType": "Observation",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-result-observation"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-result", "value": "R-2026-000247-1" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/observation-category", "code": "laboratory" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-indicator-cs",
      "code": "sanind-0001-00413", "display": "Qoldiq xlor"
    } ],
    "text": "Qoldiq xlor"
  },
  "subject": { "reference": "Location/example-sanitary-sampling-point" },
  "basedOn": [ { "reference": "ServiceRequest/example-sanitary-lab-servicerequest" } ],
  "specimen": { "reference": "Specimen/example-sanitary-lab-specimen" },
  "focus": [ { "reference": "Substance/example-sanitary-substance-drinking-water" } ],
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T16:00:00+05:00",
  "performer": [
    { "reference": "Organization/example-sanitary-ses-laboratory" },
    { "reference": "PractitionerRole/example-sanitary-lab-technician-role" }
  ],
  "valueQuantity": { "value": 0.2, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" },
  "interpretation": [ { "coding": [ {
    "system": "http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation", "code": "L"
  } ] } ],
  "method": { "text": "GOST 18190-72" },
  "referenceRange": [ {
    "low": { "value": 0.3, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" },
    "high": { "value": 0.5, "unit": "mg/l", "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs", "code": "mg/l" },
    "text": "O'z DSt 950:2011"
  } ]
}
```

`focus` tekshirilayotgan moddaga ishora qiladi: Specimen bilan bir xil namuna raqamiga ega [UZ Core Substance](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-substance.html). Oziq-ovqat mahsuloti uchun unda ishlab chiqaruvchi va partiya ham uzatiladi.

Hid yoki rang kabi organoleptik natijani `valueString` da matn sifatida yuboring. Natija yo'q yoki yaroqsiz bo'lsa, `value[x]` ni yubormang va `dataAbsentReason` `not-performed` ni yuboring.

[Tez boshlash](#quick-start) bo'limiga qarang.
