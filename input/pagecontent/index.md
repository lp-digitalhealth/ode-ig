The Oral Health Data Exchange (ODE) guide defines how medical and dental systems exchange
referrals and submit claims for dental services, on FHIR R4. It is published by the Oral Health
Interoperability Alliance (OHIA). This is a draft: nothing here has been balloted.

### What the guide defines

| Interface | What it covers | Where to read |
|---|---|---|
| Referral | Three directional referral requests, a coordination Task that follows HL7 Clinical Order Workflows (COW), a cancellation request, and an oral evaluation report | [Referral exchange](referral.html) |
| Claims submission | Claim profiles split by claim type, a claim Bundle and a `Claim/$submit` operation, for dental services billed to dental or medical benefits | [Claims submission](claims.html) |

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
