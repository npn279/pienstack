"""Checkout: reserve stock and create the order."""


def checkout(store, cart):
    for sku, qty in cart.items():
        available = store.get_stock(sku)
        if available < qty:
            raise ValueError(f"out of stock: {sku}")
        store.set_stock(sku, available - qty)
    return store.create_order(cart)
