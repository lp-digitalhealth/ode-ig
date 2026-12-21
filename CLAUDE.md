# CLAUDE.md — Oral Health Data Exchange (ODE) Implementation Guide

This is the canonical **FHIR R4** IG for the Oral Health Data Exchange (ODE), published by the
Oral Health Interoperability Alliance (OHIA). **FSH is the only source of truth** — SUSHI + the
HL7 IG Publisher generate everything else (the site, the StructureDefinitions/ValueSets, the NPM
package). There is no hand-maintained OpenAPI/Swagger/crosswalk to keep in sync.

## Current state (2026-12-21): read this first

**The guide is authored here and builds.** `sushi .`: 0 errors, 0 warnings. IG Publisher 3.0.11:
0 errors, 0 broken links (warnings remain: template `onload` handlers, OID suggestions, the
unresolvable `urn:ohia:referral-id`, US Core 6.1.0 not being the latest). Nothing is published; the
canonical addresses do not resolve on the web.

| Area | Files |
|---|---|
| Aliases | `input/fsh/aliases.fsh` |
| Terminology | `input/fsh/terminology/terminology.fsh` |
| Extensions and the linkage invariant | `input/fsh/extensions/extensions.fsh` |
| Referral requests | `input/fsh/profiles/referral.fsh` |
| Tasks, oral evaluation report | `input/fsh/profiles/workflow.fsh` |
| Claims, claim Bundle, medication list | `input/fsh/profiles/claims-submission.fsh` |
| Capability statements, `$submit` | `input/fsh/capabilities/capabilities.fsh` |
| Examples (one or more per profile) | `input/fsh/examples/examples.fsh` |
| Pages | `input/pagecontent/` (index, referral, claims, conformance, downloads) |

Decisions taken while building, which override older text elsewhere:

- **COW is a constraint:** the guide may extend COW, never conflict with it. The referral request is
  changed only by the placer (who completes or revokes it); the fulfiller reports on the Task and
  returns results in `Task.output`.
- **The referral is pushed as a copy** (owner, 2026-12-21). A dental practice system cannot
  realistically read the referral from the referrer's server, and COW's hosting rule applies only
  "where FHIR servers are prevalent and ... discoverable". The receiver treats the copy as
  read-only; the fulfiller may be an intermediary (vendor cloud, HIE, 360X bridge). The test server
  checks this (`RCV-5.6`) and `ohia-test-data` documents it.
- **Tooth is a standard coding** in `bodySite.coding` (ADA Universal Tooth Designation System), not
  an extension.
- **No dental-authored profile requires ICD-10-CM.** Diagnosis coding may be added by a medical
  author or a coding service. So `ODEDentalToMedicalReferral.reasonCode[icd10]` is optional.
- **`ODEDentalToDentalReferral.code.coding[cdt]` is 1..\*** (the test data sends more than one).
- **The word "clearance" is not used.** The dental side returns `ODEOralEvaluationReport`, whose
  conclusion code reports findings (no findings, treatment complete, treatment pending).
- **No dental-claim (EOB) profile.** An ExplanationOfBenefit may travel as unprofiled optional
  payload; receivers must not reject it.
- **The oral prior-authorization profile stays in `ohia-fhir-test-server`**; the guide only mentions it.
- **`_genonce`/`_updatePublisher` scripts were removed**: the Publisher reports committed copies as
  an error. Build commands are below and in `README.md`.
- Not yet checked: the inextricable-linkage category list against the text of 42 CFR 411.15(i)(3).

**HL7 QA, and what HL7's own template would still require (tried 2026-12-21).** The guide builds
with the generic template (`fhir.base.template`): 0 errors. A trial build with HL7's publishing
template (`hl7.fhir.template`) stops before QA, in this order: the package id must start with
`hl7.`; the publisher contact must be an HL7 work group address
(`http://www.hl7.org/Special/committees/...`). Publishing through HL7 would also move the canonical
to an `hl7.org/fhir` address. These are the owner's and HL7's facts to supply (package id, sponsoring
work group, canonical); do not guess them. Until then "passes HL7 QA" means: IG Publisher
`qa.html` with 0 errors under the generic template.

`docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md` was written for another repository; see its note.

**Scope: referrals only.** The project scope statement approved by HL7 covers referrals only
(owner, 2026-12-21). Claims submission is COMPLETELY optional: a convenience, outside that scope.
The X12 837 transaction is the master record of a claim. Never present the claim profiles as
required for conformance or as the system of record, and do not let claims work delay or shape
the referral interface.

The IG has one in-scope interface and one optional section:
- **Referral** (in scope) — `ServiceRequest` (three directional profiles) over an HL7 **Clinical Order
  Workflows (COW)** `Task` backbone.
- **Claims submission** (optional convenience) — split `Claim` profiles + a `$submit` operation, for dental-for-medical
  billing (837D/837P/837I generated downstream by a separate translator, not here).

## Build & validate — run after every change

```bash
sushi .          # compile FSH -> fsh-generated/  (must be clean)
java -Xmx4g -jar ../publisher.jar -ig . -trust-template fhir.base.template   # -> output/ (open output/qa.html)
```

Keep `publisher.jar` outside this folder. Every `http://ohia-codes.org` CodeSystem and ValueSet
address must also be listed under `special-url` in `sushi-config.yaml`, or the Publisher reports
the address mismatch as an error.

- Toolchain: Node.js 20+ (SUSHI), Java 17 (IG Publisher), Ruby + Jekyll (site render).
- SUSHI should be clean (the explicit `^url` on terminology produces no SUSHI warning in practice). `output/qa.html` is the IG Publisher feedback loop — drive toward zero
  errors.

## Dependencies (`sushi-config.yaml`)

- `hl7.fhir.us.core: 6.1.0` — inherit US Core wherever a profile exists.
- `hl7.fhir.uv.cow: 1.0.0-ballot` — the referral workflow backbone; the Task conforms to COW.
- **No CARIN Blue Button** — the EOB profile was removed; do not reintroduce it.

## Authoring conventions (non-negotiable)

- **Inherit US Core** where a profile exists (`$ucServiceRequest`, `$ucObs`, `$ucProcedure`,
  `$ucDocRef`, …). Base FHIR only for `Task` and `List` (US Core has neither) — note the exception
  in the profile `Description`.
- **COW basing:** `ODEReferralTask` inherits the COW Task profile. The three directional
  ServiceRequests stay parented on **US Core**, with COW conformance carried by the Task (this is
  decision D1's default; do not reparent the ServiceRequests onto COW without an explicit decision).
- **Aliases are global** — add to `input/fsh/aliases.fsh`, never inline.
- **Terminology namespace:** CodeSystems/ValueSets set an explicit `^url` under
  `http://ohia-codes.org`, while the IG canonical is `https://oralhealthalliance.net/fhir`. The
  mismatch is **intentional, do not "fix" it**; list each address under `special-url`.
- **IP boundaries:** CDT is ADA-licensed — reference the system URI (`http://www.ada.org/cdt`),
  **never enumerate codes**. Same rule for X12 837 mappings and X12 code systems — reference, never
  reproduce.
- **"Should-support":** model as an optional (non-MS) slice with `^short`/`^comment` stating
  SHOULD-populate. FHIR has no should-support flag — do not fake it with Must Support.
- **CapabilityStatements** are `Usage: #definition` (requirements), not `#instance`.

## Directional coding — keep these three referral profiles' slices intact

- `ODEMedicalToDentalReferral` — `reasonCode[icd10]` MS, `code.coding[cpt|hcpcs]` MS, no CDT.
- `ODEDentalToDentalReferral` — `code.coding[cdt]` 1..* MS, `code.coding[snodent]` optional (SHOULD),
  `bodySite.coding[tooth]` **1..1 MS**.
- `ODEDentalToMedicalReferral` — `reasonCode[icd10]` optional (never required of a dentist), `code.coding[cpt|hcpcs]` MS, `snodent`
  optional, screening/finding result MS in `supportingInfo`.

## Claims submission (optional) — split profiles, not a union profile

Optional and out of the approved scope (see "Scope" above). The rules here apply only to systems
that choose to use it.

Learn the CARIN lesson: enforce completeness **structurally**, per type — do NOT build one union
profile gated by conditional invariants.

- `ODEClaimBase` (abstract) — universal core + shared slice defs (careTeam.role, supportingInfo.category,
  diagnosis.type); carries `ODEBillingRail` as the routing determinant.
- `ODEOralClaim` (→ 837D, **priority**) — required: ICD-10 linkage diagnosis, KX modifier, tooth
  `bodySite` (ADA Universal Tooth Designation), dual CDT + CPT/HCPCS; carries `ODEInextricableLinkage`.
- `ODEInstitutionalClaim` (→ 837I) and `ODEProfessionalClaim` (→ 837P) — scaffold on the base.
  If institutional inpatient vs outpatient requireds diverge, **split into two profiles** rather
  than adding conditional invariants.
- `ODEClaimBundle` + `OperationDefinition` `$submit` (modeled on Da Vinci PAS `Claim/$submit`).
  Every instance SHALL populate `meta.profile`.

## Extensions

- `ODEBillingRail` — atomic (`value[x]` CodeableConcept from `ODEBillingRailVS`: dental-benefit |
  dental-for-medical | medical-professional | dme). **One definition**, contexts `ServiceRequest`,
  `Claim`, `Task` — referral carries the *anticipated* rail, the claim the *actual* rail.
- `ODEInextricableLinkage` — complex, a **sibling to Da Vinci CRD `coverage-information`** (same host
  ServiceRequest, same Coverage). Sub-extensions: `coveredServiceCategory` (from
  `ODEInextricableLinkageCategoryVS`), `linkedCoveredService`, `linkingDiagnosis`, `attestation`.
  Wired onto `ODEMedicalToDentalReferral` and `ODEOralClaim`.
- Invariant: `billingRail = dental-for-medical ⇒ ODEInextricableLinkage present`: an **error on
  claims and on referrals** (`ode-linkage-1`). It binds the sender; a receiver may still ignore both.
- **On a referral they are eligibility data, not billing** (owner, 2026-12-21): they tell the
  receiver whether the patient is eligible for the requested service (traditional Medicare with no
  dental insurance: the linked examination is covered). They stay on the referral when claims move
  out. The sender SHOULD state the rail when known.
- **Extensions must be ignorable** (owner, 2026-12-21): on referrals they stay optional, non-MS and
  never modifier extensions; a receiver may ignore them and must not reject for them. Define no
  modifier extensions.
- **Must pass HL7's own QA** (IG Publisher `qa.html`): 0 errors is the bar for every change.

## Don't invent

Radiation dosimetry, the AI screening-result profile, and FDI ISO 3950 tooth numbering are
**deferred gaps** — leave them documented as gaps unless explicitly asked to model them. Where no
established code system exists, use `code.text`; never fabricate a coding.

## Terminology maintenance

`ODEInextricableLinkageCategory` tracks the CMS inextricable-linkage list at 42 CFR 411.15(i)(3).
It currently runs through dialysis/ESRD (added CY2025). **Update it when the annual PFS rule
expands the list.**

## Boundaries & related work

- **`ode-360x-adapter`** (separate repo) is the 360X⟷ODE bridge. It targets the *referral*
  contract (the CapabilityStatement / a generated OpenAPI). **Claims submission is NOT bridged by
  360X** — FHIR→837 is a separate translator. Coverage, billing-rail, and linkage **never travel in
  360X v2** — they are FHIR-only (lossless on FHIR, loss-noted outbound).
- Phased work plan: `docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md` (written for the earlier source
  repository; see "Current state" above).

## Next tasks

- Get the `ohia-test-data` fixture fixes merged (its issue 66; see `README.md`).
- Check the linkage category list against the rule text; settle the outcome-code wording with ADA.
- Low priority (optional section): the professional and institutional claim scaffolds and the
  `$submit` response.
