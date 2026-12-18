ValueSet: FundingSourceVS
Id: funding-source-vs
Title: "Funding source"
Description: "Sources of funds used to finance the acquisition of medical supplies and products, used in the DMED warehouse and JihozMed integrations"
* insert IntegrationsValueSet(funding-source-vs)

* include codes from system funding-source-cs
* include codes from system $financing-source-cs

* ^experimental = true
* ^status = #draft