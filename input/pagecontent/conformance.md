### Relationship to Clinical Order Workflows

| COW rule | How this guide meets it |
|---|---|
| A request is modified only by the party that created it | The fulfiller never updates the referral request; see [Referral exchange](referral.html) |
| The source-of-truth request is hosted on the originator's server, where FHIR servers are prevalent and discoverable | That condition is not met in dental-medical referral, so the referral is pushed as a read-only copy with the Task, tracked by identifier; see [Referral exchange](referral.html#how-the-referral-reaches-the-receiver) |
| The placer creates and updates the coordination Task and sets the request's status on cancel | Stated for the placer actor |
| Once the fulfiller has begun, cancellation uses a cancellation request Task | [ODEReferralCancellationTask](StructureDefinition-ode-referral-cancellation-task.html) |
| Results are conveyed through Task.output | Stated for the fulfiller actor |
| Business status values are an example binding | This guide binds a larger, extensible set that includes COW's |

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

### Terminology addresses

Profiles and extensions are published under `https://oralhealthalliance.net/fhir`. Code systems
and value sets are published under `http://ohia-codes.org`. The difference is intended.
