Profile: SanitaryLabDiagnosticReport
Parent: UZCoreDiagnosticReport
Id: sanitary-lab-diagnosticreport
Title: "Sanitary Laboratory DiagnosticReport"
Description: "Examination report of one sample in the LIS SES: the indicator results and the conclusion of the sanitary doctor."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^short = "Report (sample) number in the LIS SES"
* basedOn 1..* MS
* basedOn only Reference(SanitaryLabServiceRequest)
* basedOn ^short = "Sampling act"
* status MS
* status ^short = "final once the sanitary doctor confirms; amended after a correction; entered-in-error when cancelled"
* category 2..* MS
* category[dhpCategory] 1..1 MS
* category[dhpCategory] = $diagnostic-report-service-category#LAB
* category contains researchType 1..1 MS
* category[researchType] from SanitaryResearchTypeVS (required)
* category[researchType] ^short = "What the laboratory examines: food, air, soil or water"
* code MS
* code from SanitaryLabReportTypeVS (extensible)
* code ^short = "Report type of the LIS SES journal template for water, air, soil or food, with the journal template name in text"
* code.text MS
* subject 1..1 MS
* subject only Reference(UZCoreLocation)
* subject ^short = "Sampling object (location)"
* effective[x] only dateTime
* effective[x] MS
* effective[x] ^short = "When the sample was taken"
* issued 1..1 MS
* issued ^short = "When the sanitary doctor confirmed the report"
* performer 1..* MS
* performer only Reference(UZCoreOrganization)
* performer ^short = "SES laboratory that did the examination"
* resultsInterpreter 1..* MS
* resultsInterpreter only Reference(UZCorePractitionerRole)
* resultsInterpreter ^short = "Sanitary doctor who confirmed the results"
* specimen 1..* MS
* specimen only Reference(SanitaryLabSpecimen)
* result 1..* MS
* result only Reference(SanitaryLabResultObservation)
* result ^short = "Indicator results of the sample"
* conclusion MS
* conclusion ^short = "Conclusion of the sanitary doctor"
