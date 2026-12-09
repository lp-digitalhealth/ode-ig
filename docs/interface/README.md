# Referral interface baseline

`ode-referral-openapi.yaml` describes the ODE **referral** interface as the OHIA FHIR test server implements it today, as OpenAPI 3.0.3 (it validates with `openapi-spec-validator`).

## Status

- **Informative.** It is not generated from the FSH and changes nothing in the IG (no FSH, `sushi-config.yaml` or page edits).
- It is the starting point for updating the IG. When the IG adopts these interfaces, this file should be replaced by something generated or checked against the IG.
- If the file and the running server disagree, the server is right and the file has a defect.

## Where each part comes from

| Part of the file | Source |
|---|---|
| Routes, auth rules, receipts, ARex tokens, error tables | `docs/using-the-reference-server/API_REFERENCE.md` in `ohia-fhir-test-server` |
| ARex manifest and content-entry shape | ARex draft v0.2.0 as the test server implements it |
| Bundle shape, profile URLs | UC07 and UC04a interaction-01 bundles in `ohia-test-data` |
| Directional ServiceRequest, Task | This IG's FSH profiles, summarised (not duplicated) |

## What the test server does not do

- No SMART Backend Services at the FHIR base; one shared bearer token is the interim.
- No profile validation: resources are stored as sent.
- No Task state-transition rules.
- The ARex manifest signature is not verified (`SIGNATURE_NOT_VERIFIED` finding).
- Claims submission (`$submit`) is not implemented, and is out of scope for this file.

## Open questions

1. The `authorization_details` type value `arex-manifest` is the test server's own choice. It needs agreement or a registered value.
2. The search parameter for a referral id is `identifier=urn:ohia:referral-id|<value>`; the IG may want a dedicated parameter.
3. Which routes belong in the IG's CapabilityStatement, and which (`/ode/receive`, `/ode/receipts`) are test-server conveniences.

## Diagrams

Mermaid sources, rendered with `mmdc` (they all render). They back the engineering briefing deck.

| File | Shows |
|---|---|
| `repos.mmd` | How the four repositories relate |
| `architecture.mmd` | Test server components and routes |
| `referral-flow.mmd` | A referral delivered, then the ARex image pull |
| `arex-token-flow.mmd` | ARex token, manifest and object retrieval |
| `bridge-cases.mmd` | The 360X bridge's three attachment cases (optional) |
