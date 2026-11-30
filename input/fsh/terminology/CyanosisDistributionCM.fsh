Instance: cyanosis-distribution-cm
InstanceOf: ConceptMap
Usage: #definition
Title: "Form097 Cyanosis Distribution to SNOMED CT"
Description: "Maps the DMED cyanosis distribution codes, Form097 newborn development record, to the SNOMED CT qualifiers that the Form097 Cyanosis Distribution ValueSet uses in their place."
* url = "https://terminology.dhp.uz/fhir/integrations/ConceptMap/cyanosis-distribution-cm"
* name = "CyanosisDistributionCM"
* status = #draft
* experimental = true
* publisher = "Uzinfocom"
* targetScopeCanonical = $sct-vs

* group[+].source = Canonical(CyanosisDistributionCS)
* group[=].target = $sct

* group[=].element[+].code = #chr-0094-0001
* group[=].element[=].display = "Umumiy"
* group[=].element[=].target[+].code = #60132005
* group[=].element[=].target[=].display = "Generalized"
* group[=].element[=].target[=].relationship = #equivalent

* group[=].element[+].code = #chr-0094-0002
* group[=].element[=].display = "Og'iz atrofi"
* group[=].element[=].target[+].code = #263953004
* group[=].element[=].target[=].display = "Perioral"
* group[=].element[=].target[=].relationship = #equivalent
