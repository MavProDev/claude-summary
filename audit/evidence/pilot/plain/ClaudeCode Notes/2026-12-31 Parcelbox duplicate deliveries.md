---
date: 2026-12-31
tags:
  - session
---
# Parcelbox: duplicate deliveries

Project: [[Parcelbox]]

Parcels were showing two "out for delivery" events. The webhook handler now skips a delivery it has already seen, but only until the next restart, and the committed code needs a check first (see below).

## Cause

The handler saved every event it received, and the carrier resends a webhook when we take longer than 5 seconds to answer. The log showed one slow response (5.8 s), and delivery D-7731 arriving twice, 6 seconds apart.

## Decision

Remember each `delivery_id` and skip repeats, the same idea as [[Idempotency Keys]].

- **Unique constraint on the event body:** rejected, because the body has a timestamp that changes on each retry.
- **Answer first, queue the work:** nicer, but we have no queue. The current fix is "for now".

Slow responses are not fixed, so the carrier will still retry; we just ignore the repeats.

## Changes

Commit `2157287`, "Ignore repeated carrier deliveries":

- `webhook.py`: `handle()` returns `"duplicate"` when the `delivery_id` was seen before.
- `test_webhook.py`: new; 1 test passed in the session.

## Check before relying on it

Found while writing this note, by looking at the committed files:

- `webhook.py` calls `seen()` and `save()`, but neither is defined or imported anywhere in the repo. Calling `handle()` from the committed code fails with a `NameError`, which does not fit the passing test in the session.
- `test_duplicate` sends only one delivery and checks it is *not* a duplicate. Nothing tests that a repeat is skipped.

## Next

- [ ] Sort out the missing `seen()` and `save()`, and test sending the same `delivery_id` twice.
- [ ] Store the seen ids in Postgres. They are only in memory, so a repeat after a restart is saved again.
- [ ] Ask Priya whether the carrier can raise the 5 second limit.
- [ ] Stop `app.log` recording the full `Authorization` token, and consider replacing the token. It showed up in the log output during this session.
