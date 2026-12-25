Invariant: pher-1
Description: "A cancelled evidence request must state the reason 'no longer needed'"
Severity: #error
Expression: "status = 'cancelled' implies statusReason.concept.coding.where(system = 'https://terminology.dhp.uz/fhir/integrations/CodeSystem/public-health-evidence-request-status-reason-cs' and code = 'evrsn-0001-00001').exists()"

Invariant: pher-2
Description: "An evidence request created in error must state the reason 'entered in error'"
Severity: #error
Expression: "status = 'entered-in-error' implies statusReason.concept.coding.where(system = 'http://snomed.info/sct' and code = '723510000').exists()"

Profile: PublicHealthEvidenceRequestTask
Parent: UZCoreEvidenceRequestTask
Id: public-health-evidence-request-task
Title: "Public Health Evidence Request Task"
Description: "Evidence collection request that a Ministry of Health employee creates in the PHR administration panel from selected confirmed cases or specimen test results, and later marks as completed or cancels"
* ^experimental = true
* ^status = #draft
* ^date = "2026-12-25"

* status from PublicHealthEvidenceRequestStatusVS (required)

* authoredOn 1..1
* authoredOn ^short = "Date the request was created; shown in the list of requests"

* statusReason from PublicHealthEvidenceRequestStatusReasonVS (required)
* statusReason ^short = "Reason the request was cancelled: no longer needed or created in error"

* obeys pher-1 and pher-2
