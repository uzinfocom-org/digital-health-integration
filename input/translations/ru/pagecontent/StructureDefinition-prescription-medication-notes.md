> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

### Быстрый старт {#quick-start}

Типичные API-взаимодействия для данного профиля. Запросы требуют JWT-токена доступа - см. [Безопасность и аутентификация](https://dhp.uz/fhir/core/ru/api-access.html#security). `[base]` - это [базовый URL FHIR-сервера](https://dhp.uz/fhir/core/ru/api-access.html#endpoints); `|` отделяет кодовую систему от значения и должен быть URL-кодирован как `%7C`.

**Чтение лекарства по серверному id и его предыдущих версий**

```http
GET [base]/Medication/[id]
GET [base]/Medication/[id]/_history
```

**Поиск**

```http
GET [base]/Medication?identifier=https://dhp.uz/fhir/core/sid/prd/uz/dmed-medication%7C[value]
GET [base]/Medication?identifier=https://uzpharminfo.uz/boxGroupId%7C[value]
GET [base]/Medication?code=https://terminology.dhp.uz/fhir/core/CodeSystem/inn-medication-name-cs%7C005325
```

**Создание лекарства рецепта**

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

**Создание выданной партии**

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

Торговое наименование ищется по box group ID реестра Фармкомитета среди Medication без номера партии: реестр загружает препарат с этим идентификатором, но без ключа DMED, поэтому условие по ключу DMED создало бы дубль. У партии тот же box group ID, что и у препарата, поэтому партия ищется по своему ключу DMED: идентификатор записи Airtable торгового наименования, дефис и SHA-256 номера партии строчными шестнадцатеричными цифрами; номер партии берётся точно как в DMED, в UTF-8. Тогда все отпуски партии ссылаются на один и тот же Medication. `If-None-Exist` делает создание условным по бизнес-идентификатору: если ресурс с таким идентификатором уже существует, сервер не создаёт второй, поэтому повторная доставка безопасна. В транзакционном Bundle тот же запрос указывается в `entry.request.ifNoneExist`, как в [транзакции рецепта](Bundle-example-prescription-transaction.html).

Полный список поддерживаемых параметров поиска приведён в [CapabilityStatement](https://dhp.uz/fhir/core/ru/CapabilityStatement-DHPCapabilityStatement.html).

### Связанные разделы

- [UZ Core Medication](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-medication.html) &middot; [Prescription MedicationRequest](StructureDefinition-prescription-medicationrequest.html) &middot; [Prescription Provenance](StructureDefinition-prescription-provenance.html) &middot; [Prescription MedicationDispense](StructureDefinition-prescription-medicationdispense.html) &middot; [Prescription MedicationAdministration](StructureDefinition-prescription-medicationadministration.html)
- [Выбор лекарства](prescription.html#choosing-the-medicine) &middot; [Отправка данных](prescription.html#sending-the-data)
- [Must Support](https://dhp.uz/fhir/core/ru/must-support.html) &middot; [Общие рекомендации](https://dhp.uz/fhir/core/ru/general-guidance.html)
