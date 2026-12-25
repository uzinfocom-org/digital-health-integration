Public Health Evidence Request Task records a request to collect evidence that a Ministry of Health employee creates in the PHR administration panel. The employee selects confirmed cases ([Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html)) or specimen test results ([Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-observation.html)), states the title and description, and later marks the request as completed or cancels it. The request has no assignees, deadlines or execution control, sends no notifications, and is never deleted: it stays in the list with its status. The profile is based on [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-evidence-request-task.html).

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Public Health Evidence Request Task Must Have

Each request requires a status, the intent `order`, the evidence collection request code, the title and description (both in `description`), the date the request was created, and at least one basis: a confirmed case or a specimen test result. For cases, the panel offers only confirmed ones; the profile itself does not check this. A cancelled request must state the reason "no longer needed", and a request created in error the reason "entered in error".

#### Each Public Health Evidence Request Task Must Support

- status (requested / completed / cancelled / entered-in-error)
- Ministry of Health employee who created the request
- date the request was completed or cancelled
- reason the request was cancelled (no longer needed / created in error)
- comment added when the request is marked as completed

### Building the JSON, step by step

A new request, created from a confirmed case, has the status `requested`:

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

When the evidence has been collected, the employee marks the request as completed: the date goes into `lastModified` and the comment into `note`:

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

When the request turns out to be a duplicate or to have a wrong basis, the employee cancels it as created in error; the reason is required and goes into `statusReason.concept` as a code, because `statusReason` is a CodeableReference. The status `entered-in-error` takes the SNOMED CT code `723510000`. A request that is no longer needed gets the status `cancelled` and the code `evrsn-0001-00001` from [Public health evidence request status reason](CodeSystem-public-health-evidence-request-status-reason-cs.html):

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

Full examples: [completed request](Task-example-public-health-evidence-request.html), [request created in error](Task-example-public-health-evidence-request-entered-in-error.html), [new request based on a water sample result](Task-example-public-health-evidence-request-water-sample.html).

See the [Quick Start](#quick-start) for reading and updating requests.
