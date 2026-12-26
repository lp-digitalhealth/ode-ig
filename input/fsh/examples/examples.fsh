Instance: example-patient
InstanceOf: $ucPatient
Title: "Example patient"
Description: "A synthetic patient for the ODE examples."
Usage: #example
* identifier.system = "https://example.org/fhir/mrn"
* identifier.value = "ODE-EX-0001"
* name.family = "Example"
* name.given = "Angela"
* gender = #female
* birthDate = "1961-04-12"

Instance: example-m2d-referral-dialysis
InstanceOf: ODEMedicalToDentalReferral
Title: "Example: pre-transplant oral evaluation referral"
Description: "A nephrology practice refers a dialysis patient for an oral evaluation before transplant. No CPT or HCPCS code describes the service, so the code is text. The anticipated rail is dental-for-medical, so the inextricable linkage is present."
Usage: #example
* extension[billingRail].valueCodeableConcept = ODEBillingRailCS#dental-for-medical
* extension[inextricableLinkage].extension[coveredServiceCategory].valueCodeableConcept = ODEInextricableLinkageCategory#dialysis-esrd
* extension[inextricableLinkage].extension[linkingDiagnosis].valueCodeableConcept = $icd10#N18.6 "End stage renal disease"
* extension[inextricableLinkage].extension[attestation].valueBoolean = true
* identifier[referralId].value = "REF-EX-001"
* status = #active
* intent = #order
* category[referral] = $sct#103696004 "Patient referral to specialist"
* code.text = "Pre-transplant oral evaluation"
* subject = Reference(example-patient)
* authoredOn = "2027-02-02T11:00:00-05:00"
* requester.display = "Example nephrologist"
* reasonCode[icd10] = $icd10#N18.6 "End stage renal disease"
* reasonCode[icd10].text = "End-stage renal disease"

Instance: example-referral-task
InstanceOf: ODEReferralTask
Title: "Example: coordination Task, referral sent"
Description: "The coordination Task as the placer sends it: requested, no owner yet."
Usage: #example
* identifier[referralId].value = "REF-EX-001"
* status = #requested
* businessStatus = ODEReferralSubStatus#referral-sent
* intent = #order
* code = $taskCode#fulfill
* focus = Reference(example-m2d-referral-dialysis)
* for = Reference(example-patient)
* authoredOn = "2027-02-02T11:00:00-05:00"

Instance: example-oral-evaluation-no-findings
InstanceOf: ODEOralEvaluationReport
Title: "Example: oral evaluation report, no findings"
Description: "The dental provider reports that the evaluation found nothing needing treatment before the planned procedure."
Usage: #example
* status = #final
* category = $sct#34043003 "Dental consultation and report"
* category.text = "Dental"
* code.text = "Oral evaluation before a medical procedure"
* subject = Reference(example-patient)
* effectiveDateTime = "2027-02-09T10:00:00-05:00"
* issued = "2027-02-09T15:00:00-05:00"
* performer.display = "Example dental practice"
* basedOn = Reference(example-m2d-referral-dialysis)
* conclusion = "Comprehensive oral evaluation with radiographs. No findings."
* conclusionCode[outcome] = ODEOralEvaluationOutcome#no-findings

Instance: example-d2d-referral
InstanceOf: ODEDentalToDentalReferral
Title: "Example: dental-to-dental referral"
Description: "A general dentist refers a patient to a specialist for one tooth. The CDT coding names the code system only; no real CDT code is reproduced in this guide, so the code shown is a placeholder. The reason is the dentist's own words. The SNOMED CT code beside them is optional and is for systems."
Usage: #example
* extension[billingRail].valueCodeableConcept = ODEBillingRailCS#dental-benefit
* identifier[referralId].value = "REF-EX-002"
* status = #active
* intent = #order
* category[referral] = $sct#103696004 "Patient referral to specialist"
* code.coding[cdt].system = $cdt
* code.coding[cdt].code = #D0000
* code.text = "Specialist evaluation of one tooth (placeholder code, not a real CDT code)"
* subject = Reference(example-patient)
* authoredOn = "2027-02-03T09:30:00-05:00"
* requester.display = "Example general dentist"
* reasonCode.text = "Non-restorable tooth — vertical root fracture"
* reasonCode.coding = $sct#109762009 "Vertical fracture of root of tooth"
* insurance[0] = Reference(example-coverage)
* insurance[+] = Reference(example-prior-authorization)
* bodySite.coding[tooth] = $tooth#30

Instance: example-d2m-referral
InstanceOf: ODEDentalToMedicalReferral
Title: "Example: dental-to-medical referral"
Description: "A dentist refers a patient to a physician after a screening finding. No CPT or HCPCS code is chosen by the dentist, so the code is text; the finding travels as supporting information."
Usage: #example
* identifier[referralId].value = "REF-EX-003"
* status = #active
* intent = #order
* category[referral] = $sct#103696004 "Patient referral to specialist"
* code.text = "Medical evaluation following an elevated blood pressure screening"
* subject = Reference(example-patient)
* authoredOn = "2027-02-04T14:00:00-05:00"
* requester.display = "Example general dentist"
* supportingInfo.display = "Blood pressure screening result recorded at the dental visit"

Instance: example-referral-cancellation-task
InstanceOf: ODEReferralCancellationTask
Title: "Example: cancellation request Task"
Description: "The placer asks the fulfiller to stop work on a referral the fulfiller has already started."
Usage: #example
* status = #requested
* intent = #order
* code = $taskCode#abort
* focus = Reference(example-referral-task)
* for = Reference(example-patient)
* authoredOn = "2027-02-05T08:00:00-05:00"

Instance: example-medication-list
InstanceOf: ODEMedicationList
Title: "Example: medication list"
Description: "A medication list sent with a referral. One medication is a MedicationRequest, the other, a blood thinner, a MedicationStatement. A receiver that looks in only one place misses one of them."
Usage: #example
* status = #current
* mode = #snapshot
* code = $loinc#10160-0 "History of Medication use Narrative"
* subject = Reference(example-patient)
* date = "2027-02-02"
* entry[0].item = Reference(example-medication-request)
* entry[+].item = Reference(example-medication-statement)

Instance: example-medication-request
InstanceOf: $ucMedicationRequest
Title: "Example: medication as a request"
Description: "A medication the sending practice prescribed."
Usage: #example
* status = #active
* intent = #order
* medicationCodeableConcept = $rxnorm#1152291 "amlodipine Oral Product"
* medicationCodeableConcept.text = "Amlodipine"
* subject = Reference(example-patient)
* authoredOn = "2027-01-12"
* requester.display = "Example nephrologist"

Instance: example-medication-statement
InstanceOf: MedicationStatement
Title: "Example: medication as a statement"
Description: "A blood thinner the patient says she takes. US Core 6.1.0 has no profile for this resource."
Usage: #example
* status = #active
* medicationCodeableConcept = $rxnorm#1163766 "clopidogrel Oral Product"
* medicationCodeableConcept.text = "Clopidogrel (Plavix)"
* subject = Reference(example-patient)
* dateAsserted = "2027-02-02"
* informationSource = Reference(example-patient)

Instance: example-referral-document
InstanceOf: ODEReferralDocumentReference
Title: "Example: referral note"
Description: "A short note sent with the dental-to-dental referral, carried inside the resource."
Usage: #example
* status = #current
* type = $loinc#57133-1 "Referral note"
* category = http://hl7.org/fhir/us/core/CodeSystem/us-core-documentreference-category#clinical-note "Clinical Note"
* subject = Reference(example-patient)
* date = "2027-02-03T09:30:00-05:00"
* author.display = "Example general dentist"
* content.attachment.contentType = #text/plain
* content.attachment.data = "UGF0aWVudCByZXBvcnRzIHBhaW4gb24gYml0aW5nLiBQbGVhc2UgZXZhbHVhdGUu"
* content.attachment.title = "Referral note"
* context.related = Reference(example-d2d-referral)

Instance: example-intraoral-photo
InstanceOf: ODEIntraoralPhotoDocumentReference
Title: "Example: intraoral photo sent by address"
Description: "A photo the patient took, retrieved from the address given. The tooth is stated by the finding that is derived from it."
Usage: #example
* status = #current
* type = $loinc#72170-4
* category.text = "Clinical photograph"
* subject = Reference(example-patient)
* date = "2027-02-03T08:15:00-05:00"
* author = Reference(example-patient)
* content.attachment.contentType = #image/jpeg
* content.attachment.url = "https://dental.example.org/fhir/Binary/example-photo-1"
* content.attachment.title = "Lower right, tooth 30"
* context.related = Reference(example-d2d-referral)

Instance: example-visit
InstanceOf: ODEEncounter
Title: "Example: visit for a referral"
Description: "The specialist's visit that followed the dental-to-dental referral."
Usage: #example
* status = #finished
* class = $actCode#AMB "ambulatory"
* type.text = "Specialist dental consultation"
* subject = Reference(example-patient)
* basedOn = Reference(example-d2d-referral)
* period.start = "2027-02-10T10:00:00-05:00"
* period.end = "2027-02-10T10:45:00-05:00"

Instance: example-finding
InstanceOf: ODEObservation
Title: "Example: finding read from a photo"
Description: "A finding on tooth 30 read from the intraoral photo. No established code describes it, so the code is text."
Usage: #example
* status = #final
* category[us-core] = $obsCategory#exam "Exam"
* code.text = "Visible fracture line"
* subject = Reference(example-patient)
* encounter = Reference(example-visit)
* effectiveDateTime = "2027-02-10T10:20:00-05:00"
* valueString = "Fracture line visible on the chewing surface"
* bodySite.coding[tooth] = $tooth#30
* derivedFrom = Reference(example-intraoral-photo)

Instance: example-referral-subscription
InstanceOf: Subscription
Title: "Example: subscription to referral status"
Description: "Asks to be told when the status of one patient's referrals changes. The topic address goes in criteria; the filter is an extension on it."
Usage: #example
* meta.profile = $backportSubscription
* status = #active
* reason = "Referral status changes for one patient"
* criteria = "http://hl7.org/fhir/us/ode/SubscriptionTopic/ode-referral-status"
* criteria.extension.url = $filterCriteria
* criteria.extension.valueString = "Task?patient=Patient/example-patient"
* channel.type = #rest-hook
* channel.endpoint = "https://placer.example.org/fhir/notifications"
* channel.payload = #application/fhir+json
* channel.payload.extension.url = $payloadContent
* channel.payload.extension.valueCode = #full-resource

Instance: example-task-appointment-booked
InstanceOf: ODEReferralTask
Title: "Example: coordination Task, appointment booked"
Description: "The coordination Task after the fulfiller accepted the referral and booked the visit."
Usage: #example
* identifier[referralId].value = "REF-EX-001"
* status = #accepted
* businessStatus = ODEReferralSubStatus#appointment-booked
* intent = #order
* code = $taskCode#fulfill
* focus = Reference(example-m2d-referral-dialysis)
* for = Reference(example-patient)
* authoredOn = "2027-02-02T11:00:00-05:00"
* lastModified = "2027-02-03T10:00:00-05:00"
* owner.display = "Example dental practice"

Instance: example-notification-status
InstanceOf: Parameters
Usage: #inline
* meta.profile = $cowSubscriptionStatus
* parameter[0].name = "subscription"
* parameter[=].valueReference.identifier.system = "https://dental.example.org/subscriptions"
* parameter[=].valueReference.identifier.value = "SUB-EX-001"
* parameter[+].name = "topic"
* parameter[=].valueCanonical = "http://hl7.org/fhir/us/ode/SubscriptionTopic/ode-referral-status"
* parameter[+].name = "status"
* parameter[=].valueCode = #active
* parameter[+].name = "type"
* parameter[=].valueCode = #event-notification
* parameter[+].name = "notification-event"
* parameter[=].part[0].name = "event-number"
* parameter[=].part[=].valueString = "2"
* parameter[=].part[+].name = "timestamp"
* parameter[=].part[=].valueInstant = "2027-02-03T10:00:00-05:00"
* parameter[=].part[+].name = "focus"
* parameter[=].part[=].valueReference = Reference(example-task-appointment-booked)

Instance: example-referral-notification
InstanceOf: Bundle
Title: "Example: referral status notification"
Description: "What the fulfiller sends when an appointment is booked: the notification status and the changed Task."
Usage: #example
* meta.profile = $cowNotification
* type = #history
* timestamp = "2027-02-03T10:00:01-05:00"
* entry[0].fullUrl = "https://dental.example.org/fhir/Parameters/example-notification-status"
* entry[=].resource = example-notification-status
* entry[=].request.method = #GET
* entry[=].request.url = "https://dental.example.org/fhir/Subscription/SUB-EX-001/$status"
* entry[=].response.status = "200"
* entry[+].fullUrl = "https://dental.example.org/fhir/Task/example-task-appointment-booked"
* entry[=].resource = example-task-appointment-booked
* entry[=].request.method = #PUT
* entry[=].request.url = "Task/example-task-appointment-booked"
* entry[=].response.status = "200"

Instance: example-payer
InstanceOf: $ucOrganization
Title: "Example: dental plan"
Description: "A synthetic payer for the insurance examples."
Usage: #example
* active = true
* name = "Example Dental Plan"

Instance: example-coverage
InstanceOf: $ucCoverage
Title: "Example: dental insurance"
Description: "The patient's dental insurance, sent with the referral."
Usage: #example
* status = #active
* subscriberId = "EX-MEMBER-0001"
* beneficiary = Reference(example-patient)
* relationship = http://terminology.hl7.org/CodeSystem/subscriber-relationship#self
* payor = Reference(example-payer)

Instance: example-prior-authorization
InstanceOf: ClaimResponse
Title: "Example: approved prior authorization"
Description: "A prior authorization the payer had already approved when the referral was sent. Information only: the guide defines no request for it."
Usage: #example
* status = #active
* type = http://terminology.hl7.org/CodeSystem/claim-type#oral
* use = #preauthorization
* patient = Reference(example-patient)
* created = "2027-02-01"
* insurer = Reference(example-payer)
* outcome = #complete
* disposition = "Approved"
* preAuthRef = "EX-PA-0001"
* preAuthPeriod.start = "2027-02-01"
* preAuthPeriod.end = "2027-08-01"

Instance: example-data-request
InstanceOf: $cdexDataRequest
Title: "Example: asking the referrer for an imaging report"
Description: "The specialist asks the referring dentist for a report that did not come with the referral. This is the Da Vinci CDex data request; partOf ties it to the referral's coordination Task."
Usage: #example
* status = #requested
* intent = #order
* code = $cdexTemp#data-request-code
* partOf = Reference(example-d2d-task)
* for.reference = "Patient/example-patient"
* authoredOn = "2027-02-04T09:00:00-05:00"
* requester.display = "Example specialist practice"
* owner.display = "Example general dentist"
* reasonCode.text = "Needed before the visit"
* input[code].type = $hrexTemp#data-code
* input[code].valueCodeableConcept = $loinc#18748-4 "Diagnostic imaging study"

Instance: example-d2d-task
InstanceOf: ODEReferralTask
Title: "Example: coordination Task, dental-to-dental referral"
Description: "The coordination Task of the dental-to-dental referral after the specialist accepted it."
Usage: #example
* identifier[referralId].value = "REF-EX-002"
* status = #accepted
* businessStatus = ODEReferralSubStatus#accepted
* intent = #order
* code = $taskCode#fulfill
* focus = Reference(example-d2d-referral)
* for = Reference(example-patient)
* authoredOn = "2027-02-03T09:30:00-05:00"
* owner.display = "Example specialist practice"

Instance: example-attachment-document
InstanceOf: ODEReferralDocumentReference
Title: "Example: imaging report sent after the referral"
Description: "A short synthetic report the referring dentist sends when the specialist asks for it."
Usage: #inline
* status = #current
* type = $loinc#18748-4 "Diagnostic imaging study"
* category = http://hl7.org/fhir/us/core/CodeSystem/us-core-documentreference-category#clinical-note
* subject = Reference(example-patient)
* date = "2027-02-04T10:00:00-05:00"
* content.attachment.contentType = #text/plain
* content.attachment.data = "U3ludGhldGljIGltYWdpbmcgcmVwb3J0Lg=="

Instance: example-submit-attachment
InstanceOf: Parameters
Title: "Example: adding an attachment to a referral"
Description: "The referring dentist sends the report the specialist asked for, by posting it to $submit-attachment at the specialist's server. The parameters are those of Da Vinci CDex, with AttachTo set to referral."
Usage: #example
* parameter[0].name = "TrackingId"
* parameter[=].valueIdentifier.system = "urn:ohia:referral-id"
* parameter[=].valueIdentifier.value = "REF-EX-002"
* parameter[+].name = "AttachTo"
* parameter[=].valueCode = #referral
* parameter[+].name = "ProviderId"
* parameter[=].valueIdentifier.system = "https://example.org/fhir/provider"
* parameter[=].valueIdentifier.value = "EX-DENTIST-01"
* parameter[+].name = "MemberId"
* parameter[=].valueIdentifier.system = "https://example.org/fhir/mrn"
* parameter[=].valueIdentifier.value = "ODE-EX-0001"
* parameter[+].name = "Attachment"
* parameter[=].part[0].name = "Code"
* parameter[=].part[=].valueCodeableConcept = $loinc#18748-4 "Diagnostic imaging study"
* parameter[=].part[+].name = "Content"
* parameter[=].part[=].resource = example-attachment-document
* parameter[+].name = "Final"
* parameter[=].valueBoolean = true

Instance: example-provenance-sent
InstanceOf: $ucProvenance
Title: "Example: who wrote and who sent a referral"
Description: "Travels in the same Bundle as the dental-to-dental referral. The dentist wrote it; the dentist's practice sent it."
Usage: #example
* target = Reference(example-d2d-referral)
* recorded = "2027-02-03T09:30:00-05:00"
* agent[ProvenanceAuthor].type = $provenanceAgent#author
* agent[ProvenanceAuthor].who.display = "Example general dentist"
* agent[ProvenanceAuthor].onBehalfOf.display = "Example dental practice"
* agent[ProvenanceTransmitter].type = $ucProvenanceAgent#transmitter
* agent[ProvenanceTransmitter].who.display = "Example dental practice"

Instance: example-provenance-converted
InstanceOf: $ucProvenance
Title: "Example: who wrote, sent and converted a referral"
Description: "The medical-to-dental referral left the sender in another format, and a bridge converted it to FHIR. The author is still the nephrologist. The bridge names itself as the assembler."
Usage: #example
* target = Reference(example-m2d-referral-dialysis)
* recorded = "2027-02-02T11:00:05-05:00"
* agent[ProvenanceAuthor].type = $provenanceAgent#author
* agent[ProvenanceAuthor].who.display = "Example nephrologist"
* agent[ProvenanceAuthor].onBehalfOf.display = "Example nephrology practice"
* agent[ProvenanceTransmitter].type = $ucProvenanceAgent#transmitter
* agent[ProvenanceTransmitter].who.display = "Example nephrology practice"
* agent[2].type = $provenanceAgent#assembler
* agent[2].who.display = "Example referral bridge"
* agent[2].onBehalfOf.display = "Example health information exchange"
