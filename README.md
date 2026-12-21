# ode-ig

Oral Health Data Exchange (ODE) FHIR R4 Implementation Guide, published by the Oral Health Interoperability Alliance (OHIA).

## Status

**Scaffolding only.** The repository holds the SUSHI and IG Publisher set-up and one placeholder profile. The guide's profiles, extensions and terminology have not been authored here yet.

| Path | What it is |
|---|---|
| `sushi-config.yaml` | The guide's identity (`ohia.ode`, draft 0.1.0) and dependencies: US Core 6.1.0 and HL7 Clinical Order Workflows 1.0.0-ballot |
| `input/fsh/patient.fsh` | The SUSHI starter sample, to be replaced |
| `input/pagecontent/index.md` | The home page stub |
| `_genonce.sh`, `_updatePublisher.sh` (and `.bat`) | The standard IG Publisher scripts |
| [`CLAUDE.md`](CLAUDE.md) | The intended design and the authoring rules, with a "Current state" section |
| [`docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md`](docs/ODE-COW-CLAIMS-IMPLEMENTATION-PLAN.md) | A work plan written for the guide's earlier source repository; read the note at its top |

## Build

```bash
sushi .
```

```bash
./_updatePublisher.sh
```

```bash
./_genonce.sh
```

Needs Node.js (SUSHI), Java (IG Publisher) and Ruby with Jekyll. See `CLAUDE.md` for versions.

## Related repositories

[`ohia-fhir-test-server`](https://github.com/lp-digitalhealth/ohia-fhir-test-server) (the reference server), [`ohia-test-data`](https://github.com/lp-digitalhealth/ohia-test-data) (synthetic data), [`ohia-facade-tester`](https://github.com/lp-digitalhealth/ohia-facade-tester) (automated tester) and [`ode-360x-adapter`](https://github.com/lp-digitalhealth/ode-360x-adapter) (the 360X bridge).
