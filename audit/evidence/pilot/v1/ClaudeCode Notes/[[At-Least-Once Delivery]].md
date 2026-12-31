---
tags:
  - pattern
  - webhooks
  - reliability
---

# At-Least-Once Delivery

A sender using at-least-once delivery repeats a message until it gets a confirmation. Messages are less likely to be lost, but the receiver can get the same one more than once. Many [[Webhook]] senders and [[Message Queue]] systems work this way.

## Core Idea

A sender that gets no answer in time cannot tell these cases apart:

| What happened | Should it send again? |
|---------------|-----------------------|
| The message never arrived | Yes |
| The receiver failed before saving it | Yes |
| The receiver saved it but answered too late | No, but the sender cannot know this |

Sending again is the safe choice for the sender, so the receiver has to handle repeats.

## Handling Repeats

- **Use an id that stays the same on every retry.** Comparing whole bodies fails if any field, such as a timestamp, changes.
- **Keep the ids somewhere durable.** With [[In-Memory State]], a restart forgets them. Several server processes also do not share them.
- **Check and record in one step.** Two copies arriving together can both pass a separate check. A [[Unique Constraint]] on the id, in a database such as [[PostgreSQL]], prevents this.
- **Record the id together with the work.** If the id is recorded first and the save then fails, the retry is skipped and the event is lost.
- **Answer quickly.** [[Asynchronous Processing]] reduces retries, but repeats can still happen.

## In Practice

### [[Parcelbox]]

The carrier retries when an answer takes longer than 5 seconds. Delivery `D-7731` took 5.8 seconds, arrived again and was saved twice. A unique constraint on the body was rejected because its timestamp changes on each retry. The chosen fix skips a repeated `delivery_id`, with the ids held in memory for now. Details and open problems: [[Parcelbox — Skip Repeated Carrier Webhook Deliveries — 2026-12-31]].

## Why It Matters

A duplicate event can look like a bug in the sender when it is normal retry behaviour. Planning for repeats in the receiver avoids double records and double actions.

## Related

- [[Idempotency Keys]] — a client-sent key that makes a repeated write safe
- [[Webhook Retries]] — a common source of repeats
- [[Deduplication]] — skipping what was already handled
- [[Parcelbox]] — where this came up

#pattern #webhooks #reliability
