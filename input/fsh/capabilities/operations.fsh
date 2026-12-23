CodeSystem: ODEAttachTo
Id: ode-attach-to
Title: "ODE Attach To"
Description: "What an attachment belongs to, for the submit-attachment operation. Da Vinci CDex 2.0.0 has claim and preauthorization; this adds referral, until CDex accepts it."
* ^caseSensitive = true
* ^experimental = false
* #referral "Referral" "The attachment belongs to a referral, named by its shared referral identifier."

ValueSet: ODEAttachToVS
Id: ode-attach-to
Title: "ODE Attach To Value Set"
Description: "What an attachment can belong to in this guide: a referral."
* ^experimental = false
* include codes from system ODEAttachTo

Instance: ode-submit-attachment
InstanceOf: OperationDefinition
Title: "ODE Submit Attachment"
Usage: #definition
* url = "http://hl7.org/fhir/us/ode/OperationDefinition/ode-submit-attachment"
* name = "ODESubmitAttachment"
* title = "ODE Submit Attachment"
* status = #draft
* experimental = false
* date = "2026-12-23"
* kind = #operation
* description = "The placer adds an attachment to a referral it has already sent. The interface is that of the Da Vinci CDex 2.0.0 submit-attachment operation: the same operation name and the same parameter names and types, with an AttachTo value of referral, which CDex does not have yet. The CDex parameters PayerId, ServiceDate and LineItem have no meaning for a referral and are left out; a receiver ignores them. There are no output parameters."
* affectsState = true
* code = #submit-attachment
* system = true
* type = false
* instance = false
* parameter[0].name = #TrackingId
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #Identifier
* parameter[=].documentation = "The shared referral identifier (system urn:ohia:referral-id), as sent in the referral and its Task."
* parameter[+].name = #AttachTo
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #code
* parameter[=].documentation = "Always referral."
* parameter[=].binding.strength = #required
* parameter[=].binding.valueSet = Canonical(ODEAttachToVS)
* parameter[+].name = #OrganizationId
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #Identifier
* parameter[=].documentation = "The sending organization, for example its organization NPI. OrganizationId, ProviderId or both SHALL be present."
* parameter[+].name = #ProviderId
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #Identifier
* parameter[=].documentation = "The sending clinician, for example an individual NPI. OrganizationId, ProviderId or both SHALL be present."
* parameter[+].name = #MemberId
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "1"
* parameter[=].type = #Identifier
* parameter[=].documentation = "An identifier of the patient that the referral carried. It need not be an insurance member number: a referral may carry no insurance."
* parameter[+].name = #Attachment
* parameter[=].use = #in
* parameter[=].min = 1
* parameter[=].max = "*"
* parameter[=].documentation = "One attachment to the referral."
* parameter[=].part[0].name = #Code
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 0
* parameter[=].part[=].max = "1"
* parameter[=].part[=].type = #CodeableConcept
* parameter[=].part[=].documentation = "What kind of document it is (LOINC). When it answers a data request, the code that was asked for."
* parameter[=].part[+].name = #Content
* parameter[=].part[=].use = #in
* parameter[=].part[=].min = 1
* parameter[=].part[=].max = "1"
* parameter[=].part[=].type = #Resource
* parameter[=].part[=].documentation = "The attachment, as a DocumentReference that conforms to ODEReferralDocumentReference or ODEIntraoralPhotoDocumentReference."
* parameter[+].name = #Final
* parameter[=].use = #in
* parameter[=].min = 0
* parameter[=].max = "1"
* parameter[=].type = #boolean
* parameter[=].documentation = "False when the sender expects to send more. True, or left out, when it does not."
