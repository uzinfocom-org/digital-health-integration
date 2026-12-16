Profile: PublicHealthLabSpecimen
Parent: UZCoreSpecimen
Id: public-health-lab-specimen
Title: "Public Health Laboratory Specimen"
Description: "Sample of water, air, soil or food taken by the SES at a sampling object and examined in a public health laboratory."
* ^status = #draft
* ^experimental = true

* identifier 1..* MS
* identifier ^short = "Sample number (QR code) in the LIS SES"
* accessionIdentifier MS
* accessionIdentifier ^short = "Registration number of the sample in the laboratory, set when the sample is received"
* status 1..1 MS
* status ^short = "available when taken or received; unavailable when rejected"
* type 1..1 MS
* type from SubstanceNamesVS (extensible)
* type ^short = "Sample name: a SNOMED CT concept or a national substance-names-cs code, with the LIS SES name in text"
* type.text MS
* subject 1..1 MS
* subject only Reference(UZCoreLocation)
* subject ^short = "Sampling object: the LIS SES sends the object address in display; the PHR manager adds the Location reference"
* subject.display MS
* receivedTime MS
* request 1..* MS
* request only Reference(PublicHealthLabServiceRequest)
* request ^short = "Sampling act"
* collection 1..1 MS
* collection.collector MS
* collection.collector only Reference(UZCorePractitionerRole)
* collection.collected[x] 1..1 MS
* collection.collected[x] only dateTime
* collection.quantity MS
* note MS
* note ^short = "Delivery and storage conditions, preservation, packaging, brand and batch"
