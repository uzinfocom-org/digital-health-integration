<style>
/* Even, full-width mapping tables (sections vary in column count). */
.col-12 table { table-layout: fixed; width: 100%; }
.col-12 th, .col-12 td { overflow-wrap: anywhere; word-break: break-word; vertical-align: top; }
</style>

This page documents how a medical equipment card (карточка оборудования) from the JihozMed system is represented as FHIR resources.

### Overview {#overview}

JihozMed is the medical equipment accounting system of the Ministry of Health. Each card describes one device held by a healthcare organization: its inventory numbers, name, classification, manufacturer, condition, the department that uses it and how it was bought. JihozMed sends each card to the DHP Supplies component as a Device that conforms to the profile linked below, and to [UZ Core](https://dhp.uz/fhir/core/en/artifacts.html) profiles otherwise.

Where a standard concept exists it is used directly: HL7 [`device-status`](https://dhp.uz/fhir/core/en/ValueSet-device-status-vs.html) and [`device-availability-status`](https://dhp.uz/fhir/core/en/ValueSet-device-availability-status-vs.html) for the state of the device, ISO 3166 for countries and ISO 4217 for the currency. The concepts that are specific to Uzbek equipment accounting use local code systems with Uzbek, Russian and English designations: the three-level [medical equipment classification](CodeSystem-device-classification-cs.html) of 28.02.2025 and the [funding sources](ValueSet-funding-source-vs.html) together with the UZ Core financing source codes. A SNOMED CT device type can be sent next to the classification.

A card links together: the [device](#recording-a-device-device) itself, the [department](#recording-the-department-location) where it is installed, and the [organization](#supporting-resources) that holds it on its balance.

<div>{% include jihozmed-model-en.svg %}</div><br clear="all"/>

### Recording a device (Device) {#recording-a-device-device}

The equipment card itself. One Device represents one physical device for as long as it is on an organization's balance; JihozMed updates it when the card changes.

Profile: [JihozMedDevice](StructureDefinition-jihozmed-device.html)

Example: [example-jihozmed-device-colonoscope](Device-example-jihozmed-device-colonoscope.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| JihozMed inventory number (`inventory_number`) | [NamingSystem](NamingSystem-jihozmed-inventory-number-system.html) | system `https://dhp.uz/fhir/core/sid/prd/uz/device/jihozmed`, value `10001922` | `identifier` |
| UzASBO inventory number (`inventory_number_uzasbo`) | [NamingSystem](NamingSystem-uzasbo-inventory-number-system.html) | system `https://dhp.uz/fhir/core/sid/prd/uz/device/uzasbo`, value `22122230006286` | `identifier` |
| Equipment name (`equipment_name`) | - | `Videokolonoskop` | `displayName` |
| Name registered in UzASBO (`equipment_name_uzasbo`) | [DeviceNameTypeVS](https://dhp.uz/fhir/core/en/ValueSet-device-name-type-vs.html) | `Videokolonoskop VC-100`, type `user-friendly-name` | `name.value`, `name.type` |
| Status of the card | [DeviceStatusVS](https://dhp.uz/fhir/core/en/ValueSet-device-status-vs.html) | `active` | `status` |
| Condition of the device | [DeviceAvailabilityStatusVS](https://dhp.uz/fhir/core/en/ValueSet-device-availability-status-vs.html) | `device-availability-status#available` | `availabilityStatus` |
| Classification (`classification_id`, `section_id`, `paragraph_id`) | [DeviceClassificationVS](ValueSet-device-classification-vs.html) | `device-classification-cs#meq-0003-00006` (Kolonofibroskoplar) | `type[jihozmedClassification]` |
| Device type | [DeviceTypeVS](https://dhp.uz/fhir/core/en/ValueSet-device-type-vs.html) | `SNOMED CT#469849008` (Flexible video colonoscope) | `type` |
| Manufacturer (`manufacturer`) | - | `UAB VILTECHMEDA` | `manufacturer` |
| Manufacture date (`manufacture_date`) | - | `2018-01-01` | `manufactureDate` |
| End of service life (`expired_at`) | - | `2034-03-31T19:00:00Z` | `expirationDate` |
| Serial number (`serial_number`) | - | `AOP188527` | `serialNumber` |
| Model (`model`) | - | `VC-100` | `modelNumber` |
| Organization holding the device (`organization`) | - | reference to [Organization](#supporting-resources) | `owner` |
| Department (`responsible_person_department`) | - | reference to [Location](#recording-the-department-location) | `location` |
| Country of the manufacturer company (`manufacturer_country`) | [ISO 3166](https://dhp.uz/fhir/core/en/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `property[manufacturerCountry].valueCodeableConcept` |
| Country of manufacture (`manufacture_country`) | [ISO 3166](https://dhp.uz/fhir/core/en/ValueSet-iso-3166-2-vs.html) | `urn:iso:std:iso:3166#LT` | `extension[countryOfOrigin]` |
| Photo (`images`) | - | JPEG at `https://example.org/jihozmed/images/10001922.jpg` | `extension[devicePhoto]` |
| Installation date (`installation_date`) | - | `2018-05-10` | `extension[installationDate]` |
| Warranty end date (`warranty_period`) | - | `2023-01-01` | `extension[warrantyDate]` |
| Purchase contract (`contract_number`, `contract_doc`) | - | number `CN-UZMED-2018-889`, PDF file | `extension[contractInfo]` |
| Invoice (`invoice`, `invoice_doc`) | - | number `INV-VTM-2018-001`, PDF file | `extension[invoiceInfo]` |
| Price (`equipment_price`) | - | `7431127` UZS | `extension[price]` |
| Funding source (`funding_source`) | [FundingSourceVS](ValueSet-funding-source-vs.html) | `financing-source-cs#fnncl-0001-00012` (Grant) | `extension[fundingSource]` |
| Date the card was created (`created_at`) | - | `2024-03-01T10:15:00+05:00` | `extension[creationDate]` |

The JihozMed inventory number, status, classification and holding organization are always sent. The manufacture date is optional, because not every card in JihozMed has one. The UzASBO number, the name registered in UzASBO and the funding source are left out when the card has none.

The JihozMed inventory number is the main identifier of the device and the UzASBO inventory number the second one; each has its own system, and the UzASBO number is left out when it is empty. The [profile page](StructureDefinition-jihozmed-device.html#identifier-slices) explains the slices.

`type[jihozmedClassification]` carries the lowest classification level selected in JihozMed, usually the item (`meq-0003-*`). PET/CT scanners are recorded under `meq-0003-00082` (Positron emission tomography scanners).

JihozMed has two faulty states, "needs repair" (Носоз (таъмир-талаб)) and "faulty or unusable" (Носоз ёки яроқсиз). Both are sent as `damaged` in `availabilityStatus`; the JihozMed wording goes in `availabilityStatus.text`.

JihozMed converts its own funding source values to codes from [FundingSourceVS](ValueSet-funding-source-vs.html) before sending: the UZ Core financing source codes where one fits, and the local [funding source](CodeSystem-funding-source-cs.html) codes for the sources UZ Core does not have.

The [profile page](StructureDefinition-jihozmed-device.html) builds the JSON step by step.

### Recording the department (Location) {#recording-the-department-location}

The department that uses the device is a Location referenced from the device's `location`, managed by the organization that holds the device. JihozMed stores the department as text in `responsible_person_department`, so `location` is sent once the organization's departments exist as Locations in the DHP.

Profile: [UZCoreLocation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-location.html)

Example: [example-jihozmed-endoscopy-department](Location-example-jihozmed-endoscopy-department.html)

| Information to record | Value set | Example code | Stored in |
| :--- | :--- | :--- | :--- |
| Name of the department | - | `Endoskopiya bo'limi` | `name` |
| Status | [LocationStatusVS](https://dhp.uz/fhir/core/en/ValueSet-location-status-vs.html) | `active` | `status` |
| Instance or kind | - | `instance` | `mode` |
| Organization the department belongs to | - | reference to [Organization](#supporting-resources) | `managingOrganization` |

### Supporting resources {#supporting-resources}

These resources are referenced by the records above. Each reference is constrained to the matching UZ Core profile.

| Resource | Referenced as | Example | Role |
| :--- | :--- | :--- | :--- |
| Organization | [UZCoreOrganization](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-organization.html) | [example-organization](Organization-example-organization.html) | The organization that holds the device on its balance (`owner`) and runs the department (`Location.managingOrganization`) |
