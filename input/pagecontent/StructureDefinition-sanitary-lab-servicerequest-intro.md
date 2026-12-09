Sanitary Laboratory ServiceRequest is the sampling act of the LIS SES: an order to a sanitary laboratory to examine the samples of water, air, soil or food that a sanitary-epidemiological service (SES) employee took at one sampling object. It builds on [UZ Core ServiceRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-servicerequest.html). There is no patient: `subject` is the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html). The samples are [Sanitary Laboratory Specimens](StructureDefinition-sanitary-lab-specimen.html), each indicator result is a [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html), and the confirmed protocol is a [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html). [Sanitary-epidemiology forms](forms-volume-11-sanitary-epidemiology.html) describes the source forms. [Sanitary Laboratory](sanitary-laboratory.html) shows how the four profiles fit together.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Sanitary Laboratory ServiceRequest Must Have

Each sampling act has the act number (`identifier`), a `status`, the intent `order`, the category "Laboratory procedure" (SNOMED CT `108252007`), the act template (`code`), the sampling object (`subject`), the date the act was drawn up (`authoredOn`), the SES employee who took the samples (`requester`), the SES laboratory (`performer`) and at least one sample (`specimen`).

#### Each Sanitary Laboratory ServiceRequest Must Support

- the status: `active` while the samples are in the laboratory, `completed` once the sanitary doctor confirms the results, `revoked` when the laboratory or the doctor rejects them;
- the LIS SES inspection type, as text in a second `category`;
- the payment type extension and the urgency (`priority`);
- the act template name in `code.concept.text`;
- when the samples were taken (`occurrenceDateTime`);
- the laboratory department (`performerType`) from the [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html), and the laboratory technician assigned when the sample is received, as a second `performer`;
- the reason for taking the samples (`reason`) and the document that is the basis for it (`supportingInfo`), both as text;
- special sampling conditions and, for a rejected act, the rejection reason (`note`).

### Building the JSON, step by step

The complete reference instances are the [drinking water sampling act](ServiceRequest-example-sanitary-lab-servicerequest.html) and a [sampling act the laboratory rejected](ServiceRequest-example-sanitary-lab-servicerequest-revoked.html).

#### The smallest sampling act

The act number uses the fixed [sanitary sampling act number](NamingSystem-sanitary-sampling-act-number-system.html) system, and every resource names its profile in `meta.profile`:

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

The LIS SES act templates are not coded yet, so `code` carries the template name as text only.

#### A drinking water sampling act

Add the inspection type, payment type, sampling time, laboratory department, technician, reason and basis:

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

The laboratory department comes from the national laboratory sections or, for the sanitary and hygiene, radiology and especially dangerous infections laboratories, from the [Sanitary laboratory department](CodeSystem-sanitary-lab-department-cs.html) code system. Send the SES laboratory first in `performer` and add the technician once the laboratory receives the sample.

#### A rejected sampling act

When the laboratory or the sanitary doctor rejects the samples, set `status` to `revoked`, put the reason in `note`, and set each sample's `status` to `unavailable`:

```json
{
  "status": "revoked",
  "note": [ { "text": "Rad etildi: namuna steril bo'lmagan idishda yetkazildi." } ]
}
```

See [Quick Start](#quick-start).
