Profile: JihozMedDevice
Parent: UZCoreDevice
Id: jihozmed-device
Title: "JihozMed Device"
Description: "Integration profile for medical equipment cards transferred from the JihozMed system to the DHP Supplies component."
* ^status = #draft
* ^experimental = true
* ^publisher = "DHP Integration"

// identifier is sliced by system in UZ Core Device; the two inventory number slices are added to that slicing.
* identifier 1..* MS
* identifier contains
    jihozmed 1..1 MS and
    uzasbo 0..1 MS
* identifier[jihozmed]
  * ^short = "JihozMed inventory number (inventory_number), the main identifier"
  * system 1..1 MS
  * system = $jihozmed-inventory-number
  * value 1..1 MS
* identifier[uzasbo]
  * ^short = "UzASBO inventory number (inventory_number_uzasbo); not sent when empty"
  * system 1..1 MS
  * system = $uzasbo-inventory-number
  * value 1..1 MS

* displayName ^short = "Equipment name (equipment_name)"

* status 1..1
* status ^short = "active | inactive | entered-in-error (from JihozMed status)"

* manufacturer ^short = "Manufacturer company (manufacturer)"
* manufactureDate 0..1
* manufactureDate ^short = "Manufacture date (manufacture_date)"
* expirationDate ^short = "End of service life (expired_at), in UTC"
* serialNumber ^short = "Serial number (serial_number)"
* modelNumber ^short = "Model (model)"

* name 0..1
* name ^short = "Equipment name registered in UzASBO (equipment_name_uzasbo)"
* name.type = #user-friendly-name

* type contains jihozmedClassification 1..1 MS
* type[jihozmedClassification] from DeviceClassificationVS (required)
* type[jihozmedClassification]
  * ^short = "Lowest selected classification level, usually the item (classification_id / section_id / paragraph_id)"
  * coding 1..1 MS
  * coding.system 1..1 MS
  * coding.system = $device-classification-cs
  * coding.code 1..1 MS

* owner 1..1
* owner ^short = "Organization that holds the device on its balance (organization)"
* location ^short = "Department where the device is installed (responsible_person_department), once JihozMed departments exist as Locations"

* property[manufacturerCountry] ^short = "Country of the manufacturer company (manufacturer_country)"

* extension contains
    DevicePhoto named devicePhoto 0..* and
    DeviceCountryOfOrigin named countryOfOrigin 0..1 MS and
    DeviceInstallationDate named installationDate 0..1 MS and
    DeviceWarrantyDate named warrantyDate 0..1 MS and
    DeviceContract named contractInfo 0..1 MS and
    DeviceInvoice named invoiceInfo 0..1 MS and
    DevicePrice named price 0..1 MS and
    FundingSourceExtension named fundingSource 0..1 MS and
    DeviceCreationDate named creationDate 0..1 MS
* extension[devicePhoto] ^short = "Device photo (images)"
* extension[countryOfOrigin] ^short = "Country of manufacture (manufacture_country)"
* extension[installationDate] ^short = "Installation date (installation_date)"
* extension[warrantyDate] ^short = "Warranty end date (warranty_period)"
* extension[contractInfo] ^short = "Purchase contract (contract_number, contract_doc)"
* extension[invoiceInfo] ^short = "Invoice (invoice, invoice_doc)"
* extension[price] ^short = "Equipment price in UZS (equipment_price)"
* extension[fundingSource] ^short = "Funding source (funding_source); not sent when empty"
* extension[creationDate] ^short = "Date the card was created in JihozMed (created_at)"


Instance: example-jihozmed-device-colonoscope
InstanceOf: JihozMedDevice
Title: "Example JihozMed Device - Video Colonoscope"
Description: "Example device card from JihozMed: a video colonoscope bought in 2018 and in operating condition, with its inventory numbers, classification, contract, invoice, price and funding source."
Usage: #example
* language = #uz

* identifier[jihozmed].system = $jihozmed-inventory-number
* identifier[jihozmed].value = "10001922"
* identifier[uzasbo].system = $uzasbo-inventory-number
* identifier[uzasbo].value = "22122230006286"

* displayName = "Videokolonoskop"
* status = #active
* availabilityStatus = $device-availability-status#available

* manufacturer = "UAB VILTECHMEDA"
* manufactureDate = "2018-01-01"
* expirationDate = "2034-03-31T19:00:00Z"
* serialNumber = "AOP188527"
* modelNumber = "VC-100"

* name.value = "Videokolonoskop VC-100"
* name.type = #user-friendly-name

* type[jihozmedClassification] = $device-classification-cs#meq-0003-00006 "Kolonofibroskoplar"
* type[jihozmedClassification].text = "Endoskopiya asboblari - Kolonofibroskoplar"
* type[+] = $sct#469849008 "Flexible video colonoscope"

* owner = Reference(Organization/example-organization)
* location = Reference(Location/example-jihozmed-endoscopy-department)
* property[manufacturerCountry].valueCodeableConcept = $iso-3166#LT

* extension[devicePhoto].valueAttachment.contentType = #image/jpeg
* extension[devicePhoto].valueAttachment.url = "https://example.org/jihozmed/images/10001922.jpg"
* extension[countryOfOrigin].valueCodeableConcept = $iso-3166#LT
* extension[installationDate].valueDateTime = "2018-05-10"
* extension[warrantyDate].valueDateTime = "2023-01-01"
* extension[contractInfo].extension[number].valueString = "CN-UZMED-2018-889"
* extension[contractInfo].extension[document].valueAttachment.contentType = #application/pdf
* extension[contractInfo].extension[document].valueAttachment.url = "https://example.org/jihozmed/contracts/CN-UZMED-2018-889.pdf"
* extension[invoiceInfo].extension[number].valueString = "INV-VTM-2018-001"
* extension[invoiceInfo].extension[document].valueAttachment.contentType = #application/pdf
* extension[invoiceInfo].extension[document].valueAttachment.url = "https://example.org/jihozmed/invoices/INV-VTM-2018-001.pdf"
* extension[price].valueMoney.value = 7431127
* extension[fundingSource].valueCodeableConcept = $financing-source-cs#fnncl-0001-00012 "Grant"
* extension[creationDate].valueDateTime = "2024-03-01T10:15:00+05:00"


Instance: example-jihozmed-endoscopy-department
InstanceOf: UZCoreLocation
Title: "Example Location - Endoscopy Department"
Description: "Endoscopy department of the organization that holds the example JihozMed device; JihozMed names it in responsible_person_department."
Usage: #example
* language = #uz
* status = #active
* mode = #instance
* name = "Endoskopiya bo'limi"
* managingOrganization = Reference(Organization/example-organization)
