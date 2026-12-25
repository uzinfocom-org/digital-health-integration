> **Mashina tarjimasi, inson tomonidan tekshirilishi zarur.** Ushbu sahifa ingliz tilidan sun'iy intellekt yordamida avtomatik tarjima qilingan va hali muharrir tomonidan tekshirilmagan. Har qanday nomuvofiqlikda asl inglizcha versiya ustuvor hisoblanadi.

Public Health Evidence Request Task Sog'liqni saqlash vazirligi xodimi PHR boshqaruv panelida yaratadigan dalil yig'ish so'rovini qayd etadi. Xodim tasdiqlangan holatlarni ([Condition](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-condition.html)) yoki namuna tadqiqoti natijalarini ([Observation](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-observation.html)) tanlaydi, mavzu va tavsifni yozadi, keyin so'rovni bajarildi deb belgilaydi yoki bekor qiladi. So'rovda ijrochi, muddat va ijro nazorati yo'q, bildirishnoma yuborilmaydi, so'rov o'chirilmaydi: u ro'yxatda o'z holati bilan qoladi. Profil [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-evidence-request-task.html) asosida tuzilgan.

### Majburiy va Must Support elementlar

Quyidagi elementlar har doim mavjud bo'lishi (majburiy) yoki ma'lumot mavjud bo'lganda qo'llab-quvvatlanishi shart ([Must Support](https://dhp.uz/fhir/core/uz/must-support.html)) - hammasi talab qilinmaydi, lekin tizimingiz har bir Must Support elementini ma'lumotga ega bo'lganda to'ldirishi va qabul qilishda uni qayta ishlashi shart. Bu inson o'qiy oladigan xulosa; quyidagi [rasmiy ko'rinishlar](#profile) aniq kardinalliklar, turlar va terminologiya bog'lanishlarini beradi.

#### Har bir Public Health Evidence Request Task quyidagilarga ega bo'lishi shart

Har bir so'rovda holat, `order` niyati, dalil yig'ish so'rovi kodi, mavzu va tavsif (ikkalasi `description` da), so'rov yaratilgan sana va kamida bitta asos bo'ladi: tasdiqlangan holat yoki namuna tadqiqoti natijasi. Holatlar bo'yicha panel faqat tasdiqlanganlarini taklif qiladi; profilning o'zi buni tekshirmaydi. Bekor qilingan so'rovda «endi kerak emas», xato yaratilgan so'rovda «xato yaratilgan» sababi ko'rsatilishi shart.

#### Har bir Public Health Evidence Request Task quyidagilarni qo'llab-quvvatlashi shart

- holat (requested / completed / cancelled / entered-in-error)
- so'rovni yaratgan Sog'liqni saqlash vazirligi xodimi
- so'rov bajarilgan yoki bekor qilingan sana
- so'rovni bekor qilish sababi (endi kerak emas / xato yaratilgan)
- bajarildi deb belgilashda yoziladigan izoh

### JSON'ni bosqichma-bosqich tuzish

Tasdiqlangan holat bo'yicha yaratilgan yangi so'rov `requested` holatida bo'ladi:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/public-health-evidence-request-task"
    ]
  },
  "language": "uz",
  "status": "requested",
  "intent": "order",
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
        "code": "evidence-request",
        "display": "Dalil yig'ish so'rovi"
      }
    ]
  },
  "description": "Oshxonada ichak infeksiyasi: ovqat va suv namunalarini olish, xodimlarni tekshirish",
  "authoredOn": "2026-11-18",
  "requester": {
    "reference": "PractitionerRole/example-public-health-ministry-employee-role"
  },
  "input": [
    {
      "type": {
        "coding": [
          {
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
            "code": "evidence-basis",
            "display": "Dalil yig'ish so'rovining asosi"
          }
        ]
      },
      "valueReference": {
        "reference": "Condition/example-public-health-case"
      }
    }
  ]
}
```

Dalillar yig'ilgach, xodim so'rovni bajarildi deb belgilaydi: sana `lastModified` ga, izoh `note` ga yoziladi:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/public-health-evidence-request-task"
    ]
  },
  "language": "uz",
  "status": "completed",
  "intent": "order",
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
        "code": "evidence-request",
        "display": "Dalil yig'ish so'rovi"
      }
    ]
  },
  "description": "Oshxonada ichak infeksiyasi: ovqat va suv namunalarini olish, xodimlarni tekshirish",
  "authoredOn": "2026-11-18",
  "requester": {
    "reference": "PractitionerRole/example-public-health-ministry-employee-role"
  },
  "lastModified": "2026-11-25",
  "input": [
    {
      "type": {
        "coding": [
          {
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
            "code": "evidence-basis",
            "display": "Dalil yig'ish so'rovining asosi"
          }
        ]
      },
      "valueReference": {
        "reference": "Condition/example-public-health-case"
      }
    }
  ],
  "note": [
    {
      "text": "Namunalar olindi, natijalar LIS SESda"
    }
  ]
}
```

So'rov takroriy yoki noto'g'ri asos bilan yaratilgan bo'lsa, xodim uni xato yaratilgan deb bekor qiladi; sabab majburiy va `statusReason.concept` ga kod bilan yoziladi, chunki `statusReason` CodeableReference turiga ega. `entered-in-error` holati uchun SNOMED CT `723510000` kodi ishlatiladi. Endi kerak bo'lmagan so'rov `cancelled` holatini va [Public health evidence request status reason](CodeSystem-public-health-evidence-request-status-reason-cs.html) ma'lumotnomasidagi `evrsn-0001-00001` kodini oladi:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/public-health-evidence-request-task"
    ]
  },
  "language": "uz",
  "status": "entered-in-error",
  "statusReason": {
    "concept": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "723510000",
          "display": "Entered in error"
        }
      ]
    }
  },
  "intent": "order",
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
        "code": "evidence-request",
        "display": "Dalil yig'ish so'rovi"
      }
    ]
  },
  "description": "Oshxonada ichak infeksiyasi bo'yicha takroriy so'rov",
  "authoredOn": "2026-11-18",
  "requester": {
    "reference": "PractitionerRole/example-public-health-ministry-employee-role"
  },
  "lastModified": "2026-11-19",
  "input": [
    {
      "type": {
        "coding": [
          {
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
            "code": "evidence-basis",
            "display": "Dalil yig'ish so'rovining asosi"
          }
        ]
      },
      "valueReference": {
        "reference": "Condition/example-public-health-case"
      }
    }
  ]
}
```

To'liq misollar: [bajarilgan so'rov](Task-example-public-health-evidence-request.html), [xato yaratilgan so'rov](Task-example-public-health-evidence-request-entered-in-error.html), [suv namunasi natijasi bo'yicha yangi so'rov](Task-example-public-health-evidence-request-water-sample.html).

So'rovlarni o'qish va yangilash — [Quick Start](#quick-start) bo'limida.
