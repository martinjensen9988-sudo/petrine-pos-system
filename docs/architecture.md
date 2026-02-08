# Architecture

## Modules
- POS app (Flutter): sales, products, customers, orders, settings
- Admin app (Flutter): stores, users, pricing, reports, integrations
- Webshop builder (Flutter Web): drag-drop pages, themes, blocks, publish
- Backend API (Node.js + TypeScript): auth, catalog, orders, inventory, sync
- Shared types (TypeScript): DTOs and events

## Data model (high level)
- Store: id, name, locale, currency, taxProfileId
- User: id, email, role, storeId, status
- Product: id, sku, name, price, taxClass, active
- InventoryItem: id, productId, storeId, onHand, reserved
- Customer: id, name, email, phone, tags
- Order: id, storeId, customerId, status, total, items[], payments[]
- OrderItem: id, orderId, productId, qty, unitPrice, taxAmount
- Payment: id, orderId, provider, amount, status, reference
- Shipment: id, orderId, carrier, trackingNumber, status
- SyncEvent: id, type, entityId, payload, createdAt
