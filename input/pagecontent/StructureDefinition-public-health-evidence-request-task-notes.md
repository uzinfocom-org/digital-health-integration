### Quick Start {#quick-start}

Requests require a JWT access token. `[base]` is the FHIR server base URL, and `%7C` encodes the separator between a code system and value. See [UZ Core API access](https://dhp.uz/fhir/core/en/api-access.html).

```http
GET [base]/Task/[id]
GET [base]/Task/[id]/_history
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request
GET [base]/Task?code=https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs%7Cevidence-request&status=requested
```

Create:

```http
POST [base]/Task
Content-Type: application/fhir+json
```

Mark as completed or cancel: read the request, change `status`, set `lastModified` to the date, add `note` or `statusReason`, and send it back:

```http
PUT [base]/Task/[id]
Content-Type: application/fhir+json
If-Match: W/"[versionId]"
```

See the [CapabilityStatement](https://dhp.uz/fhir/core/en/CapabilityStatement-DHPCapabilityStatement.html) for the full list of supported search parameters.

### Related

- [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-evidence-request-task.html)
