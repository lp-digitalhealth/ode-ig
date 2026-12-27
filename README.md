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

The guide offers SNOMED CT as an open code set for dental diagnoses. A code is optional, beside the text, and never required.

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

HL7's validator checks every FHIR file of the Connectathon data in `ohia-test-data` (`2026-CMS-Connectathon/fhir-resources/`) against this guide, in the build of that repository: on each pull request that changes one, and on `main`. The build names one commit of this guide, today `a1f81c4`. A change here is checked there only after that commit is moved.

- **No error comes from this guide.** The known errors are listed, with the reason, in [`accepted.json`](https://github.com/lp-digitalhealth/ohia-test-data/blob/main/2026-CMS-Connectathon/validation/accepted.json). They come from the payer profiles: CDT codes in prior authorization requests, which Da Vinci's profile does not list yet, and payer records of one use case (UC07) against CARIN Blue Button. 16 of the UC07 errors are still to be repaired.
- The [360X bridge](https://github.com/lp-digitalhealth/ode-360x-adapter) checks the referrals that it writes against the same commit in its own build.

## Related repositories

[`ohia-fhir-test-server`](https://github.com/lp-digitalhealth/ohia-fhir-test-server) (the reference server), [`ohia-test-data`](https://github.com/lp-digitalhealth/ohia-test-data) (synthetic data), [`ohia-facade-tester`](https://github.com/lp-digitalhealth/ohia-facade-tester) (automated tester) and [`ode-360x-adapter`](https://github.com/lp-digitalhealth/ode-360x-adapter) (the 360X bridge).
