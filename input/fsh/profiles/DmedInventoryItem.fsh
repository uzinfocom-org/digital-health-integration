Profile: DMEDInventoryItem
Parent: UZCoreInventoryItem
Id: dmed-inventoryitem
Title: "DMED InventoryItem"
Description: "Integration profile for warehouse lot tracking, serials, expiries, funding sources, and traceability in DMED."
* ^status = #draft
* ^experimental = true

* identifier[inventoryItem] 1..1
* identifier[inventoryItem].value 1..1
* identifier[inventoryItem].value ^short = "Stock lot UUID assigned by the warehouse system"

* instance.location ^short = "Warehouse holding the lot"

* productReference only Reference(UZCoreMedication or UZCoreDevice)

* netContent from UnitOfPackageVS (extensible)
* netContent.value ^short = "Package size / multiplier (base units per package)"

* baseUnit from UnitOfPackageVS (extensible)
* baseUnit ^short = "Package unit from the DMED primary/secondary package lists"

* extension contains
    FundingSourceExtension named fundingSource 0..1 MS

Instance: example-dmed-inventory-item-lot
InstanceOf: DMEDInventoryItem
Title: "Example DMED InventoryItem - Ampoule Lot"
Description: "Example inventory item lot of Diclofenac 75 mg/3 ml ampoules (10 ampoules per package) in Central Pharmacy warehouse."
Usage: #example

* status = #active
* identifier[inventoryItem].value = "b9f84812-4011-47ac-a15e-5ce82d90eef1"

* productReference = Reference(Medication/example-dmed-medication-diclofenac)

* instance
  * location = Reference(Location/example-dmed-central-warehouse)
  * lotNumber = "SER2026-09"
  * expiry = "2028-12-31"

* netContent.value = 10

* baseUnit = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"

* extension[fundingSource].valueCodeableConcept = $financing-source-cs#fnncl-0001-00004 "Budget"

* responsibleOrganization[0]
  * organization = Reference(Organization/example-organization)
  * role = https://terminology.dhp.uz/fhir/core/CodeSystem/inventoryitem-responsible-organization-role-cs#other "Other"
