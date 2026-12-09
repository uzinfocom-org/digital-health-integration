Sanitary Laboratory DiagnosticReport is the examination report (protocol) of one sample in the LIS SES: it lists the indicator results and carries the conclusion of the sanitary doctor who confirmed them. It builds on [UZ Core DiagnosticReport](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-diagnostic-report.html). The report belongs to the sampling object, a [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html), and links the [sampling act](StructureDefinition-sanitary-lab-servicerequest.html), the [sample](StructureDefinition-sanitary-lab-specimen.html) and its [indicator results](StructureDefinition-sanitary-lab-result-observation.html). [Sanitary Laboratory](sanitary-laboratory.html) shows how the four profiles fit together.

### Mandatory and Must Support data elements

The elements below must always be present (mandatory) or must be supported when the data is available ([Must Support](https://dhp.uz/fhir/core/en/must-support.html)) - not all are required, but your system must populate each Must Support element when it has the data and process it on receipt. This is the human-readable summary; the [formal views](#profile) below give the exact cardinalities, types, and terminology bindings.

#### Each Sanitary Laboratory DiagnosticReport Must Have

Each report has the report number (`identifier`), the sampling act (`basedOn`), a `status`, the category `LAB` and a research type category from [Sanitary research types](ValueSet-sanitary-research-type-vs.html), the report type (`code`), the sampling object (`subject`), the time the sanitary doctor confirmed it (`issued`), the SES laboratory (`performer`), the sanitary doctor (`resultsInterpreter`), the sample (`specimen`) and at least one indicator result (`result`).

#### Each Sanitary Laboratory DiagnosticReport Must Support

- the status: `final` once the sanitary doctor confirms, `amended` after a correction, `entered-in-error` when cancelled;
- the report type from [Sanitary laboratory report types](ValueSet-sanitary-lab-report-type-vs.html), with the LIS SES journal template name in `code.text`;
- when the sample was taken (`effectiveDateTime`);
- the conclusion of the sanitary doctor (`conclusion`).

### Building the JSON, step by step

The complete reference instance is the [drinking water report](DiagnosticReport-example-sanitary-lab-diagnosticreport.html).

#### The smallest report

The report number uses the fixed [sanitary laboratory report number](NamingSystem-sanitary-lab-report-number-system.html) system:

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

Water, soil and food reports use the UZ Core report types; the air report uses the [Sanitary laboratory report type](CodeSystem-sanitary-lab-report-type-cs.html) code system.

#### A drinking water report with a conclusion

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

Send the report, its results and the updated sampling act together in a transaction Bundle, and set the sampling act to `completed` once the sanitary doctor confirms the report.

See [Quick Start](#quick-start).
