This page explains who is responsible for permission to share, and which kinds of data may need more
care. It is information for implementers. It is not legal advice, and it does not list every rule that may apply.

### The position of this guide

- **This guide does not carry or enforce consent.** It defines no consent profile and no consent check.
- **The sender is responsible for having the right to send** everything it puts in a referral or returns as
  a result. This applies to the placer and to the fulfiller.
- **Receiving a referral does not show that consent was given.** A receiver that passes the data on is a
  sender, and the same responsibility applies.
- An intermediary, such as a health information exchange, may have consent rules of its own. The parties
  agree on them before they exchange data.

### Sharing for treatment

A referral is normally sent for treatment. Under the HIPAA Privacy Rule, a covered entity may disclose
protected health information for the treatment activities of a health care provider
([45 CFR 164.506(c)(2)](https://www.ecfr.gov/current/title-45/section-164.506)). The Rule permits, and does not
require, asking for the patient's consent first
([45 CFR 164.506(b)(1)](https://www.ecfr.gov/current/title-45/section-164.506)). There are exceptions, below.

### Data that may need consent or authorization

| Kind of data | Why it needs care | Source |
|---|---|---|
| Records of substance use disorder treatment from a program covered by 42 CFR Part 2 | Written patient consent is generally needed. A disclosure made with consent must carry a notice, and a copy of the consent or a clear explanation of its scope | [42 CFR 2.31](https://www.ecfr.gov/current/title-42/section-2.31), [2.32](https://www.ecfr.gov/current/title-42/section-2.32), [2.33](https://www.ecfr.gov/current/title-42/section-2.33) |
| Psychotherapy notes, kept apart from the medical record | The patient's authorization is needed to send them to another provider, with few exceptions | [45 CFR 164.508(a)(2)](https://www.ecfr.gov/current/title-45/section-164.508) |
| Data that state law protects more strictly than HIPAA | A more stringent state privacy law continues to apply | [45 CFR 160.203(b)](https://www.ecfr.gov/current/title-45/section-160.203) |

State laws differ. Kinds of data that federal and state laws often treat as sensitive are domestic violence,
genetics, mental health, reproductive health, substance use, and sexually transmitted infections including HIV
([report prepared for the Office of the National Coordinator for Health IT, 2014](https://healthit.gov/wp-content/uploads/2018/05/ecm_finalreport_forrelease62415.pdf)).
Some of these can appear in an ordinary dental referral. A medication list, for example, can reveal
treatment for HIV or for substance use.

For a child, a parent usually acts for the patient. Where a minor may lawfully consent to a service alone,
the minor may control that information
([45 CFR 164.502(g)(3)](https://www.ecfr.gov/current/title-45/section-164.502)).

### What a sender should do

- Before sending, a sender SHOULD check whether the referral holds any of these kinds of data, including in
  medication lists, notes and attached documents.
- A sender that may not send an item SHOULD leave it out. When leaving it out could affect the patient's
  safety, it SHOULD tell the receiver that information was withheld, where the law allows it to say so.
- A notice or a copy of a consent that must go with the data MAY travel as a document, using
  [ODEReferralDocumentReference](StructureDefinition-ode-referral-documentreference.html).

### What a receiver should expect

- A Consent resource or a security label (`meta.security`) MAY be present. This guide gives neither a
  meaning. A receiver SHALL NOT reject a referral because one is present or absent.
- A receiver that does not process a security label still has to follow the law that applies to the data.

The regulations on this page were read on eCFR as current at 2026-12-18.
