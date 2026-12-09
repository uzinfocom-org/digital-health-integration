### Quick Start {#quick-start}

Common API interactions for this profile. Requests require a JWT access token - see [Security and authentication](https://dhp.uz/fhir/core/en/api-access.html#security). `[base]` is the [FHIR server base URL](https://dhp.uz/fhir/core/en/api-access.html#endpoints); `|` separates a code system from its value and must be URL-encoded as `%7C`.

**Read a sampling act by server id**

```
GET [base]/ServiceRequest/[id]
```

**Search**

```
GET [base]/ServiceRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act%7C[value]
GET [base]/ServiceRequest?subject=Location/[id]&status=active
GET [base]/ServiceRequest?performer=Organization/[id]&authored=ge2026-12-01
```

**Fetch a sampling act with its samples and report**

```
GET [base]/ServiceRequest?identifier=https://dhp.uz/fhir/core/sid/doc/uz/sanitary-sampling-act%7C[value]&_include=ServiceRequest:specimen&_revinclude=DiagnosticReport:based-on
```

**Create a sampling act**

```
POST [base]/ServiceRequest
```

**Update a sampling act** (e.g. add the technician, or set `status` to `completed` or `revoked`)

```
PUT [base]/ServiceRequest/[id]
If-Match: W/"2"
```

Use the version received from the server in `If-Match` when updating. See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html#ServiceRequest1-13) for the full list of supported search parameters.

### Related

- [UZ Core ServiceRequest](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-servicerequest.html) &middot; [UZ Core Location](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html)
- [Sanitary Laboratory Specimen](StructureDefinition-sanitary-lab-specimen.html) &middot; [Sanitary Laboratory Result Observation](StructureDefinition-sanitary-lab-result-observation.html) &middot; [Sanitary Laboratory DiagnosticReport](StructureDefinition-sanitary-lab-diagnosticreport.html)
- [Sanitary laboratory departments](ValueSet-sanitary-lab-department-vs.html) &middot; [Sanitary sampling act number](NamingSystem-sanitary-sampling-act-number-system.html) &middot; [Sanitary-epidemiology forms](forms-volume-11-sanitary-epidemiology.html)
