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

`docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md` was written for another repository; see its note.

The IG has two interfaces:
- **Referral** — `ServiceRequest` (three directional profiles) over an HL7 **Clinical Order
  Workflows (COW)** `Task` backbone.
- **Claims submission** — split `Claim` profiles + a `$submit` operation, for dental-for-medical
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

## Claims submission — split profiles, not a union profile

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
- Invariant: `billingRail = dental-for-medical ⇒ ODEInextricableLinkage present`.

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

- Fix the nine failing fixtures in `ohia-test-data` (see `README.md`), then re-validate.
- Check the linkage category list against the rule text; settle the outcome-code wording with ADA.
- Flesh out the professional and institutional claim scaffolds; profile the `$submit` response.
