// DMED Sklad warehouse: the medicine, the supporting warehouses and the stock records that
// the profile files' own examples do not cover (receipt, transfer in, consumption).

Instance: example-dmed-medication-diclofenac
InstanceOf: UZCoreMedication
Title: "Example DMED Medication - Diclofenac 75 mg/3 ml"
Description: "Diclofenac 75 mg/3 ml solution for injection in ampoules, as registered by the Pharmaceutical Committee."
Usage: #example

* status = #active

* identifier[uzpharmBoxGroupID].value = "48213"
* identifier[globalTradeItemID].value = "04780001234562"

* code
  * text = "ДИКЛОФЕНАК 75 мг/3 мл"
  * coding = $atc#M01AB05 "diclofenac"

* doseForm = $medication-doseform-cs#SOL123 "inyeksiya uchun eritma"

* ingredient[0]
  * item.concept.text = "Диклофенак натрия"
  * strengthRatio
    * numerator = 75 'mg' "mg"
    * denominator = 3 'mL' "mL"

* marketingAuthorizationHolder = Reference(Organization/example-organization)

Instance: example-dmed-central-warehouse
InstanceOf: UZCoreLocation
Title: "Example DMED Location - Central Pharmacy Warehouse"
Description: "Central pharmacy warehouse of the clinic, which receives medicines from suppliers and issues them to departments."
Usage: #example
* status = #active
* mode = #instance
* name = "Central pharmacy warehouse"
* managingOrganization = Reference(Organization/example-organization)

Instance: example-dmed-department-warehouse
InstanceOf: UZCoreLocation
Title: "Example DMED Location - Surgery Department Warehouse"
Description: "Warehouse of the surgery department, stocked from the central pharmacy warehouse."
Usage: #example
* status = #active
* mode = #instance
* name = "Surgery department warehouse"
* managingOrganization = Reference(Organization/example-organization)
* partOf = Reference(Location/example-dmed-central-warehouse)

Instance: example-dmed-inventory-item-department-lot
InstanceOf: DMEDInventoryItem
Title: "Example DMED InventoryItem - Department Lot"
Description: "The part of lot SER2026-09 that the surgery department warehouse holds after the transfer from the central pharmacy warehouse."
Usage: #example
* status = #active
* identifier[inventoryItem].value = "c4a1d2e3-5f60-4b7a-9c8d-1e2f3a4b5c6d"
* productReference = Reference(Medication/example-dmed-medication-diclofenac)
* instance
  * location = Reference(Location/example-dmed-department-warehouse)
  * lotNumber = "SER2026-09"
  * expiry = "2028-12-31"
* netContent.value = 10
* baseUnit = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
* extension[fundingSource].valueCodeableConcept = $financing-source-cs#fnncl-0001-00004 "Budget"

Instance: example-dmed-inventory-report-receipt
InstanceOf: DMEDInventoryReport
Title: "Example DMED InventoryReport - Receipt"
Description: "Balance of the central pharmacy lot after 160 ampoules were received from the supplier."
Usage: #example
* status = #active
* countType = #snapshot
* operationType = $inventory-operation-type-cs#invop-0001-00001 "Addition"
* operationTypeReason = $inventory-operation-reason-cs#invrs-0001-00004 "New receipt"
* identifier[inventoryReport].value = "019a4b60-0b1c-7d2e-8f3a-4b5c6d7e8f90"
* reportedDateTime = "2026-10-27T11:00:00Z"
* reporter = Reference(Practitioner/example-practitioner)
* inventoryListing[0]
  * location = Reference(Location/example-dmed-central-warehouse)
  * item[0]
    * item.reference = Reference(InventoryItem/example-dmed-inventory-item-lot)
    * quantity = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
    * quantity.value = 160

Instance: example-dmed-inventory-report-transfer-in
InstanceOf: DMEDInventoryReport
Title: "Example DMED InventoryReport - Transfer In"
Description: "Balance of the surgery department lot after it received 40 ampoules from the central pharmacy warehouse."
Usage: #example
* status = #active
* countType = #snapshot
* operationType = $inventory-operation-type-cs#invop-0001-00001 "Addition"
* operationTypeReason = $inventory-operation-reason-cs#invrs-0001-00005 "Transfer in"
* identifier[inventoryReport].value = "019a4b75-6e10-7bd0-96da-b49b87531025"
* reportedDateTime = "2026-10-28T14:35:00Z"
* reporter = Reference(Practitioner/example-practitioner)
* inventoryListing[0]
  * location = Reference(Location/example-dmed-department-warehouse)
  * item[0]
    * item.reference = Reference(InventoryItem/example-dmed-inventory-item-department-lot)
    * quantity = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
    * quantity.value = 40

Instance: example-dmed-inventory-report-consumption
InstanceOf: DMEDInventoryReport
Title: "Example DMED InventoryReport - Consumption"
Description: "Balance of the surgery department lot after 10 ampoules were used on patients, once 5 damaged ampoules had been returned."
Usage: #example
* status = #active
* countType = #snapshot
* operationType = $inventory-operation-type-cs#invop-0001-00002 "Subtraction"
* operationTypeReason = $inventory-operation-reason-cs#invrs-0001-00009 "Dispensed / used"
* identifier[inventoryReport].value = "019a4b90-3d52-7e21-9f4b-4a7c2d3e0b62"
* reportedDateTime = "2026-10-30T16:00:00Z"
* reporter = Reference(Practitioner/example-practitioner)
* inventoryListing[0]
  * location = Reference(Location/example-dmed-department-warehouse)
  * item[0]
    * item.reference = Reference(InventoryItem/example-dmed-inventory-item-department-lot)
    * quantity = UnitOfPrimaryPackageCS#pac-0001-00002 "Ampoule"
    * quantity.value = 25
