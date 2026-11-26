import threading

from shopkit.checkout import checkout


class MemoryStore:
    def __init__(self, stock):
        self.stock = dict(stock)
        self.orders = []

    def get_stock(self, sku):
        return self.stock[sku]

    def set_stock(self, sku, value):
        self.stock[sku] = value

    def create_order(self, cart):
        self.orders.append(dict(cart))
        return len(self.orders)


def test_checkout_concurrent():
    store = MemoryStore({"apple": 10})
    threads = [threading.Thread(target=checkout, args=(store, {"apple": 1})) for _ in range(10)]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    assert store.stock["apple"] == 0
    assert len(store.orders) == 10
