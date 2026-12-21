The Oral Health Data Exchange (ODE) guide defines how medical and dental systems exchange
referrals on FHIR R4. It is published by the Oral Health Interoperability Alliance (OHIA). This is
a draft: nothing here has been balloted.

### Scope

**The scope of this guide is referrals.** The project scope approved by HL7 for this work covers
referrals only, and conformance to this guide means conformance to the referral interface.

The guide also contains a claims-submission section. It is **optional and outside the approved
scope**: a convenience for partners who want to pass claim content as FHIR. The X12 837
transaction is the master record of a claim. No system needs to support the claims section to
conform to this guide.

| Section | Status | What it covers | Where to read |
|---|---|---|---|
| Referral | **In scope; the guide's conformance requirements** | Three directional referral requests, a coordination Task that follows HL7 Clinical Order Workflows (COW), a cancellation request, and an oral evaluation report | [Referral exchange](referral.html) |
| Claims submission | **Optional convenience; outside the approved scope** | Claim profiles split by claim type, a claim Bundle and a `Claim/$submit` operation | [Claims submission](claims.html) |

### What it builds on

- **US Core 6.1.0**: every profile inherits a US Core profile where one exists. Task, List, Claim
  and Bundle have no US Core profile and are based on FHIR R4 directly.
- **HL7 Clinical Order Workflows 1.0.0-ballot**: the coordination Task and the cancellation
  request Task inherit the COW profiles. This guide may add to COW; it does not contradict it.

### Code systems this guide refers to but does not reproduce

CDT (American Dental Association), CPT (American Medical Association) and the X12 837 transactions
are licensed works. This guide names their system addresses and never lists their codes or maps.
Examples that need a CDT or CPT code use a placeholder and say so.

### Known gaps

See [Conformance notes and known gaps](conformance.html).
