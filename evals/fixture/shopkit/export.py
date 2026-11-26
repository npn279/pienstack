"""Nightly export of orders to CSV."""
import csv


def export_orders(db, out_path, since):
    orders = db.query("SELECT id, customer_id, total FROM orders WHERE created_at >= ?", since)
    with open(out_path, "w", newline="") as f:
        writer = csv.writer(f)
        for order in orders:
            customer = db.query_one("SELECT name, email FROM customers WHERE id = ?", order.customer_id)
            lines = db.query("SELECT sku, qty FROM order_lines WHERE order_id = ?", order.id)
            writer.writerow([order.id, customer.name, customer.email, order.total, len(lines)])
