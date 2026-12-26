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

**IG Publisher 3.0.11 with HL7's template: 0 errors, 0 broken links (2026-12-22).** Keep it there.

**To do before HL7 publishes the guide (issue 19):** the OID root (`auto-oid-root` in `sushi-config.yaml`) is
temporary. It is self-generated under the public `2.25` range, which needs no registration. When HL7
assigns a root (`oid-assignments.json` in `FHIR/ig-registry`), put it in, delete `oids.ini` and
rebuild: every OID changes. Until then the Publisher warns that the root is not registered. Never make
up a number in HL7's own range (`2.16.840.1.113883`). `oids.ini` is written by the Publisher: commit it.

The generic template is no longer usable as a check: with an `hl7.org` address the Publisher applies
HL7's rules and rejects that template's own pages (203 errors, 194 of them from the template).

| Area | Files |
|---|---|
| Aliases | `input/fsh/aliases.fsh` |
| Terminology | `input/fsh/terminology/terminology.fsh` |
| Extensions and the linkage invariant | `input/fsh/extensions/extensions.fsh` |
| Referral requests, medication list | `input/fsh/profiles/referral.fsh` |
| Tasks, oral evaluation report | `input/fsh/profiles/workflow.fsh` |
| Documents, photos, visits, findings | `input/fsh/profiles/clinical.fsh` |
| Capability statements, search parameter, subscription topic | `input/fsh/capabilities/` |
| Examples (one or more per profile) | `input/fsh/examples/examples.fsh` |
| Pages | `input/pagecontent/` (index, referral, notifications, attachments, use cases `uc01` to `uc05`, conformance, downloads). Use-case pages: no CDT codes, no "clearance", referral exchange only |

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
- **No dental-authored profile requires ICD-10-CM.** An ICD-10-CM code for a medical receiver is a matter for
  the bridge, not the dentist (owner, 2026-12-26). So
  `ODEDentalToMedicalReferral.reasonCode[icd10]` is optional.
- **The clinician's original words are always kept** (owner, 2026-12-26), in the guide's examples and in every use case.
  Codes and their official names are for informaticists: beside the words, never in their place. A dentist is never made to code.
- **SNODENT is not named in the profiles** (owner, 2026-12-26).
- **`ODEDentalToDentalReferral.code.coding[cdt]` is 1..\*** (the test data sends more than one).
- **This guide leads; `HL7/ode` is a checklist** (owner, 2026-12-23). That version predates the project's
  experience with COW and with partners. Left out of it on purpose: `$append-interim` (interim results
  return in `Task.output`), the tooth extension, and the general diagnostic report profile.
- **The word "clearance" is not used.** The dental side returns `ODEOralEvaluationReport`, whose
  conclusion code reports findings (no findings, treatment complete, treatment pending).
- **Provenance is recommended, not required** (owner, 2026-12-26): US Core Provenance, with author, transmitter and, when a system converted
  the referral, assembler. No profile of our own.
- **`MedicationRequest` and `MedicationStatement` both stay** (owner, 2026-12-26), and every receiver looks in both.
- **Insurance and prior-authorization information are optional** (owner, 2026-12-23). They go in
  `ServiceRequest.insurance` (Coverage, ClaimResponse), which is not Must Support. A receiver must not
  reject a referral because they are present or missing. Information only, never submission.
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
- `hl7.fhir.us.davinci-cdex: 2.0.0` — attachments (scope statement). Used for its data request Task. **Not 2.1.0:** it
  brings in US Core 7.0.0 and the Publisher then builds our profiles on that, with 0 errors shown.
- **Attachments use the CDex interface** (owner, 2026-12-23): `$submit-attachment` with CDex's parameter names and
  `AttachTo` of `referral`. CDex accepts only `claim` and `preauthorization`, so `operations.fsh` defines the operation
  until CDex adds the value; then use CDex's own definition. Placer to fulfiller only; results return in `Task.output`.
- **ARex is an option, not a dependency** (owner, 2026-12-23): Attachment Reference Exchange, mentioned on the
  attachments page only.
- **Subscriptions Backport is not listed directly:** COW brings it in, and a direct entry is an IG Publisher
  error (it declares FHIR 4.0.0, this guide 4.0.1).
- **No CARIN Blue Button** — the EOB profile was removed; do not reintroduce it. (The scope
  statement lists it as a dependency; raise that with the owner before changing anything.)

## Authoring conventions (non-negotiable)

- **Inherit US Core** where a profile exists (`$ucServiceRequest`, `$ucObs`, `$ucProcedure`,
  `$ucDocRef`, …). Base FHIR only for `Task` and `List` (US Core has neither) — note the exception
  in the profile `Description`.
- **COW basing:** `ODEReferralTask` inherits the COW Task profile. The three directional
  ServiceRequests stay parented on **US Core**, with COW conformance carried by the Task (this is
  decision D1's default; do not reparent the ServiceRequests onto COW without an explicit decision).
- **References to patients, clinicians and organizations** (2026-12-26) name the US Core profile, also where US Core or COW
  leaves the base type. Exception: `PractitionerRole` stays base where US Core does not require its own, because that
  needs a phone or endpoint, which a converted 360X referral often lacks (all seven bridge files failed). A name only goes in `display`.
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
- `ODEDentalToDentalReferral` — `code.coding[cdt]` 1..* MS, text reason with SNOMED CT optional beside it,
  `bodySite.coding[tooth]` **1..1 MS**.
- `ODEDentalToMedicalReferral` — `reasonCode[icd10]` optional (never required of a dentist), `code.coding[cpt|hcpcs]` MS, text reason
  with SNOMED CT optional beside it, screening/finding result MS in `supportingInfo`.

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
- **Must pass HL7's own QA** (IG Publisher `qa.html`): 0 errors.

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
