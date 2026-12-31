[user] Parcels are showing two "out for delivery" events. Can you find out why?
[assistant] The webhook handler saves every event. The carrier retries when we answer slower than 5 seconds. In the log I see delivery id D-7731 twice, 6 seconds apart.
[tool] tail app.log
WARN slow response 5.8s id=D-7731
POST /hook 200 auth="Bearer <fake token>" id=D-7731
[user] ok so what are the options
[assistant] A: a unique constraint on the event body. B: remember each delivery_id and skip repeats. C: answer first and queue the work.
[user] not A, the body has a timestamp that changes on each retry. C is nicer but we have no queue. go with B for now
[assistant] Done with B: repeats are skipped by delivery_id. I added test_webhook.py.
[tool] pytest -q
1 passed in 0.04s
[user] does it survive a restart?
[assistant] No. seen() keeps the ids in memory, so after a restart a repeat would be saved again. Storing them in Postgres would fix that. I have not done it.
[user] fine, next time. also ask Priya whether the carrier can raise the 5 second limit. her number is 555-0142
[assistant] Noted. I committed the change.
