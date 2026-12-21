Extension: ODEBillingRail
Id: ode-billing-rail
Title: "ODE Billing Rail"
Description: "The billing rail of a service. On a referral (ServiceRequest, Task) it is the rail the referrer anticipates; on a Claim it is the rail actually used. One definition for all three contexts. Not a modifier extension: a receiver that does not understand it may ignore it."
Context: ServiceRequest, Claim, Task
* value[x] only CodeableConcept
* value[x] 1..1
* valueCodeableConcept from ODEBillingRailVS (required)

Extension: ODEInextricableLinkage
Id: ode-inextricable-linkage
Title: "ODE Inextricable Linkage"
Description: "States that a dental service is inextricably linked to a covered medical service (42 CFR 411.15(i)(3)), and to which one. A sibling of the Da Vinci CRD coverage-information extension: same host resource, same Coverage. Not a modifier extension: a receiver that does not understand it may ignore it."
Context: ServiceRequest, Claim
* extension contains
    coveredServiceCategory 1..1 and
    linkedCoveredService 0..1 and
    linkingDiagnosis 0..* and
    attestation 0..1
* extension[coveredServiceCategory] ^short = "Which covered medical service the dental service is linked to"
* extension[coveredServiceCategory].value[x] only CodeableConcept
* extension[coveredServiceCategory].value[x] 1..1
* extension[coveredServiceCategory].valueCodeableConcept from ODEInextricableLinkageCategoryVS (extensible)
* extension[linkedCoveredService] ^short = "The covered medical service itself: its order or procedure, or a code or text for it"
* extension[linkedCoveredService].value[x] only Reference(ServiceRequest or Procedure) or CodeableConcept
* extension[linkedCoveredService].value[x] 1..1
* extension[linkingDiagnosis] ^short = "The medical diagnosis that links the two services (assigned by a medical author or by a coding service, never required of a dentist)"
* extension[linkingDiagnosis].value[x] only CodeableConcept or Reference(Condition)
* extension[linkingDiagnosis].value[x] 1..1
* extension[attestation] ^short = "True when the ordering or treating clinician attests to the linkage"
* extension[attestation].value[x] only boolean
* extension[attestation].value[x] 1..1

Invariant: ode-linkage-2
Description: "When the anticipated billing rail is dental-for-medical, the inextricable linkage SHOULD be present."
Severity: #warning
Expression: "extension.where(url = 'https://oralhealthalliance.net/fhir/StructureDefinition/ode-billing-rail').value.coding.where(system = 'http://ohia-codes.org/CodeSystem/ode-billing-rail' and code = 'dental-for-medical').exists() implies extension.where(url = 'https://oralhealthalliance.net/fhir/StructureDefinition/ode-inextricable-linkage').exists()"

Invariant: ode-linkage-1
Description: "When the billing rail is dental-for-medical, the inextricable linkage SHALL be present."
Severity: #error
Expression: "extension.where(url = 'https://oralhealthalliance.net/fhir/StructureDefinition/ode-billing-rail').value.coding.where(system = 'http://ohia-codes.org/CodeSystem/ode-billing-rail' and code = 'dental-for-medical').exists() implies extension.where(url = 'https://oralhealthalliance.net/fhir/StructureDefinition/ode-inextricable-linkage').exists()"
