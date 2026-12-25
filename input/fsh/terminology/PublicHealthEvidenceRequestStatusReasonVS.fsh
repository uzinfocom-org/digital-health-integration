ValueSet: PublicHealthEvidenceRequestStatusReasonVS
Id: public-health-evidence-request-status-reason-vs
Title: "Public health evidence request status reason"
Description: "Reasons why an evidence collection request was cancelled or marked as created in error"
* insert IntegrationsValueSet(public-health-evidence-request-status-reason-vs)
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(PublicHealthEvidenceRequestStatusReasonSnomedCS)
* include codes from system public-health-evidence-request-status-reason-cs
* $sct#723510000
