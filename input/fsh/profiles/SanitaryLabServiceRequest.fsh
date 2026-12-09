Profile: SanitaryLabServiceRequest
Parent: UZCoreServiceRequest
Id: sanitary-lab-servicerequest
Title: "Sanitary Laboratory ServiceRequest"
Description: "Sampling act of the LIS SES: an order to a sanitary laboratory to examine the samples taken at one sampling object."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^short = "Act number in the LIS SES"
* status MS
* status ^short = "active while the samples are in the laboratory; completed once the sanitary doctor confirms; revoked when the laboratory or the doctor rejects them"
* intent = #order
* category[dhpCategory] 1..1 MS
* category[dhpCategory] = $sct#108252007 "Laboratory procedure"
* category ^short = "Laboratory procedure; the LIS SES inspection type goes in category.text of a second element"
* extension[paymentType] MS
* priority MS
* code 1..1 MS
* code.concept.text MS
* code ^short = "Act template of the LIS SES, as text"
* subject only Reference(UZCoreLocation)
* subject MS
* subject ^short = "Sampling object (location)"
* occurrence[x] only dateTime
* occurrence[x] MS
* occurrence[x] ^short = "When the sample was taken"
* authoredOn 1..1 MS
* requester 1..1 MS
* requester only Reference(UZCorePractitionerRole)
* requester ^short = "SES employee who took the samples"
* performerType MS
* performerType from SanitaryLabDepartmentVS (extensible)
* performerType ^short = "Laboratory department: lab-categories-cs or sanitary-lab-department-cs code"
* performer 1..* MS
* performer only Reference(UZCoreOrganization or UZCorePractitionerRole)
* performer ^short = "SES laboratory, then the laboratory technician assigned when the sample is received"
* reason MS
* reason ^short = "Reason for taking the samples, as text"
* supportingInfo MS
* supportingInfo ^short = "Document that is the basis for taking the samples, as text"
* specimen 1..* MS
* specimen only Reference(SanitaryLabSpecimen)
* note MS
* note ^short = "Special sampling conditions and additional information; the rejection reason when status is revoked"
