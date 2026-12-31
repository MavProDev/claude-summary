# Parcelbox — Skip Repeated Carrier Webhook Deliveries

**Date:** 2026-12-31
**Project:** [[Parcelbox]]
**Duration:** ~15 min (estimated from conversation length; one commit, so no time range)
**Model:** (removed)

---

## Summary

Parcels in [[Parcelbox]] were showing two "out for delivery" events. The [[Webhook]] handler saved every event, and the carrier sends a delivery again when the answer takes longer than 5 seconds. The handler now skips a repeated `delivery_id`; this is committed as `2157287`. **The fix is not ready to rely on:** the committed code calls `seen()` and `save()`, but the repo defines neither, and running the test while writing this note failed with a `NameError`. The remembered ids are also lost on a restart.

---

## What Was Done

### Diagnosis

| Evidence | What it shows |
|----------|---------------|
| Delivery `D-7731` logged twice, 6 seconds apart | The same delivery arrived twice |
| `slow response 5.8s` for `D-7731` | The answer passed the carrier's 5-second limit |
| Handler called `save(event)` every time | Each repeat became a second event |

```text
WARN slow response 5.8s id=D-7731
POST /hook 200 auth="Bearer [REDACTED]" id=D-7731
```

The log line contains the full [[Bearer Token]]. It is removed here, but the app still writes it to `app.log`.

### Fix

In the [[Python]] handler, `handle()` checks the `delivery_id` first and returns `"duplicate"` for a repeat. This is [[Deduplication]] in the receiver, close to the idea in [[Idempotency Keys]].

### Test status

| Check | Result |
|-------|--------|
| [[pytest]] during the session | `1 passed in 0.04s` |
| Test function run directly against the committed files, while writing this note | `NameError: name 'seen' is not defined` |
| Sending the same id twice | Not tested: `test_duplicate` sends one id once and checks it is *not* a duplicate |

Why the session run passed is not known. Definitions of `seen()` and `save()` that were never committed are one possibility.

---

## Key Decisions & Reasoning

| Option | Decision | Reason |
|--------|----------|--------|
| A: [[Unique Constraint]] on the event body | Rejected | The body has a timestamp that changes on each retry, so repeats would not match |
| B: remember each `delivery_id` and skip repeats | **Chosen for now** | The id stays the same across retries, and it needs no new infrastructure |
| C: answer first, process through a [[Message Queue]] | Not now | Nicer, but Parcelbox has no queue |

Storing the ids in [[PostgreSQL]] was put off to the next session.

---

## Architecture / Technical Details

```mermaid
sequenceDiagram
    participant C as Carrier
    participant H as handle()
    participant S as Seen ids (in memory)
    C->>H: D-7731
    H->>S: seen?
    S-->>H: no
    H->>H: save(event)
    H-->>C: slow answer (5.8s)
    C->>H: D-7731 again
    H->>S: seen?
    S-->>H: yes
    H-->>C: duplicate, not saved
```

```python
def handle(event):
    if seen(event["delivery_id"]):
        return "duplicate"
    save(event)
```

- **Restart:** ids are kept in [[In-Memory State]], so a repeat that arrives after a restart is saved again.
- **Overlap:** the check comes before the save, so two copies handled at the same moment could both pass, depending on how `seen()` works ([[Race Condition]]).
- **Slow answers remain:** B hides the effect of the [[Webhook Retries]]. It does not make the handler faster, so the carrier will keep retrying. See [[At-Least-Once Delivery]].

---

## Files Modified

| File | Status | Purpose |
|------|--------|---------|
| `webhook.py` | MODIFIED (+2) | Skip a `delivery_id` that was already seen |
| `test_webhook.py` | NEW (+4) | Check that a first delivery is not treated as a duplicate |

1 commit, 2 files, 6 lines added, 0 removed.

---

## Next Steps

1. Fix the committed code: find or write `seen()` and `save()`, then run the test from a clean checkout.
2. Add a test that sends the same `delivery_id` twice and expects one saved event.
3. Store the seen ids in [[PostgreSQL]] so they survive a restart.
4. Ask [[Priya]] whether the carrier can raise the 5-second limit. Not asked yet.
5. Suggested: stop logging the `Authorization` value, and replace the token if others can read the log ([[Secret Redaction]]).
6. Later: option C, once there is a queue.

---

## Git Log

```text
2157287 Ignore repeated carrier deliveries
```

Branch `main`. Earlier commit, not from this session: `10b5274 Start webhook handler` (2026-11-02).

---

## Related

- [[Parcelbox]] — the project
- [[At-Least-Once Delivery]] — why the same event can arrive twice (new note)
- [[Idempotency Keys]] — the same idea, with a key sent by the client
- [[Webhook Retries]] — the carrier behaviour behind the bug
- [[Request Timeout]] — the 5-second limit
- [[Asynchronous Processing]] — the idea behind option C
- [[ClaudeCode Session Index]] — all sessions

---

#claudecode #session-log #parcelbox #webhooks #bugfix #idempotency
