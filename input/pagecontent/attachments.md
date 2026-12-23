Notes, reports, photos and radiographs often travel with a referral. This page says how.

### Sending an attachment with the referral

Each attachment is described by an
[ODEReferralDocumentReference](StructureDefinition-ode-referral-documentreference.html) or an
[ODEIntraoralPhotoDocumentReference](StructureDefinition-ode-intraoral-photo-documentreference.html),
listed in `ServiceRequest.supportingInfo` (sent by the placer) or `Task.output` (returned by the
fulfiller).

| Way | When it fits | Where the content is |
|---|---|---|
| Inside the referral | Small files | `content.attachment.data` |
| By address | Larger files, when the receiver can reach the sender's server | `content.attachment.url` |

- A receiver SHALL accept both ways.
- When a sender uses an address, the content SHOULD stay available at least until the referral is
  closed. The two sides agree in advance how the receiver is authorized to retrieve it.
- DICOM studies are described by an ImagingStudy and retrieved from an imaging server. They are not
  placed inside a referral.
- A receiver that cannot retrieve an attachment SHALL NOT reject the referral for that reason. It
  SHOULD tell the placer, in `Task.note`.

### Adding an attachment to a referral already sent

The placer MAY post the attachment to
[`$submit-attachment`](OperationDefinition-ode-submit-attachment.html) at the fulfiller's server.
The interface is that of the Da Vinci CDex operation of the same name, so a system that already
sends attachments to payers can use the same code for referrals.

| Parameter | Value for a referral |
|---|---|
| `TrackingId` | The shared referral identifier |
| `AttachTo` | `referral` |
| `ProviderId`, `OrganizationId` | Who is sending; at least one SHALL be present |
| `MemberId` | An identifier of the patient that the referral carried |
| `Attachment` | One or more documents, each a DocumentReference |
| `Final` | `false` when more will follow |

- **`referral` is not a CDex value yet.** CDex 2.0.0 accepts only `claim` and `preauthorization`. OHIA
  plans to ask CDex to add it. Until then this guide defines the operation, and a server that supports only
  CDex will reject the value.
- A fulfiller that supports the operation SHALL match the attachment to the referral by `TrackingId`,
  and SHALL answer with an error and an OperationOutcome when it does not know the referral.
- The operation goes from the placer to the fulfiller. The fulfiller returns its own documents in
  `Task.output`.

See the [example](Parameters-example-submit-attachment.html).

### Asking for something that was not sent

A fulfiller may need a document or image that did not come with the referral.

- When the placer has a FHIR server that accepts it, the fulfiller MAY send a Da Vinci CDex
  [data request](http://hl7.org/fhir/us/davinci-cdex/STU2/task-based-approach.html), a separate Task that
  says what is needed. `Task.partOf` SHOULD point at the coordination Task of the referral. The placer
  answers in the output of the data request. See the [example](Task-example-data-request.html).
- Otherwise the fulfiller writes the request in `Task.note` on the coordination Task, and the placer can
  answer with `$submit-attachment`.

### Attachment Reference Exchange (an option)

[Attachment Reference Exchange (ARex)](https://fhir.onyxhealth.io/us/arex/index.html) is a draft
specification for sending large content by reference. The sender lists the files in a signed
manifest, each with its size and digest, and the receiver retrieves them under an authorization
limited to that manifest.

- ARex is an option. This guide does not require it and does not depend on it.
- Senders and receivers that both support it MAY use it: the manifest is listed in
  `ServiceRequest.supportingInfo` or `Task.output`, and its entries are DocumentReference resources.
- A receiver that does not support it SHALL NOT reject the referral. A sender SHOULD use ARex only
  when it knows the receiver supports it.
