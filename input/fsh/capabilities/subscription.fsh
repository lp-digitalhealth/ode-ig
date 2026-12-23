Instance: ode-referral-status
InstanceOf: SubscriptionTopic
Title: "ODE Referral Status"
Usage: #definition
* url = "http://hl7.org/fhir/us/ode/SubscriptionTopic/ode-referral-status"
* title = "ODE Referral Status"
* status = #draft
* experimental = false
* date = "2026-12-23"
* description = "Fires when the coordination Task of an ODE referral is created, or when its status, business status or output changes."
* resourceTrigger.description = "A referral Task is created, or its status, businessStatus or output changes. Other edits to the Task do not fire."
* resourceTrigger.resource = "http://hl7.org/fhir/StructureDefinition/Task"
* resourceTrigger.supportedInteraction[0] = #create
* resourceTrigger.supportedInteraction[+] = #update
* resourceTrigger.fhirPathCriteria = "%current.identifier.where(system = 'urn:ohia:referral-id').exists() and (%previous.empty() or (%previous.status ~ %current.status).not() or (%previous.businessStatus ~ %current.businessStatus).not() or (%previous.output ~ %current.output).not())"
* canFilterBy[0].description = "One referral Task, by its id"
* canFilterBy[=].resource = "http://hl7.org/fhir/StructureDefinition/Task"
* canFilterBy[=].filterParameter = "_id"
* canFilterBy[+].description = "All referral Tasks of one patient"
* canFilterBy[=].resource = "http://hl7.org/fhir/StructureDefinition/Task"
* canFilterBy[=].filterParameter = "patient"
* canFilterBy[+].description = "The Task of one referral, by its referral identifier"
* canFilterBy[=].resource = "http://hl7.org/fhir/StructureDefinition/Task"
* canFilterBy[=].filterParameter = "identifier"
* notificationShape.resource = "http://hl7.org/fhir/StructureDefinition/Task"
