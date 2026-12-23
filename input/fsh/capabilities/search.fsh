Instance: ode-referral-id
InstanceOf: SearchParameter
Title: "ODE Referral Id"
Usage: #definition
* url = "http://hl7.org/fhir/us/ode/SearchParameter/ode-referral-id"
* name = "ODEReferralId"
* status = #draft
* experimental = false
* date = "2026-12-23"
* description = "Finds a referral request or its Task by the referral identifier (system urn:ohia:referral-id). Optional: the standard identifier search, with the system stated, returns the same resources."
* code = #referral-id
* base[0] = #ServiceRequest
* base[+] = #Task
* type = #token
* expression = "ServiceRequest.identifier.where(system='urn:ohia:referral-id') | Task.identifier.where(system='urn:ohia:referral-id')"
* xpathUsage = #normal
