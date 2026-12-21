<div markdown="1" class="stu-note">
**This section is optional.** Claims submission is outside the project scope approved by HL7 for
this guide, which covers referrals only. It is offered as a convenience. The X12 837 transaction
is the master record of a claim; a FHIR claim exchanged under this section is a copy of, or an
input to, that transaction and never replaces it. No system needs to support anything on this
page to conform to this guide. The rules below (including each "SHALL") apply only to systems
that choose to use this section.
</div>

### Scope

A submitter posts one [claim Bundle](StructureDefinition-ode-claim-bundle.html) to
[`Claim/$submit`](OperationDefinition-ode-claim-submit.html). The receiver routes it by claim type
and billing rail. Turning the claim into an X12 837 transaction is done downstream by a separate
translator; this guide does not reproduce X12 content.

| Actor | Requirements |
|---|---|
| Submitter | [ODE Claim Submitter](CapabilityStatement-ode-claim-submitter.html) |
| Receiver | [ODE Claim Receiver](CapabilityStatement-ode-claim-receiver.html) |

### One profile per claim type

Each claim type has its own profile, so that what is required is stated in the structure and
checked by any validator. There is no single profile with conditional rules.

| Profile | Claim type | Downstream | State |
|---|---|---|---|
| [ODEClaimBase](StructureDefinition-ode-claim-base.html) | (abstract) | | Shared core |
| [ODEOralClaim](StructureDefinition-ode-oral-claim.html) | oral | 837D | Priority; fully constrained |
| [ODEProfessionalClaim](StructureDefinition-ode-professional-claim.html) | professional | 837P | Scaffold |
| [ODEInstitutionalClaim](StructureDefinition-ode-institutional-claim.html) | institutional | 837I | Scaffold |

Every claim SHALL populate `meta.profile` with the profile it conforms to.

### What every claim carries

The billing rail actually used ([ODEBillingRail](StructureDefinition-ode-billing-rail.html)), the
patient, insurer, billing provider, at least one diagnosis and at least one service line. When the
rail is `dental-for-medical`, the inextricable linkage is required.

### What an oral claim adds

- an ICD-10-CM diagnosis that links the dental service to the covered medical service;
- on each service line: a CDT code, a CPT or HCPCS code beside it, the KX modifier, and the tooth
  (ADA Universal Tooth Designation);
- the [inextricable linkage](StructureDefinition-ode-inextricable-linkage.html).

The diagnosis and the CPT or HCPCS code are billing-time content. They may be added by a coding
service or a biller; the dentist's clinical system is not required to produce them.
