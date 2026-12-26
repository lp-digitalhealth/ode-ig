### Actors

| Actor | Role | Requirements |
|---|---|---|
| Placer | Creates the referral and hosts it | [ODE Referral Placer](CapabilityStatement-ode-referral-placer.html) |
| Fulfiller | Accepts or declines the referral, does the work, reports back | [ODE Referral Fulfiller](CapabilityStatement-ode-referral-fulfiller.html) |

### The three directions

| Direction | Profile | Service coding | Reason coding | Tooth |
|---|---|---|---|---|
| Medical to dental | [ODEMedicalToDentalReferral](StructureDefinition-ode-medical-to-dental-referral.html) | CPT or HCPCS when one applies, otherwise text | ICD-10-CM, must support | Not required |
| Dental to dental | [ODEDentalToDentalReferral](StructureDefinition-ode-dental-to-dental-referral.html) | CDT, at least one | Text; a SNOMED CT code is optional | Required |
| Dental to medical | [ODEDentalToMedicalReferral](StructureDefinition-ode-dental-to-medical-referral.html) | CPT or HCPCS when one applies, otherwise text | Text; a SNOMED CT code is optional. ICD-10-CM is optional | Not required |

All three share [ODEReferralServiceRequest](StructureDefinition-ode-referral-servicerequest.html):
a referral identifier in the system `urn:ohia:referral-id`, `intent` of `order`, and the SNOMED CT
category for a referral to a specialist.

### How the referral reaches the receiver

**The referral is pushed as a copy.** The placer sends the referral request and its coordination
Task together in one Bundle. The two sides track the exchange by the shared referral identifier
(`urn:ohia:referral-id`).

Why it is pushed, and not read from the placer's server: HL7 Clinical Order Workflows requires the
source-of-truth request to stay on the originator's FHIR server "in circumstances where FHIR
servers are prevalent and where resources are discoverable". That is not the situation in
dental-medical referral. Many referrers (a medical record system that exchanges referrals by 360X,
for example) expose no FHIR server, and a dental practice system cannot be expected to hold
credentials for, and read from, every referrer that might send it a patient. Clinical Order
Workflows also describes sending the Task and a copy of the request together and relying on
identifiers; this guide uses that pattern.

- The placer's own system remains the source of truth for the referral, in whatever form it keeps it.
- The fulfiller SHALL treat the referral request it received as read-only.
- The placer MAY send an updated copy of its own referral (for example with status `completed` or
  `revoked`).
- **The fulfiller may be an intermediary.** A vendor's cloud service, a health information
  exchange or a 360X bridge may act as the fulfiller on behalf of a practice whose own software
  does not speak FHIR.
- Where both sides do have discoverable FHIR servers, the Task MAY instead refer to the referral
  on the placer's server. This is permitted, not required.

### Who writes what

This follows COW and is a rule of this guide, not a preference:

- The referral request (ServiceRequest) is changed **only by the placer**. The placer sets it to
  `completed` or `revoked`. A fulfiller SHALL NOT update it.
- The fulfiller reports progress on the **coordination Task**
  ([ODEReferralTask](StructureDefinition-ode-referral-task.html)): `Task.status` for the workflow
  state and `Task.businessStatus` for the referral sub-status.
- The fulfiller returns results in `Task.output`, pointing at the resource that carries the result.

### Documents, photos, visits and findings

These travel with the referral (`ServiceRequest.supportingInfo`) or come back on it (`Task.output`).

| Content | Profile |
|---|---|
| A note, report or other file | [ODEReferralDocumentReference](StructureDefinition-ode-referral-documentreference.html) |
| A photo of the mouth, taken by the patient or the practice | [ODEIntraoralPhotoDocumentReference](StructureDefinition-ode-intraoral-photo-documentreference.html) |
| A visit that took place because of the referral | [ODEEncounter](StructureDefinition-ode-encounter.html) |
| A clinical finding, with the tooth when it concerns one | [ODEObservation](StructureDefinition-ode-observation.html) |

- **Interim results** are returned the same way as final ones: the fulfiller adds them to
  `Task.output` and sets `Task.businessStatus` to `interim-results`. There is no separate operation.
- **Which tooth a photo shows** is stated by an ODEObservation that names the tooth in `bodySite`
  and points at the photo in `derivedFrom`. FHIR R4 DocumentReference has no place for a tooth.

### Patients, clinicians and organizations

The requester, performer and patient of a referral, the requester and owner of its Task, and the authors and performers
of the records this guide profiles conform to US Core:

| Who | US Core profile |
|---|---|
| The patient | [Patient](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-patient.html) |
| A clinician | [Practitioner](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-practitioner.html) |
| A practice, hospital or payer | [Organization](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-organization.html) |
| A parent, guardian or other related person | [RelatedPerson](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-relatedperson.html) |
| A care team | [CareTeam](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-careteam.html) |

**A clinician at a practice (PractitionerRole).** US Core's profile requires a phone number, an email address or an
endpoint. A referral that comes from another format often has none. So this guide asks for plain FHIR
PractitionerRole wherever US Core does not require its own profile, as US Core does for the requester. A sender SHOULD
conform to [US Core PractitionerRole](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-practitionerrole.html)
when it has the contact details. For the author of a document, for example, US Core does require it.

Devices and healthcare services have no US Core profile for this purpose and stay as FHIR defines them.

A sender that cannot meet the Practitioner or Organization profile MAY send a plain PractitionerRole as above, or
give only the name in the reference's `display`. It never makes up an identifier or a phone number to fill a profile.

### Finding a referral

A fulfiller SHALL support searching ServiceRequest and Task by referral identifier with the
standard parameter: `identifier=urn:ohia:referral-id|[value]`. It MAY also support the shorter
[`referral-id`](SearchParameter-ode-referral-id.html), which returns the same resources.

### Medications

A medication list ([ODEMedicationList](StructureDefinition-ode-medication-list.html)) says what the patient
takes. FHIR has two resources for a medication, and real systems use either one:

| Resource | US Core 6.1.0 |
|---|---|
| MedicationRequest: a prescription, or a medication the patient reports | Has a profile. A MedicationRequest in the list SHALL conform to [US Core MedicationRequest](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-medicationrequest.html) |
| MedicationStatement: a statement that the patient takes a medication | Has no profile. The resource follows base FHIR R4 |

- A sender MAY use either one, or both in one list.
- **A receiver SHALL look in both**, whether or not they come in a list. A receiver that reads only one
  of them can miss a medication, such as a blood thinner, before a tooth is taken out.
- A receiver SHALL NOT read a missing list, or an empty one, as "takes no medication".

Example: [a list with one of each](List-example-medication-list.html).

### Who wrote, sent and converted a referral

A dentist or physician who receives a referral wants to know whose words it holds, above all when
another system converted it on the way. A Provenance resource, sent in the same Bundle, says so.

**This is recommended, not required.** A sender SHOULD include it. A receiver SHALL NOT reject a referral because it
is missing or incomplete. This is about sending it with a referral: US Core's own rules for servers still apply.

| Question | `Provenance.agent.type` | Who |
|---|---|---|
| Who wrote it | `author` | The clinician, on behalf of the practice |
| Who sent it | `transmitter` | The practice, or the exchange that passed it on |
| Who converted it | `assembler` | The bridge or service that turned another format into FHIR, on behalf of whoever runs it. Only when that happened |

- It SHOULD conform to [US Core Provenance](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-provenance.html).
  `target` includes the referral request. When `who` is a Practitioner or a Device, US Core requires
  `onBehalfOf`.
- A system that converts a referral is never its author. It SHOULD name itself as the assembler, and the
  author stays the clinician.
- A system that does not know the author leaves the author out. It never guesses.

Examples: [written and sent](Provenance-example-provenance-sent.html),
[written, sent and converted](Provenance-example-provenance-converted.html).

### Status

`Task.status` uses the FHIR Task states as COW describes them. `Task.businessStatus` is bound
(extensible) to [ODE Referral Sub-Status](ValueSet-ode-referral-sub-status.html), which includes
the COW business-status codes and adds the referral steps OHIA partners track (received,
scheduled, appointment booked, no-show, prior authorization approved, interim results, final outcome).

### Cancelling

- Before the fulfiller has started: the placer sets the coordination Task to `cancelled` and the
  referral request to `revoked`.
- After the fulfiller has started: the placer SHALL send a
  [cancellation request Task](StructureDefinition-ode-referral-cancellation-task.html) (code
  `abort`) whose focus is the coordination Task. The fulfiller accepts or rejects it.

### Reporting the result of an oral evaluation

When a medical team asks for an oral evaluation before a procedure, the dental provider returns
an [ODEOralEvaluationReport](StructureDefinition-ode-oral-evaluation-report.html). Its conclusion
code says what was found: no findings, findings with treatment complete, or findings with
treatment pending. The report states findings. It is not a recommendation on whether the medical
procedure should go ahead; that decision stays with the medical team.

### Diagnosis coding is not required of dental software

A dentist states a dental diagnosis in words, and `reasonCode.text` is enough.

- **The clinician's words are kept.** Every system that passes a referral on SHALL keep the clinician's
  description as written. A code, or a code's official name, never replaces it. This holds in every direction.
- **An open code is optional.** Codes are for systems. A sender MAY add a SNOMED CT code beside the text, as in the
  [dental-to-dental example](ServiceRequest-example-d2d-referral.html).
- **ICD-10-CM is not asked of a dentist's system** for a dental diagnosis, also when the referral goes to
  a medical system. If that system needs such a code, that is a matter for the bridge between the two
  systems, not for the dentist. This guide does not define how a code is added.
- **A medical diagnosis keeps its medical code**, also in a dentist's record: diabetes, for example.

### Eligibility for the requested service

A referral is only useful if the patient can receive the service it asks for. Which benefit pays
for a dental service decides that, so the referrer says what it knows. This guide defines two
extensions for it:

- [ODEBillingRail](StructureDefinition-ode-billing-rail.html): the benefit the referrer expects the
  requested service to fall under (dental benefit, dental service under the medical benefit,
  medical professional, or durable medical equipment).
- [ODEInextricableLinkage](StructureDefinition-ode-inextricable-linkage.html): the covered medical
  service that the dental service is inextricably linked to (42 CFR 411.15(i)(3)).

For example, a patient on traditional Medicare with no dental insurance is still eligible for the
dental examination before a kidney transplant, because that examination is inextricably linked to
a covered medical service. Without the two extensions the receiving practice sees a patient with
no dental cover and cannot tell that the examination is covered.

These extensions are eligibility data for the referral. They are not a claim.

- A sender SHOULD state the rail when it knows it, and MAY omit it when it does not.
- A sender that states the rail `dental-for-medical` SHALL also send the linkage. A referral that
  states that rail without it is in error (`ode-linkage-1`).

### Insurance and prior authorization

A referral can carry what the sender knows about the patient's insurance. Both kinds of information
go in `ServiceRequest.insurance`, the element FHIR provides for them.

| Information | Resource |
|---|---|
| The patient's insurance; more than one plan can be listed | Coverage. It SHOULD conform to [US Core Coverage](http://hl7.org/fhir/us/core/STU6.1/StructureDefinition-us-core-coverage.html) |
| A prior authorization or predetermination the payer has already decided | ClaimResponse, with `use` of `preauthorization` or `predetermination`, and the payer's reference number and dates when known |

- **Both are optional.** A sender SHOULD send what it knows, and MAY send nothing.
- A receiver SHALL NOT reject a referral because this information is present, absent or incomplete.
- When a prior authorization is approved after the referral was sent, the fulfiller MAY report it on
  the Task: `Task.businessStatus` of `pa-approved`, with the ClaimResponse in `Task.output`.
- This is information only. Requesting a prior authorization or a predetermination is outside this
  guide; see [Prior authorization](#prior-authorization).

Examples: [referral with insurance and a prior authorization](ServiceRequest-example-d2d-referral.html),
[insurance](Coverage-example-coverage.html),
[approved prior authorization](ClaimResponse-example-prior-authorization.html).

### Extensions can be ignored

On a referral both extensions are optional, neither is Must Support, and neither is a modifier
extension. They never change the meaning of the referral.

- A receiver MAY ignore them, and SHALL NOT reject a referral because they are present or absent.
- A receiver that does not use them loses nothing else in the referral.

This guide defines no modifier extensions.

### Other content sent with a referral

A referral Bundle may carry resources this guide does not profile, such as an
ExplanationOfBenefit showing dental benefits used. A fulfiller SHALL NOT reject a Bundle for that
reason. Such content is optional payload: unless this page says otherwise, this guide sets no rules for it and does not depend on
the guides that define it. A [medication list](StructureDefinition-ode-medication-list.html) is
profiled here because partners already exchange it.

### Prior authorization

Requesting prior authorization for oral services is outside this guide. The OHIA test server publishes its
own request profile for that purpose (`ohia-pas-oral-pa-claim`), built on Da Vinci PAS; it is
maintained with the test server, not here.
