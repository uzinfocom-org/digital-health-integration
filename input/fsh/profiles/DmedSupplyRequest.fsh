Profile: DMEDSupplyRequest
Parent: UZCoreSupplyRequest
Id: dmed-supplyrequest
Title: "DMED SupplyRequest"
Description: "Integration profile for department requisition line items (1 resource per requested line) in DMED."
* ^status = #draft
* ^experimental = true

* identifier[request] ^short = "Unique identifier of the requisition line"
* identifier[request].value 1..1
* identifier[request].value ^short = "Requisition line UUID"

* extension[groupIdentifier].valueIdentifier.value ^short = "Requisition document number"

* requester only Reference(UZCorePractitioner)

* deliverFrom only Reference(UZCoreLocation or UZCoreOrganization)
* deliverFrom ^short = "Source warehouse or clinic"

* deliverTo only Reference(UZCoreLocation or UZCoreOrganization)
* deliverTo ^short = "Requesting warehouse or clinic"

* item only CodeableReference(UZCoreMedication)
* item ^short = "Requested medication"

* quantity from UnitOfPackageVS (extensible)
* quantity.value ^short = "Requested quantity in package units"

* extension contains
    FundingSourceExtension named fundingSource 0..1 MS

Instance: example-dmed-supply-request-line1
InstanceOf: DMEDSupplyRequest
Title: "Example DMED SupplyRequest - Line Item 1"
Description: "Surgery department requisition line for 50 ampoules of diclofenac from the central pharmacy warehouse, completed when the department received the transfer of 40."
Usage: #example

* status = #completed

* identifier[request].value = "019a4b70-1a2b-7c3d-8e4f-5a6b7c8d9e01"
* extension[groupIdentifier].valueIdentifier.value = "DMED-REQ-2026-00412"

* authoredOn = "2026-10-28T09:15:00Z"

* requester = Reference(Practitioner/example-practitioner)

* deliverFrom = Reference(Location/example-dmed-central-warehouse)

* deliverTo = Reference(Location/example-dmed-department-warehouse)

* item.reference = Reference(Medication/example-dmed-medication-diclofenac)

* quantity = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
* quantity.value = 50

* extension[fundingSource].valueCodeableConcept = $financing-source-cs#fnncl-0001-00004 "Budget"
