Instance: example-sanitary-ses-laboratory
InstanceOf: UZCoreOrganization
Title: "Example UZ Core Organization - SES Laboratory"
Description: "Synthetic sanitary-epidemiological service laboratory that examines the samples."
Usage: #example
* language = #uz
* active = true
* name = "Toshkent shahar sanitariya-epidemiologik osoyishtalik va jamoat salomatligi boshqarmasi laboratoriyasi"

Instance: example-sanitary-water-utility
InstanceOf: UZCoreOrganization
Title: "Example UZ Core Organization - Water Utility"
Description: "Synthetic water supply company that manages the sampling object."
Usage: #example
* language = #uz
* active = true
* name = "Toshkent shahar suv ta'minoti korxonasi"

Instance: example-sanitary-sampling-point
InstanceOf: UZCoreLocation
Title: "Example UZ Core Location - Sampling Point"
Description: "Consumer tap of the drinking water supply network where the SES takes water samples."
Usage: #example
* language = #uz
* status = #active
* mode = #instance
* name = "Chilonzor tumani 9-mavze, 12-uy, iste'molchi krani"
* address.text = "Toshkent shahar, Chilonzor tumani, 9-mavze, 12-uy"
* managingOrganization = Reference(Organization/example-sanitary-water-utility)

Instance: example-sanitary-sampler
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Sanitary Doctor Assistant"
Description: "Synthetic SES employee who takes the samples."
Usage: #example
* language = #uz
* active = true
* name.text = "Rustamov Jasur Akmalovich"
* name.family = "Rustamov"
* name.given = "Jasur"

Instance: example-sanitary-lab-technician
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Laboratory Technician"
Description: "Synthetic laboratory technician who measures the indicators."
Usage: #example
* language = #uz
* active = true
* name.text = "Yusupova Dilnoza Botirovna"
* name.family = "Yusupova"
* name.given = "Dilnoza"

Instance: example-sanitary-doctor
InstanceOf: UZCorePractitioner
Title: "Example UZ Core Practitioner - Sanitary Doctor"
Description: "Synthetic sanitary doctor who confirms the results."
Usage: #example
* language = #uz
* active = true
* name.text = "Qodirov Anvar Shavkatovich"
* name.family = "Qodirov"
* name.given = "Anvar"

Instance: example-sanitary-sampler-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Sanitary Doctor Assistant"
Description: "Sanitary doctor assistant at the SES who takes the samples."
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-sanitary-sampler)
* organization = Reference(Organization/example-sanitary-ses-laboratory)
* code = $position-and-profession-cs#3212.6 "Sanitariya vrachi yordamchisi"

Instance: example-sanitary-lab-technician-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Laboratory Technician"
Description: "Laboratory technician of the SES laboratory."
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-sanitary-lab-technician)
* organization = Reference(Organization/example-sanitary-ses-laboratory)
* code = $position-and-profession-cs#2212.56 "Shifokor sanitariya laboranti / toksikologik / rentgenologik / parazitologik va boshqa laboratoriyalar"

Instance: example-sanitary-doctor-role
InstanceOf: UZCorePractitionerRole
Title: "Example UZ Core PractitionerRole - Sanitary Doctor"
Description: "Sanitary doctor for communal hygiene who confirms the results."
Usage: #example
* language = #uz
* active = true
* practitioner = Reference(Practitioner/example-sanitary-doctor)
* organization = Reference(Organization/example-sanitary-ses-laboratory)
* code = $position-and-profession-cs#2212.162 "Kommunal gigiena bo'yicha sanitariya vrachi"

// ---------------- Sampling act

Instance: example-sanitary-lab-servicerequest
InstanceOf: SanitaryLabServiceRequest
Title: "Example Sanitary Laboratory ServiceRequest - Drinking Water"
Description: "Sampling act for a drinking water sample taken at a consumer tap during scheduled monitoring, completed once the sanitary doctor confirmed the results."
Usage: #example
* language = #uz
* identifier.system = $sanitary-sampling-act-number
* identifier.value = "SA-2026-000247"
* status = #completed
* intent = #order
* category[dhpCategory] = $sct#108252007 "Laboratory procedure"
* category[+].text = "Rejali nazorat"
* extension[paymentType].valueCodeableConcept = https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs#paytype-0001-0001 "Bepul"
* priority = #routine
* code.concept.text = "Ichimlik suvidan namuna olish dalolatnomasi"
* subject = Reference(Location/example-sanitary-sampling-point)
* occurrenceDateTime = "2026-12-01T09:30:00+05:00"
* authoredOn = "2026-12-01T09:45:00+05:00"
* requester = Reference(PractitionerRole/example-sanitary-sampler-role)
* performerType = SanitaryLabDepartmentCS#sanlab-0001-00001 "Sanitariya-gigiyena laboratoriyasi"
* performer[0] = Reference(Organization/example-sanitary-ses-laboratory)
* performer[+] = Reference(PractitionerRole/example-sanitary-lab-technician-role)
* reason.concept.text = "Ichimlik suvi sifatini rejali monitoring qilish"
* supportingInfo.concept.text = "2026-yil uchun laboratoriya nazorati ish rejasi"
* specimen = Reference(Specimen/example-sanitary-lab-specimen)
* note.text = "Namuna kranni 10 daqiqa ochiq qoldirgandan keyin olindi."

// ---------------- Sample

Instance: example-sanitary-lab-specimen
InstanceOf: SanitaryLabSpecimen
Title: "Example Sanitary Laboratory Specimen - Drinking Water"
Description: "Drinking water sample taken at a consumer tap and received by the laboratory."
Usage: #example
* language = #uz
* identifier.system = $sanitary-sample-number
* identifier.value = "247-1"
* accessionIdentifier.system = $sanitary-lab-accession-number
* accessionIdentifier.value = "26"
* accessionIdentifier.assigner = Reference(Organization/example-sanitary-ses-laboratory)
* status = #available
* type = SubstanceNamesCS#sbnam-0031-00001 "Suv ta'minoti tarmog'i (iste'molchi krani)"
* type.text = "Suv ta'minoti tarmog'i (iste'molchi krani)"
* subject = Reference(Location/example-sanitary-sampling-point)
* receivedTime = "2026-12-01T11:10:00+05:00"
* request = Reference(ServiceRequest/example-sanitary-lab-servicerequest)
* collection.collector = Reference(PractitionerRole/example-sanitary-sampler-role)
* collection.collectedDateTime = "2026-12-01T09:30:00+05:00"
* collection.quantity = 1 'L' "litre"
* note.text = "Steril shisha idishda, +4 °C da saqlangan holda yetkazildi."

// ---------------- Examined substance
// comment will be deleted after Substance is implemented in the FHIR core
// Instance: example-sanitary-substance-drinking-water
// InstanceOf: UZCoreSubstance
// Title: "Example UZ Core Substance - Drinking Water"
// Description: "Drinking water from the consumer tap examined in sample 247-1."
// Usage: #example
// * language = #uz
// * identifier[sanitarySample].system = $sanitary-sample-number
// * identifier[sanitarySample].value = "247-1"
// * instance = true
// * status = #active
// * category[substanceCategory] = http://terminology.hl7.org/CodeSystem/substance-category#food "Dietary Substance"
// * code.concept = $sct#11713004 "Water"
// * code.concept.text = "Ichimlik suvi"

// ---------------- Indicator results

Instance: example-sanitary-lab-result-residual-chlorine
InstanceOf: SanitaryLabResultObservation
Title: "Example Sanitary Laboratory Result Observation - Residual Chlorine Below the Norm"
Description: "Residual chlorine in drinking water below the normative range: complianceStatus BELOW, sent as interpretation L."
Usage: #example
* language = #uz
* identifier.system = $sanitary-lab-result-number
* identifier.value = "R-2026-000247-1"
* status = #final
* category[dhpCategory] = $observation-category#laboratory
* category[researchType] = $sct#11713004 "Water"
* code = SanitaryLabIndicatorCS#sanind-0001-00413 "Qoldiq xlor"
* code.text = "Qoldiq xlor"
* subject = Reference(Location/example-sanitary-sampling-point)
* basedOn = Reference(ServiceRequest/example-sanitary-lab-servicerequest)
* specimen = Reference(Specimen/example-sanitary-lab-specimen)
// * focus = Reference(Substance/example-sanitary-substance-drinking-water)
* effectiveDateTime = "2026-12-01T09:30:00+05:00"
* issued = "2026-12-02T16:00:00+05:00"
* performer[0] = Reference(Organization/example-sanitary-ses-laboratory)
* performer[+] = Reference(PractitionerRole/example-sanitary-lab-technician-role)
* valueQuantity = 0.2 https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs#mg/l "mg/l"
* interpretation = $v3-ObservationInterpretation#L "Past"
* method.text = "GOST 18190-72"
* referenceRange.low = 0.3 https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs#mg/l "mg/l"
* referenceRange.high = 0.5 https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs#mg/l "mg/l"
* referenceRange.text = "O'z DSt 950:2011"

Instance: example-sanitary-lab-result-nitrates
InstanceOf: SanitaryLabResultObservation
Title: "Example Sanitary Laboratory Result Observation - Nitrates Within the Norm"
Description: "Nitrates in drinking water within the norm: complianceStatus COMPLIANT, sent as interpretation N."
Usage: #example
* language = #uz
* identifier.system = $sanitary-lab-result-number
* identifier.value = "R-2026-000247-2"
* status = #final
* category[dhpCategory] = $observation-category#laboratory
* category[researchType] = $sct#11713004 "Water"
* code = SanitaryLabIndicatorCS#sanind-0001-00070 "Nitratlar"
* code.text = "Nitratlar"
* subject = Reference(Location/example-sanitary-sampling-point)
* basedOn = Reference(ServiceRequest/example-sanitary-lab-servicerequest)
* specimen = Reference(Specimen/example-sanitary-lab-specimen)
* focus = Reference(Substance/example-sanitary-substance-drinking-water)
* effectiveDateTime = "2026-12-01T09:30:00+05:00"
* issued = "2026-12-02T16:00:00+05:00"
* performer[0] = Reference(Organization/example-sanitary-ses-laboratory)
* performer[+] = Reference(PractitionerRole/example-sanitary-lab-technician-role)
* valueQuantity = 12.4 https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs#mg/l "mg/l"
* interpretation = $v3-ObservationInterpretation#N "Normal"
* method.text = "GOST 33045-2014"
* referenceRange.high = 45 https://terminology.dhp.uz/fhir/core/CodeSystem/lab-units-cs#mg/l "mg/l"
* referenceRange.text = "O'z DSt 950:2011"

// ---------------- Report

Instance: example-sanitary-lab-diagnosticreport
InstanceOf: SanitaryLabDiagnosticReport
Title: "Example Sanitary Laboratory DiagnosticReport - Drinking Water"
Description: "Numerical drinking water examination report confirmed by the sanitary doctor."
Usage: #example
* language = #uz
* identifier.system = $sanitary-lab-report-number
* identifier.value = "B-2026-000247"
* basedOn = Reference(ServiceRequest/example-sanitary-lab-servicerequest)
* status = #final
* category[dhpCategory] = $diagnostic-report-service-category#LAB
* category[researchType] = $sct#11713004 "Water"
* code = $lab-report-types-cs#lab-rep-132 "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
* code.text = "Ichimlik suvini tekshirish bo'yicha sonli bayonnoma"
* subject = Reference(Location/example-sanitary-sampling-point)
* effectiveDateTime = "2026-12-01T09:30:00+05:00"
* issued = "2026-12-02T17:30:00+05:00"
* performer = Reference(Organization/example-sanitary-ses-laboratory)
* resultsInterpreter = Reference(PractitionerRole/example-sanitary-doctor-role)
* specimen = Reference(Specimen/example-sanitary-lab-specimen)
* result[0] = Reference(Observation/example-sanitary-lab-result-residual-chlorine)
* result[+] = Reference(Observation/example-sanitary-lab-result-nitrates)
* conclusion = "Namuna qoldiq xlor bo'yicha O'z DSt 950:2011 talablariga mos emas: qoldiq xlor me'yordan past. Nitratlar me'yor doirasida."

// ---------------- Rejected sampling act

Instance: example-sanitary-lab-servicerequest-revoked
InstanceOf: SanitaryLabServiceRequest
Title: "Example Sanitary Laboratory ServiceRequest - Rejected Sample"
Description: "Sampling act rejected by the laboratory because the sample arrived in a non-sterile container; the rejection reason is in note."
Usage: #example
* language = #uz
* identifier.system = $sanitary-sampling-act-number
* identifier.value = "SA-2026-000251"
* status = #revoked
* intent = #order
* category[dhpCategory] = $sct#108252007 "Laboratory procedure"
* category[+].text = "Rejali nazorat"
* extension[paymentType].valueCodeableConcept = https://terminology.dhp.uz/fhir/core/CodeSystem/payment-type-cs#paytype-0001-0001 "Bepul"
* priority = #routine
* code.concept.text = "Ichimlik suvidan namuna olish dalolatnomasi"
* subject = Reference(Location/example-sanitary-sampling-point)
* occurrenceDateTime = "2026-12-01T10:15:00+05:00"
* authoredOn = "2026-12-01T10:20:00+05:00"
* requester = Reference(PractitionerRole/example-sanitary-sampler-role)
* performerType = $lab-categories-cs#lab-category-08 "Bakteriologiya"
* performer = Reference(Organization/example-sanitary-ses-laboratory)
* reason.concept.text = "Ichimlik suvi sifatini rejali monitoring qilish"
* specimen = Reference(Specimen/example-sanitary-lab-specimen-rejected)
* note.text = "Rad etildi: namuna steril bo'lmagan idishda yetkazildi."

Instance: example-sanitary-lab-specimen-rejected
InstanceOf: SanitaryLabSpecimen
Title: "Example Sanitary Laboratory Specimen - Rejected"
Description: "Drinking water sample for bacteriological examination that the laboratory rejected."
Usage: #example
* language = #uz
* identifier.system = $sanitary-sample-number
* identifier.value = "251-1"
* status = #unavailable
* type = SubstanceNamesCS#sbnam-0031-00001 "Suv ta'minoti tarmog'i (iste'molchi krani)"
* subject = Reference(Location/example-sanitary-sampling-point)
* request = Reference(ServiceRequest/example-sanitary-lab-servicerequest-revoked)
* collection.collector = Reference(PractitionerRole/example-sanitary-sampler-role)
* collection.collectedDateTime = "2026-12-01T10:15:00+05:00"
* note.text = "Steril bo'lmagan idish."
