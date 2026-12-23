### Relationship to Clinical Order Workflows

| COW rule | How this guide meets it |
|---|---|
| A request is modified only by the party that created it | The fulfiller never updates the referral request; see [Referral exchange](referral.html) |
| The source-of-truth request is hosted on the originator's server, where FHIR servers are prevalent and discoverable | That condition is not met in dental-medical referral, so the referral is pushed as a read-only copy with the Task, tracked by identifier; see [Referral exchange](referral.html#how-the-referral-reaches-the-receiver) |
| The placer creates and updates the coordination Task and sets the request's status on cancel | Stated for the placer actor |
| Once the fulfiller has begun, cancellation uses a cancellation request Task | [ODEReferralCancellationTask](StructureDefinition-ode-referral-cancellation-task.html) |
| Results are conveyed through Task.output | Stated for the fulfiller actor |
| Business status values are an example binding | This guide binds a larger, extensible set that includes COW's |

### Relationship to US Core

Every profile inherits a US Core 6.1.0 profile where one exists. This guide adds rules to US Core and
relaxes none. The places where it does something else, and why:

| Where | What this guide does | Why |
|---|---|---|
| Coordination and cancellation Tasks | Based on the COW Task profiles | US Core has no Task profile |
| Medication list | Based on the FHIR R4 List | US Core has no List profile. The list lets a sender mark which medicines are current. Each entry is a US Core MedicationRequest or a FHIR MedicationStatement, because US Core has no profile for a medicine that the patient reports |
| Insurance | US Core Coverage is recommended, not required | An incomplete Coverage must not make a referral invalid |
| Prior authorization already decided | The FHIR R4 ClaimResponse | US Core has no ClaimResponse profile |
| Status notifications | The Subscription and Bundle profiles that COW uses | US Core has no Subscription profile |
| Diagnosis codes | Never required of a dentist; the reason can be text | Dentists do not assign diagnosis codes |
| Tooth | Required on a dental-to-dental referral, in the ADA Universal Tooth Designation System | US Core sets no rule for a tooth |
| US Core version | 6.1.0, not a later one | One version across the guide; a later one is a separate decision |

### What conformance means

Conformance to this guide means conformance to the referral interface: the placer or the fulfiller
capability statement.

### Must Support

Must Support means: a sender SHALL populate the element when it holds the data, and a receiver
SHALL be able to store or process it without error. Elements this guide says a sender *should*
send are modeled as optional slices without the Must Support flag, with the expectation stated in
the slice's short description.

### Known gaps

These are not modeled and are left as gaps on purpose:

- radiation dosimetry for dental imaging;
- a profile for AI screening results;
- FDI (ISO 3950) tooth numbering. Tooth is carried in the ADA Universal Tooth Designation System;
- the inextricable-linkage categories follow clauses (A) to (F) of 42 CFR 411.15(i)(3)(i), as
  current at 2026-12-18. The rule's list is not exhaustive, so other codes may be sent.

### Addresses

Profiles, extensions, code systems and value sets are all published under
`http://hl7.org/fhir/us/ode`.
