> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Sanitary Laboratory ServiceRequest - SEX LIS ning namuna olish dalolatnomasi: sanitariya-epidemiologiya xizmati (SEX) xodimi bitta obyektda olgan suv, havo, tuproq yoki oziq-ovqat namunalarini tekshirish uchun sanitariya laboratoriyasiga yo'llanma. Profil [UZ Core ServiceRequest](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-servicerequest.html) asosida tuzilgan. Bemor yo'q: `subject` - namuna olish obyekti, [UZ Core Location](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-location.html). Namunalar [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html), har bir ko'rsatkich natijasi [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html), tasdiqlangan bayonnoma esa [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html) sifatida uzatiladi. Manba shakllar [Sanitariya-epidemiologiya shakllari](forms-volume-11-sanitary-epidemiology.html) sahifasida keltirilgan. To'rtta profil qanday bog'lanishi [Sanitary Laboratory](sanitary-laboratory.html) sahifasida ko'rsatilgan.

### Majburiy va Must Support ma'lumot elementlari

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Sanitary Laboratory ServiceRequest quyidagilarga ega bo'lishi shart

Har bir namuna olish dalolatnomasida dalolatnoma raqami (`identifier`), `status`, `order` maqsadi, "Laboratory procedure" kategoriyasi (SNOMED CT `108252007`), dalolatnoma shabloni (`code`), namuna olish obyekti (`subject`), dalolatnoma tuzilgan sana (`authoredOn`), namunalarni olgan SEX xodimi (`requester`), SEX laboratoriyasi (`performer`) va kamida bitta namuna (`specimen`) bo'ladi.

#### Har bir Sanitary Laboratory ServiceRequest quyidagilarni qo'llab-quvvatlashi shart

- holat: namunalar laboratoriyada bo'lganda `active`, sanitariya vrachi natijalarni tasdiqlagandan keyin `completed`, laboratoriya yoki vrach ularni rad etganda `revoked`;
- SEX LIS dagi tekshiruv turi, ikkinchi `category` da matn sifatida;
- to'lov turi kengaytmasi va shoshilinchlik (`priority`);
- `code.concept.text` dagi dalolatnoma shabloni nomi;
- namunalar olingan vaqt (`occurrenceDateTime`);
- [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html) to'plamidan laboratoriya bo'limi (`performerType`) va namuna qabul qilinganda tayinlangan laborant, ikkinchi `performer` sifatida;
- namuna olish sababi (`reason`) va unga asos bo'lgan hujjat (`supportingInfo`), ikkalasi ham matn sifatida;
- namuna olishning maxsus shartlari va rad etilgan dalolatnoma uchun rad etish sababi (`note`).

### JSON ni bosqichma-bosqich qurish

To'liq namunaviy nusxalar - [ichimlik suvidan namuna olish dalolatnomasi](ServiceRequest-example-sanitary-lab-servicerequest.html) va [laboratoriya rad etgan dalolatnoma](ServiceRequest-example-sanitary-lab-servicerequest-revoked.html).

#### Eng kichik namuna olish dalolatnomasi

Dalolatnoma raqami qat'iy belgilangan [namuna olish dalolatnomasi raqami](NamingSystem-sanitary-sampling-act-number-system.html) tizimida uzatiladi va har bir resurs o'z profilini `meta.profile` da ko'rsatadi:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-servicerequest"] },
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "SA-2026-000247" } ],
  "status": "active",
  "intent": "order",
  "category": [ { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] } ],
  "code": { "concept": { "text": "Ichimlik suvidan namuna olish dalolatnomasi" } },
  "subject": { "reference": "Location/[id]" },
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/[id]" },
  "performer": [ { "reference": "Organization/[id]" } ],
  "specimen": [ { "reference": "Specimen/[id]" } ]
}
```

SEX LIS dalolatnoma shablonlari hali kodlanmagan, shuning uchun `code` faqat shablon nomini matn sifatida o'z ichiga oladi.

#### Ichimlik suvidan namuna olish dalolatnomasi

Tekshiruv turi, to'lov turi, namuna olish vaqti, laboratoriya bo'limi, laborant, sabab va asosni qo'shing:

```json
{
  "resourceType": "ServiceRequest",
  "meta": { "profile": ["https://dhp.uz/fhir/integrations/StructureDefinition/sanitary-lab-servicerequest"] },
  "language": "uz",
  "extension": [ {
    "url": "https://dhp.uz/fhir/core/StructureDefinition/payment-type",
    "valueCodeableConcept": { "coding": [ {
      "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs",
      "code": "paytype-0001-0001", "display": "Bepul"
    } ] }
  } ],
  "identifier": [ { "system": "https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act", "value": "SA-2026-000247" } ],
  "status": "active",
  "intent": "order",
  "category": [
    { "coding": [ { "system": "http://snomed.info/sct", "code": "108252007" } ] },
    { "text": "Rejali nazorat" }
  ],
  "priority": "routine",
  "code": { "concept": { "text": "Ichimlik suvidan namuna olish dalolatnomasi" } },
  "subject": { "reference": "Location/example-sanitary-sampling-point" },
  "occurrenceDateTime": "2026-12-01T09:30:00+05:00",
  "authoredOn": "2026-12-01T09:45:00+05:00",
  "requester": { "reference": "PractitionerRole/example-sanitary-sampler-role" },
  "performerType": { "coding": [ {
    "system": "https://terminology.dhp.uz/fhir/integrations/CodeSystem/sanitary-lab-department-cs",
    "code": "sanlab-0001-00001", "display": "Sanitariya-gigiyena laboratoriyasi"
  } ] },
  "performer": [
    { "reference": "Organization/example-sanitary-ses-laboratory" },
    { "reference": "PractitionerRole/example-sanitary-lab-technician-role" }
  ],
  "reason": [ { "concept": { "text": "Ichimlik suvi sifatini rejali monitoring qilish" } } ],
  "supportingInfo": [ { "concept": { "text": "2026-yil uchun laboratoriya nazorati ish rejasi" } } ],
  "specimen": [ { "reference": "Specimen/example-sanitary-lab-specimen" } ],
  "note": [ { "text": "Namuna kranni 10 daqiqa ochiq qoldirgandan keyin olindi." } ]
}
```

Laboratoriya bo'limi milliy laboratoriya bo'limlaridan yoki sanitariya-gigiyena, radiologiya hamda o'ta xavfli infeksiyalar laboratoriyalari uchun [Sanitary laboratory department](CodeSystem-sanitary-lab-department-cs.html) kod tizimidan olinadi. `performer` da birinchi bo'lib SEX laboratoriyasini yuboring, laborantni esa laboratoriya namunani qabul qilgandan keyin qo'shing.

#### Rad etilgan namuna olish dalolatnomasi

Laboratoriya yoki sanitariya vrachi namunalarni rad etganda `status` ni `revoked` ga o'rnating, sababni `note` ga yozing va har bir namunaning `status` ini `unavailable` ga o'rnating:

```json
{
  "status": "revoked",
  "note": [ { "text": "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." } ]
}
```

[Tez boshlash](#quick-start) bo'limiga qarang.
