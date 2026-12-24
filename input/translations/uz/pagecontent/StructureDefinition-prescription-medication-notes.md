> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

### Tez boshlash {#quick-start}

Ushbu profil uchun keng tarqalgan API o'zaro ta'sirlari. So'rovlar JWT kirish tokenini talab qiladi - qarang: [Xavfsizlik va autentifikatsiya](https://dhp.uz/fhir/core/uz/api-access.html#security). `[base]` bu [FHIR server bazaviy URL manzili](https://dhp.uz/fhir/core/uz/api-access.html#endpoints); `|` kod tizimini qiymatdan ajratadi va URL'da `%7C` sifatida kodlanishi shart.

**Dorini server id bo'yicha va uning oldingi versiyalarini o'qish**

```http
GET [base]/Medication/[id]
GET [base]/Medication/[id]/_history
```

**Qidiruv**

```http
GET [base]/Medication?identifier=https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication%7C[value]
GET [base]/Medication?identifier=https://uzpharminfo.uz/boxGroupId%7C[value]
GET [base]/Medication?code=https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs%7C005325
```

**Retsept dorisini yaratish**

```http
POST [base]/Medication
Content-Type: application/fhir+json
If-None-Exist: identifier=https://uzpharminfo.uz/boxGroupId%7C102345&lot-number:missing=true
```

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication",
      "value": "recExampleTN00001"
    },
    {
      "system": "https://uzpharminfo.uz/boxGroupId",
      "value": "102345"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  }
}
```

**Topshirilgan partiyani yaratish**

```http
POST [base]/Medication
Content-Type: application/fhir+json
If-None-Exist: identifier=https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication%7CrecExampleTN00001-00b02da8fa99ecf7c5fb6ddf1919e987f21dfd7ddb5b5d53bcbd01044e7e37d7
```

```json
{
  "resourceType": "Medication",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/prescription-medication"
    ],
    "source": "https://dhp.uz/fhir/source/dmed"
  },
  "language": "en",
  "identifier": [
    {
      "use": "official",
      "system": "https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication",
      "value": "recExampleTN00001-00b02da8fa99ecf7c5fb6ddf1919e987f21dfd7ddb5b5d53bcbd01044e7e37d7"
    },
    {
      "system": "https://uzpharminfo.uz/boxGroupId",
      "value": "102345"
    }
  ],
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs",
        "code": "005325",
        "display": "paracetamol"
      }
    ]
  },
  "status": "active",
  "doseForm": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/medication-doseform-cs",
        "code": "TAB101",
        "display": "tablets"
      }
    ]
  },
  "batch": {
    "lotNumber": "PCM-0926",
    "expirationDate": "2028-08-31"
  }
}
```

Savdo nomi Farmatsevtika qo'mitasi reyestrining box group ID si bo'yicha partiya raqami bo'lmagan Medication resurslari orasidan topiladi: reyestr mahsulotni shu identifikator bilan, lekin DMED kalitisiz yuklaydi, shuning uchun DMED kaliti bo'yicha shart dublikat yaratar edi. Partiyada mahsulot bilan bir xil box group ID bor, shuning uchun partiya o'z DMED kaliti bo'yicha topiladi: savdo nomining Airtable yozuvi identifikatori, defis va partiya raqamining kichik harfli o'n oltilik SHA-256 qiymati; partiya raqami aynan DMED dagi kabi, UTF-8 da olinadi. Shunda partiyaning barcha dori berishlari bir xil Medication ga murojaat qiladi. `If-None-Exist` yaratishni biznes identifikatoriga shartli qiladi: shu identifikatorli resurs allaqachon mavjud bo'lsa, server ikkinchisini yaratmaydi, shuning uchun takroriy yetkazish xavfsiz. Tranzaksiya Bundle ida xuddi shu so'rov `entry.request.ifNoneExist` da beriladi, [retsept tranzaksiyasi](Bundle-example-prescription-transaction.html) dagi kabi.

Qo'llab-quvvatlanadigan qidiruv parametrlarining to'liq ro'yxati [CapabilityStatement](https://dhp.uz/fhir/core/uz/CapabilityStatement-DHPCapabilityStatement.html) da keltirilgan.

### Bog'liq bo'limlar

- [UZ Core Medication](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-medication.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Dorini tanlash](prescription.html#choosing-the-medicine) &middot; [Ma'lumotlarni yuborish](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/uz/must-support.html) &middot; [Umumiy tavsiyalar](https://dhp.uz/fhir/core/uz/general-guidance.html)
