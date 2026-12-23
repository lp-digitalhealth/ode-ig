The Oral Health Data Exchange (ODE) guide defines how medical and dental systems exchange
referrals on FHIR R4. It is published by the Oral Health Interoperability Alliance (OHIA). This is
a draft: nothing here has been balloted.

### Scope

**The scope of this guide is referrals.** The project scope approved by HL7 for this work covers
referrals only, and conformance to this guide means conformance to the referral interface.

This guide holds no claim or claim-submission content.

| Section | What it covers | Where to read |
|---|---|---|
| Referral | Three directional referral requests, a coordination Task that follows HL7 Clinical Order Workflows (COW), a cancellation request, and an oral evaluation report | [Referral exchange](referral.html) |

Five [use cases](use-cases.html) show the exchange in practice.

### What it builds on

- **US Core 6.1.0**: every profile inherits a US Core profile where one exists. Task and List have
  no US Core profile and are based on FHIR R4 directly.
- **HL7 Clinical Order Workflows 1.0.0-ballot**: the coordination Task and the cancellation
  request Task inherit the COW profiles. This guide may add to COW; it does not contradict it.
- **Da Vinci CDex 2.0.0**: the interface for adding an attachment to a referral, and the data request for
  a fulfiller that needs more. See [Attachments](attachments.html).

### Code systems this guide refers to but does not reproduce

CDT (American Dental Association) and CPT (American Medical Association) are licensed works. This guide names their system addresses and never lists their codes or maps.
Examples that need a CDT or CPT code use a placeholder and say so.

### Known gaps

See [Conformance notes and known gaps](conformance.html).
