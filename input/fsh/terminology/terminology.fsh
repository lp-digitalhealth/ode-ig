// Terminology publishes under http://ohia-codes.org (intentional; SUSHI warns about the mismatch).

CodeSystem: ODEReferralSubStatus
Id: ode-referral-sub-status
Title: "ODE Referral Sub-Status"
Description: "Business status of a referral's coordination Task: the finer-grained step within Task.status. Aligned to the IHE 360X transactions the bridge carries."
* ^url = "http://ohia-codes.org/CodeSystem/ode-referral-sub-status"
* ^caseSensitive = true
* ^experimental = false
* #referral-sent "Referral Sent" "The placer has sent the referral; the fulfiller has not yet acknowledged it."
* #received "Received" "The fulfiller's system has received the referral."
* #accepted "Accepted" "The fulfiller has accepted the referral."
* #declined "Declined" "The fulfiller has declined the referral."
* #appointment-confirmed "Appointment Confirmed" "The patient is scheduled with the fulfiller."
* #no-show "No-show" "The patient did not attend the scheduled appointment."
* #in-progress "In Progress" "Care under the referral has started."
* #pa-approved "Prior Authorization Approved" "A prior authorization needed for the referred service was approved."
* #outcome-interim "Outcome Interim" "An interim result or note has been returned."
* #outcome-final "Outcome Final" "The final outcome has been returned and the referral loop is closed."
* #cancelled "Cancelled" "The placer cancelled the referral."

ValueSet: ODEReferralSubStatusVS
Id: ode-referral-sub-status
Title: "ODE Referral Sub-Status Value Set"
Description: "ODE referral sub-status codes, plus the business-status codes of HL7 Clinical Order Workflows, which remain valid on an ODE referral Task."
* ^url = "http://ohia-codes.org/ValueSet/ode-referral-sub-status"
* ^experimental = false
* include codes from system ODEReferralSubStatus
* include codes from valueset $cowBusinessStatusVS

CodeSystem: ODEBillingRailCS
Id: ode-billing-rail
Title: "ODE Billing Rail"
Description: "The benefit and claim path a service is expected to be (referral) or is (claim) billed on."
* ^url = "http://ohia-codes.org/CodeSystem/ode-billing-rail"
* ^caseSensitive = true
* ^experimental = false
* #dental-benefit "Dental benefit" "Billed to a dental benefit plan."
* #dental-for-medical "Dental for medical" "A dental service billed to a medical benefit because it is inextricably linked to a covered medical service."
* #medical-professional "Medical professional" "Billed to a medical benefit as a professional service."
* #dme "Durable medical equipment" "Billed as durable medical equipment."

ValueSet: ODEBillingRailVS
Id: ode-billing-rail
Title: "ODE Billing Rail Value Set"
Description: "All ODE billing rails."
* ^url = "http://ohia-codes.org/ValueSet/ode-billing-rail"
* ^experimental = false
* include codes from system ODEBillingRailCS

// TO VERIFY against the regulation text before publication: the entries below are the builder's
// reading of the CMS inextricable-linkage examples at 42 CFR 411.15(i)(3) through CY2025.
CodeSystem: ODEInextricableLinkageCategory
Id: ode-inextricable-linkage-category
Title: "ODE Inextricable Linkage Category"
Description: "The covered medical service to which a dental service is inextricably linked, following clauses (A) to (F) of 42 CFR 411.15(i)(3)(i). The rule says the list is not exhaustive, so the binding is extensible. Update when the annual Physician Fee Schedule rule expands the list."
* ^url = "http://ohia-codes.org/CodeSystem/ode-inextricable-linkage-category"
* ^caseSensitive = true
* ^experimental = false
* #organ-transplant "Organ transplant" "Dental services before or with an organ transplant, including hematopoietic stem cell and bone marrow transplant."
* #cardiac-valve-replacement "Cardiac valve replacement" "Dental services before or with cardiac valve replacement."
* #valvuloplasty "Valvuloplasty" "Dental services before or with a valvuloplasty procedure."
* #head-neck-cancer-treatment "Head and neck cancer treatment" "Dental services before or with treatment of head and neck cancer, and for dental or oral complications after it."
* #chemotherapy "Chemotherapy" "Dental services before or with chemotherapy for cancer."
* #car-t-cell-therapy "CAR T-cell therapy" "Dental services before or with CAR T-cell therapy."
* #high-dose-bone-modifying-agents "High-dose bone-modifying agents" "Dental services before or with high-dose bone-modifying agents used in the treatment of cancer."
* #dialysis-esrd "Dialysis for end-stage renal disease" "Dental services before or with dialysis services for end-stage renal disease."
* #ridge-reconstruction-tumor-removal "Dental ridge reconstruction with tumor removal" "Reconstruction of a dental ridge performed as a result of, and at the same time as, the surgical removal of a tumor."
* #jaw-fracture-reduction "Jaw fracture reduction" "Stabilization or immobilization of teeth in connection with the reduction of a jaw fracture."
* #dental-splint "Dental splint for a covered condition" "Dental splints used in conjunction with covered treatment of a covered medical condition, such as a dislocated jaw joint."
* #jaw-radiation-preparation "Radiation treatment of neoplastic disease of the jaw" "Extraction of teeth to prepare the jaw for radiation treatment of neoplastic disease."

ValueSet: ODEInextricableLinkageCategoryVS
Id: ode-inextricable-linkage-category
Title: "ODE Inextricable Linkage Category Value Set"
Description: "All ODE inextricable linkage categories."
* ^url = "http://ohia-codes.org/ValueSet/ode-inextricable-linkage-category"
* ^experimental = false
* include codes from system ODEInextricableLinkageCategory

CodeSystem: ODEOralEvaluationOutcome
Id: ode-oral-evaluation-outcome
Title: "ODE Oral Evaluation Outcome"
Description: "The headline result of an oral evaluation requested before a medical procedure. It reports findings; it is not a recommendation to proceed and is not a clearance."
* ^url = "http://ohia-codes.org/CodeSystem/ode-oral-evaluation-outcome"
* ^caseSensitive = true
* ^experimental = false
* #no-findings "No findings" "The evaluation found nothing that needs dental treatment before the planned medical procedure."
* #findings-treatment-complete "Findings, treatment complete" "Findings were present and the dental treatment for them is complete."
* #findings-treatment-pending "Findings, treatment pending" "Findings are present and dental treatment for them is not yet complete."

ValueSet: ODEOralEvaluationOutcomeVS
Id: ode-oral-evaluation-outcome
Title: "ODE Oral Evaluation Outcome Value Set"
Description: "All ODE oral evaluation outcomes."
* ^url = "http://ohia-codes.org/ValueSet/ode-oral-evaluation-outcome"
* ^experimental = false
* include codes from system ODEOralEvaluationOutcome

ValueSet: ODEClaimCareTeamRoleVS
Id: ode-claim-care-team-role
Title: "ODE Claim Care Team Role Value Set"
Description: "Roles of care team members on an ODE claim: the HL7 claim care team roles."
* ^url = "http://ohia-codes.org/ValueSet/ode-claim-care-team-role"
* ^experimental = false
* include codes from system $careTeamRole

ValueSet: ODEClaimSupportingInfoCategoryVS
Id: ode-claim-supporting-info-category
Title: "ODE Claim Supporting Information Category Value Set"
Description: "Categories of supporting information on an ODE claim: the HL7 claim information categories."
* ^url = "http://ohia-codes.org/ValueSet/ode-claim-supporting-info-category"
* ^experimental = false
* include codes from system $claimInfoCategory

ValueSet: ODEClaimDiagnosisTypeVS
Id: ode-claim-diagnosis-type
Title: "ODE Claim Diagnosis Type Value Set"
Description: "Types of diagnosis on an ODE claim: the HL7 example diagnosis types."
* ^url = "http://ohia-codes.org/ValueSet/ode-claim-diagnosis-type"
* ^experimental = false
* include codes from system $diagnosisType
