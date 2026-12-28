# medusa-api

An unofficial interface for the Medusa API. Not affiliated with or endorsed by Medusa.

An unofficial Swift interface for the Medusa API, written by the generator from Medusa's own description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/medusa-api", branch: "main")`
- `.product(name: "Medusa", package: "medusa-api")`
- `.product(name: "Medusa HTTP Client", package: "medusa-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Medusa Test Support", package: "medusa-api")`

## Products

- `Medusa` (library)
- `Medusa HTTP Client` (library)
- `Medusa Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `MedusaContracts.API.Auth`

- `userAuthProvider(authProvider:)`: `POST /auth/{authProvider}/user`

### `MedusaContracts.API.Auth.Customer`

- `authenticate(authProvider:_:)`: `POST /auth/customer/{authProvider}`
- `callback(authProvider:)`: `POST /auth/customer/{authProvider}/callback`
- `register(authProvider:_:)`: `POST /auth/customer/{authProvider}/register`
- `resetPassword(authProvider:_:)`: `POST /auth/customer/{authProvider}/reset-password`
- `update(authProvider:_:)`: `POST /auth/customer/{authProvider}/update`

### `MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm`

- `create(_:)`: `POST /auth/customer/emailpass/verification/confirm`

### `MedusaContracts.API.Auth.Customer.Providers`

- `get()`: `GET /auth/customer/providers`

### `MedusaContracts.API.Auth.Mfa.Challenges`

- `verify(id:_:)`: `POST /auth/mfa/challenges/{id}/verify`

### `MedusaContracts.API.Auth.Mfa.Factors`

- `get()`: `GET /auth/mfa/factors`
- `create(_:)`: `POST /auth/mfa/factors`
- `delete(id:_:)`: `DELETE /auth/mfa/factors/{id}`
- `verify(id:_:)`: `POST /auth/mfa/factors/{id}/verify`

### `MedusaContracts.API.Auth.Mfa.RecoveryCodes`

- `create(_:)`: `POST /auth/mfa/recovery-codes`

### `MedusaContracts.API.Auth.Session`

- `create()`: `POST /auth/session`
- `delete()`: `DELETE /auth/session`

### `MedusaContracts.API.Auth.Token.Refresh`

- `create()`: `POST /auth/token/refresh`

### `MedusaContracts.API.Auth.User`

- `authenticate(authProvider:_:)`: `POST /auth/user/{authProvider}`
- `callback(authProvider:)`: `POST /auth/user/{authProvider}/callback`
- `register(authProvider:_:)`: `POST /auth/user/{authProvider}/register`
- `resetPassword(authProvider:_:)`: `POST /auth/user/{authProvider}/reset-password`
- `update(authProvider:_:)`: `POST /auth/user/{authProvider}/update`

### `MedusaContracts.API.Auth.User.Providers`

- `get()`: `GET /auth/user/providers`

### `MedusaContracts.API.Auth.Verification.Confirm`

- `create(_:)`: `POST /auth/verification/confirm`

### `MedusaContracts.API.Auth.Verification.Request`

- `create(_:)`: `POST /auth/verification/request`

### `MedusaContracts.API.Store.Carts`

- `create(_:_:_:)`: `POST /store/carts`
- `get(id:_:_:)`: `GET /store/carts/{id}`
- `update(id:_:_:_:)`: `POST /store/carts/{id}`
- `complete(id:_:_:)`: `POST /store/carts/{id}/complete`
- `customer(id:_:_:_:)`: `POST /store/carts/{id}/customer`
- `shippingMethods(id:_:_:_:)`: `POST /store/carts/{id}/shipping-methods`
- `storeCredits(id:_:_:_:)`: `POST /store/carts/{id}/store-credits`
- `taxes(id:_:_:)`: `POST /store/carts/{id}/taxes`

### `MedusaContracts.API.Store.Carts.GiftCards`

- `create(id:_:_:_:)`: `POST /store/carts/{id}/gift-cards`
- `delete(id:_:_:_:)`: `DELETE /store/carts/{id}/gift-cards`

### `MedusaContracts.API.Store.Carts.LineItems`

- `create(id:_:_:_:)`: `POST /store/carts/{id}/line-items`
- `update(id:lineId:_:_:_:)`: `POST /store/carts/{id}/line-items/{lineId}`
- `delete(id:lineId:_:_:)`: `DELETE /store/carts/{id}/line-items/{lineId}`

### `MedusaContracts.API.Store.Carts.Promotions`

- `create(id:_:_:_:)`: `POST /store/carts/{id}/promotions`
- `delete(id:_:_:_:)`: `DELETE /store/carts/{id}/promotions`

### `MedusaContracts.API.Store.Collections`

- `list(_:_:)`: `GET /store/collections`
- `get(id:_:_:)`: `GET /store/collections/{id}`

### `MedusaContracts.API.Store.Currencies`

- `list(_:_:)`: `GET /store/currencies`
- `get(code:_:_:)`: `GET /store/currencies/{code}`

### `MedusaContracts.API.Store.Customers`

- `create(_:_:_:)`: `POST /store/customers`

### `MedusaContracts.API.Store.Customers.Me`

- `get(_:_:)`: `GET /store/customers/me`
- `update(_:_:_:)`: `POST /store/customers/me`

### `MedusaContracts.API.Store.Customers.Me.Addresses`

- `list(_:_:)`: `GET /store/customers/me/addresses`
- `create(_:_:_:)`: `POST /store/customers/me/addresses`
- `get(addressId:_:_:)`: `GET /store/customers/me/addresses/{addressId}`
- `update(addressId:_:_:_:)`: `POST /store/customers/me/addresses/{addressId}`
- `delete(addressId:_:_:)`: `DELETE /store/customers/me/addresses/{addressId}`

### `MedusaContracts.API.Store.GiftCards`

- `get(idOrCode:_:_:)`: `GET /store/gift-cards/{idOrCode}`

### `MedusaContracts.API.Store.Locales`

- `get(_:_:)`: `GET /store/locales`

### `MedusaContracts.API.Store.Orders`

- `list(_:_:)`: `GET /store/orders`
- `get(id:_:_:)`: `GET /store/orders/{id}`

### `MedusaContracts.API.Store.Orders.Transfer.Accept`

- `create(id:_:_:_:)`: `POST /store/orders/{id}/transfer/accept`

### `MedusaContracts.API.Store.Orders.Transfer.Cancel`

- `create(id:_:_:)`: `POST /store/orders/{id}/transfer/cancel`

### `MedusaContracts.API.Store.Orders.Transfer.Decline`

- `create(id:_:_:_:)`: `POST /store/orders/{id}/transfer/decline`

### `MedusaContracts.API.Store.Orders.Transfer.Request`

- `create(id:_:_:_:)`: `POST /store/orders/{id}/transfer/request`

### `MedusaContracts.API.Store.PaymentCollections`

- `create(_:_:_:)`: `POST /store/payment-collections`

### `MedusaContracts.API.Store.PaymentCollections.PaymentSessions`

- `create(id:_:_:_:)`: `POST /store/payment-collections/{id}/payment-sessions`
- `update(id:sessionId:_:_:_:)`: `POST /store/payment-collections/{id}/payment-sessions/{sessionId}`

### `MedusaContracts.API.Store.PaymentProviders`

- `list(_:_:)`: `GET /store/payment-providers`

### `MedusaContracts.API.Store.ProductCategories`

- `list(_:_:)`: `GET /store/product-categories`
- `get(id:_:_:)`: `GET /store/product-categories/{id}`

### `MedusaContracts.API.Store.ProductOptions`

- `list(_:_:)`: `GET /store/product-options`
- `get(id:_:_:)`: `GET /store/product-options/{id}`

### `MedusaContracts.API.Store.ProductTags`

- `list(_:_:)`: `GET /store/product-tags`
- `get(id:_:_:)`: `GET /store/product-tags/{id}`

### `MedusaContracts.API.Store.ProductTypes`

- `list(_:_:)`: `GET /store/product-types`
- `get(id:_:_:)`: `GET /store/product-types/{id}`

### `MedusaContracts.API.Store.ProductVariants`

- `list(_:_:)`: `GET /store/product-variants`

### `MedusaContracts.API.Store.Products`

- `list(_:_:)`: `GET /store/products`
- `get(id:_:_:)`: `GET /store/products/{id}`

### `MedusaContracts.API.Store.Regions`

- `list(_:_:)`: `GET /store/regions`
- `get(id:_:_:)`: `GET /store/regions/{id}`

### `MedusaContracts.API.Store.ReturnReasons`

- `list(_:_:)`: `GET /store/return-reasons`
- `get(id:_:_:)`: `GET /store/return-reasons/{id}`

### `MedusaContracts.API.Store.Returns`

- `create(_:_:_:)`: `POST /store/returns`

### `MedusaContracts.API.Store.Search`

- `create(_:_:_:)`: `POST /store/search`

### `MedusaContracts.API.Store.ShippingOptions`

- `get(_:_:)`: `GET /store/shipping-options`
- `calculate(id:_:_:_:)`: `POST /store/shipping-options/{id}/calculate`

### `MedusaContracts.API.Store.StoreCreditAccounts`

- `list(_:_:)`: `GET /store/store-credit-accounts`
- `get(id:_:_:)`: `GET /store/store-credit-accounts/{id}`

### `MedusaContracts.API.Store.StoreCreditAccounts.Claim`

- `create(_:_:_:)`: `POST /store/store-credit-accounts/claim`

### `MedusaContracts1.Admin.ApiKeys`

- `list(_:)`: `GET /admin/api-keys`
- `create(_:)`: `POST /admin/api-keys`
- `get(id:_:)`: `GET /admin/api-keys/{id}`
- `update(id:_:_:)`: `POST /admin/api-keys/{id}`
- `delete(id:)`: `DELETE /admin/api-keys/{id}`
- `revoke(id:_:_:)`: `POST /admin/api-keys/{id}/revoke`
- `salesChannels(id:_:_:)`: `POST /admin/api-keys/{id}/sales-channels`

### `MedusaContracts1.Admin.AuditLogs`

- `list(_:)`: `GET /admin/audit-logs`
- `get(id:_:)`: `GET /admin/audit-logs/{id}`

### `MedusaContracts1.Admin.Campaigns`

- `list(_:)`: `GET /admin/campaigns`
- `create(_:_:)`: `POST /admin/campaigns`
- `get(id:_:)`: `GET /admin/campaigns/{id}`
- `update(id:_:_:)`: `POST /admin/campaigns/{id}`
- `delete(id:)`: `DELETE /admin/campaigns/{id}`
- `promotions(id:_:_:)`: `POST /admin/campaigns/{id}/promotions`

### `MedusaContracts1.Admin.Claims`

- `list(_:)`: `GET /admin/claims`
- `create(_:_:)`: `POST /admin/claims`
- `get(id:_:)`: `GET /admin/claims/{id}`
- `cancel(id:_:)`: `POST /admin/claims/{id}/cancel`

### `MedusaContracts1.Admin.Claims.ClaimItems`

- `create(id:_:_:)`: `POST /admin/claims/{id}/claim-items`
- `update(id:actionId:_:_:)`: `POST /admin/claims/{id}/claim-items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/claims/{id}/claim-items/{actionId}`

### `MedusaContracts1.Admin.Claims.Inbound.Items`

- `create(id:_:)`: `POST /admin/claims/{id}/inbound/items`
- `update(id:actionId:_:)`: `POST /admin/claims/{id}/inbound/items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/claims/{id}/inbound/items/{actionId}`

### `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod`

- `create(id:_:)`: `POST /admin/claims/{id}/inbound/shipping-method`
- `update(id:actionId:_:_:)`: `POST /admin/claims/{id}/inbound/shipping-method/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/claims/{id}/inbound/shipping-method/{actionId}`

### `MedusaContracts1.Admin.Claims.Outbound.Items`

- `create(id:_:_:)`: `POST /admin/claims/{id}/outbound/items`
- `update(id:actionId:_:_:)`: `POST /admin/claims/{id}/outbound/items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/claims/{id}/outbound/items/{actionId}`

### `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod`

- `create(id:_:_:)`: `POST /admin/claims/{id}/outbound/shipping-method`
- `update(id:actionId:_:_:)`: `POST /admin/claims/{id}/outbound/shipping-method/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/claims/{id}/outbound/shipping-method/{actionId}`

### `MedusaContracts1.Admin.Claims.Request`

- `create(id:_:)`: `POST /admin/claims/{id}/request`
- `delete(id:)`: `DELETE /admin/claims/{id}/request`

### `MedusaContracts1.Admin.Collections`

- `list(_:)`: `GET /admin/collections`
- `create(_:_:)`: `POST /admin/collections`
- `get(id:_:)`: `GET /admin/collections/{id}`
- `update(id:_:_:)`: `POST /admin/collections/{id}`
- `delete(id:)`: `DELETE /admin/collections/{id}`
- `products(id:_:_:)`: `POST /admin/collections/{id}/products`

### `MedusaContracts1.Admin.Currencies`

- `list(_:)`: `GET /admin/currencies`
- `get(code:_:)`: `GET /admin/currencies/{code}`

### `MedusaContracts1.Admin.CustomerGroups`

- `list(_:)`: `GET /admin/customer-groups`
- `create(_:_:)`: `POST /admin/customer-groups`
- `get(id:_:)`: `GET /admin/customer-groups/{id}`
- `update(id:_:_:)`: `POST /admin/customer-groups/{id}`
- `delete(id:)`: `DELETE /admin/customer-groups/{id}`
- `customers(id:_:_:)`: `POST /admin/customer-groups/{id}/customers`

### `MedusaContracts1.Admin.Customers`

- `list(_:)`: `GET /admin/customers`
- `create(_:_:)`: `POST /admin/customers`
- `get(id:_:)`: `GET /admin/customers/{id}`
- `update(id:_:_:)`: `POST /admin/customers/{id}`
- `delete(id:)`: `DELETE /admin/customers/{id}`
- `customerGroups(id:_:_:)`: `POST /admin/customers/{id}/customer-groups`

### `MedusaContracts1.Admin.Customers.Addresses`

- `list(id:_:)`: `GET /admin/customers/{id}/addresses`
- `create(id:_:_:)`: `POST /admin/customers/{id}/addresses`
- `get(id:addressId:_:)`: `GET /admin/customers/{id}/addresses/{addressId}`
- `update(id:addressId:_:_:)`: `POST /admin/customers/{id}/addresses/{addressId}`
- `delete(id:addressId:_:)`: `DELETE /admin/customers/{id}/addresses/{addressId}`

### `MedusaContracts1.Admin.Customers.Export`

- `create(_:_:)`: `POST /admin/customers/export`

### `MedusaContracts2.Admin.DraftOrders`

- `list(_:)`: `GET /admin/draft-orders`
- `create(_:_:)`: `POST /admin/draft-orders`
- `get(id:_:)`: `GET /admin/draft-orders/{id}`
- `update(id:_:_:)`: `POST /admin/draft-orders/{id}`
- `delete(id:)`: `DELETE /admin/draft-orders/{id}`
- `convertToOrder(id:_:)`: `POST /admin/draft-orders/{id}/convert-to-order`

### `MedusaContracts2.Admin.DraftOrders.Edit`

- `create(id:)`: `POST /admin/draft-orders/{id}/edit`
- `delete(id:)`: `DELETE /admin/draft-orders/{id}/edit`

### `MedusaContracts2.Admin.DraftOrders.Edit.Confirm`

- `create(id:)`: `POST /admin/draft-orders/{id}/edit/confirm`

### `MedusaContracts2.Admin.DraftOrders.Edit.Items`

- `create(id:_:)`: `POST /admin/draft-orders/{id}/edit/items`
- `update(id:actionId:_:)`: `POST /admin/draft-orders/{id}/edit/items/{actionId}`
- `delete(id:actionId:)`: `DELETE /admin/draft-orders/{id}/edit/items/{actionId}`

### `MedusaContracts2.Admin.DraftOrders.Edit.Items.Item`

- `update(id:itemId:_:)`: `POST /admin/draft-orders/{id}/edit/items/item/{itemId}`

### `MedusaContracts2.Admin.DraftOrders.Edit.Promotions`

- `create(id:_:)`: `POST /admin/draft-orders/{id}/edit/promotions`
- `delete(id:_:)`: `DELETE /admin/draft-orders/{id}/edit/promotions`

### `MedusaContracts2.Admin.DraftOrders.Edit.Request`

- `create(id:)`: `POST /admin/draft-orders/{id}/edit/request`

### `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods`

- `create(id:_:)`: `POST /admin/draft-orders/{id}/edit/shipping-methods`
- `update(id:actionId:_:)`: `POST /admin/draft-orders/{id}/edit/shipping-methods/{actionId}`
- `delete(id:actionId:)`: `DELETE /admin/draft-orders/{id}/edit/shipping-methods/{actionId}`

### `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method`

- `update(id:methodId:_:)`: `POST /admin/draft-orders/{id}/edit/shipping-methods/method/{methodId}`
- `delete(id:methodId:)`: `DELETE /admin/draft-orders/{id}/edit/shipping-methods/method/{methodId}`

### `MedusaContracts2.Admin.Events.Delivered`

- `list(_:)`: `GET /admin/events/delivered`
- `get(id:)`: `GET /admin/events/delivered/{id}`

### `MedusaContracts2.Admin.Events.Delivered.Payload`

- `get(id:)`: `GET /admin/events/delivered/{id}/payload`

### `MedusaContracts2.Admin.Events.Failed`

- `list(_:)`: `GET /admin/events/failed`
- `get(id:)`: `GET /admin/events/failed/{id}`

### `MedusaContracts2.Admin.Events.Failed.Discard`

- `create(_:)`: `POST /admin/events/failed/discard`

### `MedusaContracts2.Admin.Events.Failed.Payload`

- `get(id:)`: `GET /admin/events/failed/{id}/payload`

### `MedusaContracts2.Admin.Events.Failed.Retry`

- `create(_:)`: `POST /admin/events/failed/retry`

### `MedusaContracts2.Admin.Events.Failed.Retry.Preview`

- `create(_:)`: `POST /admin/events/failed/retry/preview`

### `MedusaContracts2.Admin.Events.Queue`

- `list(_:)`: `GET /admin/events/queue`

### `MedusaContracts2.Admin.Events.Subscribers`

- `list()`: `GET /admin/events/subscribers`

### `MedusaContracts2.Admin.Events.Summary`

- `get()`: `GET /admin/events/summary`

### `MedusaContracts2.Admin.Exchanges`

- `list(_:)`: `GET /admin/exchanges`
- `create(_:_:)`: `POST /admin/exchanges`
- `get(id:_:)`: `GET /admin/exchanges/{id}`
- `cancel(id:_:)`: `POST /admin/exchanges/{id}/cancel`

### `MedusaContracts2.Admin.Exchanges.Inbound.Items`

- `create(id:_:_:)`: `POST /admin/exchanges/{id}/inbound/items`
- `update(id:actionId:_:)`: `POST /admin/exchanges/{id}/inbound/items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/exchanges/{id}/inbound/items/{actionId}`

### `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod`

- `create(id:_:)`: `POST /admin/exchanges/{id}/inbound/shipping-method`
- `update(id:actionId:_:_:)`: `POST /admin/exchanges/{id}/inbound/shipping-method/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/exchanges/{id}/inbound/shipping-method/{actionId}`

### `MedusaContracts2.Admin.Exchanges.Outbound.Items`

- `create(id:_:_:)`: `POST /admin/exchanges/{id}/outbound/items`
- `update(id:actionId:_:_:)`: `POST /admin/exchanges/{id}/outbound/items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/exchanges/{id}/outbound/items/{actionId}`

### `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod`

- `create(id:_:_:)`: `POST /admin/exchanges/{id}/outbound/shipping-method`
- `update(id:actionId:_:_:)`: `POST /admin/exchanges/{id}/outbound/shipping-method/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/exchanges/{id}/outbound/shipping-method/{actionId}`

### `MedusaContracts2.Admin.Exchanges.Request`

- `create(id:_:)`: `POST /admin/exchanges/{id}/request`
- `delete(id:)`: `DELETE /admin/exchanges/{id}/request`

### `MedusaContracts2.Admin.FeatureFlags`

- `get()`: `GET /admin/feature-flags`

### `MedusaContracts2.Admin.FulfillmentProviders`

- `list(_:)`: `GET /admin/fulfillment-providers`

### `MedusaContracts2.Admin.FulfillmentProviders.Options`

- `list(id:)`: `GET /admin/fulfillment-providers/{id}/options`

### `MedusaContracts2.Admin.FulfillmentSets`

- `delete(id:)`: `DELETE /admin/fulfillment-sets/{id}`

### `MedusaContracts2.Admin.FulfillmentSets.ServiceZones`

- `create(id:_:_:)`: `POST /admin/fulfillment-sets/{id}/service-zones`
- `get(id:zoneId:_:)`: `GET /admin/fulfillment-sets/{id}/service-zones/{zoneId}`
- `update(id:zoneId:_:_:)`: `POST /admin/fulfillment-sets/{id}/service-zones/{zoneId}`
- `delete(id:zoneId:)`: `DELETE /admin/fulfillment-sets/{id}/service-zones/{zoneId}`

### `MedusaContracts2.Admin.Fulfillments`

- `create(_:_:)`: `POST /admin/fulfillments`
- `cancel(id:_:)`: `POST /admin/fulfillments/{id}/cancel`
- `shipment(id:_:_:)`: `POST /admin/fulfillments/{id}/shipment`

### `MedusaContracts2.Admin.GiftCards`

- `list(_:)`: `GET /admin/gift-cards`
- `create(_:)`: `POST /admin/gift-cards`
- `get(id:)`: `GET /admin/gift-cards/{id}`
- `update(id:_:)`: `POST /admin/gift-cards/{id}`

### `MedusaContracts2.Admin.GiftCards.Orders`

- `get(id:)`: `GET /admin/gift-cards/{id}/orders`

### `MedusaContracts2.Admin.Index.Details`

- `get()`: `GET /admin/index/details`

### `MedusaContracts2.Admin.Index.Sync`

- `create(_:)`: `POST /admin/index/sync`

### `MedusaContracts2.Admin.InventoryItems`

- `list(_:)`: `GET /admin/inventory-items`
- `create(_:_:)`: `POST /admin/inventory-items`
- `get(id:_:)`: `GET /admin/inventory-items/{id}`
- `update(id:_:_:)`: `POST /admin/inventory-items/{id}`
- `delete(id:)`: `DELETE /admin/inventory-items/{id}`

### `MedusaContracts2.Admin.InventoryItems.Export`

- `create(_:)`: `POST /admin/inventory-items/export`

### `MedusaContracts2.Admin.InventoryItems.LocationLevels`

- `list(id:_:)`: `GET /admin/inventory-items/{id}/location-levels`
- `create(id:_:_:)`: `POST /admin/inventory-items/{id}/location-levels`
- `update(id:locationId:_:_:)`: `POST /admin/inventory-items/{id}/location-levels/{locationId}`
- `delete(id:locationId:_:)`: `DELETE /admin/inventory-items/{id}/location-levels/{locationId}`

### `MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch`

- `create(_:)`: `POST /admin/inventory-items/location-levels/batch`
- `create(id:_:)`: `POST /admin/inventory-items/{id}/location-levels/batch`

### `MedusaContracts2.Admin.Invites`

- `list(_:)`: `GET /admin/invites`
- `create(_:_:)`: `POST /admin/invites`
- `get(id:_:)`: `GET /admin/invites/{id}`
- `delete(id:)`: `DELETE /admin/invites/{id}`
- `resend(id:_:)`: `POST /admin/invites/{id}/resend`

### `MedusaContracts2.Admin.Invites.Accept`

- `create(_:_:)`: `POST /admin/invites/accept`

### `MedusaContracts2.Admin.Layouts.Configuration`

- `get(zone:)`: `GET /admin/layouts/{zone}/configuration`
- `update(zone:_:)`: `POST /admin/layouts/{zone}/configuration`
- `delete(zone:)`: `DELETE /admin/layouts/{zone}/configuration`

### `MedusaContracts2.Admin.Layouts.Configurations`

- `list(_:)`: `GET /admin/layouts/configurations`

### `MedusaContracts2.Admin.Locales`

- `list(_:)`: `GET /admin/locales`
- `get(code:_:)`: `GET /admin/locales/{code}`

### `MedusaContracts2.Admin.Modules`

- `get()`: `GET /admin/modules`

### `MedusaContracts2.Admin.Notifications`

- `list(_:)`: `GET /admin/notifications`
- `get(id:_:)`: `GET /admin/notifications/{id}`

### `MedusaContracts2.Admin.OrderChanges`

- `update(id:_:_:)`: `POST /admin/order-changes/{id}`

### `MedusaContracts3.Admin.OrderEdits`

- `create(_:)`: `POST /admin/order-edits`
- `delete(id:)`: `DELETE /admin/order-edits/{id}`
- `confirm(id:)`: `POST /admin/order-edits/{id}/confirm`
- `request(id:_:)`: `POST /admin/order-edits/{id}/request`

### `MedusaContracts3.Admin.OrderEdits.Items`

- `create(id:_:)`: `POST /admin/order-edits/{id}/items`
- `update(id:actionId:_:)`: `POST /admin/order-edits/{id}/items/{actionId}`
- `delete(id:actionId:)`: `DELETE /admin/order-edits/{id}/items/{actionId}`

### `MedusaContracts3.Admin.OrderEdits.Items.Item`

- `update(id:itemId:_:)`: `POST /admin/order-edits/{id}/items/item/{itemId}`

### `MedusaContracts3.Admin.OrderEdits.ShippingMethod`

- `create(id:_:)`: `POST /admin/order-edits/{id}/shipping-method`
- `update(id:actionId:_:)`: `POST /admin/order-edits/{id}/shipping-method/{actionId}`
- `delete(id:actionId:)`: `DELETE /admin/order-edits/{id}/shipping-method/{actionId}`

### `MedusaContracts3.Admin.Orders`

- `list(_:)`: `GET /admin/orders`
- `get(id:_:)`: `GET /admin/orders/{id}`
- `update(id:_:_:)`: `POST /admin/orders/{id}`
- `archive(id:_:)`: `POST /admin/orders/{id}/archive`
- `cancel(id:_:)`: `POST /admin/orders/{id}/cancel`
- `complete(id:_:_:)`: `POST /admin/orders/{id}/complete`
- `creditLines(id:_:_:)`: `POST /admin/orders/{id}/credit-lines`

### `MedusaContracts3.Admin.Orders.Changes`

- `get(id:_:)`: `GET /admin/orders/{id}/changes`

### `MedusaContracts3.Admin.Orders.Export`

- `create(_:)`: `POST /admin/orders/export`

### `MedusaContracts3.Admin.Orders.Fulfillments`

- `create(id:_:_:)`: `POST /admin/orders/{id}/fulfillments`
- `cancel(id:fulfillmentId:_:)`: `POST /admin/orders/{id}/fulfillments/{fulfillmentId}/cancel`
- `markAsDelivered(id:fulfillmentId:_:_:)`: `POST /admin/orders/{id}/fulfillments/{fulfillmentId}/mark-as-delivered`
- `shipments(id:fulfillmentId:_:_:)`: `POST /admin/orders/{id}/fulfillments/{fulfillmentId}/shipments`

### `MedusaContracts3.Admin.Orders.LineItems`

- `get(id:_:)`: `GET /admin/orders/{id}/line-items`

### `MedusaContracts3.Admin.Orders.PaymentSessions.Authorize`

- `create(id:_:)`: `POST /admin/orders/{id}/payment-sessions/authorize`

### `MedusaContracts3.Admin.Orders.Preview`

- `get(id:)`: `GET /admin/orders/{id}/preview`

### `MedusaContracts3.Admin.Orders.ShippingOptions`

- `get(id:_:)`: `GET /admin/orders/{id}/shipping-options`

### `MedusaContracts3.Admin.Orders.Transfer`

- `callAsFunction(id:_:_:)`: `POST /admin/orders/{id}/transfer`

### `MedusaContracts3.Admin.Orders.Transfer.Cancel`

- `create(id:_:)`: `POST /admin/orders/{id}/transfer/cancel`

### `MedusaContracts3.Admin.Orders.Transfer.Guest`

- `create(id:_:_:)`: `POST /admin/orders/{id}/transfer/guest`

### `MedusaContracts3.Admin.PaymentCollections`

- `create(_:_:)`: `POST /admin/payment-collections`
- `delete(id:)`: `DELETE /admin/payment-collections/{id}`
- `markAsPaid(id:_:_:)`: `POST /admin/payment-collections/{id}/mark-as-paid`
- `paymentSessions(id:_:_:)`: `POST /admin/payment-collections/{id}/payment-sessions`

### `MedusaContracts3.Admin.Payments`

- `list(_:)`: `GET /admin/payments`
- `get(id:_:)`: `GET /admin/payments/{id}`
- `capture(id:_:_:)`: `POST /admin/payments/{id}/capture`
- `refund(id:_:_:)`: `POST /admin/payments/{id}/refund`

### `MedusaContracts3.Admin.Payments.PaymentProviders`

- `list(_:)`: `GET /admin/payments/payment-providers`

### `MedusaContracts3.Admin.Plugins`

- `get()`: `GET /admin/plugins`

### `MedusaContracts3.Admin.PriceLists`

- `list(_:)`: `GET /admin/price-lists`
- `create(_:_:)`: `POST /admin/price-lists`
- `get(id:_:)`: `GET /admin/price-lists/{id}`
- `update(id:_:_:)`: `POST /admin/price-lists/{id}`
- `delete(id:)`: `DELETE /admin/price-lists/{id}`
- `products(id:_:_:)`: `POST /admin/price-lists/{id}/products`

### `MedusaContracts3.Admin.PriceLists.Prices`

- `list(id:_:)`: `GET /admin/price-lists/{id}/prices`

### `MedusaContracts3.Admin.PriceLists.Prices.Batch`

- `create(id:_:_:)`: `POST /admin/price-lists/{id}/prices/batch`

### `MedusaContracts3.Admin.PricePreferences`

- `list(_:)`: `GET /admin/price-preferences`
- `create(_:_:)`: `POST /admin/price-preferences`
- `get(id:_:)`: `GET /admin/price-preferences/{id}`
- `update(id:_:_:)`: `POST /admin/price-preferences/{id}`
- `delete(id:)`: `DELETE /admin/price-preferences/{id}`

### `MedusaContracts3.Admin.ProductCategories`

- `list(_:)`: `GET /admin/product-categories`
- `create(_:_:)`: `POST /admin/product-categories`
- `get(id:_:)`: `GET /admin/product-categories/{id}`
- `update(id:_:_:)`: `POST /admin/product-categories/{id}`
- `delete(id:)`: `DELETE /admin/product-categories/{id}`
- `products(id:_:_:)`: `POST /admin/product-categories/{id}/products`

### `MedusaContracts3.Admin.ProductOptions`

- `list(_:)`: `GET /admin/product-options`
- `create(_:)`: `POST /admin/product-options`
- `get(id:_:)`: `GET /admin/product-options/{id}`
- `update(id:_:)`: `POST /admin/product-options/{id}`
- `delete(id:)`: `DELETE /admin/product-options/{id}`

### `MedusaContracts3.Admin.ProductOptions.Values`

- `list(id:_:)`: `GET /admin/product-options/{id}/values`
- `get(id:valueId:_:)`: `GET /admin/product-options/{id}/values/{valueId}`
- `update(id:valueId:_:)`: `POST /admin/product-options/{id}/values/{valueId}`
- `delete(id:valueId:)`: `DELETE /admin/product-options/{id}/values/{valueId}`

### `MedusaContracts3.Admin.ProductTags`

- `list(_:)`: `GET /admin/product-tags`
- `create(_:_:)`: `POST /admin/product-tags`
- `get(id:_:)`: `GET /admin/product-tags/{id}`
- `update(id:_:_:)`: `POST /admin/product-tags/{id}`
- `delete(id:)`: `DELETE /admin/product-tags/{id}`

### `MedusaContracts3.Admin.ProductTypes`

- `list(_:)`: `GET /admin/product-types`
- `create(_:_:)`: `POST /admin/product-types`
- `get(id:_:)`: `GET /admin/product-types/{id}`
- `update(id:_:_:)`: `POST /admin/product-types/{id}`
- `delete(id:)`: `DELETE /admin/product-types/{id}`

### `MedusaContracts3.Admin.ProductVariants`

- `list(_:)`: `GET /admin/product-variants`

### `MedusaContracts4.Admin.Products`

- `list(_:)`: `GET /admin/products`
- `create(_:_:)`: `POST /admin/products`
- `get(id:_:)`: `GET /admin/products/{id}`
- `update(id:_:_:)`: `POST /admin/products/{id}`
- `delete(id:)`: `DELETE /admin/products/{id}`

### `MedusaContracts4.Admin.Products.Batch`

- `create(_:_:)`: `POST /admin/products/batch`

### `MedusaContracts4.Admin.Products.Export`

- `create(_:)`: `POST /admin/products/export`

### `MedusaContracts4.Admin.Products.Images.Variants.Batch`

- `create(id:imageId:_:)`: `POST /admin/products/{id}/images/{imageId}/variants/batch`

### `MedusaContracts4.Admin.Products.Import`

- `create(_:)`: `POST /admin/products/import`
- `confirm(transactionId:)`: `POST /admin/products/import/{transactionId}/confirm`

### `MedusaContracts4.Admin.Products.Imports`

- `create(_:)`: `POST /admin/products/imports`
- `confirm(transactionId:)`: `POST /admin/products/imports/{transactionId}/confirm`

### `MedusaContracts4.Admin.Products.Options`

- `list(id:_:)`: `GET /admin/products/{id}/options`

### `MedusaContracts4.Admin.Products.Options.Batch`

- `create(id:_:)`: `POST /admin/products/{id}/options/batch`

### `MedusaContracts4.Admin.Products.Variants`

- `list(id:_:)`: `GET /admin/products/{id}/variants`
- `create(id:_:_:)`: `POST /admin/products/{id}/variants`
- `get(id:variantId:_:)`: `GET /admin/products/{id}/variants/{variantId}`
- `update(id:variantId:_:_:)`: `POST /admin/products/{id}/variants/{variantId}`
- `delete(id:variantId:_:)`: `DELETE /admin/products/{id}/variants/{variantId}`

### `MedusaContracts4.Admin.Products.Variants.Batch`

- `create(id:_:_:)`: `POST /admin/products/{id}/variants/batch`

### `MedusaContracts4.Admin.Products.Variants.Images.Batch`

- `create(id:variantId:_:)`: `POST /admin/products/{id}/variants/{variantId}/images/batch`

### `MedusaContracts4.Admin.Products.Variants.InventoryItems`

- `create(id:variantId:_:_:)`: `POST /admin/products/{id}/variants/{variantId}/inventory-items`
- `update(id:variantId:inventoryItemId:_:_:)`: `POST /admin/products/{id}/variants/{variantId}/inventory-items/{inventoryItemId}`
- `delete(id:variantId:inventoryItemId:_:)`: `DELETE /admin/products/{id}/variants/{variantId}/inventory-items/{inventoryItemId}`

### `MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch`

- `create(id:_:)`: `POST /admin/products/{id}/variants/inventory-items/batch`

### `MedusaContracts4.Admin.Promotions`

- `list(_:)`: `GET /admin/promotions`
- `create(_:_:)`: `POST /admin/promotions`
- `get(id:_:)`: `GET /admin/promotions/{id}`
- `update(id:_:_:)`: `POST /admin/promotions/{id}`
- `delete(id:)`: `DELETE /admin/promotions/{id}`
- `get(id:ruleType:_:)`: `GET /admin/promotions/{id}/{ruleType}`

### `MedusaContracts4.Admin.Promotions.BuyRules.Batch`

- `create(id:_:_:)`: `POST /admin/promotions/{id}/buy-rules/batch`

### `MedusaContracts4.Admin.Promotions.RuleAttributeOptions`

- `get(ruleType:_:)`: `GET /admin/promotions/rule-attribute-options/{ruleType}`

### `MedusaContracts4.Admin.Promotions.RuleValueOptions`

- `list(ruleType:ruleAttributeId:_:)`: `GET /admin/promotions/rule-value-options/{ruleType}/{ruleAttributeId}`

### `MedusaContracts4.Admin.Promotions.Rules.Batch`

- `create(id:_:_:)`: `POST /admin/promotions/{id}/rules/batch`

### `MedusaContracts4.Admin.Promotions.TargetRules.Batch`

- `create(id:_:_:)`: `POST /admin/promotions/{id}/target-rules/batch`

### `MedusaContracts4.Admin.PropertyLabels`

- `list(_:)`: `GET /admin/property-labels`
- `create(_:)`: `POST /admin/property-labels`
- `get(id:)`: `GET /admin/property-labels/{id}`
- `update(id:_:)`: `POST /admin/property-labels/{id}`
- `delete(id:)`: `DELETE /admin/property-labels/{id}`

### `MedusaContracts4.Admin.PropertyLabels.Batch`

- `create(_:)`: `POST /admin/property-labels/batch`

### `MedusaContracts4.Admin.RefundReasons`

- `list(_:)`: `GET /admin/refund-reasons`
- `create(_:_:)`: `POST /admin/refund-reasons`
- `get(id:_:)`: `GET /admin/refund-reasons/{id}`
- `update(id:_:_:)`: `POST /admin/refund-reasons/{id}`
- `delete(id:)`: `DELETE /admin/refund-reasons/{id}`

### `MedusaContracts4.Admin.Regions`

- `list(_:)`: `GET /admin/regions`
- `create(_:_:)`: `POST /admin/regions`
- `get(id:_:)`: `GET /admin/regions/{id}`
- `update(id:_:_:)`: `POST /admin/regions/{id}`
- `delete(id:)`: `DELETE /admin/regions/{id}`

### `MedusaContracts4.Admin.Reservations`

- `list(_:)`: `GET /admin/reservations`
- `create(_:_:)`: `POST /admin/reservations`
- `get(id:_:)`: `GET /admin/reservations/{id}`
- `update(id:_:_:)`: `POST /admin/reservations/{id}`
- `delete(id:)`: `DELETE /admin/reservations/{id}`

### `MedusaContracts4.Admin.ReturnReasons`

- `list(_:)`: `GET /admin/return-reasons`
- `create(_:_:)`: `POST /admin/return-reasons`
- `get(id:_:)`: `GET /admin/return-reasons/{id}`
- `update(id:_:_:)`: `POST /admin/return-reasons/{id}`
- `delete(id:)`: `DELETE /admin/return-reasons/{id}`

### `MedusaContracts4.Admin.Returns`

- `list(_:)`: `GET /admin/returns`
- `create(_:_:)`: `POST /admin/returns`
- `get(id:_:)`: `GET /admin/returns/{id}`
- `update(id:_:_:)`: `POST /admin/returns/{id}`
- `cancel(id:_:)`: `POST /admin/returns/{id}/cancel`

### `MedusaContracts4.Admin.Returns.DismissItems`

- `create(id:_:_:)`: `POST /admin/returns/{id}/dismiss-items`
- `update(id:actionId:_:_:)`: `POST /admin/returns/{id}/dismiss-items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/returns/{id}/dismiss-items/{actionId}`

### `MedusaContracts4.Admin.Returns.Receive`

- `create(id:_:_:)`: `POST /admin/returns/{id}/receive`
- `delete(id:)`: `DELETE /admin/returns/{id}/receive`

### `MedusaContracts4.Admin.Returns.Receive.Confirm`

- `create(id:_:_:)`: `POST /admin/returns/{id}/receive/confirm`

### `MedusaContracts4.Admin.Returns.ReceiveItems`

- `create(id:_:_:)`: `POST /admin/returns/{id}/receive-items`
- `update(id:actionId:_:_:)`: `POST /admin/returns/{id}/receive-items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/returns/{id}/receive-items/{actionId}`

### `MedusaContracts4.Admin.Returns.Request`

- `create(id:_:_:)`: `POST /admin/returns/{id}/request`
- `delete(id:)`: `DELETE /admin/returns/{id}/request`

### `MedusaContracts4.Admin.Returns.RequestItems`

- `create(id:_:_:)`: `POST /admin/returns/{id}/request-items`
- `update(id:actionId:_:_:)`: `POST /admin/returns/{id}/request-items/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/returns/{id}/request-items/{actionId}`

### `MedusaContracts4.Admin.Returns.ShippingMethod`

- `create(id:_:_:)`: `POST /admin/returns/{id}/shipping-method`
- `update(id:actionId:_:_:)`: `POST /admin/returns/{id}/shipping-method/{actionId}`
- `delete(id:actionId:_:)`: `DELETE /admin/returns/{id}/shipping-method/{actionId}`

### `MedusaContracts5.Admin.SalesChannels`

- `list(_:)`: `GET /admin/sales-channels`
- `create(_:_:)`: `POST /admin/sales-channels`
- `get(id:_:)`: `GET /admin/sales-channels/{id}`
- `update(id:_:_:)`: `POST /admin/sales-channels/{id}`
- `delete(id:)`: `DELETE /admin/sales-channels/{id}`
- `products(id:_:_:)`: `POST /admin/sales-channels/{id}/products`

### `MedusaContracts5.Admin.Search`

- `get(_:)`: `GET /admin/search`

### `MedusaContracts5.Admin.SearchIndexes`

- `get()`: `GET /admin/search-indexes`
- `delete(id:)`: `DELETE /admin/search-indexes/{id}`
- `reindex(id:_:)`: `POST /admin/search-indexes/{id}/reindex`

### `MedusaContracts5.Admin.ShippingOptionTypes`

- `list(_:)`: `GET /admin/shipping-option-types`
- `create(_:_:)`: `POST /admin/shipping-option-types`
- `get(id:_:)`: `GET /admin/shipping-option-types/{id}`
- `update(id:_:_:)`: `POST /admin/shipping-option-types/{id}`
- `delete(id:)`: `DELETE /admin/shipping-option-types/{id}`

### `MedusaContracts5.Admin.ShippingOptions`

- `list(_:)`: `GET /admin/shipping-options`
- `create(_:_:)`: `POST /admin/shipping-options`
- `get(id:_:)`: `GET /admin/shipping-options/{id}`
- `update(id:_:_:)`: `POST /admin/shipping-options/{id}`
- `delete(id:)`: `DELETE /admin/shipping-options/{id}`

### `MedusaContracts5.Admin.ShippingOptions.Rules.Batch`

- `create(id:_:_:)`: `POST /admin/shipping-options/{id}/rules/batch`

### `MedusaContracts5.Admin.ShippingProfiles`

- `list(_:)`: `GET /admin/shipping-profiles`
- `create(_:_:)`: `POST /admin/shipping-profiles`
- `get(id:_:)`: `GET /admin/shipping-profiles/{id}`
- `update(id:_:_:)`: `POST /admin/shipping-profiles/{id}`
- `delete(id:)`: `DELETE /admin/shipping-profiles/{id}`

### `MedusaContracts5.Admin.StockLocations`

- `list(_:)`: `GET /admin/stock-locations`
- `create(_:_:)`: `POST /admin/stock-locations`
- `get(id:_:)`: `GET /admin/stock-locations/{id}`
- `update(id:_:_:)`: `POST /admin/stock-locations/{id}`
- `delete(id:)`: `DELETE /admin/stock-locations/{id}`
- `fulfillmentProviders(id:_:_:)`: `POST /admin/stock-locations/{id}/fulfillment-providers`
- `fulfillmentSets(id:_:_:)`: `POST /admin/stock-locations/{id}/fulfillment-sets`
- `salesChannels(id:_:_:)`: `POST /admin/stock-locations/{id}/sales-channels`

### `MedusaContracts5.Admin.StoreCreditAccounts`

- `list(_:)`: `GET /admin/store-credit-accounts`
- `create(_:)`: `POST /admin/store-credit-accounts`
- `get(id:_:)`: `GET /admin/store-credit-accounts/{id}`
- `credit(id:_:)`: `POST /admin/store-credit-accounts/{id}/credit`
- `debit(id:_:)`: `POST /admin/store-credit-accounts/{id}/debit`

### `MedusaContracts5.Admin.StoreCreditAccounts.Transactions`

- `list(id:_:)`: `GET /admin/store-credit-accounts/{id}/transactions`

### `MedusaContracts5.Admin.Stores`

- `list(_:)`: `GET /admin/stores`
- `get(id:_:)`: `GET /admin/stores/{id}`
- `update(id:_:_:)`: `POST /admin/stores/{id}`

### `MedusaContracts5.Admin.TaxProviders`

- `list(_:)`: `GET /admin/tax-providers`

### `MedusaContracts5.Admin.TaxRates`

- `list(_:)`: `GET /admin/tax-rates`
- `create(_:_:)`: `POST /admin/tax-rates`
- `get(id:_:)`: `GET /admin/tax-rates/{id}`
- `update(id:_:_:)`: `POST /admin/tax-rates/{id}`
- `delete(id:)`: `DELETE /admin/tax-rates/{id}`

### `MedusaContracts5.Admin.TaxRates.Rules`

- `create(id:_:_:)`: `POST /admin/tax-rates/{id}/rules`
- `delete(id:ruleId:_:)`: `DELETE /admin/tax-rates/{id}/rules/{ruleId}`

### `MedusaContracts5.Admin.TaxRegions`

- `list(_:)`: `GET /admin/tax-regions`
- `create(_:_:)`: `POST /admin/tax-regions`
- `get(id:_:)`: `GET /admin/tax-regions/{id}`
- `update(id:_:_:)`: `POST /admin/tax-regions/{id}`
- `delete(id:)`: `DELETE /admin/tax-regions/{id}`

### `MedusaContracts5.Admin.Translations`

- `list(_:)`: `GET /admin/translations`

### `MedusaContracts5.Admin.Translations.Batch`

- `create(_:)`: `POST /admin/translations/batch`

### `MedusaContracts5.Admin.Translations.Entities`

- `list(_:)`: `GET /admin/translations/entities`

### `MedusaContracts5.Admin.Translations.Settings`

- `get(_:)`: `GET /admin/translations/settings`

### `MedusaContracts5.Admin.Translations.Settings.Batch`

- `create(_:)`: `POST /admin/translations/settings/batch`

### `MedusaContracts5.Admin.Translations.Statistics`

- `get(_:)`: `GET /admin/translations/statistics`

### `MedusaContracts5.Admin.Uploads`

- `create(_:)`: `POST /admin/uploads`
- `get(id:_:)`: `GET /admin/uploads/{id}`
- `delete(id:)`: `DELETE /admin/uploads/{id}`

### `MedusaContracts5.Admin.Uploads.PresignedUrls`

- `create(_:)`: `POST /admin/uploads/presigned-urls`

### `MedusaContracts5.Admin.Users`

- `list(_:)`: `GET /admin/users`
- `get(id:_:)`: `GET /admin/users/{id}`
- `update(id:_:_:)`: `POST /admin/users/{id}`
- `delete(id:)`: `DELETE /admin/users/{id}`
- `resetPassword(id:)`: `POST /admin/users/{id}/reset-password`

### `MedusaContracts5.Admin.Users.AuthProviders`

- `get(id:)`: `GET /admin/users/{id}/auth-providers`

### `MedusaContracts5.Admin.Users.Me`

- `get(_:)`: `GET /admin/users/me`
- `update(_:)`: `POST /admin/users/me`

### `MedusaContracts5.Admin.Users.Roles`

- `list(id:_:)`: `GET /admin/users/{id}/roles`
- `create(id:_:)`: `POST /admin/users/{id}/roles`
- `delete(id:_:)`: `DELETE /admin/users/{id}/roles`
- `delete(id:roleId:_:)`: `DELETE /admin/users/{id}/roles/{roleId}`

### `MedusaContracts5.Admin.Views.Columns`

- `get(entity:)`: `GET /admin/views/{entity}/columns`

### `MedusaContracts5.Admin.Views.Configurations`

- `list(entity:_:)`: `GET /admin/views/{entity}/configurations`
- `create(entity:_:)`: `POST /admin/views/{entity}/configurations`
- `get(entity:id:_:)`: `GET /admin/views/{entity}/configurations/{id}`
- `update(entity:id:_:)`: `POST /admin/views/{entity}/configurations/{id}`
- `delete(entity:id:)`: `DELETE /admin/views/{entity}/configurations/{id}`

### `MedusaContracts5.Admin.Views.Configurations.Active`

- `get(entity:_:)`: `GET /admin/views/{entity}/configurations/active`
- `update(entity:_:)`: `POST /admin/views/{entity}/configurations/active`

### `MedusaContracts5.Admin.Views.Entities`

- `get()`: `GET /admin/views/entities`

### `MedusaContracts5.Admin.WorkflowsExecutions`

- `list(_:)`: `GET /admin/workflows-executions`
- `get(id:_:)`: `GET /admin/workflows-executions/{id}`
- `cancel(workflowId:_:)`: `POST /admin/workflows-executions/{workflowId}/cancel`
- `run(workflowId:_:)`: `POST /admin/workflows-executions/{workflowId}/run`
- `get(workflowId:transactionId:_:)`: `GET /admin/workflows-executions/{workflowId}/{transactionId}`

### `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry`

- `create(workflowId:_:)`: `POST /admin/workflows-executions/{workflowId}/compensation/retry`

### `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure`

- `create(workflowId:_:)`: `POST /admin/workflows-executions/{workflowId}/steps/failure`

### `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success`

- `create(workflowId:_:)`: `POST /admin/workflows-executions/{workflowId}/steps/success`

### `MedusaContracts5.Admin.WorkflowsExecutions.Subscribe`

- `get(workflowId:)`: `GET /admin/workflows-executions/{workflowId}/subscribe`
- `get(workflowId:transactionId:)`: `GET /admin/workflows-executions/{workflowId}/{transactionId}/subscribe`

## Laws

- `Medusa.API.Laws.reads(_:)`

## Left out

- Routes of the server that the description does not state: `/rbac/...`, `/cloud/...`, `POST /hooks/payment/{provider}`
  and `GET /store/product-variants/{id}`.
- Signing in as another kind of actor than `user` and `customer`, and signing in with `GET`: the description states
  those two, with `POST`.
- The workflow subscriptions state no end: the stream ends where the server closes it, so a stream that is cut is not
  noticed.
- A session by cookie: `Medusa.client(at:credential:publishable:over:)` sends a secret API key or a token, and keeps
  no cookie that `POST /auth/session` sets.

## Notice

`Tests/Fixtures/admin.yaml` and `store.yaml` are Medusa's own description of version 2.25.5, copied unchanged, under
the MIT License, which stands beside them; our AGPL and commercial licence cover only what we add. The generated code
follows the server where the description differs from it, as `Tests/Fixtures/NOTICE.md` lists. This package is
independent of Medusa, which neither makes nor endorses it.
