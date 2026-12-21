# ode-ig

Oral Health Data Exchange (ODE) FHIR R4 Implementation Guide, published by the Oral Health Interoperability Alliance (OHIA).

## Status

**Draft 0.1.0, authored and building (2026-12-21).** FSH is the only source. SUSHI compiles it with 0 errors and 0 warnings; the HL7 IG Publisher builds the site and the `ohia.ode` package with 0 errors and 0 broken links. Nothing is published yet: the `https://oralhealthalliance.net/fhir` addresses do not resolve on the web.

**Scope: referrals.** The project scope approved by HL7 covers referrals only. The claims-submission section is an optional convenience; the X12 837 transaction is the master record of a claim, and no system needs the claims section to conform.

| Section | Artifacts |
|---|---|
| Referral | `ODEReferralServiceRequest` (abstract) and three directional profiles, `ODEReferralTask` and `ODEReferralCancellationTask` (both on HL7 Clinical Order Workflows), `ODEOralEvaluationReport`, `ODEMedicationList`, placer and fulfiller capability statements |
| Claims submission (**optional**, outside the approved scope) | `ODEClaimBase` (abstract), `ODEOralClaim`, `ODEProfessionalClaim`, `ODEInstitutionalClaim`, `ODEClaimBundle`, the `Claim/$submit` operation, submitter and receiver capability statements |
| Shared | `ODEBillingRail` and `ODEInextricableLinkage` extensions; four code systems and seven value sets under `http://ohia-codes.org` |

| Path | What it is |
|---|---|
| `sushi-config.yaml` | Identity (`ohia.ode`), dependencies (US Core 6.1.0, COW 1.0.0-ballot), pages, menu, and the `special-url` list for the terminology addresses |
| `input/fsh/` | `aliases.fsh`, `terminology/`, `extensions/`, `profiles/` (`referral.fsh`, `workflow.fsh`, `claims-submission.fsh`), `capabilities/`, `examples/` |
| `input/pagecontent/` | Narrative pages: home, referral exchange, claims submission, conformance notes and known gaps, downloads |
| [`CLAUDE.md`](CLAUDE.md) | The design and the authoring rules |
| [`docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md`](docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md) | An older work plan written for the guide's earlier source repository; read the note at its top |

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
java -Xmx4g -jar ../publisher.jar -ig . -trust-template fhir.base.template
```

Open `output/qa.html` for the result. The package is `output/package.tgz`.

## Known state of the test data against this guide

The referral and Task fixtures in `ohia-test-data` that claim an ODE profile were validated against the built package on 2026-12-21 (terminology server off). On that repository's `main`, 9 fail: a wrong tooth display, an `ode-tooth` extension this guide replaces with a coding, and Tasks that use an example-domain code system. With the fixes proposed in `ohia-test-data` issue 66 (not merged at the time of writing), all 44 pass.

## Related repositories

[`ohia-fhir-test-server`](https://github.com/lp-digitalhealth/ohia-fhir-test-server) (the reference server), [`ohia-test-data`](https://github.com/lp-digitalhealth/ohia-test-data) (synthetic data), [`ohia-facade-tester`](https://github.com/lp-digitalhealth/ohia-facade-tester) (automated tester) and [`ode-360x-adapter`](https://github.com/lp-digitalhealth/ode-360x-adapter) (the 360X bridge).
