---
aliases:
  - Idempotent Requests
tags:
  - pattern
---
# Idempotency Keys

A client sends a unique key with a write, so the server can repeat the answer instead of the work.

My own words, do not reformat: I first met this with card payments.

## Session Update — 2026-12-31

In [[Parcelbox]], the carrier's `delivery_id` does a similar job for incoming webhooks: it stays the same on each retry, so the receiver can skip repeats. The event body could not be used because its timestamp changes. See [[At-Least-Once Delivery]].

## Related
- [[Parcelbox — Skip Repeated Carrier Webhook Deliveries — 2026-12-31]] — referenced in 2026-12-31 session
