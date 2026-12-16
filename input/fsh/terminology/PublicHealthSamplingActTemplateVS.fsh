ValueSet: PublicHealthSamplingActTemplateVS
Id: public-health-sampling-act-template-vs
Title: "Public health sampling act templates"
Description: "Act templates of the LIS SES sampling act, from PublicHealthSamplingActTemplateCS."
* insert IntegrationsValueSet(public-health-sampling-act-template-vs)
* ^status = #draft
* ^experimental = true

* include codes from system public-health-sampling-act-template-cs
