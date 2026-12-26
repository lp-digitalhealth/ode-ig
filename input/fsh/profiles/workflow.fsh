Profile: ODEReferralTask
Parent: $cowTask
Id: ode-referral-task
Title: "ODE Referral Task"
Description: "The single coordination Task of an ODE referral. Inherits the HL7 Clinical Order Workflows Coordination Task (base FHIR Task; US Core has no Task profile). Task.status is the execution state, Task.businessStatus the referral sub-status."
* extension contains ODEBillingRail named billingRail 0..1
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains referralId 1..1 MS
* identifier[referralId].system = $referralId
* identifier[referralId].value 1..1
* intent = #order
* code = $taskCode#fulfill
* focus only Reference(ODEReferralServiceRequest)
* for 1..1 MS
* for only Reference($ucPatient)
* businessStatus from ODEReferralSubStatusVS (extensible)
* statusReason MS
* requester MS
* requester only Reference($ucPractitioner or PractitionerRole or $ucOrganization or $ucPatient or $ucRelatedPerson or Device)
* owner MS
* owner only Reference($ucPractitioner or PractitionerRole or $ucOrganization or $ucCareTeam or HealthcareService or $ucPatient or Device or $ucRelatedPerson)
* owner ^comment = "The accepting party. Populate only once ownership is established; do not populate at intake."
* input MS
* output MS
* output ^short = "What the fulfiller returns: reports, findings, procedures, documents"
* note MS

Profile: ODEReferralCancellationTask
Parent: $cowCancelTask
Id: ode-referral-cancellation-task
Title: "ODE Referral Cancellation Task"
Description: "A placer's request to cancel a referral that already has a coordination Task, as HL7 Clinical Order Workflows requires. The fulfiller accepts or rejects it by updating this Task's status."
* intent = #order
* focus only Reference(ODEReferralTask or ODEReferralServiceRequest)
* for MS
* for only Reference($ucPatient)
* statusReason MS
* requester MS
* requester only Reference($ucPractitioner or PractitionerRole or $ucOrganization or $ucPatient or $ucRelatedPerson or Device)
* owner MS
* owner only Reference($ucPractitioner or PractitionerRole or $ucOrganization or $ucCareTeam or HealthcareService or $ucPatient or Device or $ucRelatedPerson)

Profile: ODEOralEvaluationReport
Parent: $ucDiagReportNote
Id: ode-oral-evaluation-report
Title: "ODE Oral Evaluation Report"
Description: "The result a dental provider returns for an oral evaluation requested before a medical procedure. It reports what was found, including an explicit 'no findings'. It does not say whether the medical procedure should go ahead. Referenced from the referral Task's output."
* basedOn 1..* MS
* basedOn only Reference(ODEReferralServiceRequest)
* conclusion MS
* conclusionCode 1..* MS
* conclusionCode ^slicing.discriminator.type = #pattern
* conclusionCode ^slicing.discriminator.path = "$this"
* conclusionCode ^slicing.rules = #open
* conclusionCode contains outcome 1..1 MS
* conclusionCode[outcome] from ODEOralEvaluationOutcomeVS (required)
* conclusionCode[outcome] ^short = "no-findings | findings-treatment-complete | findings-treatment-pending"
* resultsInterpreter only Reference($ucPractitioner or PractitionerRole or $ucOrganization or $ucCareTeam)
* result ^short = "Individual findings, as text-only Observations where the dental system does not code them"
