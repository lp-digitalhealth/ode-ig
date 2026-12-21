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

Instance: ode-claim-submit
InstanceOf: OperationDefinition
Title: "ODE Claim Submit"
Usage: #definition
* name = "ODEClaimSubmit"
* status = #draft
* kind = #operation
* experimental = false
* date = "2026-12-21"
* description = "Submit a claim for adjudication. Modeled on the Da Vinci PAS Claim/$submit operation: the input is one ODE Claim Bundle; the output is a Bundle whose first entry is the ClaimResponse, or an OperationOutcome when the Bundle cannot be processed. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* code = #submit
* system = false
* type = true
* instance = false
* resource = #Claim
* parameter[0].name = #resource
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "An ODE Claim Bundle: the claim and every resource it references."
* parameter[=].type = #Bundle
* parameter[=].targetProfile = Canonical(ODEClaimBundle)
* parameter[+].name = #return
* parameter[=].use = #out
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].documentation = "A Bundle whose first entry is the ClaimResponse."
* parameter[=].type = #Bundle

Instance: ode-claim-submitter
InstanceOf: CapabilityStatement
Title: "ODE Claim Submitter"
Usage: #definition
* name = "ODEClaimSubmitter"
* status = #draft
* experimental = false
* date = "2026-12-21"
* description = "Requirements for a system that submits ODE claims. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #client
* rest.documentation = "A submitter posts one ODE Claim Bundle to Claim/$submit. Every claim SHALL populate meta.profile with the ODE claim profile it conforms to."
* rest.resource[0].type = #Claim
* rest.resource[=].supportedProfile[0] = Canonical(ODEOralClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEProfessionalClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEInstitutionalClaim)
* rest.resource[=].operation[0].name = "submit"
* rest.resource[=].operation[=].definition = Canonical(ode-claim-submit)

Instance: ode-claim-receiver
InstanceOf: CapabilityStatement
Title: "ODE Claim Receiver"
Usage: #definition
* name = "ODEClaimReceiver"
* status = #draft
* experimental = false
* date = "2026-12-21"
* description = "Requirements for a system that receives ODE claims and routes them by billing rail. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* rest.mode = #server
* rest.documentation = "A receiver accepts Claim/$submit, routes the claim by its billing rail and claim type, and SHALL NOT reject a Bundle because it carries resources this guide does not profile."
* rest.resource[0].type = #Claim
* rest.resource[=].supportedProfile[0] = Canonical(ODEOralClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEProfessionalClaim)
* rest.resource[=].supportedProfile[+] = Canonical(ODEInstitutionalClaim)
* rest.resource[=].operation[0].name = "submit"
* rest.resource[=].operation[=].definition = Canonical(ode-claim-submit)
