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
* rest.documentation = "A placer sends a referral as one transaction Bundle holding the ServiceRequest, its coordination Task and the resources they reference. It SHALL keep the ServiceRequest as its own record and is the only party that changes it. A receiver of medications SHALL look in both MedicationRequest and MedicationStatement."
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
* rest.resource[=].searchParam[0].name = "identifier"
* rest.resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Task-identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Search by referral identifier: identifier=urn:ohia:referral-id|[value]"
* rest.resource[=].searchParam[=].extension[0].url = $expectation
* rest.resource[=].searchParam[=].extension[=].valueCode = #SHALL
* rest.resource[=].searchParam[+].name = "referral-id"
* rest.resource[=].searchParam[=].definition = Canonical(ode-referral-id)
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].extension[0].url = $expectation
* rest.resource[=].searchParam[=].extension[=].valueCode = #MAY
* rest.resource[+].type = #DocumentReference
* rest.resource[=].supportedProfile[0] = Canonical(ODEReferralDocumentReference)
* rest.resource[=].supportedProfile[+] = Canonical(ODEIntraoralPhotoDocumentReference)
* rest.resource[=].interaction[0].code = #read
* rest.resource[+].type = #Observation
* rest.resource[=].supportedProfile[0] = Canonical(ODEObservation)
* rest.resource[=].interaction[0].code = #read
* rest.resource[+].type = #Encounter
* rest.resource[=].supportedProfile[0] = Canonical(ODEEncounter)
* rest.resource[=].interaction[0].code = #read
* rest.resource[+].type = #Provenance
* rest.resource[=].extension[0].url = $expectation
* rest.resource[=].extension[=].valueCode = #SHOULD
* rest.resource[=].supportedProfile[0] = $ucProvenance
* rest.resource[=].documentation = "Who wrote, sent and converted the referral, sent in the same Bundle. Recommended, not required."
* rest.resource[=].interaction[0].code = #create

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
* rest.documentation = "A fulfiller accepts a referral transaction Bundle and answers with a transaction-response Bundle, or an OperationOutcome on failure. It SHALL NOT reject a Bundle because it carries resources this guide does not profile. It updates the coordination Task and never the placer's ServiceRequest. The fulfiller treats the referral request it received as a read-only copy; it may be an intermediary acting for a practice whose own software does not speak FHIR. A receiver of medications SHALL look in both MedicationRequest and MedicationStatement."
* rest.interaction.code = #transaction
* rest.resource[0].type = #ServiceRequest
* rest.resource[=].supportedProfile[0] = Canonical(ODEMedicalToDentalReferral)
* rest.resource[=].supportedProfile[+] = Canonical(ODEDentalToDentalReferral)
* rest.resource[=].supportedProfile[+] = Canonical(ODEDentalToMedicalReferral)
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].searchParam[0].name = "identifier"
* rest.resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Search by referral identifier: identifier=urn:ohia:referral-id|[value]"
* rest.resource[=].searchParam[=].extension[0].url = $expectation
* rest.resource[=].searchParam[=].extension[=].valueCode = #SHALL
* rest.resource[=].searchParam[+].name = "referral-id"
* rest.resource[=].searchParam[=].definition = Canonical(ode-referral-id)
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].extension[0].url = $expectation
* rest.resource[=].searchParam[=].extension[=].valueCode = #MAY
* rest.resource[+].type = #Task
* rest.resource[=].supportedProfile[0] = Canonical(ODEReferralTask)
* rest.resource[=].supportedProfile[+] = Canonical(ODEReferralCancellationTask)
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #update
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].searchParam[0].name = "identifier"
* rest.resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Task-identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Search by referral identifier: identifier=urn:ohia:referral-id|[value]"
* rest.resource[=].searchParam[=].extension[0].url = $expectation
* rest.resource[=].searchParam[=].extension[=].valueCode = #SHALL
* rest.resource[=].searchParam[+].name = "referral-id"
* rest.resource[=].searchParam[=].definition = Canonical(ode-referral-id)
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].extension[0].url = $expectation
* rest.resource[=].searchParam[=].extension[=].valueCode = #MAY
* rest.resource[+].type = #DiagnosticReport
* rest.resource[=].supportedProfile[0] = Canonical(ODEOralEvaluationReport)
* rest.resource[=].interaction[0].code = #read
* rest.resource[+].type = #DocumentReference
* rest.resource[=].supportedProfile[0] = Canonical(ODEReferralDocumentReference)
* rest.resource[=].supportedProfile[+] = Canonical(ODEIntraoralPhotoDocumentReference)
* rest.resource[=].interaction[0].code = #read
* rest.resource[+].type = #Observation
* rest.resource[=].supportedProfile[0] = Canonical(ODEObservation)
* rest.resource[=].interaction[0].code = #read
* rest.resource[+].type = #Encounter
* rest.resource[=].supportedProfile[0] = Canonical(ODEEncounter)
* rest.resource[=].interaction[0].code = #read
* rest.resource[+].type = #Subscription
* rest.resource[=].extension[0].url = $expectation
* rest.resource[=].extension[=].valueCode = #SHOULD
* rest.resource[=].extension[+].url = $topicCanonical
* rest.resource[=].extension[=].valueCanonical = Canonical(ode-referral-status)
* rest.resource[=].supportedProfile[0] = $backportSubscription
* rest.resource[=].documentation = "Referral status notifications. The subscription may be set up administratively, as Clinical Order Workflows describes, or created by the subscriber."
* rest.resource[=].interaction[0].code = #create
* rest.resource[=].interaction[+].code = #read
* rest.operation[0].name = "submit-attachment"
* rest.operation[=].definition = Canonical(ode-submit-attachment)
* rest.operation[=].documentation = "The placer adds an attachment to a referral already sent."
* rest.operation[=].extension[0].url = $expectation
* rest.operation[=].extension[=].valueCode = #MAY
