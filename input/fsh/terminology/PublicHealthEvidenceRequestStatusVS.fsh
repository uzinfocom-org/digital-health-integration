ValueSet: PublicHealthEvidenceRequestStatusVS
Id: public-health-evidence-request-status-vs
Title: "Public health evidence request status"
Description: "Task statuses that the PHR administration panel uses for evidence collection requests; the panel does not track execution"
* insert IntegrationsValueSet(public-health-evidence-request-status-vs)
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(TaskStatusCS)
* $task-status#requested
* $task-status#completed
* $task-status#cancelled
* $task-status#entered-in-error
