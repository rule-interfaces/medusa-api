#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Medusa_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MedusaContracts4.Admin.Products.Batch.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Export.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.Export.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Import.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.Import.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Import.Confirm.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Import.Confirm.route) }
            Self.record("MedusaContracts4.Admin.Products.Imports.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.Imports.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Imports.Confirm.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Imports.Confirm.route) }
            Self.record("MedusaContracts4.Admin.Products.Images.Variants.Batch.Create.route", expected: 4) { Benchmark.consume(MedusaContracts4.Admin.Products.Images.Variants.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Options.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Options.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Options.List.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Options.List.route) }
            Self.record("MedusaContracts4.Admin.Products.Variants.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Variants.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Create.route", expected: 3) {
                Benchmark.consume(MedusaContracts4.Admin.Products.Variants.InventoryItems.Batch.Create.route)
            }
            Self.record("MedusaContracts4.Admin.Products.Variants.InventoryItems.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts4.Admin.Products.Variants.InventoryItems.Create.route)
            }
            Self.record("MedusaContracts4.Admin.Products.Variants.InventoryItems.Update.route", expected: 4) {
                Benchmark.consume(MedusaContracts4.Admin.Products.Variants.InventoryItems.Update.route)
            }
            Self.record("MedusaContracts4.Admin.Products.Variants.InventoryItems.Delete.route", expected: 4) {
                Benchmark.consume(MedusaContracts4.Admin.Products.Variants.InventoryItems.Delete.route)
            }
            Self.record("MedusaContracts4.Admin.Products.Variants.Images.Batch.Create.route", expected: 4) { Benchmark.consume(MedusaContracts4.Admin.Products.Variants.Images.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Variants.List.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Variants.List.route) }
            Self.record("MedusaContracts4.Admin.Products.Variants.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Variants.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Variants.Get.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Variants.Get.route) }
            Self.record("MedusaContracts4.Admin.Products.Variants.Update.route", expected: 4) { Benchmark.consume(MedusaContracts4.Admin.Products.Variants.Update.route) }
            Self.record("MedusaContracts4.Admin.Products.Variants.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Variants.Delete.route) }
            Self.record("MedusaContracts4.Admin.Products.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.List.route) }
            Self.record("MedusaContracts4.Admin.Products.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.Create.route) }
            Self.record("MedusaContracts4.Admin.Products.Get.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.Get.route) }
            Self.record("MedusaContracts4.Admin.Products.Update.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Products.Update.route) }
            Self.record("MedusaContracts4.Admin.Products.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Products.Delete.route) }
            Self.record("MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Get.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Promotions.RuleAttributeOptions.Get.route) }
            Self.record("MedusaContracts4.Admin.Promotions.RuleValueOptions.List.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Promotions.RuleValueOptions.List.route) }
            Self.record("MedusaContracts4.Admin.Promotions.BuyRules.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Promotions.BuyRules.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Promotions.Rules.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Promotions.Rules.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Promotions.TargetRules.Batch.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Promotions.TargetRules.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.Promotions.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Promotions.List.route) }
            Self.record("MedusaContracts4.Admin.Promotions.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Promotions.Create.route) }
            Self.record("MedusaContracts4.Admin.Promotions.GetIdQuery.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Promotions.GetIdQuery.route) }
            Self.record("MedusaContracts4.Admin.Promotions.Update.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Promotions.Update.route) }
            Self.record("MedusaContracts4.Admin.Promotions.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Promotions.Delete.route) }
            Self.record("MedusaContracts4.Admin.Promotions.GetIdRuleType.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Promotions.GetIdRuleType.route) }
            Self.record("MedusaContracts4.Admin.PropertyLabels.Batch.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.PropertyLabels.Batch.Create.route) }
            Self.record("MedusaContracts4.Admin.PropertyLabels.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.PropertyLabels.List.route) }
            Self.record("MedusaContracts4.Admin.PropertyLabels.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.PropertyLabels.Create.route) }
            Self.record("MedusaContracts4.Admin.PropertyLabels.Get.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.PropertyLabels.Get.route) }
            Self.record("MedusaContracts4.Admin.PropertyLabels.Update.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.PropertyLabels.Update.route) }
            Self.record("MedusaContracts4.Admin.PropertyLabels.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.PropertyLabels.Delete.route) }
            Self.record("MedusaContracts4.Admin.RefundReasons.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.RefundReasons.List.route) }
            Self.record("MedusaContracts4.Admin.RefundReasons.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.RefundReasons.Create.route) }
            Self.record("MedusaContracts4.Admin.RefundReasons.Get.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.RefundReasons.Get.route) }
            Self.record("MedusaContracts4.Admin.RefundReasons.Update.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.RefundReasons.Update.route) }
            Self.record("MedusaContracts4.Admin.RefundReasons.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.RefundReasons.Delete.route) }
            Self.record("MedusaContracts4.Admin.Regions.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Regions.List.route) }
            Self.record("MedusaContracts4.Admin.Regions.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Regions.Create.route) }
            Self.record("MedusaContracts4.Admin.Regions.Get.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Regions.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MedusaContracts4.Admin.Regions.Update.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Regions.Update.route) }
            Self.record("MedusaContracts4.Admin.Regions.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Regions.Delete.route) }
            Self.record("MedusaContracts4.Admin.Reservations.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Reservations.List.route) }
            Self.record("MedusaContracts4.Admin.Reservations.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Reservations.Create.route) }
            Self.record("MedusaContracts4.Admin.Reservations.Get.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Reservations.Get.route) }
            Self.record("MedusaContracts4.Admin.Reservations.Update.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Reservations.Update.route) }
            Self.record("MedusaContracts4.Admin.Reservations.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Reservations.Delete.route) }
            Self.record("MedusaContracts4.Admin.ReturnReasons.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.ReturnReasons.List.route) }
            Self.record("MedusaContracts4.Admin.ReturnReasons.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.ReturnReasons.Create.route) }
            Self.record("MedusaContracts4.Admin.ReturnReasons.Get.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.ReturnReasons.Get.route) }
            Self.record("MedusaContracts4.Admin.ReturnReasons.Update.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.ReturnReasons.Update.route) }
            Self.record("MedusaContracts4.Admin.ReturnReasons.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.ReturnReasons.Delete.route) }
            Self.record("MedusaContracts4.Admin.Returns.DismissItems.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.DismissItems.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.DismissItems.Update.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.DismissItems.Update.route) }
            Self.record("MedusaContracts4.Admin.Returns.DismissItems.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.DismissItems.Delete.route) }
            Self.record("MedusaContracts4.Admin.Returns.Receive.Confirm.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.Receive.Confirm.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.Receive.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.Receive.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.Receive.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.Receive.Delete.route) }
            Self.record("MedusaContracts4.Admin.Returns.ReceiveItems.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.ReceiveItems.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.ReceiveItems.Update.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.ReceiveItems.Update.route) }
            Self.record("MedusaContracts4.Admin.Returns.ReceiveItems.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.ReceiveItems.Delete.route) }
            Self.record("MedusaContracts4.Admin.Returns.Request.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.Request.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.Request.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.Request.Delete.route) }
            Self.record("MedusaContracts4.Admin.Returns.RequestItems.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.RequestItems.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.RequestItems.Update.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.RequestItems.Update.route) }
            Self.record("MedusaContracts4.Admin.Returns.RequestItems.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.RequestItems.Delete.route) }
            Self.record("MedusaContracts4.Admin.Returns.ShippingMethod.Create.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.ShippingMethod.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.ShippingMethod.Update.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.ShippingMethod.Update.route) }
            Self.record("MedusaContracts4.Admin.Returns.ShippingMethod.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.ShippingMethod.Delete.route) }
            Self.record("MedusaContracts4.Admin.Returns.List.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Returns.List.route) }
            Self.record("MedusaContracts4.Admin.Returns.Create.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Returns.Create.route) }
            Self.record("MedusaContracts4.Admin.Returns.Get.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Returns.Get.route) }
            Self.record("MedusaContracts4.Admin.Returns.Update.route", expected: 2) { Benchmark.consume(MedusaContracts4.Admin.Returns.Update.route) }
            Self.record("MedusaContracts4.Admin.Returns.Cancel.route", expected: 3) { Benchmark.consume(MedusaContracts4.Admin.Returns.Cancel.route) }
        }
    }
#endif
