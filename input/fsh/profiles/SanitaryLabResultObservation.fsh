Profile: SanitaryLabResultObservation
Parent: UZCoreObservation
Id: sanitary-lab-result-observation
Title: "Sanitary Laboratory Result Observation"
Description: "Result of one indicator measured in a sample in a sanitary laboratory of the LIS SES."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^short = "Result ID in the LIS SES"
* status MS
* status ^short = "final once the sanitary doctor confirms; amended after a correction; entered-in-error when cancelled"
* category MS
* category[dhpCategory] 1..1 MS
* category[dhpCategory] = $observation-category#laboratory
* category contains researchType 1..1 MS
* category[researchType] from SanitaryResearchTypeVS (required)
* category[researchType] ^short = "What the laboratory examines: food, air, soil or water"
* code MS
* code from SanitaryLabIndicatorVS (extensible)
* code ^short = "Indicator (component) from the LIS SES indicator dictionary, with its LIS SES name in text"
* code.text MS
* subject 1..1 MS
* subject only Reference(UZCoreLocation)
* subject ^short = "Sampling object (location)"
* basedOn 1..* MS
* basedOn only Reference(SanitaryLabServiceRequest)
* specimen 1..1 MS
* specimen only Reference(SanitaryLabSpecimen)
// comment will be deleted after Substance is implemented in the FHIR core
// * focus MS
// * focus only Reference(UZCoreSubstance)
// * focus ^short = "Substance or product examined in the sample, such as drinking water or a food product"
* effective[x] only dateTime
* effective[x] MS
* effective[x] ^short = "When the sample was taken"
* issued 1..1 MS
* issued ^short = "When the sanitary doctor confirmed the result"
* performer 1..* MS
* performer only Reference(UZCoreOrganization or UZCorePractitionerRole)
* performer ^short = "Laboratory and laboratory technician"
* value[x] only Quantity or string
* value[x] MS
* value[x] ^short = "Numeric result, or text for organoleptic results"
* interpretation 0..1 MS
* interpretation ^short = "Compliance with the norm, mapped from the LIS SES complianceStatus"
* interpretation ^comment = "Map the LIS SES complianceStatus with the sanitary-lab-compliance-status-to-interpretation ConceptMap: COMPLIANT → N, BELOW → L, ABOVE → H, NON_COMPLIANT → A, UNCERTAIN → IND. Send no interpretation for UNKNOWN, NOT_APPLICABLE or an empty status."
* dataAbsentReason MS
* dataAbsentReason ^short = "not-performed when the result is missing or invalid; value[x] is then not sent"
* method MS
* method ^short = "Standard of the test method, as text"
* referenceRange MS
* referenceRange.low MS
* referenceRange.high MS
* referenceRange.text MS
* referenceRange.text ^short = "Normative document"
