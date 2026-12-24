# ode-ig

Oral Health Data Exchange (ODE) FHIR R4 Implementation Guide, published by the Oral Health Interoperability Alliance (OHIA).

## Status

**Draft 0.1.0, authored and building (2026-12-22).** FSH is the only source. SUSHI compiles it with 0 errors and 0 warnings. The HL7 IG Publisher builds the site and the `hl7.fhir.us.ode` package with HL7's template; it reports 0 errors. The OIDs are temporary until HL7 assigns a root (see [`CLAUDE.md`](CLAUDE.md)). Nothing is published yet: the `http://hl7.org/fhir/us/ode` addresses do not resolve.

**Scope: referrals only.** The project scope approved by HL7 covers referrals. The claim profiles that were here moved to [`ode-claims-translator`](https://github.com/lp-digitalhealth/ode-claims-translator) on 2026-12-22.

| Section | Artifacts |
|---|---|
| Referral | `ODEReferralServiceRequest` (abstract) and three directional profiles, `ODEReferralTask` and `ODEReferralCancellationTask` (both on HL7 Clinical Order Workflows), `ODEOralEvaluationReport`, `ODEMedicationList`, `ODEReferralDocumentReference`, `ODEIntraoralPhotoDocumentReference`, `ODEEncounter`, `ODEObservation`, the optional `referral-id` search parameter, the `ode-referral-status` subscription topic, placer and fulfiller capability statements |
| Eligibility | `ODEBillingRail` and `ODEInextricableLinkage` extensions; four code systems and four value sets under `http://hl7.org/fhir/us/ode` |

| Path | What it is |
|---|---|
| `sushi-config.yaml` | Identity (`hl7.fhir.us.ode`), dependencies (US Core 6.1.0, COW 1.0.0-ballot, Da Vinci CDex 2.0.0), pages and menu |
| `input/fsh/` | `aliases.fsh`, `terminology/`, `extensions/`, `profiles/` (`referral.fsh`, `workflow.fsh`, `clinical.fsh`), `capabilities/`, `examples/` |
| `input/pagecontent/` | Narrative pages: home, referral exchange, status notifications, attachments, use cases, conformance notes and known gaps, downloads |
| [`CLAUDE.md`](CLAUDE.md) | The design and the authoring rules |
| [`docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md`](docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md) | An older work plan written for the guide's earlier source repository; read the note at its top |

## Dental diagnoses: no ICD codes

ICD codes are not wanted for dental. The dentist states the diagnosis in words and recommends a procedure with a CDT code. Dental claims carry CDT codes only.

The direction is an open terminology code set for dental diagnoses, with SNOMED CT as the candidate. A code would be optional, beside the text, and never required.

Medical diagnoses, such as asthma or diabetes, carry their ICD-10 code, also in a dentist's record.

No profile in this guide requires an ICD code for a dental diagnosis.

## Build

Needs Node.js 20+ (SUSHI), Java 17+ (IG Publisher) and Ruby with Jekyll.

```bash
npm install -g fsh-sushi
```

```bash
sushi .
```

Download the IG Publisher to a folder **outside** this repository (the Publisher reports an error if it finds its own jar or build scripts inside the guide's folder), then:

```bash
curl -L -o ../publisher.jar https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar
```

```bash
java -Xmx4g -jar ../publisher.jar -ig . -trust-template hl7.fhir.template
```

Open `output/qa.html` for the result. The pages are under `output/en/`. The package is `output/package.tgz`.

## Known state of the test data against this guide

Before the move to the HL7 addresses, the 45 referral, Task, report and list fixtures in `ohia-test-data` that claim an ODE profile were validated against the built package on 2026-12-22 (data commit `e7b7764`, terminology server off): all pass with 0 errors.

## Related repositories

[`ohia-fhir-test-server`](https://github.com/lp-digitalhealth/ohia-fhir-test-server) (the reference server), [`ohia-test-data`](https://github.com/lp-digitalhealth/ohia-test-data) (synthetic data), [`ohia-facade-tester`](https://github.com/lp-digitalhealth/ohia-facade-tester) (automated tester) and [`ode-360x-adapter`](https://github.com/lp-digitalhealth/ode-360x-adapter) (the 360X bridge).
