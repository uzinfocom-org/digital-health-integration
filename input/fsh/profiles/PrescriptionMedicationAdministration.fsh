Profile: PrescriptionMedicationAdministration
Parent: UZCoreMedicationAdministration
Id: prescription-medication-administration
Title: "Prescription Medication Administration"
Description: "Medication administration performed by healthcare personnel in a DMED treatment course. Self-administration at home is outside this profile."
* ^status = #active
* ^experimental = true
* ^publisher = "Uzinfocom"
* insert PrescriptionMetaSource

* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    dmedAdministration 1..1 MS and
    treatmentCourse 1..1 MS and
    treatmentCourseOrder 1..1 MS
* identifier[dmedAdministration].use 1..1 MS
* identifier[dmedAdministration].use = #official
* identifier[dmedAdministration].system 1..1 MS
* identifier[dmedAdministration].system = $dmed-administration-id
* identifier[dmedAdministration].value 1..1 MS
* identifier[treatmentCourse].system 1..1 MS
* identifier[treatmentCourse].system = $dmed-treatment-course-id
* identifier[treatmentCourse].value 1..1 MS
* identifier[treatmentCourseOrder].system 1..1 MS
* identifier[treatmentCourseOrder].system = $dmed-treatment-course-order-id
* identifier[treatmentCourseOrder].value 1..1 MS
* status MS
* statusReason MS
* medication only CodeableReference(PrescriptionMedication)
* subject only Reference(UZCorePatient)
* basedOn 0..1 MS
* basedOn only Reference(UZCoreCarePlan)
* basedOn ^comment = "The DMED treatment course, when DHP has its CarePlan. DMED sends CarePlan only for courses created at an outpatient appointment; the course and course order ids are always sent in identifier."
* encounter 0..1 MS
* encounter ^comment = "The appointment Encounter the treatment course was created in, found by its DMED identifier `<appointment id>-appointment`. Not sent for courses without an appointment."
* occurence[x] only dateTime
* occurenceDateTime 1..1 MS
* recorded 1..1 MS
* performer 1..* MS
* performer.actor only CodeableReference(UZCorePractitionerRole)
* request 0..0
* dosage 1..1 MS
* dosage.text MS
* dosage.route 1..1 MS
* dosage.method MS
* dosage.method ^comment = "The DMED `administration_method` code from DMEDAdministrationMethodCS, plus the route that the DMED Administration Method to FHIR Route ConceptMap gives for it."
* dosage.dose 1..1 MS
* dosage.dose.value 1..1 MS
* dosage.dose.unit 1..1 MS
* dosage.dose.system 1..1 MS
* dosage.dose.code 1..1 MS
