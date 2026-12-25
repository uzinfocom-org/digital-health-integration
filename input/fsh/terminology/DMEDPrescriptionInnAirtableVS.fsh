ValueSet: DMEDPrescriptionInnAirtableVS
Id: dmed-prescription-inn-airtable-vs
Title: "DMED prescription INN by airtable_id"
Description: "All single-substance DMED prescription INN, coded by their DMED `airtable_id`."
* insert IntegrationsValueSet(dmed-prescription-inn-airtable-vs)
* ^status = #draft
* ^experimental = true
* include codes from system https://terminology.dhp.uz/fhir/integrations/CodeSystem/dmed-prescription-inn-airtable-cs
