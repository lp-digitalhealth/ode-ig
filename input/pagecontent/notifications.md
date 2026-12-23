A placer needs to know when its referral is accepted, scheduled or finished. This page says how it
finds out.

### Two ways to follow a referral

| Way | Who starts it | Requirement on the fulfiller |
|---|---|---|
| Read or search the coordination Task | The placer asks | SHALL support |
| Receive a notification when the Task changes | The fulfiller sends | SHOULD support |

This follows HL7 Clinical Order Workflows, where the coordination Task is held by the fulfiller and
subscriptions to it are optional. A placer that receives no notifications can still follow every
referral by reading its Task. A placer SHALL NOT take the absence of notifications to mean that
nothing has changed.

### Rules for a fulfiller that sends notifications

- It SHALL use the topic [ODE Referral Status](SubscriptionTopic-ode-referral-status.html)
  (`http://hl7.org/fhir/us/ode/SubscriptionTopic/ode-referral-status`).
- It SHALL send a notification when the coordination Task of a referral is created, and when the Task's
  `status`, `businessStatus` or `output` changes. Other edits to the Task do not cause one.
- Notifications between a fulfiller and a placer SHALL conform to the Clinical Order Workflows
  [subscription notification](http://hl7.org/fhir/uv/cow/StructureDefinition/cow-subscription-notification)
  profile. The focus of the notification is the coordination Task.
- It SHALL send them over a secured connection, and only for referrals the subscriber is entitled to see.

### Setting up the subscription

The two sides may agree it in advance, as Clinical Order Workflows describes, or the subscriber may
create a [Subscription](Subscription-example-referral-subscription.html) resource. A Subscription
resource follows the
[Subscriptions R5 Backport](http://hl7.org/fhir/uv/subscriptions-backport/STU1.1/) for FHIR R4:

- `Subscription.criteria` holds the address of the topic;
- the filter extension narrows it: one Task (`_id`), one patient (`patient`) or one referral
  (`identifier`);
- the payload content is `id-only` (the subscriber then reads the Task) or `full-resource` (the Task
  is included).

A patient's own app may subscribe in the same way, for example to show that an appointment is booked.

### Example

[Referral status notification](Bundle-example-referral-notification.html): the fulfiller tells the
placer that an appointment is booked.
