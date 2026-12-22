# CLAUDE.md — Oral Health Data Exchange (ODE) Implementation Guide

This is the canonical **FHIR R4** IG for the Oral Health Data Exchange (ODE), published by the
Oral Health Interoperability Alliance (OHIA). **FSH is the only source of truth** — SUSHI + the
HL7 IG Publisher generate everything else (the site, the StructureDefinitions/ValueSets, the NPM
package). There is no hand-maintained OpenAPI/Swagger/crosswalk to keep in sync.

## Current state (2026-12-22): read this first

**The guide is authored here and carries HL7's identity** (owner, 2026-12-22): package
`hl7.fhir.us.ode`, address `http://hl7.org/fhir/us/ode`, template `hl7.fhir.template`, publisher the
HL7 Payer/Provider Information Exchange work group (code `claims`). `sushi .`: 0 errors, 0 warnings.
Nothing is published; the addresses do not resolve.

**IG Publisher 3.0.11 with HL7's template (first run, 2026-12-22): 9 errors.** Zero is the target of
sprint 3; do not add to them.

| Errors | What the Publisher reports | What it needs |
|---:|---|---|
| 8 | The four code systems and four value sets "must have an OID assigned" | An OID root from HL7. Never invent one |
| 1 | Two resources with the title "ODE Billing Rail" (the code system and the extension) | Rename one title |

The first run also reported 1 broken link (the package link on the Downloads page); it is fixed. The
generic template is no longer usable as a check: with an `hl7.org` address the Publisher applies
HL7's rules and rejects that template's own pages (203 errors, 194 of them from the template).

| Area | Files |
|---|---|
| Aliases | `input/fsh/aliases.fsh` |
| Terminology | `input/fsh/terminology/terminology.fsh` |
| Extensions and the linkage invariant | `input/fsh/extensions/extensions.fsh` |
| Referral requests, medication list | `input/fsh/profiles/referral.fsh` |
| Tasks, oral evaluation report | `input/fsh/profiles/workflow.fsh` |
| Capability statements, | `input/fsh/capabilities/capabilities.fsh` |
| Examples (one or more per profile) | `input/fsh/examples/examples.fsh` |
| Pages | `input/pagecontent/` (index, referral, conformance, downloads) |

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
- The inextricable-linkage category list was checked against 42 CFR 411.15(i)(3)(i), clauses (A) to (F),
  as current on eCFR at 2026-12-18.

`docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md` was written for another repository; see its note.

**Scope: referrals only.** The project scope statement approved by HL7 covers referrals only
(owner, 2026-12-21). The guide holds no claim content. The claim input profiles moved to the
`ode-claims-translator` repository on 2026-12-22; never call that work an "IG" or "implementation
guide", and do not bring claim profiles back here.

The IG has one interface:
- **Referral** — `ServiceRequest` (three directional profiles) over an HL7 **Clinical Order
  Workflows (COW)** `Task` backbone.

## Build & validate — run after every change

```bash
sushi .          # compile FSH -> fsh-generated/  (must be clean)
java -Xmx4g -jar ../publisher.jar -ig . -trust-template hl7.fhir.template   # -> output/ (open output/qa.html)
```

Keep `publisher.jar` outside this folder.

- Toolchain: Node.js 20+ (SUSHI), Java 17 (IG Publisher), Ruby + Jekyll (site render).
- SUSHI must be clean. `output/qa.html` is the IG Publisher feedback loop — drive toward zero
  errors.

## Dependencies (`sushi-config.yaml`)

- `hl7.fhir.us.core: 6.1.0` — inherit US Core wherever a profile exists.
- `hl7.fhir.uv.cow: 1.0.0-ballot` — the referral workflow backbone; the Task conforms to COW.
- **No CARIN Blue Button** — the EOB profile was removed; do not reintroduce it. (The scope
  statement lists it as a dependency; raise that with the owner before changing anything.)

## Authoring conventions (non-negotiable)

- **Inherit US Core** where a profile exists (`$ucServiceRequest`, `$ucObs`, `$ucProcedure`,
  `$ucDocRef`, …). Base FHIR only for `Task` and `List` (US Core has neither) — note the exception
  in the profile `Description`.
- **COW basing:** `ODEReferralTask` inherits the COW Task profile. The three directional
  ServiceRequests stay parented on **US Core**, with COW conformance carried by the Task (this is
  decision D1's default; do not reparent the ServiceRequests onto COW without an explicit decision).
- **Aliases are global** — add to `input/fsh/aliases.fsh`, never inline.
- **Terminology namespace** (owner, 2026-12-22; replaces the earlier `ohia-codes.org` rule):
  CodeSystems and ValueSets publish under the guide's address, `http://hl7.org/fhir/us/ode`. Set no
  `^url` on them, and add nothing under `http://ohia-codes.org`.
- **Referral status codes** (owner, 2026-12-22): HL7's nine (`received`, `scheduled`, `accepted`,
  `declined`, `interim-results`, `appointment-booked`, `appointment-noshow`, `outcome-final`,
  `cancelled`) plus `referral-sent` and `pa-approved`. There is no `in-progress`: `Task.status` says it.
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

## Extensions

- `ODEBillingRail` — atomic (`value[x]` CodeableConcept from `ODEBillingRailVS`: dental-benefit |
  dental-for-medical | medical-professional | dme). **One definition**, contexts `ServiceRequest`,
  `Claim`, `Task` — referral carries the *anticipated* rail, the claim the *actual* rail.
- `ODEInextricableLinkage` — complex, a **sibling to Da Vinci CRD `coverage-information`** (same host
  ServiceRequest, same Coverage). Sub-extensions: `coveredServiceCategory` (from
  `ODEInextricableLinkageCategoryVS`), `linkedCoveredService`, `linkingDiagnosis`, `attestation`.
  Wired onto `ODEMedicalToDentalReferral`; the claim input profiles reuse it.
- Invariant: `billingRail = dental-for-medical ⇒ ODEInextricableLinkage present`: an **error**
  (`ode-linkage-1`). It binds the sender; a receiver may still ignore both.
- **On a referral they are eligibility data, not billing** (owner, 2026-12-21): they tell the
  receiver whether the patient is eligible for the requested service (traditional Medicare with no
  dental insurance: the linked examination is covered). They stay on the referral. The sender SHOULD state the rail when known.
- **Extensions must be ignorable** (owner, 2026-12-21): on referrals they stay optional, non-MS and
  never modifier extensions; a receiver may ignore them and must not reject for them. Define no
  modifier extensions.
- **Must pass HL7's own QA** (IG Publisher `qa.html`): 0 errors is the target (sprint 3); until
  then no change may add an error to the list under "Current state".

## Don't invent

Radiation dosimetry, the AI screening-result profile, and FDI ISO 3950 tooth numbering are
**deferred gaps** — leave them documented as gaps unless explicitly asked to model them. Where no
established code system exists, use `code.text`; never fabricate a coding.

## Terminology maintenance

`ODEInextricableLinkageCategory` tracks the CMS inextricable-linkage list at 42 CFR 411.15(i)(3).
It carries clauses (A) to (F), through dialysis/ESRD (added CY2025). **Update it when the annual PFS rule
expands the list.**

## Boundaries & related work

- **`ode-360x-adapter`** (separate repo) is the 360X⟷ODE bridge. It targets the *referral*
  contract (the CapabilityStatement / a generated OpenAPI). **Claims are NOT bridged by 360X** —
  FHIR→837 is a separate translator. Coverage, billing-rail, and linkage **never travel in
  360X v2** — they are FHIR-only (lossless on FHIR, loss-noted outbound).
- Phased work plan: `docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md` (written for the earlier source
  repository; see "Current state" above).

## Next tasks

- Settle the outcome-code wording with ADA.
