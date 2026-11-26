"""Outgoing webhook delivery."""


class DeliveryError(Exception):
    pass


def send_webhook(transport, url, payload):
    """Send one webhook. Raises DeliveryError on failure."""
    response = transport.post(url, json=payload, timeout=10)
    if response.status_code >= 400:
        raise DeliveryError(f"{url} returned {response.status_code}")
    return response
