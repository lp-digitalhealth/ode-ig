Instance: ode-referral-placer
InstanceOf: CapabilityStatement
Title: "ODE Referral Placer"
Usage: #definition
* name = "ODEReferralPlacer"
* status = #draft
* experimental = false
* date = "2026-12-21"
* description = "Requirements for a system that originates ODE referrals: it sends the referral package and receives status and results."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* imports = "http://hl7.org/fhir/us/core/CapabilityStatement/us-core-client"
* rest.mode = #client
* rest.documentation = "A placer sends a referral as one transaction Bundle holding the ServiceRequest, its coordination Task and the resources they reference. It SHALL keep the ServiceRequest as its own record and is the only party that changes it."
* rest.interaction.code = #transaction
* rest.resource[0].type = #ServiceRequest
* rest.resource[=].supportedProfile[0] = Canonical(ODEMedicalToDentalReferral)
* rest.resource[=].supportedProfile[+] = Canonical(ODEDentalToDentalReferral)
* rest.resource[=].supportedProfile[+] = Canonical(ODEDentalToMedicalReferral)
* rest.resource[=].interaction[0].code = #create
* rest.resource[=].interaction[+].code = #update
* rest.resource[+].type = #Task
* rest.resource[=].supportedProfile[0] = Canonical(ODEReferralTask)
* rest.resource[=].supportedProfile[+] = Canonical(ODEReferralCancellationTask)
* rest.resource[=].interaction[0].code = #create
* rest.resource[=].interaction[+].code = #read
* rest.resource[=].interaction[+].code = #search-type

Instance: ode-referral-fulfiller
InstanceOf: CapabilityStatement
Title: "ODE Referral Fulfiller"
Usage: #definition
* name = "ODEReferralFulfiller"
* status = #draft
* experimental = false
* date = "2026-12-21"
* description = "Requirements for a system that receives ODE referrals: it accepts the referral package, updates the coordination Task and returns results."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* imports = "http://hl7.org/fhir/us/core/CapabilityStatement/us-core-server"
* rest.mode = #server
* rest.documentation = "A fulfiller accepts a referral transaction Bundle and answers with a transaction-response Bundle, or an OperationOutcome on failure. It SHALL NOT reject a Bundle because it carries resources this guide does not profile. It updates the coordination Task and never the placer's ServiceRequest. The fulfiller treats the referral request it received as a read-only copy; it may be an intermediary acting for a practice whose own software does not speak FHIR."
* rest.interaction.code = #transaction
* rest.resource[0].type = #ServiceRequest
* rest.resource[=].supportedProfile[0] = Canonical(ODEMedicalToDentalReferral)
* rest.resource[=].supportedProfile[+] = Canonical(ODEDentalToDentalReferral)
* rest.resource[=].supportedProfile[+] = Canonical(ODEDentalToMedicalReferral)
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[+].type = #Task
* rest.resource[=].supportedProfile[0] = Canonical(ODEReferralTask)
* rest.resource[=].supportedProfile[+] = Canonical(ODEReferralCancellationTask)
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #update
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[+].type = #DiagnosticReport
* rest.resource[=].supportedProfile[0] = Canonical(ODEOralEvaluationReport)
* rest.resource[=].interaction[0].code = #read
