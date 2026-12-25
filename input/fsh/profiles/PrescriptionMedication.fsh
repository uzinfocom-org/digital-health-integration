Profile: PrescriptionMedication
Parent: UZCoreMedication
Id: prescription-medication
Title: "Prescription Medication"
Description: "Medication prescribed, dispensed or administered in the Prescription integration, such as a Pharmaceutical Committee registry product or a dispensed batch."
* ^status = #draft
* ^experimental = true

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains dmedMedication 0..1 MS
* identifier[dmedMedication].use 1..1 MS
* identifier[dmedMedication].use = #official
* identifier[dmedMedication].system 1..1 MS
* identifier[dmedMedication].system = $dmed-medication-id
* identifier[dmedMedication].value 1..1 MS
* code 0..1 MS
* code ^comment = "Absent when the medicine has no code: a combination INN is sent as its components in `ingredient`, and an INN without a UZ Core INN code is sent by its name in `ingredient.item.concept.text`. The prescription carries the name in `MedicationRequest.medication.concept.text`."
* status 1..1 MS
* doseForm 1..1 MS
