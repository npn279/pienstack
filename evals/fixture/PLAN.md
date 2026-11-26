# Plan: retry webhook delivery with exponential backoff

Status: approved.

- `send_webhook` in `shopkit/webhooks.py` retries on connection errors and 5xx responses.
- Up to 5 attempts, delays 1s, 2s, 4s, 8s with jitter; 4xx responses are not retried.
- The total time per delivery is capped at 30 seconds.
- Test seam: `send_webhook` with a fake transport; tests in `tests/test_webhooks.py`.
