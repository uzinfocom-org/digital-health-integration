> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Sanitary Laboratory DiagnosticReport - SEX LIS dagi bitta namunani tekshirish bayonnomasi: u ko'rsatkichlar natijalarini sanab o'tadi va ularni tasdiqlagan sanitariya vrachining xulosasini o'z ichiga oladi. Profil [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-diagnostic-report.html) asosida tuzilgan. Bayonnoma namuna olish obyektiga, [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html), tegishli va [namuna olish dalolatnomasi](StructureDefinition-sanitary-lab-servicerequest.html), [namuna](StructureDefinition-sanitary-lab-specimen.html) hamda uning [ko'rsatkichlar natijalari](StructureDefinition-sanitary-lab-result-observation.html)ni bog'laydi. To'rtta profil qanday bog'lanishi [Sanitary Laboratory](sanitary-laboratory.html) sahifasida ko'rsatilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Sanitary Laboratory DiagnosticReport quyidagilarga ega bo'lishi shart

Har bir bayonnomada bayonnoma raqami (`identifier`), namuna olish dalolatnomasi (`basedOn`), `status`, `LAB` kategoriyasi va [Sanitary research types](ValueSet-sanitary-research-type-vs.html) dan tadqiqot turi kategoriyasi, bayonnoma turi (`code`), namuna olish obyekti (`subject`), sanitariya vrachi tasdiqlagan vaqt (`issued`), SEX laboratoriyasi (`performer`), sanitariya vrachi (`resultsInterpreter`), namuna (`specimen`) va kamida bitta ko'rsatkich natijasi (`result`) bo'ladi.

#### Har bir Sanitary Laboratory DiagnosticReport quyidagilarni qo'llab-quvvatlashi shart

- holat: sanitariya vrachi tasdiqlagandan keyin `final`, tuzatishdan keyin `amended`, bekor qilinganda `entered-in-error`;
- [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html) dan bayonnoma turi, SEX LIS jurnal shabloni nomi `code.text` da;
- namuna olingan vaqt (`effectiveDateTime`);
- sanitariya vrachining xulosasi (`conclusion`).

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxa - [ichimlik suvi bayonnomasi](DiagnosticReport-example-sanitary-lab-diagnosticreport.html).

#### Eng kichik bayonnoma

Bayonnoma raqami qat'iy belgilangan [sanitariya laboratoriyasi bayonnoma raqami](NamingSystem-sanitary-lab-report-number-system.html) tizimida uzatiladi:

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-diagnosticreport"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "B-2026-000247" } ],
  "basedOn": [ { "reference": "ServiceRequest/[id]" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004" } ] }
  ],
  "code": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
    "code": "lab-rep-132"
  } ] },
  "subject": { "reference": "Location/[id]" },
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/[id]" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ],
  "result": [ { "reference": "Observation/[id]" } ]
}
```

Suv, tuproq va oziq-ovqat bayonnomalari UZ Core bayonnoma turlaridan, havo bayonnomasi esa [Sanitary laboratory report type](CodeSystem-sanitary-lab-report-type-cs.html) kod tizimidan foydalanadi.

#### Xulosali ichimlik suvi bayonnomasi

```json
{
  "resourceType": "DiagnosticReport",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-diagnosticreport"] },
  "language": "uz",
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-lab-report", "value": "B-2026-000247" } ],
  "basedOn": [ { "reference": "ServiceRequest/example-sanitary-lab-servicerequest" } ],
  "status": "final",
  "category": [
    { "coding": [ { "system": "http://terminology.hl7.org/CodeSystem/v2-0074", "code": "LAB" } ] },
    { "coding": [ { "system": "http://snomed.info/sct", "code": "11713004", "display": "Water" } ] }
  ],
  "code": {
    "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/lab-report-types-cs",
      "code": "lab-rep-132",
      "display": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
    } ],
    "text": "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
  },
  "subject": { "reference": "Location/example-sanitary-sampling-point" },
  "effectiveDateTime": "2026-12-01T09:30:00+05:00",
  "issued": "2026-12-02T17:30:00+05:00",
  "performer": [ { "reference": "Organization/example-sanitary-ses-laboratory" } ],
  "resultsInterpreter": [ { "reference": "PractitionerRole/example-sanitary-doctor-role" } ],
  "specimen": [ { "reference": "Specimen/example-sanitary-lab-specimen" } ],
  "result": [
    { "reference": "Observation/example-sanitary-lab-result-residual-chlorine" },
    { "reference": "Observation/example-sanitary-lab-result-nitrates" }
  ],
  "conclusion": "Namuna qoldiq xlor bo'yicha O'z DSt 950:2011 talablariga mos emas: qoldiq xlor me'yordan past. Nitratlar me'yor doirasida."
}
```

Bayonnoma, uning natijalari va yangilangan namuna olish dalolatnomasini bitta tranzaksiya Bundle da yuboring va sanitariya vrachi bayonnomani tasdiqlagandan keyin namuna olish dalolatnomasini `completed` ga o'rnating.

[Tez boshlash](#quick-start) bo'limiga qarang.
