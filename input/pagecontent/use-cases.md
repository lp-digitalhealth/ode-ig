Five stories show how the referral exchange works in practice. The people and practices are synthetic.
The stories explain; they add no requirements. The rules are on the [Referral](referral.html) page.

| Use case | From | To | What it shows |
|---|---|---|---|
| [UC01: Oral evaluation before radiation](uc01.html) | Radiation oncology | Oral medicine | A deadline, a question back to the referrer, and a report of findings |
| [UC02: Tooth extraction](uc02.html) | General dentist | Oral surgeon | Radiographs, and a prior authorization decided before the referral |
| [UC03: Pediatric referral](uc03.html) | Pediatrician | Pediatric dentist | An information exchange in the middle, and a result for two physicians |
| [UC04: Teledentistry](uc04.html) | Teledentist | In-office dentist | Photos taken by the patient |
| [UC05: Sleep apnea](uc05.html) | Sleep medicine | Dental sleep practice | Treatment over many visits, with interim results |

### What every story has in common

1. The placer sends a Bundle with the referral request, its coordination Task and the supporting records.
2. The fulfiller reports progress on the Task. It never changes the referral request.
3. The fulfiller returns results in `Task.output` and completes the Task.
4. The placer completes its own referral request.

Insurance and prior-authorization information is optional in every story. Billing, and asking a payer for
a prior authorization, are outside this guide and are left out. So are dental procedure codes, which are
licensed by the American Dental Association.
