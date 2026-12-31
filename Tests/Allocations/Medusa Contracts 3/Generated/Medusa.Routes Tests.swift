#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Medusa_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MedusaContracts3.Admin.Orders.Export.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Orders.Export.Create.route) }
            Self.record("MedusaContracts3.Admin.Orders.Changes.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Changes.Get.route) }
            Self.record("MedusaContracts3.Admin.Orders.Fulfillments.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Fulfillments.Create.route) }
            Self.record("MedusaContracts3.Admin.Orders.Fulfillments.Cancel.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.Orders.Fulfillments.Cancel.route) }
            Self.record("MedusaContracts3.Admin.Orders.Fulfillments.MarkAsDelivered.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.Orders.Fulfillments.MarkAsDelivered.route) }
            Self.record("MedusaContracts3.Admin.Orders.Fulfillments.Shipments.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.Orders.Fulfillments.Shipments.route) }
            Self.record("MedusaContracts3.Admin.Orders.LineItems.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.LineItems.Get.route) }
            Self.record("MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts3.Admin.Orders.PaymentSessions.Authorize.Create.route)
            }
            Self.record("MedusaContracts3.Admin.Orders.Preview.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Preview.Get.route) }
            Self.record("MedusaContracts3.Admin.Orders.ShippingOptions.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.ShippingOptions.Get.route) }
            Self.record("MedusaContracts3.Admin.Orders.Transfer.Cancel.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Transfer.Cancel.Create.route) }
            Self.record("MedusaContracts3.Admin.Orders.Transfer.Guest.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Transfer.Guest.Create.route) }
            Self.record("MedusaContracts3.Admin.Orders.Transfer.Run.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Transfer.Run.route) }
            Self.record("MedusaContracts3.Admin.Orders.List.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Orders.List.route) }
            Self.record("MedusaContracts3.Admin.Orders.Get.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Orders.Get.route) }
            Self.record("MedusaContracts3.Admin.Orders.Update.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Update.route) }
            Self.record("MedusaContracts3.Admin.Orders.Archive.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Archive.route) }
            Self.record("MedusaContracts3.Admin.Orders.Cancel.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Cancel.route) }
            Self.record("MedusaContracts3.Admin.Orders.Complete.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.Complete.route) }
            Self.record("MedusaContracts3.Admin.Orders.CreditLines.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Orders.CreditLines.route) }
            Self.record("MedusaContracts3.Admin.PaymentCollections.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PaymentCollections.Create.route) }
            Self.record("MedusaContracts3.Admin.PaymentCollections.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PaymentCollections.Delete.route) }
            Self.record("MedusaContracts3.Admin.PaymentCollections.MarkAsPaid.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.PaymentCollections.MarkAsPaid.route) }
            Self.record("MedusaContracts3.Admin.PaymentCollections.PaymentSessions.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.PaymentCollections.PaymentSessions.route) }
            Self.record("MedusaContracts3.Admin.Payments.PaymentProviders.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Payments.PaymentProviders.List.route) }
            Self.record("MedusaContracts3.Admin.Payments.List.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Payments.List.route) }
            Self.record("MedusaContracts3.Admin.Payments.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Payments.Get.route) }
            Self.record("MedusaContracts3.Admin.Payments.Capture.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Payments.Capture.route) }
            Self.record("MedusaContracts3.Admin.Payments.Refund.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Payments.Refund.route) }
            Self.record("MedusaContracts3.Admin.Plugins.Get.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Plugins.Get.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.Prices.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.Prices.Batch.Create.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.Prices.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.Prices.List.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.List.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.List.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.Create.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.Get.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.Get.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.Update.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.Update.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.Delete.route) }
            Self.record("MedusaContracts3.Admin.PriceLists.Products.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PriceLists.Products.route) }
            Self.record("MedusaContracts3.Admin.PricePreferences.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PricePreferences.List.route) }
            Self.record("MedusaContracts3.Admin.PricePreferences.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PricePreferences.Create.route) }
            Self.record("MedusaContracts3.Admin.PricePreferences.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PricePreferences.Get.route) }
            Self.record("MedusaContracts3.Admin.PricePreferences.Update.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PricePreferences.Update.route) }
            Self.record("MedusaContracts3.Admin.PricePreferences.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.PricePreferences.Delete.route) }
            Self.record("MedusaContracts3.Admin.ProductCategories.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductCategories.List.route) }
            Self.record("MedusaContracts3.Admin.ProductCategories.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductCategories.Create.route) }
            Self.record("MedusaContracts3.Admin.ProductCategories.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductCategories.Get.route) }
            Self.record("MedusaContracts3.Admin.ProductCategories.Update.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductCategories.Update.route) }
            Self.record("MedusaContracts3.Admin.ProductCategories.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductCategories.Delete.route) }
            Self.record("MedusaContracts3.Admin.ProductCategories.Products.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.ProductCategories.Products.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.Values.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Values.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MedusaContracts3.Admin.ProductOptions.Values.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Values.Get.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.Values.Update.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Values.Update.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.Values.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Values.Delete.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.List.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.List.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Create.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.Get.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Get.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.Update.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Update.route) }
            Self.record("MedusaContracts3.Admin.ProductOptions.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductOptions.Delete.route) }
            Self.record("MedusaContracts3.Admin.ProductTags.List.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTags.List.route) }
            Self.record("MedusaContracts3.Admin.ProductTags.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTags.Create.route) }
            Self.record("MedusaContracts3.Admin.ProductTags.Get.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTags.Get.route) }
            Self.record("MedusaContracts3.Admin.ProductTags.Update.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTags.Update.route) }
            Self.record("MedusaContracts3.Admin.ProductTags.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTags.Delete.route) }
            Self.record("MedusaContracts3.Admin.ProductTypes.List.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTypes.List.route) }
            Self.record("MedusaContracts3.Admin.ProductTypes.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTypes.Create.route) }
            Self.record("MedusaContracts3.Admin.ProductTypes.Get.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTypes.Get.route) }
            Self.record("MedusaContracts3.Admin.ProductTypes.Update.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTypes.Update.route) }
            Self.record("MedusaContracts3.Admin.ProductTypes.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.ProductTypes.Delete.route) }
            Self.record("MedusaContracts3.Admin.ProductVariants.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.ProductVariants.List.route) }
            Self.record("MedusaContracts3.Admin.Products.Batch.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.Batch.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Export.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.Export.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Import.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.Import.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Import.Confirm.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Import.Confirm.route) }
            Self.record("MedusaContracts3.Admin.Products.Imports.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.Imports.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Imports.Confirm.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Imports.Confirm.route) }
            Self.record("MedusaContracts3.Admin.Products.Images.Variants.Batch.Create.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.Products.Images.Variants.Batch.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Options.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Options.Batch.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Options.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Options.List.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.Batch.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.InventoryItems.Batch.Create.route", expected: 3) {
                Benchmark.consume(MedusaContracts3.Admin.Products.Variants.InventoryItems.Batch.Create.route)
            }
            Self.record("MedusaContracts3.Admin.Products.Variants.InventoryItems.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts3.Admin.Products.Variants.InventoryItems.Create.route)
            }
            Self.record("MedusaContracts3.Admin.Products.Variants.InventoryItems.Update.route", expected: 4) {
                Benchmark.consume(MedusaContracts3.Admin.Products.Variants.InventoryItems.Update.route)
            }
            Self.record("MedusaContracts3.Admin.Products.Variants.InventoryItems.Delete.route", expected: 4) {
                Benchmark.consume(MedusaContracts3.Admin.Products.Variants.InventoryItems.Delete.route)
            }
            Self.record("MedusaContracts3.Admin.Products.Variants.Images.Batch.Create.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.Images.Batch.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.Images.Get.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.Images.Get.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.List.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.List.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.Create.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.Get.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.Get.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.Update.route", expected: 4) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.Update.route) }
            Self.record("MedusaContracts3.Admin.Products.Variants.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Variants.Delete.route) }
            Self.record("MedusaContracts3.Admin.Products.List.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.List.route) }
            Self.record("MedusaContracts3.Admin.Products.Create.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.Create.route) }
            Self.record("MedusaContracts3.Admin.Products.Get.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.Get.route) }
            Self.record("MedusaContracts3.Admin.Products.Update.route", expected: 3) { Benchmark.consume(MedusaContracts3.Admin.Products.Update.route) }
            Self.record("MedusaContracts3.Admin.Products.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts3.Admin.Products.Delete.route) }
        }
    }
#endif
