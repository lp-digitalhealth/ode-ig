Profile: ODEReferralDocumentReference
Parent: $ucDocRef
Id: ode-referral-documentreference
Title: "ODE Referral DocumentReference"
Description: "A document or image sent with a referral or returned on it: a note, a report, a radiograph export. Inherits US Core DocumentReference. The content travels inside the resource (attachment.data) or by address (attachment.url). DICOM studies are described by an ImagingStudy, not carried here."
* authenticator only Reference($ucPractitioner or PractitionerRole or $ucOrganization)
* custodian only Reference($ucOrganization)
* content.attachment.contentType 1..1 MS
* content.attachment.data ^short = "The content itself, for small files. Either data or url is present"
* content.attachment.url ^short = "Where the content can be retrieved, for larger files. Either data or url is present"
* context.related ^short = "The referral or other resources this document belongs to"

Profile: ODEIntraoralPhotoDocumentReference
Parent: ODEReferralDocumentReference
Id: ode-intraoral-photo-documentreference
Title: "ODE Intraoral Photo DocumentReference"
Description: "A photograph of the mouth sent with a referral, taken by the patient, a guardian or the practice. Not for radiographs. FHIR R4 DocumentReference cannot name a body site, so the tooth is stated by an ODE Observation that is derived from the photo."
* type = $loinc#72170-4
* author MS
* author ^short = "Who took the photo: the patient, a guardian or the practice"
* content.attachment obeys ode-photo-1

Invariant: ode-photo-1
Description: "An intraoral photo SHALL have an image content type."
Severity: #error
Expression: "contentType.startsWith('image/')"

Profile: ODEEncounter
Parent: $ucEncounter
Id: ode-encounter
Title: "ODE Encounter"
Description: "A visit that took place because of a referral. Inherits US Core Encounter and requires the link to the referral. A visit that came before the referral is a plain US Core Encounter."
* basedOn 1..* MS
* basedOn only Reference(ODEReferralServiceRequest)
* basedOn ^short = "The referral that led to this visit"

Profile: ODEObservation
Parent: $ucObs
Id: ode-observation
Title: "ODE Observation"
Description: "A clinical finding sent with a referral or returned on it. Inherits US Core Observation Clinical Result. The tooth, when the finding concerns one, is a standard coding in bodySite."
* code ^comment = "Where no established code describes the finding, populate code.text only; never fabricate a coding."
* performer only Reference($ucPractitioner or PractitionerRole or $ucOrganization or $ucCareTeam or $ucPatient or $ucRelatedPerson)
* encounter MS
* encounter only Reference($ucEncounter)
* bodySite MS
* bodySite.coding ^slicing.discriminator.type = #value
* bodySite.coding ^slicing.discriminator.path = "system"
* bodySite.coding ^slicing.rules = #open
* bodySite.coding contains tooth 0..1 MS
* bodySite.coding[tooth].system = $tooth
* bodySite.coding[tooth].code 1..1
* bodySite.coding[tooth] ^short = "Tooth, ADA Universal Tooth Designation"
* derivedFrom MS
* derivedFrom ^short = "The photo or imaging study the finding was read from. This is how a photo is tied to a tooth"
* note MS
