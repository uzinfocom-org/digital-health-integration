> **Машинный перевод, требуется проверка человеком.** Эта страница автоматически переведена с английского языка с помощью искусственного интеллекта и пока не проверена редактором. При любых расхождениях приоритет имеет оригинальная англоязычная версия.

Public Health Evidence Request Task фиксирует запрос на сбор доказательств, который сотрудник Минздрава создаёт в административной панели PHR. Сотрудник выбирает подтверждённые случаи ([Condition](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-condition.html)) или результаты исследований проб ([Observation](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-observation.html)), указывает тему и описание, а затем отмечает выполнение запроса или отменяет его. У запроса нет исполнителей, сроков и контроля исполнения, уведомления не отправляются, запрос не удаляется: он остаётся в списке со своим статусом. Профиль основан на [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-evidence-request-task.html).

### Обязательные элементы и Must Support

Приведённые ниже элементы должны всегда присутствовать (обязательные) или должны поддерживаться при наличии данных ([Must Support](https://dhp.uz/fhir/core/ru/must-support.html)) - не все они являются обязательными, но ваша система должна заполнять каждый элемент Must Support, когда у неё есть соответствующие данные, и обрабатывать его при получении. Это человекочитаемая сводка; [формальные представления](#profile) ниже дают точные кардинальности, типы и терминологические связки.

#### Каждый Public Health Evidence Request Task должен содержать

Каждый запрос содержит статус, намерение `order`, код запроса на сбор доказательств, тему и описание (оба в `description`), дату создания запроса и хотя бы одно основание: подтверждённый случай или результат исследования пробы. Что касается случаев, панель предлагает только подтверждённые; сам профиль это не проверяет. Отменённый запрос должен содержать причину «больше не нужен», а запрос, созданный ошибочно, - причину «создан ошибочно».

#### Каждый Public Health Evidence Request Task должен поддерживать

- статус (requested / completed / cancelled / entered-in-error)
- сотрудника Минздрава, создавшего запрос
- дату выполнения или отмены запроса
- причину отмены запроса (больше не нужен / создан ошибочно)
- комментарий при отметке о выполнении

### Сборка JSON по шагам

Новый запрос, созданный по подтверждённому случаю, имеет статус `requested`:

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

Когда доказательства собраны, сотрудник отмечает запрос выполненным: дата передаётся в `lastModified`, комментарий - в `note`:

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

Если запрос оказался дубликатом или создан с неверным основанием, сотрудник отменяет его как созданный ошибочно; причина обязательна и передаётся кодом в `statusReason.concept`, так как `statusReason` имеет тип CodeableReference. Для статуса `entered-in-error` используется код SNOMED CT `723510000`. Запрос, который больше не нужен, получает статус `cancelled` и код `evrsn-0001-00001` из справочника [Public health evidence request status reason](CodeSystem-public-health-evidence-request-status-reason-cs.html):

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

Полные примеры: [выполненный запрос](Task-example-public-health-evidence-request.html), [запрос, созданный ошибочно](Task-example-public-health-evidence-request-entered-in-error.html), [новый запрос по результату исследования пробы воды](Task-example-public-health-evidence-request-water-sample.html).

Чтение и обновление запросов — в разделе [Quick Start](#quick-start).
