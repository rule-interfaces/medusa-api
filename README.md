# medusa-api

An unofficial interface for the Medusa API. Not affiliated with or endorsed by Medusa.

An unofficial Swift interface for the Medusa API, written by the generator from Medusa's own description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/medusa-api", branch: "main")`
- `.product(name: "Medusa", package: "medusa-api")`
- `.product(name: "Medusa HTTP Client", package: "medusa-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Medusa Test Support", package: "medusa-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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

## Interface

### Medusa

- `Medusa.API` (typealias)
- `Medusa.Credential` (enum)
- `Medusa.Key` (struct)
- `Medusa.Key.Publishable` (struct)
- `Medusa.Path` (struct)
- `Medusa.Path.Admin` (struct)
- `Medusa.Path.Admin.ApiKey` (struct)
- `Medusa.Path.Admin.ApiKeys` (struct)
- `Medusa.Path.Admin.AuditLog` (struct)
- `Medusa.Path.Admin.AuditLogs` (struct)
- `Medusa.Path.Admin.Campaign` (struct)
- `Medusa.Path.Admin.Campaigns` (struct)
- `Medusa.Path.Admin.Claim` (struct)
- `Medusa.Path.Admin.Claim.ClaimItem` (struct)
- `Medusa.Path.Admin.Claim.ClaimItems` (struct)
- `Medusa.Path.Admin.Claim.Inbound` (struct)
- `Medusa.Path.Admin.Claim.Inbound.Item` (struct)
- `Medusa.Path.Admin.Claim.Inbound.Items` (struct)
- `Medusa.Path.Admin.Claim.Inbound.ShippingMethod` (struct)
- `Medusa.Path.Admin.Claim.Inbound.ShippingMethodStep` (struct)
- `Medusa.Path.Admin.Claim.Outbound` (struct)
- `Medusa.Path.Admin.Claim.Outbound.Item` (struct)
- `Medusa.Path.Admin.Claim.Outbound.Items` (struct)
- `Medusa.Path.Admin.Claim.Outbound.ShippingMethod` (struct)
- `Medusa.Path.Admin.Claim.Outbound.ShippingMethodStep` (struct)
- `Medusa.Path.Admin.Claim.Request` (struct)
- `Medusa.Path.Admin.Claims` (struct)
- `Medusa.Path.Admin.Collection` (struct)
- `Medusa.Path.Admin.Collections` (struct)
- `Medusa.Path.Admin.Currencies` (struct)
- `Medusa.Path.Admin.Currency` (struct)
- `Medusa.Path.Admin.Customer` (struct)
- `Medusa.Path.Admin.Customer.Address` (struct)
- `Medusa.Path.Admin.Customer.Addresses` (struct)
- `Medusa.Path.Admin.CustomerGroup` (struct)
- `Medusa.Path.Admin.CustomerGroups` (struct)
- `Medusa.Path.Admin.Customers` (struct)
- `Medusa.Path.Admin.Customers.Export` (struct)
- `Medusa.Path.Admin.DraftOrder` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.Confirm` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.Item` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.Items` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.Items.Item` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.Items.ItemStep` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.Promotions` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.Request` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.ShippingMethod` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods.Method` (struct)
- `Medusa.Path.Admin.DraftOrder.Edit.ShippingMethods.MethodStep` (struct)
- `Medusa.Path.Admin.DraftOrders` (struct)
- `Medusa.Path.Admin.Events` (struct)
- `Medusa.Path.Admin.Events.Delivered` (struct)
- `Medusa.Path.Admin.Events.Delivered.Item` (struct)
- `Medusa.Path.Admin.Events.Delivered.Item.Payload` (struct)
- `Medusa.Path.Admin.Events.Failed` (struct)
- `Medusa.Path.Admin.Events.Failed.Discard` (struct)
- `Medusa.Path.Admin.Events.Failed.Item` (struct)
- `Medusa.Path.Admin.Events.Failed.Item.Payload` (struct)
- `Medusa.Path.Admin.Events.Failed.Retry` (struct)
- `Medusa.Path.Admin.Events.Failed.Retry.Preview` (struct)
- `Medusa.Path.Admin.Events.Queue` (struct)
- `Medusa.Path.Admin.Events.Subscribers` (struct)
- `Medusa.Path.Admin.Events.Summary` (struct)
- `Medusa.Path.Admin.Exchange` (struct)
- `Medusa.Path.Admin.Exchange.Inbound` (struct)
- `Medusa.Path.Admin.Exchange.Inbound.Item` (struct)
- `Medusa.Path.Admin.Exchange.Inbound.Items` (struct)
- `Medusa.Path.Admin.Exchange.Inbound.ShippingMethod` (struct)
- `Medusa.Path.Admin.Exchange.Inbound.ShippingMethodStep` (struct)
- `Medusa.Path.Admin.Exchange.Outbound` (struct)
- `Medusa.Path.Admin.Exchange.Outbound.Item` (struct)
- `Medusa.Path.Admin.Exchange.Outbound.Items` (struct)
- `Medusa.Path.Admin.Exchange.Outbound.ShippingMethod` (struct)
- `Medusa.Path.Admin.Exchange.Outbound.ShippingMethodStep` (struct)
- `Medusa.Path.Admin.Exchange.Request` (struct)
- `Medusa.Path.Admin.Exchanges` (struct)
- `Medusa.Path.Admin.FeatureFlags` (struct)
- `Medusa.Path.Admin.Fulfillment` (struct)
- `Medusa.Path.Admin.FulfillmentProvider` (struct)
- `Medusa.Path.Admin.FulfillmentProvider.Options` (struct)
- `Medusa.Path.Admin.FulfillmentProviders` (struct)
- `Medusa.Path.Admin.FulfillmentSet` (struct)
- `Medusa.Path.Admin.FulfillmentSet.ServiceZone` (struct)
- `Medusa.Path.Admin.FulfillmentSet.ServiceZones` (struct)
- `Medusa.Path.Admin.FulfillmentSets` (struct)
- `Medusa.Path.Admin.Fulfillments` (struct)
- `Medusa.Path.Admin.GiftCard` (struct)
- `Medusa.Path.Admin.GiftCard.Orders` (struct)
- `Medusa.Path.Admin.GiftCards` (struct)
- `Medusa.Path.Admin.Index` (struct)
- `Medusa.Path.Admin.Index.Details` (struct)
- `Medusa.Path.Admin.Index.Sync` (struct)
- `Medusa.Path.Admin.InventoryItem` (struct)
- `Medusa.Path.Admin.InventoryItem.LocationLevel` (struct)
- `Medusa.Path.Admin.InventoryItem.LocationLevels` (struct)
- `Medusa.Path.Admin.InventoryItem.LocationLevels.Batch` (struct)
- `Medusa.Path.Admin.InventoryItems` (struct)
- `Medusa.Path.Admin.InventoryItems.Export` (struct)
- `Medusa.Path.Admin.InventoryItems.LocationLevels` (struct)
- `Medusa.Path.Admin.InventoryItems.LocationLevels.Batch` (struct)
- `Medusa.Path.Admin.Invite` (struct)
- `Medusa.Path.Admin.Invites` (struct)
- `Medusa.Path.Admin.Invites.Accept` (struct)
- `Medusa.Path.Admin.Layout` (struct)
- `Medusa.Path.Admin.Layout.Configuration` (struct)
- `Medusa.Path.Admin.Layouts` (struct)
- `Medusa.Path.Admin.Layouts.Configurations` (struct)
- `Medusa.Path.Admin.Locale` (struct)
- `Medusa.Path.Admin.Locales` (struct)
- `Medusa.Path.Admin.Modules` (struct)
- `Medusa.Path.Admin.Notification` (struct)
- `Medusa.Path.Admin.Notifications` (struct)
- `Medusa.Path.Admin.Order` (struct)
- `Medusa.Path.Admin.Order.Changes` (struct)
- `Medusa.Path.Admin.Order.Fulfillment` (struct)
- `Medusa.Path.Admin.Order.Fulfillments` (struct)
- `Medusa.Path.Admin.Order.LineItems` (struct)
- `Medusa.Path.Admin.Order.PaymentSessions` (struct)
- `Medusa.Path.Admin.Order.PaymentSessions.Authorize` (struct)
- `Medusa.Path.Admin.Order.Preview` (struct)
- `Medusa.Path.Admin.Order.ShippingOptions` (struct)
- `Medusa.Path.Admin.Order.Transfer` (struct)
- `Medusa.Path.Admin.Order.Transfer.Cancel` (struct)
- `Medusa.Path.Admin.Order.Transfer.Guest` (struct)
- `Medusa.Path.Admin.OrderChange` (struct)
- `Medusa.Path.Admin.OrderChanges` (struct)
- `Medusa.Path.Admin.OrderEdit` (struct)
- `Medusa.Path.Admin.OrderEdit.Item` (struct)
- `Medusa.Path.Admin.OrderEdit.Items` (struct)
- `Medusa.Path.Admin.OrderEdit.Items.Item` (struct)
- `Medusa.Path.Admin.OrderEdit.Items.ItemStep` (struct)
- `Medusa.Path.Admin.OrderEdit.ShippingMethod` (struct)
- `Medusa.Path.Admin.OrderEdit.ShippingMethodStep` (struct)
- `Medusa.Path.Admin.OrderEdits` (struct)
- `Medusa.Path.Admin.Orders` (struct)
- `Medusa.Path.Admin.Orders.Export` (struct)
- `Medusa.Path.Admin.Payment` (struct)
- `Medusa.Path.Admin.PaymentCollection` (struct)
- `Medusa.Path.Admin.PaymentCollections` (struct)
- `Medusa.Path.Admin.Payments` (struct)
- `Medusa.Path.Admin.Payments.PaymentProviders` (struct)
- `Medusa.Path.Admin.Plugins` (struct)
- `Medusa.Path.Admin.PriceList` (struct)
- `Medusa.Path.Admin.PriceList.Prices` (struct)
- `Medusa.Path.Admin.PriceList.Prices.Batch` (struct)
- `Medusa.Path.Admin.PriceLists` (struct)
- `Medusa.Path.Admin.PricePreference` (struct)
- `Medusa.Path.Admin.PricePreferences` (struct)
- `Medusa.Path.Admin.Product` (struct)
- `Medusa.Path.Admin.Product.Image` (struct)
- `Medusa.Path.Admin.Product.Image.Variants` (struct)
- `Medusa.Path.Admin.Product.Image.Variants.Batch` (struct)
- `Medusa.Path.Admin.Product.Images` (struct)
- `Medusa.Path.Admin.Product.Options` (struct)
- `Medusa.Path.Admin.Product.Options.Batch` (struct)
- `Medusa.Path.Admin.Product.Variant` (struct)
- `Medusa.Path.Admin.Product.Variant.Images` (struct)
- `Medusa.Path.Admin.Product.Variant.Images.Batch` (struct)
- `Medusa.Path.Admin.Product.Variant.InventoryItem` (struct)
- `Medusa.Path.Admin.Product.Variant.InventoryItems` (struct)
- `Medusa.Path.Admin.Product.Variants` (struct)
- `Medusa.Path.Admin.Product.Variants.Batch` (struct)
- `Medusa.Path.Admin.Product.Variants.InventoryItems` (struct)
- `Medusa.Path.Admin.Product.Variants.InventoryItems.Batch` (struct)
- `Medusa.Path.Admin.ProductCategories` (struct)
- `Medusa.Path.Admin.ProductCategory` (struct)
- `Medusa.Path.Admin.ProductOption` (struct)
- `Medusa.Path.Admin.ProductOption.Value` (struct)
- `Medusa.Path.Admin.ProductOption.Values` (struct)
- `Medusa.Path.Admin.ProductOptions` (struct)
- `Medusa.Path.Admin.ProductTag` (struct)
- `Medusa.Path.Admin.ProductTags` (struct)
- `Medusa.Path.Admin.ProductType` (struct)
- `Medusa.Path.Admin.ProductTypes` (struct)
- `Medusa.Path.Admin.ProductVariants` (struct)
- `Medusa.Path.Admin.Products` (struct)
- `Medusa.Path.Admin.Products.Batch` (struct)
- `Medusa.Path.Admin.Products.Export` (struct)
- `Medusa.Path.Admin.Products.Import` (struct)
- `Medusa.Path.Admin.Products.Import.Item` (struct)
- `Medusa.Path.Admin.Products.Imports` (struct)
- `Medusa.Path.Admin.Products.Imports.Item` (struct)
- `Medusa.Path.Admin.Promotion` (struct)
- `Medusa.Path.Admin.Promotion.BuyRules` (struct)
- `Medusa.Path.Admin.Promotion.BuyRules.Batch` (struct)
- `Medusa.Path.Admin.Promotion.Rules` (struct)
- `Medusa.Path.Admin.Promotion.Rules.Batch` (struct)
- `Medusa.Path.Admin.Promotion.TargetRules` (struct)
- `Medusa.Path.Admin.Promotion.TargetRules.Batch` (struct)
- `Medusa.Path.Admin.PromotionRules` (struct)
- `Medusa.Path.Admin.Promotions` (struct)
- `Medusa.Path.Admin.Promotions.RuleAttribute` (struct)
- `Medusa.Path.Admin.Promotions.RuleAttributeOption` (struct)
- `Medusa.Path.Admin.Promotions.RuleAttributeOptions` (struct)
- `Medusa.Path.Admin.Promotions.RuleValueOptions` (struct)
- `Medusa.Path.Admin.PropertyLabel` (struct)
- `Medusa.Path.Admin.PropertyLabels` (struct)
- `Medusa.Path.Admin.PropertyLabels.Batch` (struct)
- `Medusa.Path.Admin.RefundReason` (struct)
- `Medusa.Path.Admin.RefundReasons` (struct)
- `Medusa.Path.Admin.Region` (struct)
- `Medusa.Path.Admin.Regions` (struct)
- `Medusa.Path.Admin.Reservation` (struct)
- `Medusa.Path.Admin.Reservations` (struct)
- `Medusa.Path.Admin.Return` (struct)
- `Medusa.Path.Admin.Return.DismissItem` (struct)
- `Medusa.Path.Admin.Return.DismissItems` (struct)
- `Medusa.Path.Admin.Return.Receive` (struct)
- `Medusa.Path.Admin.Return.Receive.Confirm` (struct)
- `Medusa.Path.Admin.Return.ReceiveItem` (struct)
- `Medusa.Path.Admin.Return.ReceiveItems` (struct)
- `Medusa.Path.Admin.Return.Request` (struct)
- `Medusa.Path.Admin.Return.RequestItem` (struct)
- `Medusa.Path.Admin.Return.RequestItems` (struct)
- `Medusa.Path.Admin.Return.ShippingMethod` (struct)
- `Medusa.Path.Admin.Return.ShippingMethodStep` (struct)
- `Medusa.Path.Admin.ReturnReason` (struct)
- `Medusa.Path.Admin.ReturnReasons` (struct)
- `Medusa.Path.Admin.Returns` (struct)
- `Medusa.Path.Admin.SalesChannel` (struct)
- `Medusa.Path.Admin.SalesChannels` (struct)
- `Medusa.Path.Admin.Search` (struct)
- `Medusa.Path.Admin.SearchIndex` (struct)
- `Medusa.Path.Admin.SearchIndexes` (struct)
- `Medusa.Path.Admin.ShippingOption` (struct)
- `Medusa.Path.Admin.ShippingOption.Rules` (struct)
- `Medusa.Path.Admin.ShippingOption.Rules.Batch` (struct)
- `Medusa.Path.Admin.ShippingOptionType` (struct)
- `Medusa.Path.Admin.ShippingOptionTypes` (struct)
- `Medusa.Path.Admin.ShippingOptions` (struct)
- `Medusa.Path.Admin.ShippingProfile` (struct)
- `Medusa.Path.Admin.ShippingProfiles` (struct)
- `Medusa.Path.Admin.StockLocation` (struct)
- `Medusa.Path.Admin.StockLocations` (struct)
- `Medusa.Path.Admin.Store` (struct)
- `Medusa.Path.Admin.StoreCreditAccount` (struct)
- `Medusa.Path.Admin.StoreCreditAccount.Transactions` (struct)
- `Medusa.Path.Admin.StoreCreditAccounts` (struct)
- `Medusa.Path.Admin.Stores` (struct)
- `Medusa.Path.Admin.TaxProviders` (struct)
- `Medusa.Path.Admin.TaxRate` (struct)
- `Medusa.Path.Admin.TaxRate.Rule` (struct)
- `Medusa.Path.Admin.TaxRate.Rules` (struct)
- `Medusa.Path.Admin.TaxRates` (struct)
- `Medusa.Path.Admin.TaxRegion` (struct)
- `Medusa.Path.Admin.TaxRegions` (struct)
- `Medusa.Path.Admin.Translations` (struct)
- `Medusa.Path.Admin.Translations.Batch` (struct)
- `Medusa.Path.Admin.Translations.Entities` (struct)
- `Medusa.Path.Admin.Translations.Settings` (struct)
- `Medusa.Path.Admin.Translations.Settings.Batch` (struct)
- `Medusa.Path.Admin.Translations.Statistics` (struct)
- `Medusa.Path.Admin.Upload` (struct)
- `Medusa.Path.Admin.Uploads` (struct)
- `Medusa.Path.Admin.Uploads.PresignedUrls` (struct)
- `Medusa.Path.Admin.User` (struct)
- `Medusa.Path.Admin.User.AuthProviders` (struct)
- `Medusa.Path.Admin.User.Role` (struct)
- `Medusa.Path.Admin.User.Roles` (struct)
- `Medusa.Path.Admin.Users` (struct)
- `Medusa.Path.Admin.Users.Me` (struct)
- `Medusa.Path.Admin.View` (struct)
- `Medusa.Path.Admin.View.Columns` (struct)
- `Medusa.Path.Admin.View.Configuration` (struct)
- `Medusa.Path.Admin.View.Configurations` (struct)
- `Medusa.Path.Admin.View.Configurations.Active` (struct)
- `Medusa.Path.Admin.Views` (struct)
- `Medusa.Path.Admin.Views.Entities` (struct)
- `Medusa.Path.Admin.Workflow` (struct)
- `Medusa.Path.Admin.Workflow.Compensation` (struct)
- `Medusa.Path.Admin.Workflow.Compensation.Retry` (struct)
- `Medusa.Path.Admin.Workflow.Steps` (struct)
- `Medusa.Path.Admin.Workflow.Steps.Failure` (struct)
- `Medusa.Path.Admin.Workflow.Steps.Success` (struct)
- `Medusa.Path.Admin.Workflow.Subscribe` (struct)
- `Medusa.Path.Admin.WorkflowExecution` (struct)
- `Medusa.Path.Admin.WorkflowTransaction` (struct)
- `Medusa.Path.Admin.WorkflowTransaction.Subscribe` (struct)
- `Medusa.Path.Admin.WorkflowsExecutions` (struct)
- `Medusa.Path.Auth` (struct)
- `Medusa.Path.Auth.Customer` (struct)
- `Medusa.Path.Auth.Customer.Emailpass` (struct)
- `Medusa.Path.Auth.Customer.Emailpass.Verification` (struct)
- `Medusa.Path.Auth.Customer.Emailpass.Verification.Confirm` (struct)
- `Medusa.Path.Auth.Customer.Item` (struct)
- `Medusa.Path.Auth.Customer.Providers` (struct)
- `Medusa.Path.Auth.Mfa` (struct)
- `Medusa.Path.Auth.Mfa.Challenge` (struct)
- `Medusa.Path.Auth.Mfa.Challenges` (struct)
- `Medusa.Path.Auth.Mfa.Factor` (struct)
- `Medusa.Path.Auth.Mfa.Factors` (struct)
- `Medusa.Path.Auth.Mfa.RecoveryCodes` (struct)
- `Medusa.Path.Auth.Session` (struct)
- `Medusa.Path.Auth.Token` (struct)
- `Medusa.Path.Auth.Token.Refresh` (struct)
- `Medusa.Path.Auth.User` (struct)
- `Medusa.Path.Auth.User.Item` (struct)
- `Medusa.Path.Auth.User.Providers` (struct)
- `Medusa.Path.Auth.Verification` (struct)
- `Medusa.Path.Auth.Verification.Confirm` (struct)
- `Medusa.Path.Auth.Verification.Request` (struct)
- `Medusa.Path.AuthProvider` (struct)
- `Medusa.Path.Store` (struct)
- `Medusa.Path.Store.Cart` (struct)
- `Medusa.Path.Store.Cart.GiftCards` (struct)
- `Medusa.Path.Store.Cart.LineItem` (struct)
- `Medusa.Path.Store.Cart.LineItems` (struct)
- `Medusa.Path.Store.Cart.Promotions` (struct)
- `Medusa.Path.Store.Carts` (struct)
- `Medusa.Path.Store.Collection` (struct)
- `Medusa.Path.Store.Collections` (struct)
- `Medusa.Path.Store.Currencies` (struct)
- `Medusa.Path.Store.Currency` (struct)
- `Medusa.Path.Store.Customers` (struct)
- `Medusa.Path.Store.Customers.Me` (struct)
- `Medusa.Path.Store.Customers.Me.Address` (struct)
- `Medusa.Path.Store.Customers.Me.Addresses` (struct)
- `Medusa.Path.Store.GiftCard` (struct)
- `Medusa.Path.Store.GiftCards` (struct)
- `Medusa.Path.Store.Locales` (struct)
- `Medusa.Path.Store.Order` (struct)
- `Medusa.Path.Store.Order.Transfer` (struct)
- `Medusa.Path.Store.Order.Transfer.Accept` (struct)
- `Medusa.Path.Store.Order.Transfer.Cancel` (struct)
- `Medusa.Path.Store.Order.Transfer.Decline` (struct)
- `Medusa.Path.Store.Order.Transfer.Request` (struct)
- `Medusa.Path.Store.Orders` (struct)
- `Medusa.Path.Store.PaymentCollection` (struct)
- `Medusa.Path.Store.PaymentCollection.PaymentSession` (struct)
- `Medusa.Path.Store.PaymentCollection.PaymentSessions` (struct)
- `Medusa.Path.Store.PaymentCollections` (struct)
- `Medusa.Path.Store.PaymentProviders` (struct)
- `Medusa.Path.Store.Product` (struct)
- `Medusa.Path.Store.ProductCategories` (struct)
- `Medusa.Path.Store.ProductCategory` (struct)
- `Medusa.Path.Store.ProductOption` (struct)
- `Medusa.Path.Store.ProductOptions` (struct)
- `Medusa.Path.Store.ProductTag` (struct)
- `Medusa.Path.Store.ProductTags` (struct)
- `Medusa.Path.Store.ProductType` (struct)
- `Medusa.Path.Store.ProductTypes` (struct)
- `Medusa.Path.Store.ProductVariants` (struct)
- `Medusa.Path.Store.Products` (struct)
- `Medusa.Path.Store.Region` (struct)
- `Medusa.Path.Store.Regions` (struct)
- `Medusa.Path.Store.ReturnReason` (struct)
- `Medusa.Path.Store.ReturnReasons` (struct)
- `Medusa.Path.Store.Returns` (struct)
- `Medusa.Path.Store.Search` (struct)
- `Medusa.Path.Store.ShippingOption` (struct)
- `Medusa.Path.Store.ShippingOptions` (struct)
- `Medusa.Path.Store.StoreCreditAccount` (struct)
- `Medusa.Path.Store.StoreCreditAccounts` (struct)
- `Medusa.Path.Store.StoreCreditAccounts.Claim` (struct)
- `Medusa.Token` (struct)
- `MedusaContracts` (enum)
- `MedusaContracts.API` (struct)
- `MedusaContracts.API.Admin` (struct)
- `MedusaContracts.API.Admin.ApiKeys` (typealias)
- `MedusaContracts.API.Admin.AuditLogs` (typealias)
- `MedusaContracts.API.Admin.Campaigns` (typealias)
- `MedusaContracts.API.Admin.Claims` (typealias)
- `MedusaContracts.API.Admin.Collections` (typealias)
- `MedusaContracts.API.Admin.Currencies` (typealias)
- `MedusaContracts.API.Admin.CustomerGroups` (typealias)
- `MedusaContracts.API.Admin.Customers` (typealias)
- `MedusaContracts.API.Admin.DraftOrders` (typealias)
- `MedusaContracts.API.Admin.Events` (typealias)
- `MedusaContracts.API.Admin.Exchanges` (typealias)
- `MedusaContracts.API.Admin.FeatureFlags` (typealias)
- `MedusaContracts.API.Admin.FulfillmentProviders` (typealias)
- `MedusaContracts.API.Admin.FulfillmentSets` (typealias)
- `MedusaContracts.API.Admin.Fulfillments` (typealias)
- `MedusaContracts.API.Admin.GiftCards` (typealias)
- `MedusaContracts.API.Admin.Index` (typealias)
- `MedusaContracts.API.Admin.Interface` (protocol)
- `MedusaContracts.API.Admin.InventoryItems` (typealias)
- `MedusaContracts.API.Admin.Invites` (typealias)
- `MedusaContracts.API.Admin.Layouts` (typealias)
- `MedusaContracts.API.Admin.Locales` (typealias)
- `MedusaContracts.API.Admin.Modules` (typealias)
- `MedusaContracts.API.Admin.Notifications` (typealias)
- `MedusaContracts.API.Admin.OrderChanges` (typealias)
- `MedusaContracts.API.Admin.OrderEdits` (typealias)
- `MedusaContracts.API.Admin.Orders` (typealias)
- `MedusaContracts.API.Admin.PaymentCollections` (typealias)
- `MedusaContracts.API.Admin.Payments` (typealias)
- `MedusaContracts.API.Admin.Plugins` (typealias)
- `MedusaContracts.API.Admin.PriceLists` (typealias)
- `MedusaContracts.API.Admin.PricePreferences` (typealias)
- `MedusaContracts.API.Admin.ProductCategories` (typealias)
- `MedusaContracts.API.Admin.ProductOptions` (typealias)
- `MedusaContracts.API.Admin.ProductTags` (typealias)
- `MedusaContracts.API.Admin.ProductTypes` (typealias)
- `MedusaContracts.API.Admin.ProductVariants` (typealias)
- `MedusaContracts.API.Admin.Products` (typealias)
- `MedusaContracts.API.Admin.Promotions` (typealias)
- `MedusaContracts.API.Admin.PropertyLabels` (typealias)
- `MedusaContracts.API.Admin.RefundReasons` (typealias)
- `MedusaContracts.API.Admin.Regions` (typealias)
- `MedusaContracts.API.Admin.Reservations` (typealias)
- `MedusaContracts.API.Admin.ReturnReasons` (typealias)
- `MedusaContracts.API.Admin.Returns` (typealias)
- `MedusaContracts.API.Admin.SalesChannels` (typealias)
- `MedusaContracts.API.Admin.Search` (typealias)
- `MedusaContracts.API.Admin.SearchIndexes` (typealias)
- `MedusaContracts.API.Admin.ShippingOptionTypes` (typealias)
- `MedusaContracts.API.Admin.ShippingOptions` (typealias)
- `MedusaContracts.API.Admin.ShippingProfiles` (typealias)
- `MedusaContracts.API.Admin.StockLocations` (typealias)
- `MedusaContracts.API.Admin.StoreCreditAccounts` (typealias)
- `MedusaContracts.API.Admin.Stores` (typealias)
- `MedusaContracts.API.Admin.TaxProviders` (typealias)
- `MedusaContracts.API.Admin.TaxRates` (typealias)
- `MedusaContracts.API.Admin.TaxRegions` (typealias)
- `MedusaContracts.API.Admin.Translations` (typealias)
- `MedusaContracts.API.Admin.Uploads` (typealias)
- `MedusaContracts.API.Admin.Users` (typealias)
- `MedusaContracts.API.Admin.Views` (typealias)
- `MedusaContracts.API.Admin.WorkflowsExecutions` (typealias)
- `MedusaContracts.API.Auth` (struct)
- `MedusaContracts.API.Auth.Customer` (struct)
- `MedusaContracts.API.Auth.Customer.Emailpass` (struct)
- `MedusaContracts.API.Auth.Customer.Emailpass.Interface` (protocol)
- `MedusaContracts.API.Auth.Customer.Emailpass.Verification` (struct)
- `MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm` (struct)
- `MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Interface` (protocol)
- `MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Request` (enum)
- `MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Request.Create` (struct)
- `MedusaContracts.API.Auth.Customer.Emailpass.Verification.Interface` (protocol)
- `MedusaContracts.API.Auth.Customer.Interface` (protocol)
- `MedusaContracts.API.Auth.Customer.Providers` (struct)
- `MedusaContracts.API.Auth.Customer.Providers.Interface` (protocol)
- `MedusaContracts.API.Auth.Customer.Reply` (enum)
- `MedusaContracts.API.Auth.Customer.Reply.Authenticate` (enum)
- `MedusaContracts.API.Auth.Customer.Reply.Update` (struct)
- `MedusaContracts.API.Auth.Customer.Request` (enum)
- `MedusaContracts.API.Auth.Customer.Request.ResetPassword` (struct)
- `MedusaContracts.API.Auth.Interface` (protocol)
- `MedusaContracts.API.Auth.Mfa` (struct)
- `MedusaContracts.API.Auth.Mfa.Challenges` (struct)
- `MedusaContracts.API.Auth.Mfa.Challenges.Interface` (protocol)
- `MedusaContracts.API.Auth.Mfa.Challenges.Request` (enum)
- `MedusaContracts.API.Auth.Mfa.Challenges.Request.Verify` (struct)
- `MedusaContracts.API.Auth.Mfa.Factors` (struct)
- `MedusaContracts.API.Auth.Mfa.Factors.Interface` (protocol)
- `MedusaContracts.API.Auth.Mfa.Factors.Request` (enum)
- `MedusaContracts.API.Auth.Mfa.Factors.Request.Create` (struct)
- `MedusaContracts.API.Auth.Mfa.Factors.Request.Delete` (struct)
- `MedusaContracts.API.Auth.Mfa.Factors.Request.Verify` (struct)
- `MedusaContracts.API.Auth.Mfa.Interface` (protocol)
- `MedusaContracts.API.Auth.Mfa.RecoveryCodes` (struct)
- `MedusaContracts.API.Auth.Mfa.RecoveryCodes.Interface` (protocol)
- `MedusaContracts.API.Auth.Mfa.RecoveryCodes.Request` (enum)
- `MedusaContracts.API.Auth.Mfa.RecoveryCodes.Request.Create` (struct)
- `MedusaContracts.API.Auth.Session` (struct)
- `MedusaContracts.API.Auth.Session.Interface` (protocol)
- `MedusaContracts.API.Auth.Session.Reply` (enum)
- `MedusaContracts.API.Auth.Session.Reply.Create` (struct)
- `MedusaContracts.API.Auth.Session.Reply.Create.User` (struct)
- `MedusaContracts.API.Auth.Session.Reply.Delete` (struct)
- `MedusaContracts.API.Auth.Token` (struct)
- `MedusaContracts.API.Auth.Token.Interface` (protocol)
- `MedusaContracts.API.Auth.Token.Refresh` (struct)
- `MedusaContracts.API.Auth.Token.Refresh.Interface` (protocol)
- `MedusaContracts.API.Auth.User` (struct)
- `MedusaContracts.API.Auth.User.Interface` (protocol)
- `MedusaContracts.API.Auth.User.Providers` (struct)
- `MedusaContracts.API.Auth.User.Providers.Interface` (protocol)
- `MedusaContracts.API.Auth.User.Reply` (enum)
- `MedusaContracts.API.Auth.User.Reply.Authenticate` (enum)
- `MedusaContracts.API.Auth.User.Reply.Update` (struct)
- `MedusaContracts.API.Auth.User.Request` (enum)
- `MedusaContracts.API.Auth.User.Request.ResetPassword` (struct)
- `MedusaContracts.API.Auth.Verification` (struct)
- `MedusaContracts.API.Auth.Verification.Confirm` (struct)
- `MedusaContracts.API.Auth.Verification.Confirm.Interface` (protocol)
- `MedusaContracts.API.Auth.Verification.Confirm.Request` (enum)
- `MedusaContracts.API.Auth.Verification.Confirm.Request.Create` (struct)
- `MedusaContracts.API.Auth.Verification.Interface` (protocol)
- `MedusaContracts.API.Auth.Verification.Request` (struct)
- `MedusaContracts.API.Auth.Verification.Request.Interface` (protocol)
- `MedusaContracts.API.Auth.Verification.Request.Request` (enum)
- `MedusaContracts.API.Auth.Verification.Request.Request.Create` (struct)
- `MedusaContracts.API.Interface` (protocol)
- `MedusaContracts.API.Store` (struct)
- `MedusaContracts.API.Store.Carts` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Interface` (protocol)
- `MedusaContracts.API.Store.Carts.GiftCards.Request` (enum)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.Create` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.Delete` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteQuery` (struct)
- `MedusaContracts.API.Store.Carts.Interface` (protocol)
- `MedusaContracts.API.Store.Carts.LineItems` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Interface` (protocol)
- `MedusaContracts.API.Store.Carts.LineItems.Reply` (enum)
- `MedusaContracts.API.Store.Carts.LineItems.Reply.Delete` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request` (enum)
- `MedusaContracts.API.Store.Carts.LineItems.Request.Create` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.DeleteQuery` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.Update` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.LineItems.Request.UpdateQuery` (struct)
- `MedusaContracts.API.Store.Carts.Promotions` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Interface` (protocol)
- `MedusaContracts.API.Store.Carts.Promotions.Reply` (enum)
- `MedusaContracts.API.Store.Carts.Promotions.Reply.Delete` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request` (enum)
- `MedusaContracts.API.Store.Carts.Promotions.Request.Create` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request.Delete` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Promotions.Request.DeleteQuery` (struct)
- `MedusaContracts.API.Store.Carts.Reply` (enum)
- `MedusaContracts.API.Store.Carts.Reply.Complete` (enum)
- `MedusaContracts.API.Store.Carts.Reply.Complete.Cart` (struct)
- `MedusaContracts.API.Store.Carts.Reply.Complete.Cart.Error` (struct)
- `MedusaContracts.API.Store.Carts.Reply.Complete.Order` (struct)
- `MedusaContracts.API.Store.Carts.Reply.Update` (struct)
- `MedusaContracts.API.Store.Carts.Request` (enum)
- `MedusaContracts.API.Store.Carts.Request.CompleteHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.CompleteHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.CompleteQuery` (struct)
- `MedusaContracts.API.Store.Carts.Request.Create` (struct)
- `MedusaContracts.API.Store.Carts.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Carts.Request.Customer` (struct)
- `MedusaContracts.API.Store.Carts.Request.CustomerHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.CustomerHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.CustomerQuery` (struct)
- `MedusaContracts.API.Store.Carts.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody` (enum)
- `MedusaContracts.API.Store.Carts.Request.ShippingMethodsBody.StoreAddCartShippingMethodsBase` (struct)
- `MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.ShippingMethodsHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.ShippingMethodsQuery` (struct)
- `MedusaContracts.API.Store.Carts.Request.StoreCredits` (struct)
- `MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.StoreCreditsHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.StoreCreditsQuery` (struct)
- `MedusaContracts.API.Store.Carts.Request.TaxesHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.TaxesHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.TaxesQuery` (struct)
- `MedusaContracts.API.Store.Carts.Request.Update` (struct)
- `MedusaContracts.API.Store.Carts.Request.Update.BillingAddress` (enum)
- `MedusaContracts.API.Store.Carts.Request.Update.ShippingAddress` (enum)
- `MedusaContracts.API.Store.Carts.Request.UpdateHeaders` (struct)
- `MedusaContracts.API.Store.Carts.Request.UpdateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Carts.Request.UpdateQuery` (struct)
- `MedusaContracts.API.Store.Collections` (struct)
- `MedusaContracts.API.Store.Collections.Interface` (protocol)
- `MedusaContracts.API.Store.Collections.Reply` (enum)
- `MedusaContracts.API.Store.Collections.Reply.List` (struct)
- `MedusaContracts.API.Store.Collections.Request` (enum)
- `MedusaContracts.API.Store.Collections.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Collections.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Collections.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.Handle` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.Title` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.Collections.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.Currencies` (struct)
- `MedusaContracts.API.Store.Currencies.Interface` (protocol)
- `MedusaContracts.API.Store.Currencies.Request` (enum)
- `MedusaContracts.API.Store.Currencies.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Currencies.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Currencies.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Currencies.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.Currencies.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.Currencies.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.Currencies.Request.ListQuery.Code` (enum)
- `MedusaContracts.API.Store.Customers` (struct)
- `MedusaContracts.API.Store.Customers.Interface` (protocol)
- `MedusaContracts.API.Store.Customers.Me` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Interface` (protocol)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Reply` (enum)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Reply.Delete` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request` (enum)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.Create` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.DeleteQuery` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.City` (enum)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.CountryCode` (enum)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.ListQuery.PostalCode` (enum)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.Update` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Me.Addresses.Request.UpdateQuery` (struct)
- `MedusaContracts.API.Store.Customers.Me.Interface` (protocol)
- `MedusaContracts.API.Store.Customers.Me.Request` (enum)
- `MedusaContracts.API.Store.Customers.Me.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Me.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Me.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Customers.Me.Request.Update` (struct)
- `MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Me.Request.UpdateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Me.Request.UpdateQuery` (struct)
- `MedusaContracts.API.Store.Customers.Request` (enum)
- `MedusaContracts.API.Store.Customers.Request.Create` (struct)
- `MedusaContracts.API.Store.Customers.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Customers.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Customers.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.GiftCards` (struct)
- `MedusaContracts.API.Store.GiftCards.Interface` (protocol)
- `MedusaContracts.API.Store.GiftCards.Request` (enum)
- `MedusaContracts.API.Store.GiftCards.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.GiftCards.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.GiftCards.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Interface` (protocol)
- `MedusaContracts.API.Store.Locales` (struct)
- `MedusaContracts.API.Store.Locales.Interface` (protocol)
- `MedusaContracts.API.Store.Locales.Request` (enum)
- `MedusaContracts.API.Store.Locales.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Locales.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Locales.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Orders` (struct)
- `MedusaContracts.API.Store.Orders.Interface` (protocol)
- `MedusaContracts.API.Store.Orders.Reply` (enum)
- `MedusaContracts.API.Store.Orders.Reply.List` (struct)
- `MedusaContracts.API.Store.Orders.Request` (enum)
- `MedusaContracts.API.Store.Orders.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Orders.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Orders.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Orders.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.Orders.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.Orders.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.Orders.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.Orders.Request.ListQuery.Status` (enum)
- `MedusaContracts.API.Store.Orders.Request.ListQuery.Status.Choice` (enum)
- `MedusaContracts.API.Store.Orders.Request.ListQuery.Status.List` (enum)
- `MedusaContracts.API.Store.Orders.Transfer` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Accept` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Accept.Interface` (protocol)
- `MedusaContracts.API.Store.Orders.Transfer.Accept.Request` (enum)
- `MedusaContracts.API.Store.Orders.Transfer.Accept.Request.Create` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Accept.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Accept.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Accept.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Cancel` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Cancel.Interface` (protocol)
- `MedusaContracts.API.Store.Orders.Transfer.Cancel.Request` (enum)
- `MedusaContracts.API.Store.Orders.Transfer.Cancel.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Cancel.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Cancel.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Decline` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Decline.Interface` (protocol)
- `MedusaContracts.API.Store.Orders.Transfer.Decline.Request` (enum)
- `MedusaContracts.API.Store.Orders.Transfer.Decline.Request.Create` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Interface` (protocol)
- `MedusaContracts.API.Store.Orders.Transfer.Request` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Request.Interface` (protocol)
- `MedusaContracts.API.Store.Orders.Transfer.Request.Request` (enum)
- `MedusaContracts.API.Store.Orders.Transfer.Request.Request.Create` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.PaymentCollections` (struct)
- `MedusaContracts.API.Store.PaymentCollections.Interface` (protocol)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Interface` (protocol)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request` (enum)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Create` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Update` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders.Values` (struct)
- `MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateQuery` (struct)
- `MedusaContracts.API.Store.PaymentCollections.Request` (enum)
- `MedusaContracts.API.Store.PaymentCollections.Request.Create` (struct)
- `MedusaContracts.API.Store.PaymentCollections.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.PaymentCollections.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.PaymentCollections.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.PaymentProviders` (struct)
- `MedusaContracts.API.Store.PaymentProviders.Interface` (protocol)
- `MedusaContracts.API.Store.PaymentProviders.Reply` (enum)
- `MedusaContracts.API.Store.PaymentProviders.Reply.List` (struct)
- `MedusaContracts.API.Store.PaymentProviders.Request` (enum)
- `MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.PaymentProviders.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.ProductCategories` (struct)
- `MedusaContracts.API.Store.ProductCategories.Interface` (protocol)
- `MedusaContracts.API.Store.ProductCategories.Request` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Description` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Handle` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Name` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.ParentCategoryId` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.ProductCategories.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.ProductOptions` (struct)
- `MedusaContracts.API.Store.ProductOptions.Interface` (protocol)
- `MedusaContracts.API.Store.ProductOptions.Reply` (enum)
- `MedusaContracts.API.Store.ProductOptions.Reply.List` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.Title` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductOptions.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductTags` (struct)
- `MedusaContracts.API.Store.ProductTags.Interface` (protocol)
- `MedusaContracts.API.Store.ProductTags.Request` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.ProductTags.Request.ListQuery.Value` (enum)
- `MedusaContracts.API.Store.ProductTypes` (struct)
- `MedusaContracts.API.Store.ProductTypes.Interface` (protocol)
- `MedusaContracts.API.Store.ProductTypes.Request` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.ProductTypes.Request.ListQuery.Value` (enum)
- `MedusaContracts.API.Store.ProductVariants` (struct)
- `MedusaContracts.API.Store.ProductVariants.Interface` (protocol)
- `MedusaContracts.API.Store.ProductVariants.Reply` (enum)
- `MedusaContracts.API.Store.ProductVariants.Reply.List` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.Options` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.ProductId` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.Sku` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.ProductVariants.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.Products` (struct)
- `MedusaContracts.API.Store.Products.Interface` (protocol)
- `MedusaContracts.API.Store.Products.Request` (enum)
- `MedusaContracts.API.Store.Products.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Products.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Products.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Products.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.Products.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CategoryId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CollectionId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Handle` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.OptionId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.OptionValueId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.SalesChannelId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.TagId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Title` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.TypeId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.Barcode` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.CreatedAt` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.DeletedAt` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.DeletedAt.Eq` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.DeletedAt.Not` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.Ean` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.Id` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.Options` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.ProductId` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.Sku` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.Upc` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.UpdatedAt` (struct)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.Products.Request.ListQuery.Variants.UpdatedAt.Not` (enum)
- `MedusaContracts.API.Store.Regions` (struct)
- `MedusaContracts.API.Store.Regions.Interface` (protocol)
- `MedusaContracts.API.Store.Regions.Reply` (enum)
- `MedusaContracts.API.Store.Regions.Reply.Get` (struct)
- `MedusaContracts.API.Store.Regions.Reply.List` (struct)
- `MedusaContracts.API.Store.Regions.Request` (enum)
- `MedusaContracts.API.Store.Regions.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.Regions.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.Regions.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.Regions.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.Regions.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.Regions.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.Regions.Request.ListQuery.CurrencyCode` (enum)
- `MedusaContracts.API.Store.Regions.Request.ListQuery.Id` (enum)
- `MedusaContracts.API.Store.Regions.Request.ListQuery.Id.IdValue` (struct)
- `MedusaContracts.API.Store.Regions.Request.ListQuery.Id.IdValue.Eq` (enum)
- `MedusaContracts.API.Store.Regions.Request.ListQuery.Id.IdValue.Not` (enum)
- `MedusaContracts.API.Store.Regions.Request.ListQuery.Name` (enum)
- `MedusaContracts.API.Store.ReturnReasons` (struct)
- `MedusaContracts.API.Store.ReturnReasons.Interface` (protocol)
- `MedusaContracts.API.Store.ReturnReasons.Reply` (enum)
- `MedusaContracts.API.Store.ReturnReasons.Reply.List` (struct)
- `MedusaContracts.API.Store.ReturnReasons.Request` (enum)
- `MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.ReturnReasons.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.ReturnReasons.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.ReturnReasons.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.ReturnReasons.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.Returns` (struct)
- `MedusaContracts.API.Store.Returns.Interface` (protocol)
- `MedusaContracts.API.Store.Returns.Request` (enum)
- `MedusaContracts.API.Store.Returns.Request.Create` (struct)
- `MedusaContracts.API.Store.Returns.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Returns.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Returns.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.Search` (struct)
- `MedusaContracts.API.Store.Search.Interface` (protocol)
- `MedusaContracts.API.Store.Search.Reply` (enum)
- `MedusaContracts.API.Store.Search.Reply.Create` (struct)
- `MedusaContracts.API.Store.Search.Reply.Create.Results` (struct)
- `MedusaContracts.API.Store.Search.Reply.Create.Results.Hits` (struct)
- `MedusaContracts.API.Store.Search.Request` (enum)
- `MedusaContracts.API.Store.Search.Request.CreateBody` (enum)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Entity` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue.Not` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Entity.Filters.Not.NotValue.Not.NotValue` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Queries` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not.NotValue` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateBody.Queries.QueriesValue.Filters.Not.NotValue.Not` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.Search.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.ShippingOptions` (struct)
- `MedusaContracts.API.Store.ShippingOptions.Interface` (protocol)
- `MedusaContracts.API.Store.ShippingOptions.Request` (enum)
- `MedusaContracts.API.Store.ShippingOptions.Request.Calculate` (struct)
- `MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders` (struct)
- `MedusaContracts.API.Store.ShippingOptions.Request.CalculateHeaders.Values` (struct)
- `MedusaContracts.API.Store.ShippingOptions.Request.CalculateQuery` (struct)
- `MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.ShippingOptions.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.ShippingOptions.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Claim` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Claim.Interface` (protocol)
- `MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request` (enum)
- `MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.Create` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateHeaders.Values` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Claim.Request.CreateQuery` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Interface` (protocol)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request` (enum)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.GetHeaders` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.GetHeaders.Values` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.GetQuery` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListHeaders` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListHeaders.Values` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts.API.Store.StoreCreditAccounts.Request.ListQuery.UpdatedAt.Not` (enum)

### Medusa_Contracts_1

- `MedusaContracts1` (enum)
- `MedusaContracts1.Admin` (enum)
- `MedusaContracts1.Admin.ApiKeys` (struct)
- `MedusaContracts1.Admin.ApiKeys.Interface` (protocol)
- `MedusaContracts1.Admin.ApiKeys.Reply` (enum)
- `MedusaContracts1.Admin.ApiKeys.Reply.Delete` (struct)
- `MedusaContracts1.Admin.ApiKeys.Reply.List` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.Create` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.Create.TypeValue` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.Id` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.RevokedAt` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.RevokedAt.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.RevokedAt.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.RevokedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.RevokedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.RevokedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.Title` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.Token` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.TypeValue` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.ApiKeys.Request.Revoke` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.RevokeQuery` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.SalesChannels` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.SalesChannelsQuery` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.Update` (struct)
- `MedusaContracts1.Admin.ApiKeys.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.AuditLogs` (struct)
- `MedusaContracts1.Admin.AuditLogs.Interface` (protocol)
- `MedusaContracts1.Admin.AuditLogs.Reply` (enum)
- `MedusaContracts1.Admin.AuditLogs.Reply.List` (struct)
- `MedusaContracts1.Admin.AuditLogs.Request` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Action` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorId` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ActorType` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Id` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.Choice` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.Outcome.List` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceId` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.ResourceType` (enum)
- `MedusaContracts1.Admin.AuditLogs.Request.ListQuery.StartedAt` (struct)
- `MedusaContracts1.Admin.Campaigns` (struct)
- `MedusaContracts1.Admin.Campaigns.Interface` (protocol)
- `MedusaContracts1.Admin.Campaigns.Reply` (enum)
- `MedusaContracts1.Admin.Campaigns.Reply.Delete` (struct)
- `MedusaContracts1.Admin.Campaigns.Reply.List` (struct)
- `MedusaContracts1.Admin.Campaigns.Request` (enum)
- `MedusaContracts1.Admin.Campaigns.Request.Create` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.Create.Budget` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.Create.Budget.TypeValue` (enum)
- `MedusaContracts1.Admin.Campaigns.Request.Create.Promotions` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.ListQuery.Budget` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.Promotions` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.PromotionsQuery` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.Update` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.Update.Budget` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.Update.Promotions` (struct)
- `MedusaContracts1.Admin.Campaigns.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Claims` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.Create` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.Create.Items` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.Create.Items.Reason` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.DeleteQuery` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.Update` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Inbound` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Inbound.Items` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.Items.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Inbound.Items.Request` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create.Items` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.Items.Request.DeleteQuery` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.Items.Request.Update` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.Create` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.DeleteQuery` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.Update` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Outbound` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Outbound.Items` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.Create` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.Create.Items` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.DeleteQuery` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.Update` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.Create` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.DeleteQuery` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.Update` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Request` (struct)
- `MedusaContracts1.Admin.Claims.Request.Interface` (protocol)
- `MedusaContracts1.Admin.Claims.Request.Request` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.Request.Request.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.Cancel` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.Create` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.Create.TypeValue` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.GetQuery` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.Id` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.OrderId` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.Status` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Claims.RequestValues.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Collections` (struct)
- `MedusaContracts1.Admin.Collections.Interface` (protocol)
- `MedusaContracts1.Admin.Collections.Request` (enum)
- `MedusaContracts1.Admin.Collections.Request.Create` (struct)
- `MedusaContracts1.Admin.Collections.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Collections.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.Handle` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.Id` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.Title` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Collections.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Collections.Request.Products` (struct)
- `MedusaContracts1.Admin.Collections.Request.ProductsQuery` (struct)
- `MedusaContracts1.Admin.Collections.Request.Update` (struct)
- `MedusaContracts1.Admin.Collections.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Currencies` (struct)
- `MedusaContracts1.Admin.Currencies.Interface` (protocol)
- `MedusaContracts1.Admin.Currencies.Request` (enum)
- `MedusaContracts1.Admin.Currencies.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.Currencies.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.Currencies.Request.ListQuery.Code` (enum)
- `MedusaContracts1.Admin.CustomerGroups` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Interface` (protocol)
- `MedusaContracts1.Admin.CustomerGroups.Reply` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Reply.Delete` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Reply.List` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.Create` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.Customers` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.CustomersQuery` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.CreatedBy` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.Customers` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.Id` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.Name` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.CustomerGroups.Request.Update` (struct)
- `MedusaContracts1.Admin.CustomerGroups.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Customers` (struct)
- `MedusaContracts1.Admin.Customers.Addresses` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Interface` (protocol)
- `MedusaContracts1.Admin.Customers.Addresses.Reply` (enum)
- `MedusaContracts1.Admin.Customers.Addresses.Reply.Delete` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Reply.List` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Request` (enum)
- `MedusaContracts1.Admin.Customers.Addresses.Request.Create` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Request.DeleteQuery` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.City` (enum)
- `MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Company` (enum)
- `MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.CountryCode` (enum)
- `MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.PostalCode` (enum)
- `MedusaContracts1.Admin.Customers.Addresses.Request.ListQuery.Province` (enum)
- `MedusaContracts1.Admin.Customers.Addresses.Request.Update` (struct)
- `MedusaContracts1.Admin.Customers.Addresses.Request.UpdateQuery` (struct)
- `MedusaContracts1.Admin.Customers.Export` (struct)
- `MedusaContracts1.Admin.Customers.Export.Interface` (protocol)
- `MedusaContracts1.Admin.Customers.Export.Request` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.Create` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.Create.BatchSize` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.Create.Format` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CompanyName.CompanyNameValue.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.CreatedBy.CreatedByValue.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Email.EmailValue.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.FirstName.FirstNameValue.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Groups` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.Id.IdValue.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.LastName.LastNameValue.Not` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Export.Request.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Customers.Interface` (protocol)
- `MedusaContracts1.Admin.Customers.Reply` (enum)
- `MedusaContracts1.Admin.Customers.Reply.Delete` (struct)
- `MedusaContracts1.Admin.Customers.Reply.List` (struct)
- `MedusaContracts1.Admin.Customers.Request` (enum)
- `MedusaContracts1.Admin.Customers.Request.Create` (struct)
- `MedusaContracts1.Admin.Customers.Request.CreateQuery` (struct)
- `MedusaContracts1.Admin.Customers.Request.CustomerGroups` (struct)
- `MedusaContracts1.Admin.Customers.Request.CustomerGroupsQuery` (struct)
- `MedusaContracts1.Admin.Customers.Request.GetQuery` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Eq.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Gt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Gte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.In` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Lt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Lte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Ne` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Nin` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not.AnyList.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not.AnyList.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not.AnyList.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CompanyName.Object.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Eq.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Gt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Gte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.In` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Lt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Lte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Ne` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Nin` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not.AnyList.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not.AnyList.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not.AnyList.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.CreatedBy.Object.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Eq.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Gt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Gte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.In` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Lt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Lte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Ne` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Nin` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not.AnyList.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not.AnyList.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not.AnyList.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Email.Object.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Eq.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Gt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Gte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.In` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Lt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Lte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Ne` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Nin` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not.AnyList.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not.AnyList.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not.AnyList.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.FirstName.Object.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Groups` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Eq.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Gt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Gte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.In` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Lt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Lte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Ne` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Nin` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not.AnyList.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not.AnyList.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not.AnyList.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.Id.Object.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Eq.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Gt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Gte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.In` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Lt` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Lte` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Ne` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Nin` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not.AnyList` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not.AnyList.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not.AnyList.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not.AnyList.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.LastName.Object.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts1.Admin.Customers.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts1.Admin.Customers.Request.Update` (struct)
- `MedusaContracts1.Admin.Customers.Request.UpdateQuery` (struct)

### Medusa_Contracts_2

- `MedusaContracts2` (enum)
- `MedusaContracts2.Admin` (enum)
- `MedusaContracts2.Admin.DraftOrders` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Confirm` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Confirm.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Item` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Request` (enum)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Request.Update` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Request` (enum)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Create.Items` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Items.Request.Update` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Promotions` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request` (enum)
- `MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Create` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Request.Delete` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Request` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.Request.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Request` (enum)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Request.Update` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request` (enum)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Create` (struct)
- `MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Request.Update` (struct)
- `MedusaContracts2.Admin.DraftOrders.Interface` (protocol)
- `MedusaContracts2.Admin.DraftOrders.Request` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ConvertToOrder` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.Create` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.BillingAddress` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.Items` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.Items.UnitPrice.Object` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingAddress` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.Create.ShippingMethods.Amount.Object` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.GetQuery` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CustomerId` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.RegionId` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts2.Admin.DraftOrders.Request.Update` (struct)
- `MedusaContracts2.Admin.DraftOrders.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.Events` (struct)
- `MedusaContracts2.Admin.Events.Delivered` (struct)
- `MedusaContracts2.Admin.Events.Delivered.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Delivered.Payload` (struct)
- `MedusaContracts2.Admin.Events.Delivered.Payload.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Delivered.Reply` (enum)
- `MedusaContracts2.Admin.Events.Delivered.Reply.List` (struct)
- `MedusaContracts2.Admin.Events.Delivered.Request` (enum)
- `MedusaContracts2.Admin.Events.Delivered.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.Name` (enum)
- `MedusaContracts2.Admin.Events.Delivered.Request.ListQuery.SubscriberId` (enum)
- `MedusaContracts2.Admin.Events.Failed` (struct)
- `MedusaContracts2.Admin.Events.Failed.Discard` (struct)
- `MedusaContracts2.Admin.Events.Failed.Discard.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Failed.Discard.Request` (enum)
- `MedusaContracts2.Admin.Events.Failed.Discard.Request.Create` (struct)
- `MedusaContracts2.Admin.Events.Failed.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Failed.Payload` (struct)
- `MedusaContracts2.Admin.Events.Failed.Payload.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Failed.Reply` (enum)
- `MedusaContracts2.Admin.Events.Failed.Reply.List` (struct)
- `MedusaContracts2.Admin.Events.Failed.Request` (enum)
- `MedusaContracts2.Admin.Events.Failed.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.Events.Failed.Request.ListQuery.FailedAt` (struct)
- `MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.Events.Failed.Request.ListQuery.Name` (enum)
- `MedusaContracts2.Admin.Events.Failed.Request.ListQuery.SubscriberId` (enum)
- `MedusaContracts2.Admin.Events.Failed.Retry` (struct)
- `MedusaContracts2.Admin.Events.Failed.Retry.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Failed.Retry.Preview` (struct)
- `MedusaContracts2.Admin.Events.Failed.Retry.Preview.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request` (enum)
- `MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody` (enum)
- `MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.All` (struct)
- `MedusaContracts2.Admin.Events.Failed.Retry.Preview.Request.CreateBody.Filters` (struct)
- `MedusaContracts2.Admin.Events.Failed.Retry.Request` (enum)
- `MedusaContracts2.Admin.Events.Failed.Retry.Request.CreateBody` (enum)
- `MedusaContracts2.Admin.Events.Failed.Retry.Request.CreateBody.All` (struct)
- `MedusaContracts2.Admin.Events.Failed.Retry.Request.CreateBody.Filters` (struct)
- `MedusaContracts2.Admin.Events.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Queue` (struct)
- `MedusaContracts2.Admin.Events.Queue.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Queue.Reply` (enum)
- `MedusaContracts2.Admin.Events.Queue.Reply.List` (struct)
- `MedusaContracts2.Admin.Events.Queue.Request` (enum)
- `MedusaContracts2.Admin.Events.Queue.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.Events.Queue.Request.ListQuery.Name` (enum)
- `MedusaContracts2.Admin.Events.Queue.Request.ListQuery.OrderingKey` (enum)
- `MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State` (enum)
- `MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.Choice` (enum)
- `MedusaContracts2.Admin.Events.Queue.Request.ListQuery.State.List` (enum)
- `MedusaContracts2.Admin.Events.Subscribers` (struct)
- `MedusaContracts2.Admin.Events.Subscribers.Interface` (protocol)
- `MedusaContracts2.Admin.Events.Summary` (struct)
- `MedusaContracts2.Admin.Events.Summary.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items.Request` (enum)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.Create` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.Create.Items` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.DeleteQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.Items.Request.Update` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request` (enum)
- `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.Create` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.DeleteQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.Update` (struct)
- `MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Outbound` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Request` (enum)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Create.Items` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.DeleteQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.Update` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.Items.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request` (enum)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Create` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.DeleteQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.Update` (struct)
- `MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.Reply` (enum)
- `MedusaContracts2.Admin.Exchanges.Reply.List` (struct)
- `MedusaContracts2.Admin.Exchanges.Request` (struct)
- `MedusaContracts2.Admin.Exchanges.Request.Interface` (protocol)
- `MedusaContracts2.Admin.Exchanges.Request.Request` (enum)
- `MedusaContracts2.Admin.Exchanges.Request.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.Cancel` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.Create` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.CreateQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.GetQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.CreatedAt` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.DeletedAt` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.OrderId` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.Status` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.UpdatedAt` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.Exchanges.RequestValues.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts2.Admin.FeatureFlags` (struct)
- `MedusaContracts2.Admin.FeatureFlags.Interface` (protocol)
- `MedusaContracts2.Admin.FeatureFlags.Reply` (enum)
- `MedusaContracts2.Admin.FeatureFlags.Reply.Get` (struct)
- `MedusaContracts2.Admin.FulfillmentProviders` (struct)
- `MedusaContracts2.Admin.FulfillmentProviders.Interface` (protocol)
- `MedusaContracts2.Admin.FulfillmentProviders.Options` (struct)
- `MedusaContracts2.Admin.FulfillmentProviders.Options.Interface` (protocol)
- `MedusaContracts2.Admin.FulfillmentProviders.Request` (enum)
- `MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.FulfillmentProviders.Request.ListQuery.StockLocationId` (enum)
- `MedusaContracts2.Admin.FulfillmentSets` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.Interface` (protocol)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Interface` (protocol)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request` (enum)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones` (enum)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object2` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.Object3` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Create.GeoZones.PostalExpression` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.GetQuery` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones` (enum)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object2` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.Object3` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.Update.GeoZones.PostalExpression` (struct)
- `MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.Fulfillments` (struct)
- `MedusaContracts2.Admin.Fulfillments.Interface` (protocol)
- `MedusaContracts2.Admin.Fulfillments.Request` (enum)
- `MedusaContracts2.Admin.Fulfillments.Request.CancelQuery` (struct)
- `MedusaContracts2.Admin.Fulfillments.Request.Create` (struct)
- `MedusaContracts2.Admin.Fulfillments.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.Fulfillments.Request.Shipment` (struct)
- `MedusaContracts2.Admin.Fulfillments.Request.ShipmentQuery` (struct)
- `MedusaContracts2.Admin.GiftCards` (struct)
- `MedusaContracts2.Admin.GiftCards.Interface` (protocol)
- `MedusaContracts2.Admin.GiftCards.Orders` (struct)
- `MedusaContracts2.Admin.GiftCards.Orders.Interface` (protocol)
- `MedusaContracts2.Admin.GiftCards.Request` (enum)
- `MedusaContracts2.Admin.GiftCards.Request.Create` (struct)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.CustomerId` (enum)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts2.Admin.GiftCards.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts2.Admin.GiftCards.Request.Update` (struct)
- `MedusaContracts2.Admin.GiftCards.Request.Update.Status` (enum)
- `MedusaContracts2.Admin.Index` (struct)
- `MedusaContracts2.Admin.Index.Details` (struct)
- `MedusaContracts2.Admin.Index.Details.Interface` (protocol)
- `MedusaContracts2.Admin.Index.Interface` (protocol)
- `MedusaContracts2.Admin.Index.Sync` (struct)
- `MedusaContracts2.Admin.Index.Sync.Interface` (protocol)
- `MedusaContracts2.Admin.Index.Sync.Request` (enum)
- `MedusaContracts2.Admin.Index.Sync.Request.Create` (struct)
- `MedusaContracts2.Admin.Index.Sync.Request.Create.Strategy` (enum)
- `MedusaContracts2.Admin.InventoryItems` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export.Interface` (protocol)
- `MedusaContracts2.Admin.InventoryItems.Export.Request` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Height.HeightValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.HsCode` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Id` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Length.LengthValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.LocationLevels.LocationId` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Material` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.MidCode` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.OriginCountry` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Sku` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Weight.WeightValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Export.Request.CreateQuery.Width.WidthValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Interface` (protocol)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Interface` (protocol)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request` (enum)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateId` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.Request.CreateRequest` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Interface` (protocol)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply` (enum)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply.Delete` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Reply.List` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request` (enum)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Create` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.DeleteQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.ListQuery.LocationId` (enum)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.Update` (struct)
- `MedusaContracts2.Admin.InventoryItems.LocationLevels.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.Reply` (enum)
- `MedusaContracts2.Admin.InventoryItems.Reply.Delete` (struct)
- `MedusaContracts2.Admin.InventoryItems.Reply.List` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.Create` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.GetQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Height.HeightValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.HsCode` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Length.LengthValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.LocationLevels.LocationId` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Material` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.MidCode` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.OriginCountry` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Sku` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Weight.WeightValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Eq` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.ListQuery.Width.WidthValue.Not` (enum)
- `MedusaContracts2.Admin.InventoryItems.Request.Update` (struct)
- `MedusaContracts2.Admin.InventoryItems.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.Invites` (struct)
- `MedusaContracts2.Admin.Invites.Accept` (struct)
- `MedusaContracts2.Admin.Invites.Accept.Interface` (protocol)
- `MedusaContracts2.Admin.Invites.Accept.Reply` (enum)
- `MedusaContracts2.Admin.Invites.Accept.Reply.Create` (enum)
- `MedusaContracts2.Admin.Invites.Accept.Reply.Create.Message` (struct)
- `MedusaContracts2.Admin.Invites.Accept.Reply.Create.User` (struct)
- `MedusaContracts2.Admin.Invites.Accept.Request` (enum)
- `MedusaContracts2.Admin.Invites.Accept.Request.Create` (struct)
- `MedusaContracts2.Admin.Invites.Accept.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.Invites.Interface` (protocol)
- `MedusaContracts2.Admin.Invites.Reply` (enum)
- `MedusaContracts2.Admin.Invites.Reply.Delete` (struct)
- `MedusaContracts2.Admin.Invites.Reply.List` (struct)
- `MedusaContracts2.Admin.Invites.Request` (enum)
- `MedusaContracts2.Admin.Invites.Request.Create` (struct)
- `MedusaContracts2.Admin.Invites.Request.Create.Roles` (struct)
- `MedusaContracts2.Admin.Invites.Request.Create.Roles.Scopes` (struct)
- `MedusaContracts2.Admin.Invites.Request.CreateQuery` (struct)
- `MedusaContracts2.Admin.Invites.Request.GetQuery` (struct)
- `MedusaContracts2.Admin.Invites.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.Email` (enum)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts2.Admin.Invites.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts2.Admin.Invites.Request.ResendQuery` (struct)
- `MedusaContracts2.Admin.Layouts` (struct)
- `MedusaContracts2.Admin.Layouts.Configuration` (struct)
- `MedusaContracts2.Admin.Layouts.Configuration.Interface` (protocol)
- `MedusaContracts2.Admin.Layouts.Configuration.Reply` (enum)
- `MedusaContracts2.Admin.Layouts.Configuration.Reply.Delete` (struct)
- `MedusaContracts2.Admin.Layouts.Configuration.Request` (enum)
- `MedusaContracts2.Admin.Layouts.Configuration.Request.Update` (struct)
- `MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration` (struct)
- `MedusaContracts2.Admin.Layouts.Configuration.Request.Update.Configuration.Widgets` (struct)
- `MedusaContracts2.Admin.Layouts.Configurations` (struct)
- `MedusaContracts2.Admin.Layouts.Configurations.Interface` (protocol)
- `MedusaContracts2.Admin.Layouts.Configurations.Reply` (enum)
- `MedusaContracts2.Admin.Layouts.Configurations.Reply.List` (struct)
- `MedusaContracts2.Admin.Layouts.Configurations.Request` (enum)
- `MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.UserId` (enum)
- `MedusaContracts2.Admin.Layouts.Configurations.Request.ListQuery.Zone` (enum)
- `MedusaContracts2.Admin.Layouts.Interface` (protocol)
- `MedusaContracts2.Admin.Locales` (struct)
- `MedusaContracts2.Admin.Locales.Interface` (protocol)
- `MedusaContracts2.Admin.Locales.Request` (enum)
- `MedusaContracts2.Admin.Locales.Request.GetQuery` (struct)
- `MedusaContracts2.Admin.Locales.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.Locales.Request.ListQuery.Code` (enum)
- `MedusaContracts2.Admin.Modules` (struct)
- `MedusaContracts2.Admin.Modules.Interface` (protocol)
- `MedusaContracts2.Admin.Notifications` (struct)
- `MedusaContracts2.Admin.Notifications.Interface` (protocol)
- `MedusaContracts2.Admin.Notifications.Request` (enum)
- `MedusaContracts2.Admin.Notifications.Request.GetQuery` (struct)
- `MedusaContracts2.Admin.Notifications.Request.ListQuery` (struct)
- `MedusaContracts2.Admin.Notifications.Request.ListQuery.Channel` (enum)
- `MedusaContracts2.Admin.Notifications.Request.ListQuery.Id` (enum)
- `MedusaContracts2.Admin.Notifications.Request.ListQuery.To` (enum)
- `MedusaContracts2.Admin.OrderChanges` (struct)
- `MedusaContracts2.Admin.OrderChanges.Interface` (protocol)
- `MedusaContracts2.Admin.OrderChanges.Request` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.Update` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.ChangeType` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.ChangeType.Object` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.CreatedAt` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.CreatedAt.Not` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.DeletedAt` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.DeletedAt.Not` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.Id` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.Id.Object` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.Status` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.Status.Object` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.UpdatedAt` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts2.Admin.OrderChanges.Request.UpdateQuery.UpdatedAt.Not.Object.Not` (enum)

### Medusa_Contracts_3

- `MedusaContracts3` (enum)
- `MedusaContracts3.Admin` (enum)
- `MedusaContracts3.Admin.OrderEdits` (struct)
- `MedusaContracts3.Admin.OrderEdits.Interface` (protocol)
- `MedusaContracts3.Admin.OrderEdits.Items` (struct)
- `MedusaContracts3.Admin.OrderEdits.Items.Interface` (protocol)
- `MedusaContracts3.Admin.OrderEdits.Items.Item` (struct)
- `MedusaContracts3.Admin.OrderEdits.Items.Item.Interface` (protocol)
- `MedusaContracts3.Admin.OrderEdits.Items.Item.Request` (enum)
- `MedusaContracts3.Admin.OrderEdits.Items.Item.Request.Update` (struct)
- `MedusaContracts3.Admin.OrderEdits.Items.Request` (enum)
- `MedusaContracts3.Admin.OrderEdits.Items.Request.Create` (struct)
- `MedusaContracts3.Admin.OrderEdits.Items.Request.Create.Items` (struct)
- `MedusaContracts3.Admin.OrderEdits.Items.Request.Update` (struct)
- `MedusaContracts3.Admin.OrderEdits.Reply` (enum)
- `MedusaContracts3.Admin.OrderEdits.Reply.Delete` (struct)
- `MedusaContracts3.Admin.OrderEdits.RequestValues` (enum)
- `MedusaContracts3.Admin.OrderEdits.RequestValues.Create` (struct)
- `MedusaContracts3.Admin.OrderEdits.RequestValues.Request` (struct)
- `MedusaContracts3.Admin.OrderEdits.ShippingMethod` (struct)
- `MedusaContracts3.Admin.OrderEdits.ShippingMethod.Interface` (protocol)
- `MedusaContracts3.Admin.OrderEdits.ShippingMethod.Request` (enum)
- `MedusaContracts3.Admin.OrderEdits.ShippingMethod.Request.Create` (struct)
- `MedusaContracts3.Admin.OrderEdits.ShippingMethod.Request.Update` (struct)
- `MedusaContracts3.Admin.Orders` (struct)
- `MedusaContracts3.Admin.Orders.Changes` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Changes.Request` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.ChangeType` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.ChangeType.Object` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.Id` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.Id.Object` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.Status` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.Status.Object` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Changes.Request.GetQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.Orders.Export` (struct)
- `MedusaContracts3.Admin.Orders.Export.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Export.Request` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.CustomerId` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.Id` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.RegionId` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.Status` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.Status.Choice` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.Status.List` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.Status.Object` (struct)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.Orders.Fulfillments` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request` (enum)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.Cancel` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.Create` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.Create.Items` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDelivered` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDeliveredQuery` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Items` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Labels` (struct)
- `MedusaContracts3.Admin.Orders.Fulfillments.Request.ShipmentsQuery` (struct)
- `MedusaContracts3.Admin.Orders.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.LineItems` (struct)
- `MedusaContracts3.Admin.Orders.LineItems.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.LineItems.Reply` (enum)
- `MedusaContracts3.Admin.Orders.LineItems.Reply.Get` (struct)
- `MedusaContracts3.Admin.Orders.LineItems.Request` (enum)
- `MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Id` (enum)
- `MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.ItemId` (enum)
- `MedusaContracts3.Admin.Orders.LineItems.Request.GetQuery.Version` (enum)
- `MedusaContracts3.Admin.Orders.PaymentSessions` (struct)
- `MedusaContracts3.Admin.Orders.PaymentSessions.Authorize` (struct)
- `MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Request` (enum)
- `MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Request.Create` (struct)
- `MedusaContracts3.Admin.Orders.PaymentSessions.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Preview` (struct)
- `MedusaContracts3.Admin.Orders.Preview.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Reply` (enum)
- `MedusaContracts3.Admin.Orders.Reply.List` (struct)
- `MedusaContracts3.Admin.Orders.Request` (enum)
- `MedusaContracts3.Admin.Orders.Request.ArchiveQuery` (struct)
- `MedusaContracts3.Admin.Orders.Request.CancelQuery` (struct)
- `MedusaContracts3.Admin.Orders.Request.Complete` (struct)
- `MedusaContracts3.Admin.Orders.Request.CompleteQuery` (struct)
- `MedusaContracts3.Admin.Orders.Request.CreditLines` (struct)
- `MedusaContracts3.Admin.Orders.Request.CreditLinesQuery` (struct)
- `MedusaContracts3.Admin.Orders.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.Orders.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.CustomerId` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.RegionId` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.Status` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.Status.Choice` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.Status.List` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue` (struct)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.Status.StatusValue.Not` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.Orders.Request.Update` (struct)
- `MedusaContracts3.Admin.Orders.Request.UpdateQuery` (struct)
- `MedusaContracts3.Admin.Orders.ShippingOptions` (struct)
- `MedusaContracts3.Admin.Orders.ShippingOptions.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.ShippingOptions.Reply` (enum)
- `MedusaContracts3.Admin.Orders.ShippingOptions.Reply.Get` (struct)
- `MedusaContracts3.Admin.Orders.ShippingOptions.Request` (enum)
- `MedusaContracts3.Admin.Orders.ShippingOptions.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.Orders.Transfer` (struct)
- `MedusaContracts3.Admin.Orders.Transfer.Cancel` (struct)
- `MedusaContracts3.Admin.Orders.Transfer.Cancel.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Transfer.Cancel.Request` (enum)
- `MedusaContracts3.Admin.Orders.Transfer.Cancel.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.Orders.Transfer.Guest` (struct)
- `MedusaContracts3.Admin.Orders.Transfer.Guest.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Transfer.Guest.Request` (enum)
- `MedusaContracts3.Admin.Orders.Transfer.Guest.Request.Create` (struct)
- `MedusaContracts3.Admin.Orders.Transfer.Guest.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.Orders.Transfer.Interface` (protocol)
- `MedusaContracts3.Admin.Orders.Transfer.RequestValues` (enum)
- `MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunction` (struct)
- `MedusaContracts3.Admin.Orders.Transfer.RequestValues.CallAsFunctionQuery` (struct)
- `MedusaContracts3.Admin.PaymentCollections` (struct)
- `MedusaContracts3.Admin.PaymentCollections.Interface` (protocol)
- `MedusaContracts3.Admin.PaymentCollections.Request` (enum)
- `MedusaContracts3.Admin.PaymentCollections.Request.Create` (struct)
- `MedusaContracts3.Admin.PaymentCollections.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaid` (struct)
- `MedusaContracts3.Admin.PaymentCollections.Request.MarkAsPaidQuery` (struct)
- `MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessions` (struct)
- `MedusaContracts3.Admin.PaymentCollections.Request.PaymentSessionsQuery` (struct)
- `MedusaContracts3.Admin.Payments` (struct)
- `MedusaContracts3.Admin.Payments.Interface` (protocol)
- `MedusaContracts3.Admin.Payments.PaymentProviders` (struct)
- `MedusaContracts3.Admin.Payments.PaymentProviders.Interface` (protocol)
- `MedusaContracts3.Admin.Payments.PaymentProviders.Reply` (enum)
- `MedusaContracts3.Admin.Payments.PaymentProviders.Reply.List` (struct)
- `MedusaContracts3.Admin.Payments.PaymentProviders.Request` (enum)
- `MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.Payments.PaymentProviders.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.Payments.Reply` (enum)
- `MedusaContracts3.Admin.Payments.Reply.List` (struct)
- `MedusaContracts3.Admin.Payments.Request` (enum)
- `MedusaContracts3.Admin.Payments.Request.Capture` (struct)
- `MedusaContracts3.Admin.Payments.Request.CaptureQuery` (struct)
- `MedusaContracts3.Admin.Payments.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.Payments.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.PaymentSessionId` (enum)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.Payments.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.Payments.Request.Refund` (struct)
- `MedusaContracts3.Admin.Payments.Request.RefundQuery` (struct)
- `MedusaContracts3.Admin.Plugins` (struct)
- `MedusaContracts3.Admin.Plugins.Interface` (protocol)
- `MedusaContracts3.Admin.PriceLists` (struct)
- `MedusaContracts3.Admin.PriceLists.Interface` (protocol)
- `MedusaContracts3.Admin.PriceLists.Prices` (struct)
- `MedusaContracts3.Admin.PriceLists.Prices.Batch` (struct)
- `MedusaContracts3.Admin.PriceLists.Prices.Batch.Interface` (protocol)
- `MedusaContracts3.Admin.PriceLists.Prices.Batch.Request` (enum)
- `MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create` (struct)
- `MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.CreateValue` (struct)
- `MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.Create.Update` (struct)
- `MedusaContracts3.Admin.PriceLists.Prices.Batch.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.PriceLists.Prices.Interface` (protocol)
- `MedusaContracts3.Admin.PriceLists.Prices.Request` (enum)
- `MedusaContracts3.Admin.PriceLists.Prices.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.PriceLists.Request` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.Create` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.Create.Status` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.Create.TypeValue` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Eq` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.EndsAt.Not` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Id` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Eq` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.StartsAt.Not` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.CreateQuery.Status` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Eq` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.EndsAt.Not` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Eq` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.StartsAt.Not` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.ListQuery.Status` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.Products` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.ProductsQuery` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.Update` (struct)
- `MedusaContracts3.Admin.PriceLists.Request.Update.Status` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.Update.TypeValue` (enum)
- `MedusaContracts3.Admin.PriceLists.Request.UpdateQuery` (struct)
- `MedusaContracts3.Admin.PricePreferences` (struct)
- `MedusaContracts3.Admin.PricePreferences.Interface` (protocol)
- `MedusaContracts3.Admin.PricePreferences.Request` (enum)
- `MedusaContracts3.Admin.PricePreferences.Request.Create` (struct)
- `MedusaContracts3.Admin.PricePreferences.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.PricePreferences.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.PricePreferences.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Attribute` (enum)
- `MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.PricePreferences.Request.ListQuery.Value` (enum)
- `MedusaContracts3.Admin.PricePreferences.Request.Update` (struct)
- `MedusaContracts3.Admin.PricePreferences.Request.UpdateQuery` (struct)
- `MedusaContracts3.Admin.ProductCategories` (struct)
- `MedusaContracts3.Admin.ProductCategories.Interface` (protocol)
- `MedusaContracts3.Admin.ProductCategories.Request` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.Create` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.DeletedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.DeletedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.DeletedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.Description` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.ExternalId` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.Handle` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.Id` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.ParentCategoryId` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.GetQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.Description` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.Handle` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.ParentCategoryId` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductCategories.Request.Products` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.ProductsQuery` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.Update` (struct)
- `MedusaContracts3.Admin.ProductCategories.Request.UpdateQuery` (struct)
- `MedusaContracts3.Admin.ProductOptions` (struct)
- `MedusaContracts3.Admin.ProductOptions.Interface` (protocol)
- `MedusaContracts3.Admin.ProductOptions.Reply` (enum)
- `MedusaContracts3.Admin.ProductOptions.Reply.List` (struct)
- `MedusaContracts3.Admin.ProductOptions.Request` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.Create` (struct)
- `MedusaContracts3.Admin.ProductOptions.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.Title` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductOptions.Request.Update` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values.Interface` (protocol)
- `MedusaContracts3.Admin.ProductOptions.Values.Reply` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Reply.List` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values.Request` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.OptionId` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.ListQuery.Value` (enum)
- `MedusaContracts3.Admin.ProductOptions.Values.Request.Update` (struct)
- `MedusaContracts3.Admin.ProductTags` (struct)
- `MedusaContracts3.Admin.ProductTags.Interface` (protocol)
- `MedusaContracts3.Admin.ProductTags.Request` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.Create` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.ListQuery.Value` (enum)
- `MedusaContracts3.Admin.ProductTags.Request.Update` (struct)
- `MedusaContracts3.Admin.ProductTags.Request.UpdateQuery` (struct)
- `MedusaContracts3.Admin.ProductTypes` (struct)
- `MedusaContracts3.Admin.ProductTypes.Interface` (protocol)
- `MedusaContracts3.Admin.ProductTypes.Request` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.Create` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.CreateQuery` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.GetQuery` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.ListQuery.Value` (enum)
- `MedusaContracts3.Admin.ProductTypes.Request.Update` (struct)
- `MedusaContracts3.Admin.ProductTypes.Request.UpdateQuery` (struct)
- `MedusaContracts3.Admin.ProductVariants` (struct)
- `MedusaContracts3.Admin.ProductVariants.Interface` (protocol)
- `MedusaContracts3.Admin.ProductVariants.Reply` (enum)
- `MedusaContracts3.Admin.ProductVariants.Reply.List` (struct)
- `MedusaContracts3.Admin.ProductVariants.Request` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery` (struct)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Barcode` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Ean` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Id` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Sku` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.Upc` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts3.Admin.ProductVariants.Request.ListQuery.UpdatedAt.Not` (enum)

### Medusa_Contracts_4

- `MedusaContracts4` (enum)
- `MedusaContracts4.Admin` (enum)
- `MedusaContracts4.Admin.Products` (struct)
- `MedusaContracts4.Admin.Products.Batch` (struct)
- `MedusaContracts4.Admin.Products.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Batch.Request` (enum)
- `MedusaContracts4.Admin.Products.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Batch.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Products.Export` (struct)
- `MedusaContracts4.Admin.Products.Export.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Export.Request` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CategoryId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CollectionId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.ExternalId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Handle` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Id` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.OptionValueId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.PriceListId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.SalesChannelId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Status` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TagId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Tags` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Title` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.TypeId` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Eq` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Barcode.BarcodeValue.Not` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Eq` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Ean.EanValue.Not` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Options` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Eq` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Sku.SkuValue.Not` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue` (struct)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Eq` (enum)
- `MedusaContracts4.Admin.Products.Export.Request.CreateQuery.Variants.Upc.UpcValue.Not` (enum)
- `MedusaContracts4.Admin.Products.Images` (struct)
- `MedusaContracts4.Admin.Products.Images.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Images.Variants` (struct)
- `MedusaContracts4.Admin.Products.Images.Variants.Batch` (struct)
- `MedusaContracts4.Admin.Products.Images.Variants.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Images.Variants.Batch.Request` (enum)
- `MedusaContracts4.Admin.Products.Images.Variants.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Images.Variants.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Import` (struct)
- `MedusaContracts4.Admin.Products.Import.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Import.Request` (enum)
- `MedusaContracts4.Admin.Products.Import.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Imports` (struct)
- `MedusaContracts4.Admin.Products.Imports.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Imports.Request` (enum)
- `MedusaContracts4.Admin.Products.Imports.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Options` (struct)
- `MedusaContracts4.Admin.Products.Options.Batch` (struct)
- `MedusaContracts4.Admin.Products.Options.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Options.Batch.Request` (enum)
- `MedusaContracts4.Admin.Products.Options.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Options.Batch.Request.Create.Add` (enum)
- `MedusaContracts4.Admin.Products.Options.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Options.Reply` (enum)
- `MedusaContracts4.Admin.Products.Options.Reply.List` (struct)
- `MedusaContracts4.Admin.Products.Options.Request` (enum)
- `MedusaContracts4.Admin.Products.Options.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.Products.Options.Request.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.Products.Options.Request.ListQuery.Title` (enum)
- `MedusaContracts4.Admin.Products.Reply` (enum)
- `MedusaContracts4.Admin.Products.Reply.List` (struct)
- `MedusaContracts4.Admin.Products.Request` (enum)
- `MedusaContracts4.Admin.Products.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Request.Create.Categories` (struct)
- `MedusaContracts4.Admin.Products.Request.Create.Images` (struct)
- `MedusaContracts4.Admin.Products.Request.Create.Options` (enum)
- `MedusaContracts4.Admin.Products.Request.Create.Options.Id` (struct)
- `MedusaContracts4.Admin.Products.Request.Create.SalesChannels` (struct)
- `MedusaContracts4.Admin.Products.Request.Create.Status` (enum)
- `MedusaContracts4.Admin.Products.Request.Create.Tags` (struct)
- `MedusaContracts4.Admin.Products.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Products.Request.GetQuery` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.CategoryId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.CollectionId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.ExternalId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Handle` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.OptionId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.OptionValueId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.PriceListId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.SalesChannelId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Status` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.TagId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Title` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.TypeId` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.Barcode` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.CreatedAt` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.DeletedAt` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.Ean` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.Id` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.Sku` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.Upc` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Request.ListQuery.Variants.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Request.Update` (struct)
- `MedusaContracts4.Admin.Products.Request.Update.Categories` (struct)
- `MedusaContracts4.Admin.Products.Request.Update.Images` (struct)
- `MedusaContracts4.Admin.Products.Request.Update.SalesChannels` (struct)
- `MedusaContracts4.Admin.Products.Request.Update.Status` (enum)
- `MedusaContracts4.Admin.Products.Request.Update.Tags` (struct)
- `MedusaContracts4.Admin.Products.Request.Update.Variants` (enum)
- `MedusaContracts4.Admin.Products.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants` (struct)
- `MedusaContracts4.Admin.Products.Variants.Batch` (struct)
- `MedusaContracts4.Admin.Products.Variants.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Variants.Batch.Request` (enum)
- `MedusaContracts4.Admin.Products.Variants.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Variants.Batch.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.Images` (struct)
- `MedusaContracts4.Admin.Products.Variants.Images.Batch` (struct)
- `MedusaContracts4.Admin.Products.Variants.Images.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Variants.Images.Batch.Request` (enum)
- `MedusaContracts4.Admin.Products.Variants.Images.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Variants.Images.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Variants.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems` (struct)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch` (struct)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Request` (enum)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Interface` (protocol)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Request` (enum)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.DeleteQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.Update` (struct)
- `MedusaContracts4.Admin.Products.Variants.InventoryItems.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.Reply` (enum)
- `MedusaContracts4.Admin.Products.Variants.Reply.List` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.Create` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.DeleteQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.GetQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Barcode` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Ean` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Sku` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.Upc` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Products.Variants.Request.Update` (struct)
- `MedusaContracts4.Admin.Products.Variants.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Promotions` (struct)
- `MedusaContracts4.Admin.Promotions.BuyRules` (struct)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch` (struct)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Reply` (enum)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Reply.Create` (struct)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Reply.Create.Deleted` (struct)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request` (enum)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery.ApplicationMethodTargetType` (enum)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery.ApplicationMethodType` (enum)
- `MedusaContracts4.Admin.Promotions.BuyRules.Batch.Request.CreateQuery.PromotionType` (enum)
- `MedusaContracts4.Admin.Promotions.BuyRules.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.Reply` (enum)
- `MedusaContracts4.Admin.Promotions.Reply.Delete` (struct)
- `MedusaContracts4.Admin.Promotions.Reply.GetIdRuleType` (struct)
- `MedusaContracts4.Admin.Promotions.Reply.List` (struct)
- `MedusaContracts4.Admin.Promotions.Request` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.Allocation` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Operator` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.BuyRules.Values` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Operator` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetRules.Values` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TargetType` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod.TypeValue` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.Campaign` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Create.Campaign.Budget.TypeValue` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.Rules` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Create.Rules.Operator` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.Rules.Values` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Create.TypeValue` (enum)
- `MedusaContracts4.Admin.Promotions.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Promotions.Request.GetIdQuery` (struct)
- `MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery` (struct)
- `MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodTargetType` (enum)
- `MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.ApplicationMethodType` (enum)
- `MedusaContracts4.Admin.Promotions.Request.GetIdRuleTypeQuery.PromotionType` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod` (struct)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod.CurrencyCode` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.CampaignId` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Code` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue` (struct)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Eq` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Code.CodeValue.Not` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object` (struct)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Eq` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.Id.Object.Not` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Update` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod` (struct)
- `MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.Allocation` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TargetType` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Update.ApplicationMethod.TypeValue` (enum)
- `MedusaContracts4.Admin.Promotions.Request.Update.TypeValue` (enum)
- `MedusaContracts4.Admin.Promotions.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions` (struct)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Reply` (enum)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Reply.Get` (struct)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request` (enum)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery` (struct)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodTargetType` (enum)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.ApplicationMethodType` (enum)
- `MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Request.GetQuery.PromotionType` (enum)
- `MedusaContracts4.Admin.Promotions.RuleValueOptions` (struct)
- `MedusaContracts4.Admin.Promotions.RuleValueOptions.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.RuleValueOptions.Reply` (enum)
- `MedusaContracts4.Admin.Promotions.RuleValueOptions.Reply.List` (struct)
- `MedusaContracts4.Admin.Promotions.RuleValueOptions.Request` (enum)
- `MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.Promotions.RuleValueOptions.Request.ListQuery.Value` (enum)
- `MedusaContracts4.Admin.Promotions.Rules` (struct)
- `MedusaContracts4.Admin.Promotions.Rules.Batch` (struct)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Reply` (enum)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Reply.Create` (struct)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Reply.Create.Deleted` (struct)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Request` (enum)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery.ApplicationMethodTargetType` (enum)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery.ApplicationMethodType` (enum)
- `MedusaContracts4.Admin.Promotions.Rules.Batch.Request.CreateQuery.PromotionType` (enum)
- `MedusaContracts4.Admin.Promotions.Rules.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.TargetRules` (struct)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch` (struct)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply` (enum)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create` (struct)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Reply.Create.Deleted` (struct)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request` (enum)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodTargetType` (enum)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.ApplicationMethodType` (enum)
- `MedusaContracts4.Admin.Promotions.TargetRules.Batch.Request.CreateQuery.PromotionType` (enum)
- `MedusaContracts4.Admin.Promotions.TargetRules.Interface` (protocol)
- `MedusaContracts4.Admin.PropertyLabels` (struct)
- `MedusaContracts4.Admin.PropertyLabels.Batch` (struct)
- `MedusaContracts4.Admin.PropertyLabels.Batch.Interface` (protocol)
- `MedusaContracts4.Admin.PropertyLabels.Batch.Request` (enum)
- `MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create` (struct)
- `MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.CreateValue` (struct)
- `MedusaContracts4.Admin.PropertyLabels.Batch.Request.Create.Update` (struct)
- `MedusaContracts4.Admin.PropertyLabels.Interface` (protocol)
- `MedusaContracts4.Admin.PropertyLabels.Request` (enum)
- `MedusaContracts4.Admin.PropertyLabels.Request.Create` (struct)
- `MedusaContracts4.Admin.PropertyLabels.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.PropertyLabels.Request.Update` (struct)
- `MedusaContracts4.Admin.RefundReasons` (struct)
- `MedusaContracts4.Admin.RefundReasons.Interface` (protocol)
- `MedusaContracts4.Admin.RefundReasons.Reply` (enum)
- `MedusaContracts4.Admin.RefundReasons.Reply.List` (struct)
- `MedusaContracts4.Admin.RefundReasons.Request` (enum)
- `MedusaContracts4.Admin.RefundReasons.Request.Create` (struct)
- `MedusaContracts4.Admin.RefundReasons.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.RefundReasons.Request.GetQuery` (struct)
- `MedusaContracts4.Admin.RefundReasons.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.RefundReasons.Request.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.RefundReasons.Request.Update` (struct)
- `MedusaContracts4.Admin.RefundReasons.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Regions` (struct)
- `MedusaContracts4.Admin.Regions.Interface` (protocol)
- `MedusaContracts4.Admin.Regions.Reply` (enum)
- `MedusaContracts4.Admin.Regions.Reply.Delete` (struct)
- `MedusaContracts4.Admin.Regions.Reply.List` (struct)
- `MedusaContracts4.Admin.Regions.Request` (enum)
- `MedusaContracts4.Admin.Regions.Request.Create` (struct)
- `MedusaContracts4.Admin.Regions.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Regions.Request.GetQuery` (struct)
- `MedusaContracts4.Admin.Regions.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.CurrencyCode` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.Name` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Regions.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Regions.Request.Update` (struct)
- `MedusaContracts4.Admin.Regions.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Reservations` (struct)
- `MedusaContracts4.Admin.Reservations.Interface` (protocol)
- `MedusaContracts4.Admin.Reservations.Reply` (enum)
- `MedusaContracts4.Admin.Reservations.Reply.Delete` (struct)
- `MedusaContracts4.Admin.Reservations.Reply.List` (struct)
- `MedusaContracts4.Admin.Reservations.Request` (enum)
- `MedusaContracts4.Admin.Reservations.Request.Create` (struct)
- `MedusaContracts4.Admin.Reservations.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Reservations.Request.GetQuery` (struct)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.CreatedBy` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.Description` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.Description.Object` (struct)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.InventoryItemId` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.LineItemId` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.LocationId` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.Quantity` (struct)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.Quantity.Eq` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.Quantity.Not` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Reservations.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Reservations.Request.Update` (struct)
- `MedusaContracts4.Admin.Reservations.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.ReturnReasons` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Interface` (protocol)
- `MedusaContracts4.Admin.ReturnReasons.Request` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.Create` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.GetQuery` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Description` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Label` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.ParentReturnReasonId` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.ListQuery.Value` (enum)
- `MedusaContracts4.Admin.ReturnReasons.Request.Update` (struct)
- `MedusaContracts4.Admin.ReturnReasons.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Returns` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.DismissItems.Request` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.Create` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.Create.Items` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Id` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Id.Object` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Id.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Id.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.OrderId` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.OrderId.Object` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.OrderId.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.OrderId.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Status` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Status.StatusValue` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Status.StatusValue.Eq` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.Status.StatusValue.Not` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.DeleteQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.Update` (struct)
- `MedusaContracts4.Admin.Returns.DismissItems.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Returns.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.Receive` (struct)
- `MedusaContracts4.Admin.Returns.Receive.Confirm` (struct)
- `MedusaContracts4.Admin.Returns.Receive.Confirm.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.Receive.Confirm.Request` (enum)
- `MedusaContracts4.Admin.Returns.Receive.Confirm.Request.Create` (struct)
- `MedusaContracts4.Admin.Returns.Receive.Confirm.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.Receive.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.Receive.Reply` (enum)
- `MedusaContracts4.Admin.Returns.Receive.Reply.Delete` (struct)
- `MedusaContracts4.Admin.Returns.Receive.Request` (enum)
- `MedusaContracts4.Admin.Returns.Receive.Request.Create` (struct)
- `MedusaContracts4.Admin.Returns.Receive.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.Create` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.Create.Items` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Id` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Id.Object` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Id.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Id.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.OrderId` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.OrderId.Object` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.OrderId.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.OrderId.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Status` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Status.StatusValue` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Status.StatusValue.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.Status.StatusValue.Not` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.DeleteQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.Update` (struct)
- `MedusaContracts4.Admin.Returns.ReceiveItems.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Returns.Reply` (enum)
- `MedusaContracts4.Admin.Returns.Reply.List` (struct)
- `MedusaContracts4.Admin.Returns.Request` (struct)
- `MedusaContracts4.Admin.Returns.Request.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.Request.Reply` (enum)
- `MedusaContracts4.Admin.Returns.Request.Reply.Delete` (struct)
- `MedusaContracts4.Admin.Returns.Request.Request` (enum)
- `MedusaContracts4.Admin.Returns.Request.Request.Create` (struct)
- `MedusaContracts4.Admin.Returns.Request.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.RequestItems.Request` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.Create` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Id` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Id.Object` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Id.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Id.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.OrderId` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.OrderId.Object` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.OrderId.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.OrderId.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Status` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Status.StatusValue` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Status.StatusValue.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.Status.StatusValue.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.DeleteQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.Update` (struct)
- `MedusaContracts4.Admin.Returns.RequestItems.Request.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.Cancel` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.Create` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.GetQuery` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Id.IdValue.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.OrderId.OrderIdValue.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.Status.StatusValue.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.ListQuery.UpdatedAt.Not.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.RequestValues.Update` (struct)
- `MedusaContracts4.Admin.Returns.RequestValues.UpdateQuery` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Interface` (protocol)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.Create` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.CreateQuery` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.CreatedAt` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.CreatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.CreatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.CreatedAt.Not.Object` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.CreatedAt.Not.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.CreatedAt.Not.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Id` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Id.Object` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Id.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Id.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.OrderId` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.OrderId.Object` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.OrderId.Object.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.OrderId.Object.Not` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Status` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Status.StatusValue` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Status.StatusValue.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.Status.StatusValue.Not` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.UpdatedAt` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.DeleteQuery.UpdatedAt.Not` (enum)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.Update` (struct)
- `MedusaContracts4.Admin.Returns.ShippingMethod.Request.UpdateQuery` (struct)

### Medusa_Contracts_5

- `MedusaContracts5` (enum)
- `MedusaContracts5.Admin` (enum)
- `MedusaContracts5.Admin.SalesChannels` (struct)
- `MedusaContracts5.Admin.SalesChannels.Interface` (protocol)
- `MedusaContracts5.Admin.SalesChannels.Reply` (enum)
- `MedusaContracts5.Admin.SalesChannels.Reply.List` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.Create` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.LocationId` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.Name` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.PublishableKeyId` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.SalesChannels.Request.Products` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.ProductsQuery` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.Update` (struct)
- `MedusaContracts5.Admin.SalesChannels.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.Search` (struct)
- `MedusaContracts5.Admin.Search.Interface` (protocol)
- `MedusaContracts5.Admin.Search.Reply` (enum)
- `MedusaContracts5.Admin.Search.Reply.Get` (struct)
- `MedusaContracts5.Admin.Search.Reply.Get.Results` (struct)
- `MedusaContracts5.Admin.Search.Request` (enum)
- `MedusaContracts5.Admin.Search.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.SearchIndexes` (struct)
- `MedusaContracts5.Admin.SearchIndexes.Interface` (protocol)
- `MedusaContracts5.Admin.SearchIndexes.Request` (enum)
- `MedusaContracts5.Admin.SearchIndexes.Request.Reindex` (struct)
- `MedusaContracts5.Admin.SearchIndexes.Request.Reindex.Strategy` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Interface` (protocol)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.Create` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Code` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Description` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Label` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.Update` (struct)
- `MedusaContracts5.Admin.ShippingOptionTypes.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptions` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Interface` (protocol)
- `MedusaContracts5.Admin.ShippingOptions.Reply` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Reply.List` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.CreateBody` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.ProviderId` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.ServiceZoneId` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.ShippingOptionTypeId` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.ShippingProfileId` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.StockLocationId` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.Update` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Request.Update.PriceType` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.Update.Prices` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.Update.Rules` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Rules` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Interface` (protocol)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Reply` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Reply.Create` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Reply.Create.Deleted` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Request` (enum)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Request.Create` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.ShippingOptions.Rules.Interface` (protocol)
- `MedusaContracts5.Admin.ShippingProfiles` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Interface` (protocol)
- `MedusaContracts5.Admin.ShippingProfiles.Reply` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Reply.List` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.Create` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.ShippingProfiles.Request.Update` (struct)
- `MedusaContracts5.Admin.ShippingProfiles.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.StockLocations` (struct)
- `MedusaContracts5.Admin.StockLocations.Interface` (protocol)
- `MedusaContracts5.Admin.StockLocations.Request` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.Create` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.FulfillmentProviders` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.FulfillmentProvidersQuery` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.FulfillmentSets` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.FulfillmentSetsQuery` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.AddressId` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.Name` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.SalesChannelId` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.StockLocations.Request.SalesChannels` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.SalesChannelsQuery` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.Update` (struct)
- `MedusaContracts5.Admin.StockLocations.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Interface` (protocol)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.Create` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.Credit` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.Debit` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.Code` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CurrencyCode` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.CustomerId` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.Id` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.GetQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.Code` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CurrencyCode` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.CustomerId` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Interface` (protocol)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.TransactionGroupId` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.StoreCreditAccounts.Transactions.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.Stores` (struct)
- `MedusaContracts5.Admin.Stores.Interface` (protocol)
- `MedusaContracts5.Admin.Stores.Request` (enum)
- `MedusaContracts5.Admin.Stores.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Stores.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.Stores.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.Stores.Request.ListQuery.Name` (enum)
- `MedusaContracts5.Admin.Stores.Request.Update` (struct)
- `MedusaContracts5.Admin.Stores.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.TaxProviders` (struct)
- `MedusaContracts5.Admin.TaxProviders.Interface` (protocol)
- `MedusaContracts5.Admin.TaxProviders.Reply` (enum)
- `MedusaContracts5.Admin.TaxProviders.Reply.List` (struct)
- `MedusaContracts5.Admin.TaxProviders.Request` (enum)
- `MedusaContracts5.Admin.TaxProviders.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.TaxProviders.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.TaxRates` (struct)
- `MedusaContracts5.Admin.TaxRates.Interface` (protocol)
- `MedusaContracts5.Admin.TaxRates.Reply` (enum)
- `MedusaContracts5.Admin.TaxRates.Reply.List` (struct)
- `MedusaContracts5.Admin.TaxRates.Request` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.Create` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.IsDefault` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.TaxRegionId.Object` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.TaxRates.Request.Update` (struct)
- `MedusaContracts5.Admin.TaxRates.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.TaxRates.Rules` (struct)
- `MedusaContracts5.Admin.TaxRates.Rules.Interface` (protocol)
- `MedusaContracts5.Admin.TaxRates.Rules.Reply` (enum)
- `MedusaContracts5.Admin.TaxRates.Rules.Reply.Delete` (struct)
- `MedusaContracts5.Admin.TaxRates.Rules.Request` (enum)
- `MedusaContracts5.Admin.TaxRates.Rules.Request.Create` (struct)
- `MedusaContracts5.Admin.TaxRates.Rules.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.TaxRates.Rules.Request.DeleteQuery` (struct)
- `MedusaContracts5.Admin.TaxRegions` (struct)
- `MedusaContracts5.Admin.TaxRegions.Interface` (protocol)
- `MedusaContracts5.Admin.TaxRegions.Reply` (enum)
- `MedusaContracts5.Admin.TaxRegions.Reply.List` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.Create` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.Create.DefaultTaxRate` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.CreateQuery` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CountryCode.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Eq` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Eq` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedAt.Object.Not.Object.Not` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.CreatedBy` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Eq` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Eq` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.DeletedAt.Object.Not.Object.Not` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ParentId.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.ProvinceCode.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Eq` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Eq` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.ListQuery.UpdatedAt.Object.Not.Object.Not` (enum)
- `MedusaContracts5.Admin.TaxRegions.Request.Update` (struct)
- `MedusaContracts5.Admin.TaxRegions.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.Translations` (struct)
- `MedusaContracts5.Admin.Translations.Batch` (struct)
- `MedusaContracts5.Admin.Translations.Batch.Interface` (protocol)
- `MedusaContracts5.Admin.Translations.Batch.Request` (enum)
- `MedusaContracts5.Admin.Translations.Batch.Request.Create` (struct)
- `MedusaContracts5.Admin.Translations.Entities` (struct)
- `MedusaContracts5.Admin.Translations.Entities.Interface` (protocol)
- `MedusaContracts5.Admin.Translations.Entities.Request` (enum)
- `MedusaContracts5.Admin.Translations.Entities.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.Translations.Entities.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.Translations.Interface` (protocol)
- `MedusaContracts5.Admin.Translations.Reply` (enum)
- `MedusaContracts5.Admin.Translations.Reply.List` (struct)
- `MedusaContracts5.Admin.Translations.Request` (enum)
- `MedusaContracts5.Admin.Translations.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.Translations.Request.ListQuery.LocaleCode` (enum)
- `MedusaContracts5.Admin.Translations.Request.ListQuery.ReferenceId` (enum)
- `MedusaContracts5.Admin.Translations.Settings` (struct)
- `MedusaContracts5.Admin.Translations.Settings.Batch` (struct)
- `MedusaContracts5.Admin.Translations.Settings.Batch.Interface` (protocol)
- `MedusaContracts5.Admin.Translations.Settings.Batch.Request` (enum)
- `MedusaContracts5.Admin.Translations.Settings.Batch.Request.Create` (struct)
- `MedusaContracts5.Admin.Translations.Settings.Interface` (protocol)
- `MedusaContracts5.Admin.Translations.Settings.Request` (enum)
- `MedusaContracts5.Admin.Translations.Settings.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Translations.Statistics` (struct)
- `MedusaContracts5.Admin.Translations.Statistics.Interface` (protocol)
- `MedusaContracts5.Admin.Translations.Statistics.Request` (enum)
- `MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.EntityTypes` (enum)
- `MedusaContracts5.Admin.Translations.Statistics.Request.GetQuery.Locales` (enum)
- `MedusaContracts5.Admin.Uploads` (struct)
- `MedusaContracts5.Admin.Uploads.Interface` (protocol)
- `MedusaContracts5.Admin.Uploads.PresignedUrls` (struct)
- `MedusaContracts5.Admin.Uploads.PresignedUrls.Interface` (protocol)
- `MedusaContracts5.Admin.Uploads.PresignedUrls.Request` (enum)
- `MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create` (struct)
- `MedusaContracts5.Admin.Uploads.PresignedUrls.Request.Create.Access` (enum)
- `MedusaContracts5.Admin.Uploads.Reply` (enum)
- `MedusaContracts5.Admin.Uploads.Reply.Delete` (struct)
- `MedusaContracts5.Admin.Uploads.Request` (enum)
- `MedusaContracts5.Admin.Uploads.Request.CreateBody` (enum)
- `MedusaContracts5.Admin.Uploads.Request.CreateBody.Object` (struct)
- `MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files` (enum)
- `MedusaContracts5.Admin.Uploads.Request.CreateBody.Object.Files.Name` (struct)
- `MedusaContracts5.Admin.Uploads.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Users` (struct)
- `MedusaContracts5.Admin.Users.AuthProviders` (struct)
- `MedusaContracts5.Admin.Users.AuthProviders.Interface` (protocol)
- `MedusaContracts5.Admin.Users.Interface` (protocol)
- `MedusaContracts5.Admin.Users.Me` (struct)
- `MedusaContracts5.Admin.Users.Me.Interface` (protocol)
- `MedusaContracts5.Admin.Users.Me.Request` (enum)
- `MedusaContracts5.Admin.Users.Me.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Users.Me.Request.Update` (struct)
- `MedusaContracts5.Admin.Users.Request` (enum)
- `MedusaContracts5.Admin.Users.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Users.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.Users.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.Users.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.Users.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.Users.Request.ListQuery.DeletedAt` (struct)
- `MedusaContracts5.Admin.Users.Request.ListQuery.DeletedAt.Eq` (enum)
- `MedusaContracts5.Admin.Users.Request.ListQuery.DeletedAt.Not` (enum)
- `MedusaContracts5.Admin.Users.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.Users.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.Users.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.Users.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.Users.Request.Update` (struct)
- `MedusaContracts5.Admin.Users.Request.UpdateQuery` (struct)
- `MedusaContracts5.Admin.Users.Roles` (struct)
- `MedusaContracts5.Admin.Users.Roles.Interface` (protocol)
- `MedusaContracts5.Admin.Users.Roles.Request` (enum)
- `MedusaContracts5.Admin.Users.Roles.Request.Create` (struct)
- `MedusaContracts5.Admin.Users.Roles.Request.Create.Assignments` (struct)
- `MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest` (struct)
- `MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRequest.Assignments` (struct)
- `MedusaContracts5.Admin.Users.Roles.Request.DeleteIdRoleId` (struct)
- `MedusaContracts5.Admin.Users.Roles.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.Users.Roles.Request.ListQuery.RoleId` (enum)
- `MedusaContracts5.Admin.Users.Roles.Request.ListQuery.Scope` (enum)
- `MedusaContracts5.Admin.Users.Roles.Request.ListQuery.ScopeId` (enum)
- `MedusaContracts5.Admin.Views` (struct)
- `MedusaContracts5.Admin.Views.Columns` (struct)
- `MedusaContracts5.Admin.Views.Columns.Interface` (protocol)
- `MedusaContracts5.Admin.Views.Configurations` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Active` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Active.Interface` (protocol)
- `MedusaContracts5.Admin.Views.Configurations.Active.Reply` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Active.Reply.Get.DefaultType` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Active.Reply.Update` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Active.Request` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Active.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Active.Request.Update` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Interface` (protocol)
- `MedusaContracts5.Admin.Views.Configurations.Reply` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Reply.Delete` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Reply.List` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.Create` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.Create.Configuration.Sorting` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.GetQuery` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Entity` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Id` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.Name` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Eq` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UpdatedAt.Not` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.ListQuery.UserId` (enum)
- `MedusaContracts5.Admin.Views.Configurations.Request.Update` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration` (struct)
- `MedusaContracts5.Admin.Views.Configurations.Request.Update.Configuration.Sorting` (struct)
- `MedusaContracts5.Admin.Views.Entities` (struct)
- `MedusaContracts5.Admin.Views.Entities.Interface` (protocol)
- `MedusaContracts5.Admin.Views.Interface` (protocol)
- `MedusaContracts5.Admin.WorkflowsExecutions` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Interface` (protocol)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Interface` (protocol)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply.Create` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Reply.Create.Acknowledgement` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Request` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Request.Create` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Interface` (protocol)
- `MedusaContracts5.Admin.WorkflowsExecutions.Reply` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Reply.Cancel` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Reply.Cancel.Acknowledgement` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Reply.List` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Reply.Run` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Reply.Run.Acknowledgement` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.Cancel` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.GetIdQuery` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.GetWorkflowIdQuery` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Eq` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.CreatedAt.Not` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.State` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.Choice` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.Status.List` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.TransactionId` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.ListQuery.WorkflowId` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Request.Run` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Interface` (protocol)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Reply` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Reply.Create` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Request` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Request.Create` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Request.Create.Action` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Interface` (protocol)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Interface` (protocol)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Reply` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Reply.Create` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Request.Create.Action` (enum)
- `MedusaContracts5.Admin.WorkflowsExecutions.Subscribe` (struct)
- `MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowId.Part` (typealias)
- `MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowIdTransactionId.Part` (typealias)
- `MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.Interface` (protocol)

### Medusa_Test_Support

- `MedusaContracts.API.Laws` (enum)

### Medusa_Types

- `Medusa.AdminApplicationMethod` (struct)
- `Medusa.AdminApplicationMethod.Allocation` (enum)
- `Medusa.AdminApplicationMethod.TargetSelectionStrategy` (enum)
- `Medusa.AdminApplicationMethod.TargetType` (enum)
- `Medusa.AdminApplicationMethod.TypeValue` (enum)
- `Medusa.AdminAuditLogResponse` (struct)
- `Medusa.AdminAuthorizeOrderPaymentSessionResponse` (struct)
- `Medusa.AdminBatchProductResponse` (struct)
- `Medusa.AdminBatchProductResponse.Deleted` (struct)
- `Medusa.AdminBatchProductVariantResponse` (struct)
- `Medusa.AdminBatchProductVariantResponse.Deleted` (struct)
- `Medusa.AdminBatchUpdateProduct` (struct)
- `Medusa.AdminBatchUpdateProduct.Categories` (struct)
- `Medusa.AdminBatchUpdateProduct.Images` (struct)
- `Medusa.AdminBatchUpdateProduct.SalesChannels` (struct)
- `Medusa.AdminBatchUpdateProduct.Status` (enum)
- `Medusa.AdminBatchUpdateProduct.Tags` (struct)
- `Medusa.AdminBatchUpdateProduct.Variants` (enum)
- `Medusa.AdminClaim` (struct)
- `Medusa.AdminClaim.TypeValue` (enum)
- `Medusa.AdminClaimListResponse` (struct)
- `Medusa.AdminClaimOrderResponse` (struct)
- `Medusa.AdminClaimPreviewResponse` (struct)
- `Medusa.AdminClaimRequestResponse` (struct)
- `Medusa.AdminClaimResponse` (struct)
- `Medusa.AdminClaimReturnPreviewResponse` (struct)
- `Medusa.AdminCollection` (struct)
- `Medusa.AdminCollectionListResponse` (struct)
- `Medusa.AdminCollectionResponse` (struct)
- `Medusa.AdminCreateProduct` (struct)
- `Medusa.AdminCreateProduct.Categories` (struct)
- `Medusa.AdminCreateProduct.Images` (struct)
- `Medusa.AdminCreateProduct.Options` (enum)
- `Medusa.AdminCreateProduct.Options.Id` (struct)
- `Medusa.AdminCreateProduct.SalesChannels` (struct)
- `Medusa.AdminCreateProduct.Status` (enum)
- `Medusa.AdminCreateProduct.Tags` (struct)
- `Medusa.AdminCustomerResponse` (struct)
- `Medusa.AdminDeliveredEventDetail` (struct)
- `Medusa.AdminDeliveredEventResponse` (struct)
- `Medusa.AdminDraftOrder` (struct)
- `Medusa.AdminDraftOrder.FulfillmentStatus` (enum)
- `Medusa.AdminDraftOrder.PaymentStatus` (enum)
- `Medusa.AdminDraftOrderListResponse` (struct)
- `Medusa.AdminDraftOrderPreview` (struct)
- `Medusa.AdminDraftOrderPreview.FulfillmentStatus` (enum)
- `Medusa.AdminDraftOrderPreview.PaymentStatus` (enum)
- `Medusa.AdminDraftOrderPreview.ShippingMethods` (struct)
- `Medusa.AdminDraftOrderPreviewResponse` (struct)
- `Medusa.AdminDraftOrderResponse` (struct)
- `Medusa.AdminExchange` (struct)
- `Medusa.AdminExchangeOrderResponse` (struct)
- `Medusa.AdminExchangePreviewResponse` (struct)
- `Medusa.AdminExchangeRequestResponse` (struct)
- `Medusa.AdminExchangeResponse` (struct)
- `Medusa.AdminExchangeReturnResponse` (struct)
- `Medusa.AdminFailedEventDetail` (struct)
- `Medusa.AdminFailedEventDetail.Errors` (struct)
- `Medusa.AdminFailedEventResponse` (struct)
- `Medusa.AdminFulfillmentResponse` (struct)
- `Medusa.AdminFulfillmentSet` (struct)
- `Medusa.AdminFulfillmentSetResponse` (struct)
- `Medusa.AdminGiftCard` (struct)
- `Medusa.AdminGiftCard.Status` (enum)
- `Medusa.AdminGiftCardResponse` (struct)
- `Medusa.AdminGiftCardsResponse` (struct)
- `Medusa.AdminInventoryItemResponse` (struct)
- `Medusa.AdminInvite` (struct)
- `Medusa.AdminInviteResponse` (struct)
- `Medusa.AdminOrder` (struct)
- `Medusa.AdminOrder.FulfillmentStatus` (enum)
- `Medusa.AdminOrder.PaymentStatus` (enum)
- `Medusa.AdminOrderChange` (struct)
- `Medusa.AdminOrderChange.ChangeType` (enum)
- `Medusa.AdminOrderChange.Status` (enum)
- `Medusa.AdminOrderChangeAction` (struct)
- `Medusa.AdminOrderChangeAction.Action` (enum)
- `Medusa.AdminOrderChangeAction.Reference` (enum)
- `Medusa.AdminOrderChangeResponse` (struct)
- `Medusa.AdminOrderChangesResponse` (struct)
- `Medusa.AdminOrderEditPreviewResponse` (struct)
- `Medusa.AdminOrderEditResponse` (struct)
- `Medusa.AdminOrderItem` (struct)
- `Medusa.AdminOrderItem.History` (struct)
- `Medusa.AdminOrderItem.History.Version` (struct)
- `Medusa.AdminOrderLineItem` (struct)
- `Medusa.AdminOrderLinePreview` (struct)
- `Medusa.AdminOrderPreview` (struct)
- `Medusa.AdminOrderPreview.FulfillmentStatus` (enum)
- `Medusa.AdminOrderPreview.PaymentStatus` (enum)
- `Medusa.AdminOrderPreview.ShippingMethods` (struct)
- `Medusa.AdminOrderPreviewResponse` (struct)
- `Medusa.AdminOrderResponse` (struct)
- `Medusa.AdminOrderReturnResponse` (struct)
- `Medusa.AdminPayment` (struct)
- `Medusa.AdminPaymentCollection` (struct)
- `Medusa.AdminPaymentCollection.Status` (enum)
- `Medusa.AdminPaymentCollectionResponse` (struct)
- `Medusa.AdminPaymentResponse` (struct)
- `Medusa.AdminPaymentSession` (struct)
- `Medusa.AdminPaymentSession.Status` (enum)
- `Medusa.AdminPriceListListResponse` (struct)
- `Medusa.AdminPriceListResponse` (struct)
- `Medusa.AdminProduct` (struct)
- `Medusa.AdminProduct.Status` (enum)
- `Medusa.AdminProductOptionDeleteResponse` (struct)
- `Medusa.AdminProductOptionValueResponse` (struct)
- `Medusa.AdminProductResponse` (struct)
- `Medusa.AdminProductTagListResponse` (struct)
- `Medusa.AdminProductTagResponse` (struct)
- `Medusa.AdminProductTypeListResponse` (struct)
- `Medusa.AdminProductTypeResponse` (struct)
- `Medusa.AdminProductVariant` (struct)
- `Medusa.AdminProductVariantDeleteResponse` (struct)
- `Medusa.AdminProductVariantInventoryItemLink` (struct)
- `Medusa.AdminProductVariantInventoryLinkDeleteResponse` (struct)
- `Medusa.AdminProductVariantResponse` (struct)
- `Medusa.AdminPromotion` (struct)
- `Medusa.AdminPromotion.Status` (enum)
- `Medusa.AdminPromotion.TypeValue` (enum)
- `Medusa.AdminPromotionResponse` (struct)
- `Medusa.AdminRefund` (struct)
- `Medusa.AdminRegionResponse` (struct)
- `Medusa.AdminReservation` (struct)
- `Medusa.AdminReservationResponse` (struct)
- `Medusa.AdminReturnPreviewResponse` (struct)
- `Medusa.AdminReturnReasonListResponse` (struct)
- `Medusa.AdminReturnReasonResponse` (struct)
- `Medusa.AdminReturnResponse` (struct)
- `Medusa.AdminRuleAttributeOption` (struct)
- `Medusa.AdminSalesChannelResponse` (struct)
- `Medusa.AdminSearchIndex` (struct)
- `Medusa.AdminSearchIndex.Status` (enum)
- `Medusa.AdminSearchIndexListResponse` (struct)
- `Medusa.AdminServiceZone` (struct)
- `Medusa.AdminServiceZoneDeleteResponse` (struct)
- `Medusa.AdminServiceZoneResponse` (struct)
- `Medusa.AdminShippingOption` (struct)
- `Medusa.AdminShippingOption.PriceType` (enum)
- `Medusa.AdminShippingOptionPrice` (struct)
- `Medusa.AdminShippingOptionResponse` (struct)
- `Medusa.AdminShippingOptionTypeListResponse` (struct)
- `Medusa.AdminShippingOptionTypeResponse` (struct)
- `Medusa.AdminShippingProfileResponse` (struct)
- `Medusa.AdminStockLocation` (struct)
- `Medusa.AdminStockLocationListResponse` (struct)
- `Medusa.AdminStockLocationResponse` (struct)
- `Medusa.AdminStore` (struct)
- `Medusa.AdminStoreCreditAccount` (struct)
- `Medusa.AdminStoreCreditAccountResponse` (struct)
- `Medusa.AdminStoreCreditAccountsResponse` (struct)
- `Medusa.AdminStoreCurrency` (struct)
- `Medusa.AdminStoreListResponse` (struct)
- `Medusa.AdminStoreLocale` (struct)
- `Medusa.AdminStoreResponse` (struct)
- `Medusa.AdminTaxRate` (struct)
- `Medusa.AdminTaxRateResponse` (struct)
- `Medusa.AdminTaxRegionResponse` (struct)
- `Medusa.AdminTransaction` (struct)
- `Medusa.AdminTransaction.TypeValue` (enum)
- `Medusa.AdminTransactionsResponse` (struct)
- `Medusa.AdminTranslationEntitiesResponse` (struct)
- `Medusa.AdminTranslationEntitiesResponse.Data` (struct)
- `Medusa.AdminTranslationsBatchResponse` (struct)
- `Medusa.AdminTranslationsBatchResponse.Deleted` (struct)
- `Medusa.AdminUpdateProductVariant` (struct)
- `Medusa.AdminUpdateShippingOptionPriceWithCurrency` (struct)
- `Medusa.AdminUpdateShippingOptionPriceWithRegion` (struct)
- `Medusa.AdminUserListResponse` (struct)
- `Medusa.AdminUserResponse` (struct)
- `Medusa.AdminUserRoleListResponse` (struct)
- `Medusa.AdminViewConfigurationResponse` (struct)
- `Medusa.AdminViewsEntityColumnsResponse` (struct)
- `Medusa.AdminWorkflowExecution` (struct)
- `Medusa.AdminWorkflowExecution.State` (enum)
- `Medusa.AdminWorkflowExecution.Status` (enum)
- `Medusa.AdminWorkflowExecutionExecution` (struct)
- `Medusa.AdminWorkflowExecutionExecution.Steps` (struct)
- `Medusa.AdminWorkflowExecutionExecution.Steps.Status` (enum)
- `Medusa.AdminWorkflowExecutionResponse` (struct)
- `Medusa.AuthProvidersListResponse` (struct)
- `Medusa.AuthResponse` (struct)
- `Medusa.BaseCart` (struct)
- `Medusa.BaseCartLineItem` (struct)
- `Medusa.BaseCartShippingMethod` (struct)
- `Medusa.BaseClaimItem` (struct)
- `Medusa.BaseClaimItem.RawQuantity` (struct)
- `Medusa.BaseClaimItem.RawQuantity.Value` (enum)
- `Medusa.BaseClaimItem.Reason` (enum)
- `Medusa.BaseExchangeItem` (struct)
- `Medusa.BaseLineItemTaxLine` (struct)
- `Medusa.BaseOrder` (struct)
- `Medusa.BaseOrder.FulfillmentStatus` (enum)
- `Medusa.BaseOrder.PaymentStatus` (enum)
- `Medusa.BaseOrderLineItem` (struct)
- `Medusa.BaseOrderShippingMethod` (struct)
- `Medusa.BasePayment` (struct)
- `Medusa.BasePaymentCollection` (struct)
- `Medusa.BasePaymentCollection.Status` (enum)
- `Medusa.BasePaymentSession` (struct)
- `Medusa.BasePaymentSession.Status` (enum)
- `Medusa.BaseProduct` (struct)
- `Medusa.BaseProduct.Status` (enum)
- `Medusa.BaseProductCategory` (struct)
- `Medusa.BaseProductOption` (struct)
- `Medusa.BaseProductVariant` (struct)
- `Medusa.BaseRefund` (struct)
- `Medusa.BaseRegion` (struct)
- `Medusa.Failure` (enum)
- `Medusa.Failure.Explanation` (struct)
- `Medusa.Failure.Refusal` (struct)
- `Medusa.Failure.Refusal.Body` (typealias)
- `Medusa.Failure.Refusal.Buffer` (typealias)
- `Medusa.Failure.Refusal.Failure` (typealias)
- `Medusa.Failure.Refusal.Input` (typealias)
- `Medusa.Failure.Refusal.Output` (typealias)
- `Medusa.Order` (struct)
- `Medusa.Order.Status` (enum)
- `Medusa.Order.Summary` (struct)
- `Medusa.OrderLineItem` (struct)
- `Medusa.OrderShippingMethod` (struct)
- `Medusa.RefundReasonResponse` (struct)
- `Medusa.SearchOptions` (struct)
- `Medusa.SearchOptions.Count` (enum)
- `Medusa.SearchOptions.Facets` (enum)
- `Medusa.SearchOptions.Facets.Object` (struct)
- `Medusa.SearchOptions.Facets.Ranges` (struct)
- `Medusa.SearchOptions.Facets.Ranges.RangesValue` (struct)
- `Medusa.SearchOptions.Facets.Ranges.RangesValue.From` (enum)
- `Medusa.SearchOptions.Facets.Ranges.RangesValue.To` (enum)
- `Medusa.SearchOptions.Facets.Value` (struct)
- `Medusa.SearchOptions.Facets.Value.Sort` (enum)
- `Medusa.SearchOptions.Highlight` (enum)
- `Medusa.SearchOptions.MatchStrategy` (enum)
- `Medusa.StoreCart` (struct)
- `Medusa.StoreCartLineItem` (struct)
- `Medusa.StoreCartResponse` (struct)
- `Medusa.StoreCartShippingOption` (struct)
- `Medusa.StoreCartShippingOption.PriceType` (enum)
- `Medusa.StoreCartShippingOption.Provider` (struct)
- `Medusa.StoreCartShippingOption.TypeValue` (struct)
- `Medusa.StoreClaimStoreCreditAccountResponse` (struct)
- `Medusa.StoreCollectionResponse` (struct)
- `Medusa.StoreCurrencyListResponse` (struct)
- `Medusa.StoreCurrencyResponse` (struct)
- `Medusa.StoreCustomer` (struct)
- `Medusa.StoreCustomerAddressListResponse` (struct)
- `Medusa.StoreCustomerAddressResponse` (struct)
- `Medusa.StoreCustomerResponse` (struct)
- `Medusa.StoreLocaleListResponse` (struct)
- `Medusa.StoreOrder` (struct)
- `Medusa.StoreOrder.FulfillmentStatus` (enum)
- `Medusa.StoreOrder.PaymentStatus` (enum)
- `Medusa.StoreOrderAddress` (struct)
- `Medusa.StoreOrderLineItem` (struct)
- `Medusa.StoreOrderLineItem.Adjustments` (struct)
- `Medusa.StoreOrderLineItem.Detail` (struct)
- `Medusa.StoreOrderLineItem.TaxLines` (struct)
- `Medusa.StoreOrderResponse` (struct)
- `Medusa.StorePaymentCollection` (struct)
- `Medusa.StorePaymentCollection.Status` (enum)
- `Medusa.StorePaymentCollectionResponse` (struct)
- `Medusa.StorePaymentSession` (struct)
- `Medusa.StorePaymentSession.Status` (enum)
- `Medusa.StorePrice` (struct)
- `Medusa.StoreProduct` (struct)
- `Medusa.StoreProduct.Status` (enum)
- `Medusa.StoreProductCategory` (struct)
- `Medusa.StoreProductCategoryListResponse` (struct)
- `Medusa.StoreProductCategoryResponse` (struct)
- `Medusa.StoreProductListResponse` (struct)
- `Medusa.StoreProductOption` (struct)
- `Medusa.StoreProductOptionResponse` (struct)
- `Medusa.StoreProductResponse` (struct)
- `Medusa.StoreProductTagListResponse` (struct)
- `Medusa.StoreProductTagResponse` (struct)
- `Medusa.StoreProductTypeListResponse` (struct)
- `Medusa.StoreProductTypeResponse` (struct)
- `Medusa.StoreProductVariant` (struct)
- `Medusa.StoreRegion` (struct)
- `Medusa.StoreReturn` (struct)
- `Medusa.StoreReturn.Status` (enum)
- `Medusa.StoreReturnReasonResponse` (struct)
- `Medusa.StoreReturnResponse` (struct)
- `Medusa.StoreShippingOptionListResponse` (struct)
- `Medusa.StoreShippingOptionListResponse.ShippingOptions` (struct)
- `Medusa.StoreShippingOptionListResponse.ShippingOptions.PriceType` (enum)
- `Medusa.StoreShippingOptionListResponse.ShippingOptions.Provider` (struct)
- `Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone` (struct)
- `Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone.FulfillmentSet` (struct)
- `Medusa.StoreShippingOptionListResponse.ShippingOptions.ServiceZone.FulfillmentSet.Location` (struct)
- `Medusa.StoreShippingOptionListResponse.ShippingOptions.TypeValue` (struct)
- `Medusa.StoreShippingOptionResponse` (struct)
- `Medusa.StoreStoreCreditAccount` (struct)
- `Medusa.StoreStoreCreditAccountResponse` (struct)
- `Medusa.StoreStoreCreditAccountsResponse` (struct)

### Medusa_Types_1

- `Medusa` (enum)
- `Medusa.AdminAddReturnItem` (struct)
- `Medusa.AdminApiKey` (struct)
- `Medusa.AdminApiKey.TypeValue` (enum)
- `Medusa.AdminApiKeyResponse` (struct)
- `Medusa.AdminAuditLog` (struct)
- `Medusa.AdminAuditLog.Outcome` (enum)
- `Medusa.AdminAuditLogRequest` (struct)
- `Medusa.AdminBatchCreateInventoryItemLocationLevels` (struct)
- `Medusa.AdminBatchCreateInventoryItemsLocationLevels` (struct)
- `Medusa.AdminBatchCreateVariantInventoryItem` (struct)
- `Medusa.AdminBatchDeleteVariantInventoryItem` (struct)
- `Medusa.AdminBatchImageVariantResponse` (struct)
- `Medusa.AdminBatchInventoryItemsLocationLevelsResponse` (struct)
- `Medusa.AdminBatchPropertyLabelResponse` (struct)
- `Medusa.AdminBatchPropertyLabelResponse.Deleted` (struct)
- `Medusa.AdminBatchTranslationSettingsResponse` (struct)
- `Medusa.AdminBatchTranslationSettingsResponse.Deleted` (struct)
- `Medusa.AdminBatchUpdateInventoryItemLocationLevels` (struct)
- `Medusa.AdminBatchUpdateInventoryItemsLocationLevels` (struct)
- `Medusa.AdminBatchUpdateProductVariant` (struct)
- `Medusa.AdminBatchUpdateVariantInventoryItem` (struct)
- `Medusa.AdminBatchVariantImagesResponse` (struct)
- `Medusa.AdminCampaign` (struct)
- `Medusa.AdminCampaign.Budget` (struct)
- `Medusa.AdminCampaign.Budget.TypeValue` (enum)
- `Medusa.AdminCampaignResponse` (struct)
- `Medusa.AdminClaimDeleteResponse` (struct)
- `Medusa.AdminCollectionDeleteResponse` (struct)
- `Medusa.AdminColumn` (struct)
- `Medusa.AdminColumn.Category` (enum)
- `Medusa.AdminColumn.Computed` (struct)
- `Medusa.AdminColumn.DataType` (enum)
- `Medusa.AdminColumn.Filter` (struct)
- `Medusa.AdminColumn.Relationship` (struct)
- `Medusa.AdminColumn.Source` (struct)
- `Medusa.AdminCreateCalculatedShippingOption` (struct)
- `Medusa.AdminCreateCalculatedShippingOption.PriceType` (enum)
- `Medusa.AdminCreateFlatRateShippingOption` (struct)
- `Medusa.AdminCreateFlatRateShippingOption.PriceType` (enum)
- `Medusa.AdminCreateFlatRateShippingOption.Prices` (enum)
- `Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode` (struct)
- `Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules` (struct)
- `Medusa.AdminCreateFlatRateShippingOption.Prices.CurrencyCode.Rules.Operator` (enum)
- `Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId` (struct)
- `Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules` (struct)
- `Medusa.AdminCreateFlatRateShippingOption.Prices.RegionId.Rules.Operator` (enum)
- `Medusa.AdminCreateFulfillmentItem` (struct)
- `Medusa.AdminCreateFulfillmentLabel` (struct)
- `Medusa.AdminCreatePriceListPrice` (struct)
- `Medusa.AdminCreateProductOption` (struct)
- `Medusa.AdminCreateProductVariant` (struct)
- `Medusa.AdminCreateProductVariantInventoryKit` (struct)
- `Medusa.AdminCreateProductVariantPrice` (struct)
- `Medusa.AdminCreatePromotionRule` (struct)
- `Medusa.AdminCreatePromotionRule.Operator` (enum)
- `Medusa.AdminCreatePromotionRule.Values` (enum)
- `Medusa.AdminCreateShippingOptionRule` (struct)
- `Medusa.AdminCreateShippingOptionRule.Operator` (enum)
- `Medusa.AdminCreateShippingOptionRule.Value` (enum)
- `Medusa.AdminCreateShippingOptionType` (struct)
- `Medusa.AdminCreateTaxRateRule` (struct)
- `Medusa.AdminCreateTranslation` (struct)
- `Medusa.AdminCreateTranslationSettings` (struct)
- `Medusa.AdminCurrency` (struct)
- `Medusa.AdminCurrencyListResponse` (struct)
- `Medusa.AdminCurrencyResponse` (struct)
- `Medusa.AdminCustomer` (struct)
- `Medusa.AdminCustomerAddress` (struct)
- `Medusa.AdminCustomerAddressResponse` (struct)
- `Medusa.AdminCustomerGroup` (struct)
- `Medusa.AdminCustomerGroupResponse` (struct)
- `Medusa.AdminCustomerInGroupFiltersForm` (struct)
- `Medusa.AdminCustomerInGroupFiltersForm.CompanyName` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.CreatedAt` (struct)
- `Medusa.AdminCustomerInGroupFiltersForm.CreatedAt.Eq` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.CreatedAt.Not` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.CreatedBy` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.DefaultBillingAddressId` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.DefaultShippingAddressId` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.DeletedAt` (struct)
- `Medusa.AdminCustomerInGroupFiltersForm.DeletedAt.Eq` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.DeletedAt.Not` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.Email` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.Email.Object` (struct)
- `Medusa.AdminCustomerInGroupFiltersForm.Email.Object.Eq` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.Email.Object.Not` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.FirstName` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.Id` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.LastName` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.UpdatedAt` (struct)
- `Medusa.AdminCustomerInGroupFiltersForm.UpdatedAt.Eq` (enum)
- `Medusa.AdminCustomerInGroupFiltersForm.UpdatedAt.Not` (enum)
- `Medusa.AdminDeletePaymentCollectionResponse` (struct)
- `Medusa.AdminDeliveredEvent` (struct)
- `Medusa.AdminDeliveredEventPayloadResponse` (struct)
- `Medusa.AdminDeliveredEventSubscriber` (struct)
- `Medusa.AdminDeliveredEventSubscriber.Status` (enum)
- `Medusa.AdminDiscardFailedEventsResponse` (struct)
- `Medusa.AdminEntityInfo` (struct)
- `Medusa.AdminEntityListResponse` (struct)
- `Medusa.AdminEventQueueSummary` (struct)
- `Medusa.AdminEventQueueSummary.States` (struct)
- `Medusa.AdminEventSubscriber` (struct)
- `Medusa.AdminEventSubscriberListResponse` (struct)
- `Medusa.AdminEventSummaryResponse` (struct)
- `Medusa.AdminExchangeDeleteResponse` (struct)
- `Medusa.AdminExportCustomerResponse` (struct)
- `Medusa.AdminExportInventoryItemResponse` (struct)
- `Medusa.AdminExportOrderResponse` (struct)
- `Medusa.AdminExportProductResponse` (struct)
- `Medusa.AdminFailedEvent` (struct)
- `Medusa.AdminFailedEvent.Errors` (struct)
- `Medusa.AdminFailedEventDateRange` (struct)
- `Medusa.AdminFailedEventError` (struct)
- `Medusa.AdminFailedEventFilters` (struct)
- `Medusa.AdminFailedEventFilters.Id` (enum)
- `Medusa.AdminFailedEventFilters.Name` (enum)
- `Medusa.AdminFailedEventFilters.SubscriberId` (enum)
- `Medusa.AdminFailedEventPayload` (struct)
- `Medusa.AdminFailedEventPayloadResponse` (struct)
- `Medusa.AdminFailedEventSubscriber` (struct)
- `Medusa.AdminFailedEventSubscriber.Status` (enum)
- `Medusa.AdminFile` (struct)
- `Medusa.AdminFileListResponse` (struct)
- `Medusa.AdminFileResponse` (struct)
- `Medusa.AdminFulfillment` (struct)
- `Medusa.AdminFulfillmentAddress` (struct)
- `Medusa.AdminFulfillmentDeliveryAddress` (struct)
- `Medusa.AdminFulfillmentItem` (struct)
- `Medusa.AdminFulfillmentLabel` (struct)
- `Medusa.AdminFulfillmentProvider` (struct)
- `Medusa.AdminFulfillmentProviderListResponse` (struct)
- `Medusa.AdminFulfillmentProviderOption` (struct)
- `Medusa.AdminFulfillmentProviderOptionsListResponse` (struct)
- `Medusa.AdminFulfillmentSetDeleteResponse` (struct)
- `Medusa.AdminGeoZone` (struct)
- `Medusa.AdminGeoZone.TypeValue` (enum)
- `Medusa.AdminImportProductResponse` (struct)
- `Medusa.AdminImportProductResponse.Summary` (struct)
- `Medusa.AdminIndexDetailsResponse` (struct)
- `Medusa.AdminInventoryItem` (struct)
- `Medusa.AdminInventoryLevel` (struct)
- `Medusa.AdminLayoutConfiguration` (struct)
- `Medusa.AdminLayoutConfiguration.Configuration` (struct)
- `Medusa.AdminLayoutConfiguration.Configuration.Widgets` (struct)
- `Medusa.AdminLayoutConfigurationResponse` (struct)
- `Medusa.AdminLayoutConfigurationResponse.ActiveScope` (enum)
- `Medusa.AdminLinkProductOptionWithValues` (struct)
- `Medusa.AdminLocale` (struct)
- `Medusa.AdminLocaleListResponse` (struct)
- `Medusa.AdminLocaleResponse` (struct)
- `Medusa.AdminModule` (struct)
- `Medusa.AdminModulesListResponse` (struct)
- `Medusa.AdminNotification` (struct)
- `Medusa.AdminNotificationListResponse` (struct)
- `Medusa.AdminNotificationResponse` (struct)
- `Medusa.AdminOrderAddress` (struct)
- `Medusa.AdminOrderFulfillment` (struct)
- `Medusa.AdminOrderShippingMethod` (struct)
- `Medusa.AdminPaymentProvider` (struct)
- `Medusa.AdminPlugin` (struct)
- `Medusa.AdminPluginsListResponse` (struct)
- `Medusa.AdminPrice` (struct)
- `Medusa.AdminPriceList` (struct)
- `Medusa.AdminPriceList.Status` (enum)
- `Medusa.AdminPriceList.TypeValue` (enum)
- `Medusa.AdminPriceListBatchResponse` (struct)
- `Medusa.AdminPriceListBatchResponse.Deleted` (struct)
- `Medusa.AdminPriceListDeleteResponse` (struct)
- `Medusa.AdminPriceListPrice` (struct)
- `Medusa.AdminPriceListPriceListResponse` (struct)
- `Medusa.AdminPricePreference` (struct)
- `Medusa.AdminPricePreferenceDeleteResponse` (struct)
- `Medusa.AdminPricePreferenceListResponse` (struct)
- `Medusa.AdminPricePreferenceResponse` (struct)
- `Medusa.AdminProductCategory` (struct)
- `Medusa.AdminProductCategoryDeleteResponse` (struct)
- `Medusa.AdminProductCategoryListResponse` (struct)
- `Medusa.AdminProductCategoryResponse` (struct)
- `Medusa.AdminProductDeleteResponse` (struct)
- `Medusa.AdminProductImage` (struct)
- `Medusa.AdminProductOption` (struct)
- `Medusa.AdminProductOptionResponse` (struct)
- `Medusa.AdminProductOptionValue` (struct)
- `Medusa.AdminProductOptionValueDeleteResponse` (struct)
- `Medusa.AdminProductTag` (struct)
- `Medusa.AdminProductTagDeleteResponse` (struct)
- `Medusa.AdminProductType` (struct)
- `Medusa.AdminProductTypeDeleteResponse` (struct)
- `Medusa.AdminProductVariantInventoryBatchResponse` (struct)
- `Medusa.AdminProductVariantInventoryBatchResponse.Created` (enum)
- `Medusa.AdminProductVariantInventoryBatchResponse.Deleted` (enum)
- `Medusa.AdminProductVariantInventoryBatchResponse.Updated` (enum)
- `Medusa.AdminProductVariantInventoryLink` (struct)
- `Medusa.AdminProductVariantInventoryLink.Inventory` (struct)
- `Medusa.AdminProductVariantInventoryLink.Product` (struct)
- `Medusa.AdminPromotionRule` (struct)
- `Medusa.AdminPromotionRule.Operator` (enum)
- `Medusa.AdminPropertyLabel` (struct)
- `Medusa.AdminPropertyLabelDeleteResponse` (struct)
- `Medusa.AdminPropertyLabelListResponse` (struct)
- `Medusa.AdminPropertyLabelResponse` (struct)
- `Medusa.AdminQueuedEvent` (struct)
- `Medusa.AdminQueuedEvent.State` (enum)
- `Medusa.AdminRbacPolicy` (struct)
- `Medusa.AdminRbacRole` (struct)
- `Medusa.AdminRbacRole.Scope` (struct)
- `Medusa.AdminRefundReason` (struct)
- `Medusa.AdminRefundReasonDeleteResponse` (struct)
- `Medusa.AdminRegion` (struct)
- `Medusa.AdminRegionCountry` (struct)
- `Medusa.AdminRetryFailedEventsPreviewResponse` (struct)
- `Medusa.AdminRetryFailedEventsResponse` (struct)
- `Medusa.AdminReturn` (struct)
- `Medusa.AdminReturn.Status` (enum)
- `Medusa.AdminReturnItem` (struct)
- `Medusa.AdminReturnReason` (struct)
- `Medusa.AdminReturnReasonDeleteResponse` (struct)
- `Medusa.AdminRuleValueOption` (struct)
- `Medusa.AdminSalesChannel` (struct)
- `Medusa.AdminSalesChannelDeleteResponse` (struct)
- `Medusa.AdminSearchIndexDeleteResponse` (struct)
- `Medusa.AdminSearchIndexField` (struct)
- `Medusa.AdminSearchIndexReindexResponse` (struct)
- `Medusa.AdminShippingOptionDeleteResponse` (struct)
- `Medusa.AdminShippingOptionPriceRule` (struct)
- `Medusa.AdminShippingOptionPriceRule.Operator` (enum)
- `Medusa.AdminShippingOptionPriceRule.Value` (enum)
- `Medusa.AdminShippingOptionRule` (struct)
- `Medusa.AdminShippingOptionRule.Operator` (enum)
- `Medusa.AdminShippingOptionRule.Value` (enum)
- `Medusa.AdminShippingOptionType` (struct)
- `Medusa.AdminShippingOptionTypeDeleteResponse` (struct)
- `Medusa.AdminShippingProfile` (struct)
- `Medusa.AdminShippingProfileDeleteResponse` (struct)
- `Medusa.AdminStockLocationAddress` (struct)
- `Medusa.AdminStockLocationDeleteResponse` (struct)
- `Medusa.AdminTaxProvider` (struct)
- `Medusa.AdminTaxRateDeleteResponse` (struct)
- `Medusa.AdminTaxRateRule` (struct)
- `Medusa.AdminTaxRegion` (struct)
- `Medusa.AdminTaxRegionDeleteResponse` (struct)
- `Medusa.AdminTranslation` (struct)
- `Medusa.AdminTranslationSettings` (struct)
- `Medusa.AdminTranslationSettingsResponse` (struct)
- `Medusa.AdminTranslationStatisticsResponse` (struct)
- `Medusa.AdminTranslationStatisticsResponse.Statistics` (struct)
- `Medusa.AdminTranslationStatisticsResponse.Statistics.ByLocale` (struct)
- `Medusa.AdminUpdateProductOption` (struct)
- `Medusa.AdminUpdateProductOptionValues` (struct)
- `Medusa.AdminUpdateProductOptionValues.Add` (enum)
- `Medusa.AdminUpdateProductOptionValues.Add.Object` (struct)
- `Medusa.AdminUpdateProductVariantPrice` (struct)
- `Medusa.AdminUpdatePromotionRule` (struct)
- `Medusa.AdminUpdatePromotionRule.Operator` (enum)
- `Medusa.AdminUpdatePromotionRule.Values` (enum)
- `Medusa.AdminUpdateShippingOptionRule` (struct)
- `Medusa.AdminUpdateShippingOptionRule.Operator` (enum)
- `Medusa.AdminUpdateShippingOptionRule.Value` (enum)
- `Medusa.AdminUpdateStoreSupportedCurrency` (struct)
- `Medusa.AdminUpdateStoreSupportedLocale` (struct)
- `Medusa.AdminUpdateTranslation` (struct)
- `Medusa.AdminUpdateTranslationSettings` (struct)
- `Medusa.AdminUploadPreSignedUrlResponse` (struct)
- `Medusa.AdminUpsertStockLocationAddress` (struct)
- `Medusa.AdminUser` (struct)
- `Medusa.AdminUserAuthProvidersResponse` (struct)
- `Medusa.AdminUserDeleteResponse` (struct)
- `Medusa.AdminUserResetPasswordTokenResponse` (struct)
- `Medusa.AdminViewConfiguration` (struct)
- `Medusa.AdminViewConfiguration.Configuration` (struct)
- `Medusa.AdminViewConfiguration.Configuration.Sorting` (struct)
- `Medusa.Alternatives` (struct)
- `Medusa.Alternatives.Buffer` (typealias)
- `Medusa.Alternatives.Failure` (typealias)
- `Medusa.Alternatives.Input` (typealias)
- `Medusa.ApiKeyResponse` (struct)
- `Medusa.ApiKeyResponse.TypeValue` (enum)
- `Medusa.AuthCallbackResponse` (struct)
- `Medusa.AuthMfaChallenge` (struct)
- `Medusa.AuthProvider` (struct)
- `Medusa.AuthProvider.Flow` (enum)
- `Medusa.AuthVerification` (struct)
- `Medusa.BaseCalculatedPriceSet` (struct)
- `Medusa.BaseCapture` (struct)
- `Medusa.BaseCollection` (struct)
- `Medusa.BaseLineItemAdjustment` (struct)
- `Medusa.BaseOrderAddress` (struct)
- `Medusa.BaseOrderFulfillment` (struct)
- `Medusa.BaseOrderItemDetail` (struct)
- `Medusa.BaseOrderLineItemAdjustment` (struct)
- `Medusa.BaseOrderLineItemTaxLine` (struct)
- `Medusa.BaseOrderShippingDetail` (struct)
- `Medusa.BaseOrderShippingMethodAdjustment` (struct)
- `Medusa.BaseOrderShippingMethodTaxLine` (struct)
- `Medusa.BaseOrderSummary` (struct)
- `Medusa.BaseOrderTransaction` (struct)
- `Medusa.BaseOrderTransaction.Reference` (enum)
- `Medusa.BasePaymentProvider` (struct)
- `Medusa.BaseProductImage` (struct)
- `Medusa.BaseProductOptionValue` (struct)
- `Medusa.BaseProductTag` (struct)
- `Medusa.BaseProductType` (struct)
- `Medusa.BasePromotionRuleValue` (struct)
- `Medusa.BaseRefundReason` (struct)
- `Medusa.BaseRegionCountry` (struct)
- `Medusa.BaseRuleOperatorOptions` (struct)
- `Medusa.BaseShippingMethodAdjustment` (struct)
- `Medusa.BaseShippingMethodTaxLine` (struct)
- `Medusa.CampaignResponse` (struct)
- `Medusa.CampaignResponse.Budget` (struct)
- `Medusa.CampaignResponse.Budget.TypeValue` (enum)
- `Medusa.Choices` (struct)
- `Medusa.Choices.Buffer` (typealias)
- `Medusa.Choices.Failure` (typealias)
- `Medusa.Choices.Input` (typealias)
- `Medusa.CreateAddress` (struct)
- `Medusa.CustomerGroupInCustomerFiltersForm` (struct)
- `Medusa.CustomerGroupInCustomerFiltersForm.CreatedAt` (struct)
- `Medusa.CustomerGroupInCustomerFiltersForm.CreatedAt.Eq` (enum)
- `Medusa.CustomerGroupInCustomerFiltersForm.CreatedAt.Not` (enum)
- `Medusa.CustomerGroupInCustomerFiltersForm.DeletedAt` (struct)
- `Medusa.CustomerGroupInCustomerFiltersForm.DeletedAt.Eq` (enum)
- `Medusa.CustomerGroupInCustomerFiltersForm.DeletedAt.Not` (enum)
- `Medusa.CustomerGroupInCustomerFiltersForm.Id` (enum)
- `Medusa.CustomerGroupInCustomerFiltersForm.Name` (enum)
- `Medusa.CustomerGroupInCustomerFiltersForm.UpdatedAt` (struct)
- `Medusa.CustomerGroupInCustomerFiltersForm.UpdatedAt.Eq` (enum)
- `Medusa.CustomerGroupInCustomerFiltersForm.UpdatedAt.Not` (enum)
- `Medusa.IndexInfo` (struct)
- `Medusa.IndexInfo.Status` (enum)
- `Medusa.Indirect` (struct)
- `Medusa.Indirect.Codec` (struct)
- `Medusa.Indirect.Codec.Buffer` (typealias)
- `Medusa.Indirect.Codec.Failure` (typealias)
- `Medusa.Indirect.Codec.Input` (typealias)
- `Medusa.Indirect.Codec.Output` (typealias)
- `Medusa.InventoryLevel` (struct)
- `Medusa.OrderAddress` (struct)
- `Medusa.OrderCreditLine` (struct)
- `Medusa.OrderItem` (struct)
- `Medusa.OrderLineItemAdjustment` (struct)
- `Medusa.OrderLineItemTaxLine` (struct)
- `Medusa.OrderShippingMethodAdjustment` (struct)
- `Medusa.OrderShippingMethodTaxLine` (struct)
- `Medusa.OrderTransaction` (struct)
- `Medusa.OrderTransaction.Reference` (enum)
- `Medusa.PriceRule` (struct)
- `Medusa.PriceRule.Operator` (enum)
- `Medusa.RelationshipFilterConfig` (struct)
- `Medusa.SearchHighlightOptions` (struct)
- `Medusa.SearchHighlightOptions.Snippet` (enum)
- `Medusa.SearchHighlightOptions.Snippet.Object` (struct)
- `Medusa.SearchPagination` (struct)
- `Medusa.SearchResultMetadata` (struct)
- `Medusa.SearchVectorOptions` (struct)
- `Medusa.StoreCalculatedPrice` (struct)
- `Medusa.StoreCalculatedPrice.CalculatedPrice` (struct)
- `Medusa.StoreCalculatedPrice.OriginalPrice` (struct)
- `Medusa.StoreCartAddress` (struct)
- `Medusa.StoreCartPromotion` (struct)
- `Medusa.StoreCartPromotion.ApplicationMethod` (struct)
- `Medusa.StoreCartPromotion.ApplicationMethod.TypeValue` (enum)
- `Medusa.StoreCartShippingMethod` (struct)
- `Medusa.StoreCartShippingMethod.Adjustments` (struct)
- `Medusa.StoreCartShippingMethod.TaxLines` (struct)
- `Medusa.StoreCollection` (struct)
- `Medusa.StoreCreateReturnItem` (struct)
- `Medusa.StoreCreateReturnShipping` (struct)
- `Medusa.StoreCurrency` (struct)
- `Medusa.StoreCustomerAddress` (struct)
- `Medusa.StoreFulfillmentAddress` (struct)
- `Medusa.StoreLocale` (struct)
- `Medusa.StoreOrderFulfillment` (struct)
- `Medusa.StoreOrderShippingMethod` (struct)
- `Medusa.StoreOrderShippingMethod.Adjustments` (struct)
- `Medusa.StoreOrderShippingMethod.Detail` (struct)
- `Medusa.StoreOrderShippingMethod.TaxLines` (struct)
- `Medusa.StorePaymentProvider` (struct)
- `Medusa.StorePriceRule` (struct)
- `Medusa.StorePriceRule.Operator` (enum)
- `Medusa.StoreProductImage` (struct)
- `Medusa.StoreProductOptionValue` (struct)
- `Medusa.StoreProductTag` (struct)
- `Medusa.StoreProductType` (struct)
- `Medusa.StoreRegionCountry` (struct)
- `Medusa.StoreReturnItem` (struct)
- `Medusa.StoreReturnReason` (struct)
- `Medusa.UpdateAddress` (struct)
- `Medusa.WorkflowExecutionContext` (struct)
- `Medusa.WorkflowExecutionContext.Data` (struct)
- `Medusa.WorkflowExecutionContext.Data.Invoke` (struct)
- `Medusa.WorkflowExecutionContext.Data.Invoke.Output` (struct)
- `Medusa.WorkflowExecutionContext.Errors` (struct)
- `Medusa.WorkflowExecutionDefinition` (struct)
- `Medusa.WorkflowExecutionDefinition.SkipOnPermanentFailure` (enum)
- `Medusa.WorkflowExecutionEvent` (struct)
- `Medusa.WorkflowExecutionFn` (struct)
- `Medusa.WorkflowExecutionFn.State` (enum)
- `Medusa.WorkflowExecutionFn.Status` (enum)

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
