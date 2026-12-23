Profile: ODEReferralServiceRequest
Parent: $ucServiceRequest
Id: ode-referral-servicerequest
Title: "ODE Referral ServiceRequest (base)"
Description: "What every ODE referral request carries, whatever its direction. Inherits US Core ServiceRequest. The referral workflow conforms to HL7 Clinical Order Workflows through the ODE Referral Task; this request is the authorization, and only its placer changes it."
* ^abstract = true
* obeys ode-linkage-1
* extension contains ODEBillingRail named billingRail 0..1 and ODEInextricableLinkage named inextricableLinkage 0..1
* extension[billingRail] ^short = "Optional eligibility data: the benefit the referrer expects the service to fall under. A sender SHOULD populate it when known; a receiver may ignore it"
* extension[inextricableLinkage] ^short = "Optional eligibility data: the covered medical service this dental service is linked to. A sender SHALL send it when the rail is dental-for-medical; a receiver may ignore it"
* identifier MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains referralId 1..1 MS
* identifier[referralId].system = $referralId
* identifier[referralId].value 1..1
* identifier[referralId] ^short = "The referral id shared by the request, its Task and every later exchange"
* intent = #order
* category contains referral 1..1 MS
* category[referral] = $sct#103696004
* code ^comment = "A code is not always available. Where no established code describes the requested service, populate code.text only; never fabricate a coding."
* requester 1..1 MS
* performer MS
* reasonCode MS
* reasonReference MS
* insurance ^short = "Optional. The patient's insurance (Coverage) and any prior authorization or predetermination already decided (ClaimResponse)"
* insurance ^comment = "A sender SHOULD send what it knows. A Coverage SHOULD conform to US Core Coverage. A receiver SHALL NOT reject a referral because this element is present, absent or incomplete."
* supportingInfo MS

Profile: ODEMedicalToDentalReferral
Parent: ODEReferralServiceRequest
Id: ode-medical-to-dental-referral
Title: "ODE Medical-to-Dental Referral"
Description: "A referral from a medical provider to a dental provider. Diagnoses are ICD-10-CM, as medical systems record them. The requested service is CPT or HCPCS where a code exists, otherwise text. No CDT."
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding contains cpt 0..1 MS and hcpcs 0..1 MS
* code.coding[cpt].system = $cpt
* code.coding[hcpcs].system = $hcpcs
* reasonCode ^slicing.discriminator.type = #pattern
* reasonCode ^slicing.discriminator.path = "$this"
* reasonCode ^slicing.rules = #open
* reasonCode contains icd10 0..* MS
* reasonCode[icd10] ^patternCodeableConcept.coding.system = "http://hl7.org/fhir/sid/icd-10-cm"
* reasonCode[icd10] ^short = "ICD-10-CM diagnosis (medical-authored)"

Profile: ODEDentalToDentalReferral
Parent: ODEReferralServiceRequest
Id: ode-dental-to-dental-referral
Title: "ODE Dental-to-Dental Referral"
Description: "A referral between dental providers. The requested service is CDT; SNODENT SHOULD be added where the system supports it. The tooth is required. Dentists do not assign diagnosis codes: the reason is text, and no ICD-10-CM coding is expected."
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding contains cdt 1..* MS and snodent 0..*
* code.coding[cdt].system = $cdt
* code.coding[snodent].system = $snodent
* code.coding[snodent] ^short = "SNODENT (SHOULD be populated where the dental system supports it)"
* bodySite 1..* MS
* bodySite.coding ^slicing.discriminator.type = #value
* bodySite.coding ^slicing.discriminator.path = "system"
* bodySite.coding ^slicing.rules = #open
* bodySite.coding contains tooth 1..1 MS
* bodySite.coding[tooth].system = $tooth
* bodySite.coding[tooth].code 1..1
* bodySite.coding[tooth] ^short = "Tooth, ADA Universal Tooth Designation"
* reasonCode ^comment = "Text is sufficient. A diagnosis code, where one is needed downstream, is added by a coding service (see the ODE 360X bridge), not by the dentist."

Profile: ODEDentalToMedicalReferral
Parent: ODEReferralServiceRequest
Id: ode-dental-to-medical-referral
Title: "ODE Dental-to-Medical Referral"
Description: "A referral from a dental provider to a medical provider. The dentist states the reason in text and attaches the screening or finding that prompted it. A CPT or HCPCS service code and an ICD-10-CM diagnosis MAY be present; where the receiving medical system needs them, a coding service adds them in transit and records that it did."
* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding contains cpt 0..1 MS and hcpcs 0..1 MS and snodent 0..1
* code.coding[cpt].system = $cpt
* code.coding[hcpcs].system = $hcpcs
* code.coding[snodent].system = $snodent
* code.coding[snodent] ^short = "SNODENT (SHOULD be populated where the dental system supports it)"
* reasonCode ^slicing.discriminator.type = #pattern
* reasonCode ^slicing.discriminator.path = "$this"
* reasonCode ^slicing.rules = #open
* reasonCode contains icd10 0..*
* reasonCode[icd10] ^patternCodeableConcept.coding.system = "http://hl7.org/fhir/sid/icd-10-cm"
* reasonCode[icd10] ^short = "ICD-10-CM diagnosis (SHOULD be present when the referral reaches a medical system; assigned by a coding service, not the dentist)"
* supportingInfo 1..*
* supportingInfo ^short = "The screening or finding result that prompted the referral"

Profile: ODEMedicationList
Parent: List
Id: ode-medication-list
Title: "ODE Medication List"
Description: "A patient's medication list sent with a referral. Base FHIR List (US Core has no List profile)."
* status MS
* mode MS
* code 1..1 MS
* code = $loinc#10160-0
* subject 1..1 MS
* subject only Reference($ucPatient)
* date MS
* entry MS
* entry.item only Reference($ucMedicationRequest or MedicationStatement)
