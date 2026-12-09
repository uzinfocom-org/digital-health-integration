ValueSet: SanitaryResearchTypeVS
Id: sanitary-research-type-vs
Title: "Sanitary research types"
Description: "What a sanitary laboratory examines in the LIS SES: food, air, soil or water, as SNOMED CT substances with Uzbek and Russian translations."
* insert IntegrationsValueSet(sanitary-research-type-vs)
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(SanitaryResearchTypeCS)

* $sct#255620007 "Food"
* $sct#15158005 "Air"
* $sct#415555003 "Soil"
* $sct#11713004 "Water"
