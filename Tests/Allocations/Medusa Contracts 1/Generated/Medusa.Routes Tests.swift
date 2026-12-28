#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Medusa_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MedusaContracts1.Admin.ApiKeys.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.ApiKeys.List.route) }
            Self.record("MedusaContracts1.Admin.ApiKeys.Create.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.ApiKeys.Create.route) }
            Self.record("MedusaContracts1.Admin.ApiKeys.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.ApiKeys.Get.route) }
            Self.record("MedusaContracts1.Admin.ApiKeys.Update.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.ApiKeys.Update.route) }
            Self.record("MedusaContracts1.Admin.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.ApiKeys.Delete.route) }
            Self.record("MedusaContracts1.Admin.ApiKeys.Revoke.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.ApiKeys.Revoke.route) }
            Self.record("MedusaContracts1.Admin.ApiKeys.SalesChannels.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.ApiKeys.SalesChannels.route) }
            Self.record("MedusaContracts1.Admin.AuditLogs.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.AuditLogs.List.route) }
            Self.record("MedusaContracts1.Admin.AuditLogs.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.AuditLogs.Get.route) }
            Self.record("MedusaContracts1.Admin.Campaigns.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Campaigns.List.route) }
            Self.record("MedusaContracts1.Admin.Campaigns.Create.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Campaigns.Create.route) }
            Self.record("MedusaContracts1.Admin.Campaigns.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Campaigns.Get.route) }
            Self.record("MedusaContracts1.Admin.Campaigns.Update.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Campaigns.Update.route) }
            Self.record("MedusaContracts1.Admin.Campaigns.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Campaigns.Delete.route) }
            Self.record("MedusaContracts1.Admin.Campaigns.Promotions.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Campaigns.Promotions.route) }
            Self.record("MedusaContracts1.Admin.Claims.ClaimItems.Create.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.ClaimItems.Create.route) }
            Self.record("MedusaContracts1.Admin.Claims.ClaimItems.Update.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.ClaimItems.Update.route) }
            Self.record("MedusaContracts1.Admin.Claims.ClaimItems.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.ClaimItems.Delete.route) }
            Self.record("MedusaContracts1.Admin.Claims.Inbound.Items.Create.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Inbound.Items.Create.route) }
            Self.record("MedusaContracts1.Admin.Claims.Inbound.Items.Update.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Inbound.Items.Update.route) }
            Self.record("MedusaContracts1.Admin.Claims.Inbound.Items.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Inbound.Items.Delete.route) }
            Self.record("MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Create.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Create.route) }
            Self.record("MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Update.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Update.route) }
            Self.record("MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Delete.route) }
            Self.record("MedusaContracts1.Admin.Claims.Outbound.Items.Create.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Outbound.Items.Create.route) }
            Self.record("MedusaContracts1.Admin.Claims.Outbound.Items.Update.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Outbound.Items.Update.route) }
            Self.record("MedusaContracts1.Admin.Claims.Outbound.Items.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Outbound.Items.Delete.route) }
            Self.record("MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Create.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Create.route) }
            Self.record("MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Update.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Update.route) }
            Self.record("MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Delete.route) }
            Self.record("MedusaContracts1.Admin.Claims.Request.Create.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Request.Create.route) }
            Self.record("MedusaContracts1.Admin.Claims.Request.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Request.Delete.route) }
            Self.record("MedusaContracts1.Admin.Claims.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Claims.List.route) }
            Self.record("MedusaContracts1.Admin.Claims.Create.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Claims.Create.route) }
            Self.record("MedusaContracts1.Admin.Claims.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Claims.Get.route) }
            Self.record("MedusaContracts1.Admin.Claims.Cancel.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Claims.Cancel.route) }
            Self.record("MedusaContracts1.Admin.Collections.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Collections.List.route) }
            Self.record("MedusaContracts1.Admin.Collections.Create.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Collections.Create.route) }
            Self.record("MedusaContracts1.Admin.Collections.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Collections.Get.route) }
            Self.record("MedusaContracts1.Admin.Collections.Update.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Collections.Update.route) }
            Self.record("MedusaContracts1.Admin.Collections.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Collections.Delete.route) }
            Self.record("MedusaContracts1.Admin.Collections.Products.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Collections.Products.route) }
            Self.record("MedusaContracts1.Admin.Currencies.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Currencies.List.route) }
            Self.record("MedusaContracts1.Admin.Currencies.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Currencies.Get.route) }
            Self.record("MedusaContracts1.Admin.CustomerGroups.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.CustomerGroups.List.route) }
            Self.record("MedusaContracts1.Admin.CustomerGroups.Create.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.CustomerGroups.Create.route) }
            Self.record("MedusaContracts1.Admin.CustomerGroups.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.CustomerGroups.Get.route) }
            Self.record("MedusaContracts1.Admin.CustomerGroups.Update.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.CustomerGroups.Update.route) }
            Self.record("MedusaContracts1.Admin.CustomerGroups.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.CustomerGroups.Delete.route) }
            Self.record("MedusaContracts1.Admin.CustomerGroups.Customers.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.CustomerGroups.Customers.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MedusaContracts1.Admin.Customers.Export.Create.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Customers.Export.Create.route) }
            Self.record("MedusaContracts1.Admin.Customers.Addresses.List.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Customers.Addresses.List.route) }
            Self.record("MedusaContracts1.Admin.Customers.Addresses.Create.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Customers.Addresses.Create.route) }
            Self.record("MedusaContracts1.Admin.Customers.Addresses.Get.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Customers.Addresses.Get.route) }
            Self.record("MedusaContracts1.Admin.Customers.Addresses.Update.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Customers.Addresses.Update.route) }
            Self.record("MedusaContracts1.Admin.Customers.Addresses.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Customers.Addresses.Delete.route) }
            Self.record("MedusaContracts1.Admin.Customers.List.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Customers.List.route) }
            Self.record("MedusaContracts1.Admin.Customers.Create.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Customers.Create.route) }
            Self.record("MedusaContracts1.Admin.Customers.Get.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Customers.Get.route) }
            Self.record("MedusaContracts1.Admin.Customers.Update.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Customers.Update.route) }
            Self.record("MedusaContracts1.Admin.Customers.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts1.Admin.Customers.Delete.route) }
            Self.record("MedusaContracts1.Admin.Customers.CustomerGroups.route", expected: 3) { Benchmark.consume(MedusaContracts1.Admin.Customers.CustomerGroups.route) }
        }
    }
#endif
