#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Medusa_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MedusaContracts5.Admin.SalesChannels.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.SalesChannels.List.route) }
            Self.record("MedusaContracts5.Admin.SalesChannels.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.SalesChannels.Create.route) }
            Self.record("MedusaContracts5.Admin.SalesChannels.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.SalesChannels.Get.route) }
            Self.record("MedusaContracts5.Admin.SalesChannels.Update.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.SalesChannels.Update.route) }
            Self.record("MedusaContracts5.Admin.SalesChannels.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.SalesChannels.Delete.route) }
            Self.record("MedusaContracts5.Admin.SalesChannels.Products.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.SalesChannels.Products.route) }
            Self.record("MedusaContracts5.Admin.Search.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Search.Get.route) }
            Self.record("MedusaContracts5.Admin.SearchIndexes.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.SearchIndexes.Get.route) }
            Self.record("MedusaContracts5.Admin.SearchIndexes.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.SearchIndexes.Delete.route) }
            Self.record("MedusaContracts5.Admin.SearchIndexes.Reindex.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.SearchIndexes.Reindex.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptionTypes.List.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptionTypes.List.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptionTypes.Create.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptionTypes.Create.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptionTypes.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptionTypes.Get.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptionTypes.Update.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptionTypes.Update.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptionTypes.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptionTypes.Delete.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Create.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptions.Rules.Batch.Create.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptions.List.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptions.List.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptions.Create.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptions.Create.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptions.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptions.Get.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptions.Update.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptions.Update.route) }
            Self.record("MedusaContracts5.Admin.ShippingOptions.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingOptions.Delete.route) }
            Self.record("MedusaContracts5.Admin.ShippingProfiles.List.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingProfiles.List.route) }
            Self.record("MedusaContracts5.Admin.ShippingProfiles.Create.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingProfiles.Create.route) }
            Self.record("MedusaContracts5.Admin.ShippingProfiles.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingProfiles.Get.route) }
            Self.record("MedusaContracts5.Admin.ShippingProfiles.Update.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingProfiles.Update.route) }
            Self.record("MedusaContracts5.Admin.ShippingProfiles.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.ShippingProfiles.Delete.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.List.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.Create.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.Get.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.Update.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.Update.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.Delete.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.FulfillmentProviders.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.FulfillmentProviders.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.FulfillmentSets.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.FulfillmentSets.route) }
            Self.record("MedusaContracts5.Admin.StockLocations.SalesChannels.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.StockLocations.SalesChannels.route) }
            Self.record("MedusaContracts5.Admin.StoreCreditAccounts.Transactions.List.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.StoreCreditAccounts.Transactions.List.route) }
            Self.record("MedusaContracts5.Admin.StoreCreditAccounts.List.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.StoreCreditAccounts.List.route) }
            Self.record("MedusaContracts5.Admin.StoreCreditAccounts.Create.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.StoreCreditAccounts.Create.route) }
            Self.record("MedusaContracts5.Admin.StoreCreditAccounts.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.StoreCreditAccounts.Get.route) }
            Self.record("MedusaContracts5.Admin.StoreCreditAccounts.Credit.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.StoreCreditAccounts.Credit.route) }
            Self.record("MedusaContracts5.Admin.StoreCreditAccounts.Debit.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.StoreCreditAccounts.Debit.route) }
            Self.record("MedusaContracts5.Admin.Stores.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Stores.List.route) }
            Self.record("MedusaContracts5.Admin.Stores.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Stores.Get.route) }
            Self.record("MedusaContracts5.Admin.Stores.Update.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Stores.Update.route) }
            Self.record("MedusaContracts5.Admin.TaxProviders.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxProviders.List.route) }
            Self.record("MedusaContracts5.Admin.TaxRates.Rules.Create.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.TaxRates.Rules.Create.route) }
            Self.record("MedusaContracts5.Admin.TaxRates.Rules.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.TaxRates.Rules.Delete.route) }
            Self.record("MedusaContracts5.Admin.TaxRates.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRates.List.route) }
            Self.record("MedusaContracts5.Admin.TaxRates.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRates.Create.route) }
            Self.record("MedusaContracts5.Admin.TaxRates.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRates.Get.route) }
            Self.record("MedusaContracts5.Admin.TaxRates.Update.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRates.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MedusaContracts5.Admin.TaxRates.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRates.Delete.route) }
            Self.record("MedusaContracts5.Admin.TaxRegions.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRegions.List.route) }
            Self.record("MedusaContracts5.Admin.TaxRegions.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRegions.Create.route) }
            Self.record("MedusaContracts5.Admin.TaxRegions.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRegions.Get.route) }
            Self.record("MedusaContracts5.Admin.TaxRegions.Update.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRegions.Update.route) }
            Self.record("MedusaContracts5.Admin.TaxRegions.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.TaxRegions.Delete.route) }
            Self.record("MedusaContracts5.Admin.Translations.Batch.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Translations.Batch.Create.route) }
            Self.record("MedusaContracts5.Admin.Translations.Entities.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Translations.Entities.List.route) }
            Self.record("MedusaContracts5.Admin.Translations.Settings.Batch.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Translations.Settings.Batch.Create.route) }
            Self.record("MedusaContracts5.Admin.Translations.Settings.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Translations.Settings.Get.route) }
            Self.record("MedusaContracts5.Admin.Translations.Statistics.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Translations.Statistics.Get.route) }
            Self.record("MedusaContracts5.Admin.Translations.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Translations.List.route) }
            Self.record("MedusaContracts5.Admin.Uploads.PresignedUrls.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Uploads.PresignedUrls.Create.route) }
            Self.record("MedusaContracts5.Admin.Uploads.Create.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Uploads.Create.route) }
            Self.record("MedusaContracts5.Admin.Uploads.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Uploads.Get.route) }
            Self.record("MedusaContracts5.Admin.Uploads.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Uploads.Delete.route) }
            Self.record("MedusaContracts5.Admin.Users.Me.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Users.Me.Get.route) }
            Self.record("MedusaContracts5.Admin.Users.Me.Update.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Users.Me.Update.route) }
            Self.record("MedusaContracts5.Admin.Users.AuthProviders.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.AuthProviders.Get.route) }
            Self.record("MedusaContracts5.Admin.Users.Roles.List.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.Roles.List.route) }
            Self.record("MedusaContracts5.Admin.Users.Roles.Create.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.Roles.Create.route) }
            Self.record("MedusaContracts5.Admin.Users.Roles.DeleteIdRequest.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.Roles.DeleteIdRequest.route) }
            Self.record("MedusaContracts5.Admin.Users.Roles.DeleteIdRoleId.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.Roles.DeleteIdRoleId.route) }
            Self.record("MedusaContracts5.Admin.Users.List.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Users.List.route) }
            Self.record("MedusaContracts5.Admin.Users.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.Get.route) }
            Self.record("MedusaContracts5.Admin.Users.Update.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.Update.route) }
            Self.record("MedusaContracts5.Admin.Users.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Users.Delete.route) }
            Self.record("MedusaContracts5.Admin.Users.ResetPassword.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Users.ResetPassword.route) }
            Self.record("MedusaContracts5.Admin.Views.Entities.Get.route", expected: 2) { Benchmark.consume(MedusaContracts5.Admin.Views.Entities.Get.route) }
            Self.record("MedusaContracts5.Admin.Views.Columns.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Views.Columns.Get.route) }
            Self.record("MedusaContracts5.Admin.Views.Configurations.Active.Get.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Views.Configurations.Active.Get.route) }
            Self.record("MedusaContracts5.Admin.Views.Configurations.Active.Update.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Views.Configurations.Active.Update.route) }
            Self.record("MedusaContracts5.Admin.Views.Configurations.List.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Views.Configurations.List.route) }
            Self.record("MedusaContracts5.Admin.Views.Configurations.Create.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Views.Configurations.Create.route) }
            Self.record("MedusaContracts5.Admin.Views.Configurations.Get.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.Views.Configurations.Get.route) }
            Self.record("MedusaContracts5.Admin.Views.Configurations.Update.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.Views.Configurations.Update.route) }
            Self.record("MedusaContracts5.Admin.Views.Configurations.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.Views.Configurations.Delete.route) }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.Compensation.Retry.Create.route)
            }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.Steps.Failure.Create.route)
            }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.Steps.Success.Create.route)
            }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowId.route", expected: 4) {
                Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowId.route)
            }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowIdTransactionId.route", expected: 4) {
                Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.Subscribe.GetWorkflowIdTransactionId.route)
            }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.List.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.List.route) }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.GetId.route", expected: 3) { Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.GetId.route) }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.Cancel.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.Cancel.route) }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.Run.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.Run.route) }
            Self.record("MedusaContracts5.Admin.WorkflowsExecutions.GetWorkflowId.route", expected: 4) { Benchmark.consume(MedusaContracts5.Admin.WorkflowsExecutions.GetWorkflowId.route) }
        }
    }
#endif
