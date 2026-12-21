// Claims submission: split profiles, one per claim type. Completeness is enforced structurally,
// per type, not by conditional invariants on one union profile.

Invariant: ode-claim-1
Description: "Every ODE claim SHALL declare the profile it conforms to in meta.profile."
Severity: #error
Expression: "meta.profile.exists()"

Invariant: ode-oral-claim-1
Description: "Each service line SHALL carry a CPT or HCPCS code beside its CDT code."
Severity: #error
Expression: "productOrService.coding.where(system = 'http://www.ama-assn.org/go/cpt' or system = 'http://www.cms.gov/Medicare/Coding/HCPCSReleaseCodeSets').exists()"

Profile: ODEClaimBase
Parent: Claim
Id: ode-claim-base
Title: "ODE Claim (base)"
Description: "What every ODE claim carries, whatever its type. Base FHIR Claim (US Core has no Claim profile). It holds the shared slice definitions and the billing rail actually used, which decides where the claim is routed. The X12 837 transactions are produced downstream by a separate translator and are not reproduced here. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* ^abstract = true
* obeys ode-claim-1 and ode-linkage-1
* extension contains ODEBillingRail named billingRail 1..1 MS and ODEInextricableLinkage named inextricableLinkage 0..1 MS
* extension[billingRail] ^short = "The billing rail actually used (the routing determinant)"
* extension[inextricableLinkage] ^short = "Required when the rail is dental-for-medical"
* status MS
* use = #claim
* type MS
* patient MS
* patient only Reference($ucPatient)
* created MS
* insurer 1..1 MS
* insurer only Reference($ucOrganization)
* provider MS
* provider only Reference($ucOrganization or $ucPractitionerRole or $ucPractitioner)
* provider ^short = "Billing provider"
* priority MS
* referral MS
* referral only Reference(ODEReferralServiceRequest)
* referral ^short = "The ODE referral this claim follows from, when there is one"
* careTeam MS
* careTeam.provider MS
* careTeam.role MS
* careTeam.role from ODEClaimCareTeamRoleVS (extensible)
* supportingInfo MS
* supportingInfo.category from ODEClaimSupportingInfoCategoryVS (extensible)
* diagnosis 1..* MS
* diagnosis.diagnosis[x] MS
* diagnosis.type MS
* diagnosis.type from ODEClaimDiagnosisTypeVS (extensible)
* insurance MS
* insurance.coverage only Reference($ucCoverage)
* item 1..* MS
* item.sequence MS
* item.productOrService MS
* item.serviced[x] MS

Profile: ODEOralClaim
Parent: ODEClaimBase
Id: ode-oral-claim
Title: "ODE Oral Claim"
Description: "An oral claim for dental services billed to a medical benefit (downstream: X12 837D). Required here, structurally: an ICD-10-CM diagnosis that links the dental service to the covered medical service, the KX modifier on each service line, the tooth, and a CPT or HCPCS code beside the CDT code. The diagnosis code is assigned at billing time by a coding service or biller; it is not expected in the dentist's clinical record. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* type = $claimType#oral
* extension[inextricableLinkage] 1..1
* diagnosis ^slicing.discriminator.type = #pattern
* diagnosis ^slicing.discriminator.path = "diagnosis.ofType(CodeableConcept)"
* diagnosis ^slicing.rules = #open
* diagnosis contains linkage 1..* MS
* diagnosis[linkage].diagnosisCodeableConcept ^patternCodeableConcept.coding.system = "http://hl7.org/fhir/sid/icd-10-cm"
* diagnosis[linkage] ^short = "ICD-10-CM diagnosis linking the dental service to the covered medical service"
* item obeys ode-oral-claim-1
* item.productOrService.coding ^slicing.discriminator.type = #value
* item.productOrService.coding ^slicing.discriminator.path = "system"
* item.productOrService.coding ^slicing.rules = #open
* item.productOrService.coding contains cdt 1..1 MS and cpt 0..1 MS and hcpcs 0..1 MS
* item.productOrService.coding[cdt].system = $cdt
* item.productOrService.coding[cpt].system = $cpt
* item.productOrService.coding[hcpcs].system = $hcpcs
* item.modifier 1..* MS
* item.modifier ^slicing.discriminator.type = #pattern
* item.modifier ^slicing.discriminator.path = "$this"
* item.modifier ^slicing.rules = #open
* item.modifier contains kx 1..1 MS
* item.modifier[kx] = $hcpcs#KX
* item.modifier[kx] ^short = "KX: requirements specified in the medical policy have been met"
* item.bodySite 1..1 MS
* item.bodySite.coding ^slicing.discriminator.type = #value
* item.bodySite.coding ^slicing.discriminator.path = "system"
* item.bodySite.coding ^slicing.rules = #open
* item.bodySite.coding contains tooth 1..1 MS
* item.bodySite.coding[tooth].system = $tooth
* item.bodySite.coding[tooth].code 1..1
* item.bodySite.coding[tooth] ^short = "Tooth, ADA Universal Tooth Designation"

Profile: ODEProfessionalClaim
Parent: ODEClaimBase
Id: ode-professional-claim
Title: "ODE Professional Claim"
Description: "A professional claim (downstream: X12 837P). Scaffold on the base: the universal core plus a CPT or HCPCS code on each service line. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* type = $claimType#professional
* item.productOrService.coding ^slicing.discriminator.type = #value
* item.productOrService.coding ^slicing.discriminator.path = "system"
* item.productOrService.coding ^slicing.rules = #open
* item.productOrService.coding contains cpt 0..1 MS and hcpcs 0..1 MS
* item.productOrService.coding[cpt].system = $cpt
* item.productOrService.coding[hcpcs].system = $hcpcs

Profile: ODEInstitutionalClaim
Parent: ODEClaimBase
Id: ode-institutional-claim
Title: "ODE Institutional Claim"
Description: "An institutional claim (downstream: X12 837I). Scaffold on the base. If inpatient and outpatient requirements diverge, split this into two profiles; do not add conditional invariants. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* type = $claimType#institutional
* facility MS
* item.revenue MS

Profile: ODEClaimBundle
Parent: Bundle
Id: ode-claim-bundle
Title: "ODE Claim Bundle"
Description: "The Bundle submitted to Claim/$submit: the claim first, then every resource it references. Modeled on the Da Vinci PAS request Bundle. Resources this guide does not profile may be included. Optional: claims submission is a convenience outside this guide's referral scope, and the X12 837 transaction is the master record of a claim."
* type = #collection
* timestamp 1..1 MS
* entry 1..* MS
* entry.fullUrl 1..1
* entry.resource 1..1
* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
* entry contains claim 1..1 MS
* entry[claim].resource only ODEOralClaim or ODEProfessionalClaim or ODEInstitutionalClaim
* entry[claim] ^short = "The claim, as the first entry"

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
