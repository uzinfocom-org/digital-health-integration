Sanitary Laboratory Result Observation is the result of one indicator measured in a sample of water, air, soil or food in a sanitary laboratory of the LIS SES, such as residual chlorine or nitrates in drinking water. It builds on [UZ Core Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-observation.html). The result belongs to the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html), points to the [sampling act](StructureDefinition-sanitary-lab-servicerequest.html) and the [sample](StructureDefinition-sanitary-lab-specimen.html), and is listed in the [report](StructureDefinition-sanitary-lab-diagnosticreport.html) of that sample. [Sanitary Laboratory](sanitary-laboratory.html) shows how the four profiles fit together.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Sanitary Laboratory Result Observation Must Have

Each result has the LIS SES result ID (`identifier`), a `status`, the category `laboratory` and a research type category from [Sanitary research types](ValueSet-sanitary-research-type-vs.html) (food, air, soil or water), the indicator (`code`), the sampling object (`subject`), the sampling act (`basedOn`), the sample (`specimen`), the time the sanitary doctor confirmed it (`issued`) and the laboratory (`performer`).

#### Each Sanitary Laboratory Result Observation Must Support

- the status: `final` once the sanitary doctor confirms, `amended` after a correction, `entered-in-error` when cancelled;
- the indicator from the [Sanitary laboratory indicator](ValueSet-sanitary-lab-indicator-vs.html) value set, with its LIS SES name in `code.text`;
- the substance or product examined in the sample (`focus`), a [UZ Core Substance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-substance.html) with the sample number;
- when the sample was taken (`effectiveDateTime`) and the laboratory technician, as a second `performer`;
- the result: a Quantity, or a string for organoleptic results (`value[x]`), or `dataAbsentReason` `not-performed` when the result is missing or invalid;
- compliance with the norm (`interpretation`);
- the standard of the test method, as text (`method`);
- the norm: `referenceRange.low`, `referenceRange.high` and the normative document in `referenceRange.text`.

### Compliance with the norm

Map the LIS SES `complianceStatus` of the result to `interpretation` with the [compliance status ConceptMap](ConceptMap-sanitary-lab-compliance-status-to-interpretation.html):

| LIS SES `complianceStatus` | `interpretation` ([v3-ObservationInterpretation](http://terminology.hl7.org/CodeSystem/v3-ObservationInterpretation)) |
|---|---|
| `COMPLIANT` | `N` Normal |
| `BELOW` | `L` Low |
| `ABOVE` | `H` High |
| `NON_COMPLIANT` | `A` Abnormal |
| `UNCERTAIN` | `IND` Indeterminate, only for a qualitative outcome the test could not classify |
| `UNKNOWN`, `NOT_APPLICABLE` or empty | no interpretation |

### Building the JSON, step by step

The complete reference instances are [residual chlorine below the norm](Observation-example-sanitary-lab-result-residual-chlorine.html) and [nitrates within the norm](Observation-example-sanitary-lab-result-nitrates.html).

#### The smallest result

The result ID uses the fixed [sanitary laboratory result number](NamingSystem-sanitary-lab-result-number-system.html) system:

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

#### A result below the norm

Add the technician, the norm, the method and the interpretation. Residual chlorine of 0.2 mg/l against a norm of 0.3-0.5 mg/l has `complianceStatus` `BELOW`, sent as `L`:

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

`focus` points to the examined substance, a [UZ Core Substance](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-substance.html) with the same sample number as the Specimen. For a food product it also carries the manufacturer and batch.

For an organoleptic result such as smell or colour, send the text in `valueString`. When the result is missing or invalid, leave out `value[x]` and send `dataAbsentReason` `not-performed`.

See [Quick Start](#quick-start).
