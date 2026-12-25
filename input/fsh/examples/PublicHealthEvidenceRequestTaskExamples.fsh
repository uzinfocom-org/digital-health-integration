Instance: example-public-health-patient
InstanceOf: UZCorePatient
Title: "Example UZ Core Patient - Public Health Case"
Description: "Synthetic patient with a confirmed intestinal infection case."
Usage: #example
* language = #uz
* identifier[nationalId].value = "90000000000011"
* active = true
* name.text = "Karimov Aziz Botirovich"
* name.family = "Karimov"
* name.given = "Aziz"
* gender = #male
* birthDate = "1990-04-12"

Instance: example-public-health-case
InstanceOf: UZCoreCondition
Title: "Example UZ Core Condition - Confirmed Intestinal Infection"
Description: "Synthetic confirmed case received from DMED after the form 058 was confirmed with the final diagnosis."
Usage: #example
* language = #uz
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed
* code.coding = $icd10#A04.9 "Bacterial intestinal infection, unspecified"
* subject = Reference(Patient/example-public-health-patient)
* recordedDate = "2026-11-12"

Instance: example-public-health-ministry
InstanceOf: UZCoreOrganization
Title: "Example UZ Core Organization - Ministry of Health"
Description: "Ministry of Health organization whose employees create evidence collection requests."
Usage: #example
* language = #uz
* active = true
* name = "O'zbekiston Respublikasi Sog'liqni saqlash vazirligi"

Instance: example-public-health-ministry-employee
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Ministry of Health Employee"
Description: "Synthetic Ministry of Health employee who works in the PHR administration panel."
Usage: #example
* language = #uz
* active = true
* name.text = "Yusupova Dilnoza Rustamovna"
* name.family = "Yusupova"
* name.given = "Dilnoza"

Instance: example-public-health-ministry-employee-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Ministry of Health Employee"
Description: "Chief specialist of a Ministry of Health department who creates evidence collection requests."
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-public-health-ministry-employee)
* organization = Reference(Organization/example-public-health-ministry)
* code = $position-and-profession-cs#1112.45 "Boshqarma, bo'lim bosh mutaxassisi (davlat hokimiyati va boshqaruv organlarida)"

Instance: example-public-health-evidence-request
InstanceOf: PublicHealthEvidenceRequestTask
Title: "Example Public Health Evidence Request Task - Completed"
Description: "Evidence collection request created from a confirmed case and marked as completed with a comment."
Usage: #example
* language = #uz
* status = #completed
* intent = #order
* code = https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs#evidence-request "Dalil yig'ish so'rovi"
* description = "Oshxonada ichak infeksiyasi: ovqat va suv namunalarini olish, xodimlarni tekshirish"
* authoredOn = "2026-11-18"
* requester = Reference(PractitionerRole/example-public-health-ministry-employee-role)
* lastModified = "2026-11-25"
* input[basis][0].type = https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs#evidence-basis "Dalil yig'ish so'rovining asosi"
* input[basis][=].valueReference = Reference(Condition/example-public-health-case)
* note[0].text = "Namunalar olindi, natijalar LIS SESda"

Instance: example-public-health-evidence-request-entered-in-error
InstanceOf: PublicHealthEvidenceRequestTask
Title: "Example Public Health Evidence Request Task - Created In Error"
Description: "Evidence collection request marked as created in error because it duplicated another request; the request is kept with its status."
Usage: #example
* language = #uz
* status = #entered-in-error
* statusReason.concept = $sct#723510000 "Entered in error"
* intent = #order
* code = https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs#evidence-request "Dalil yig'ish so'rovi"
* description = "Oshxonada ichak infeksiyasi bo'yicha takroriy so'rov"
* authoredOn = "2026-11-18"
* requester = Reference(PractitionerRole/example-public-health-ministry-employee-role)
* lastModified = "2026-11-19"
* input[basis][0].type = https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs#evidence-basis "Dalil yig'ish so'rovining asosi"
* input[basis][=].valueReference = Reference(Condition/example-public-health-case)

Instance: example-public-health-evidence-request-water-sample
InstanceOf: PublicHealthEvidenceRequestTask
Title: "Example Public Health Evidence Request Task - Water Sample"
Description: "New evidence collection request created from a drinking water sample result with residual chlorine below the norm."
Usage: #example
* language = #uz
* status = #requested
* intent = #order
* code = https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs#evidence-request "Dalil yig'ish so'rovi"
* description = "Ichimlik suvida qoldiq xlor me'yordan past: suv namunalarini qayta olish, xlorlash jarayonini tekshirish"
* authoredOn = "2026-12-03"
* requester = Reference(PractitionerRole/example-public-health-ministry-employee-role)
* input[basis][0].type = https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs#evidence-basis "Dalil yig'ish so'rovining asosi"
* input[basis][=].valueReference = Reference(Observation/example-public-health-lab-result-drinking-water)
