#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Medusa_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Confirm.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Confirm.Create.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Items.Item.Update.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Items.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Items.Create.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Items.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Items.Update.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Items.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Items.Delete.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Create.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Promotions.Delete.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Request.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Request.Create.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Update.route", expected: 4) {
                Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Update.route)
            }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Delete.route", expected: 4) {
                Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Method.Delete.route)
            }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Create.route", expected: 4) {
                Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Create.route)
            }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Update.route", expected: 4) {
                Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Update.route)
            }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Delete.route", expected: 4) {
                Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.ShippingMethods.Delete.route)
            }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Create.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Edit.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Edit.Delete.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.List.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Create.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Get.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Update.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Update.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.Delete.route) }
            Self.record("MedusaContracts2.Admin.DraftOrders.ConvertToOrder.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.DraftOrders.ConvertToOrder.route) }
            Self.record("MedusaContracts2.Admin.Events.Delivered.Payload.Get.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Events.Delivered.Payload.Get.route) }
            Self.record("MedusaContracts2.Admin.Events.Delivered.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Delivered.List.route) }
            Self.record("MedusaContracts2.Admin.Events.Delivered.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Delivered.Get.route) }
            Self.record("MedusaContracts2.Admin.Events.Failed.Discard.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Failed.Discard.Create.route) }
            Self.record("MedusaContracts2.Admin.Events.Failed.Retry.Preview.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Failed.Retry.Preview.Create.route) }
            Self.record("MedusaContracts2.Admin.Events.Failed.Retry.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Failed.Retry.Create.route) }
            Self.record("MedusaContracts2.Admin.Events.Failed.Payload.Get.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Events.Failed.Payload.Get.route) }
            Self.record("MedusaContracts2.Admin.Events.Failed.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Failed.List.route) }
            Self.record("MedusaContracts2.Admin.Events.Failed.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Failed.Get.route) }
            Self.record("MedusaContracts2.Admin.Events.Queue.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Queue.List.route) }
            Self.record("MedusaContracts2.Admin.Events.Subscribers.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Subscribers.List.route) }
            Self.record("MedusaContracts2.Admin.Events.Summary.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Events.Summary.Get.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Inbound.Items.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Inbound.Items.Create.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Inbound.Items.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Inbound.Items.Update.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Inbound.Items.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Inbound.Items.Delete.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Create.route", expected: 3) {
                Benchmark.consume(MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Create.route)
            }
            Self.record("MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Update.route", expected: 3) {
                Benchmark.consume(MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Update.route)
            }
            Self.record("MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Delete.route", expected: 3) {
                Benchmark.consume(MedusaContracts2.Admin.Exchanges.Inbound.ShippingMethod.Delete.route)
            }
            Self.record("MedusaContracts2.Admin.Exchanges.Outbound.Items.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Outbound.Items.Create.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Outbound.Items.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Outbound.Items.Update.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Outbound.Items.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Outbound.Items.Delete.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Create.route", expected: 3) {
                Benchmark.consume(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Create.route)
            }
            Self.record("MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Update.route", expected: 3) {
                Benchmark.consume(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Update.route)
            }
            Self.record("MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Delete.route", expected: 3) {
                Benchmark.consume(MedusaContracts2.Admin.Exchanges.Outbound.ShippingMethod.Delete.route)
            }
            Self.record("MedusaContracts2.Admin.Exchanges.Request.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Request.Create.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Request.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Request.Delete.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.List.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Create.route) }
            Self.record("MedusaContracts2.Admin.Exchanges.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MedusaContracts2.Admin.Exchanges.Cancel.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Exchanges.Cancel.route) }
            Self.record("MedusaContracts2.Admin.FeatureFlags.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.FeatureFlags.Get.route) }
            Self.record("MedusaContracts2.Admin.FulfillmentProviders.Options.List.route", expected: 4) { Benchmark.consume(MedusaContracts2.Admin.FulfillmentProviders.Options.List.route) }
            Self.record("MedusaContracts2.Admin.FulfillmentProviders.List.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.FulfillmentProviders.List.route) }
            Self.record("MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Create.route", expected: 4) { Benchmark.consume(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Create.route) }
            Self.record("MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Get.route", expected: 4) { Benchmark.consume(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Get.route) }
            Self.record("MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Update.route", expected: 4) { Benchmark.consume(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Update.route) }
            Self.record("MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Delete.route", expected: 4) { Benchmark.consume(MedusaContracts2.Admin.FulfillmentSets.ServiceZones.Delete.route) }
            Self.record("MedusaContracts2.Admin.FulfillmentSets.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.FulfillmentSets.Delete.route) }
            Self.record("MedusaContracts2.Admin.Fulfillments.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Fulfillments.Create.route) }
            Self.record("MedusaContracts2.Admin.Fulfillments.Cancel.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Fulfillments.Cancel.route) }
            Self.record("MedusaContracts2.Admin.Fulfillments.Shipment.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Fulfillments.Shipment.route) }
            Self.record("MedusaContracts2.Admin.GiftCards.Orders.Get.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.GiftCards.Orders.Get.route) }
            Self.record("MedusaContracts2.Admin.GiftCards.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.GiftCards.List.route) }
            Self.record("MedusaContracts2.Admin.GiftCards.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.GiftCards.Create.route) }
            Self.record("MedusaContracts2.Admin.GiftCards.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.GiftCards.Get.route) }
            Self.record("MedusaContracts2.Admin.GiftCards.Update.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.GiftCards.Update.route) }
            Self.record("MedusaContracts2.Admin.Index.Details.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Index.Details.Get.route) }
            Self.record("MedusaContracts2.Admin.Index.Sync.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Index.Sync.Create.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.Export.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.Export.Create.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.CreateRequest.route", expected: 2) {
                Benchmark.consume(MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.CreateRequest.route)
            }
            Self.record("MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.CreateId.route", expected: 3) {
                Benchmark.consume(MedusaContracts2.Admin.InventoryItems.LocationLevels.Batch.CreateId.route)
            }
            Self.record("MedusaContracts2.Admin.InventoryItems.LocationLevels.List.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.LocationLevels.List.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.LocationLevels.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.LocationLevels.Create.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.LocationLevels.Update.route", expected: 4) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.LocationLevels.Update.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.LocationLevels.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.LocationLevels.Delete.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.List.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.Create.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.Get.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.Update.route) }
            Self.record("MedusaContracts2.Admin.InventoryItems.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.InventoryItems.Delete.route) }
            Self.record("MedusaContracts2.Admin.Invites.Accept.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Invites.Accept.Create.route) }
            Self.record("MedusaContracts2.Admin.Invites.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Invites.List.route) }
            Self.record("MedusaContracts2.Admin.Invites.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Invites.Create.route) }
            Self.record("MedusaContracts2.Admin.Invites.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Invites.Get.route) }
            Self.record("MedusaContracts2.Admin.Invites.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Invites.Delete.route) }
            Self.record("MedusaContracts2.Admin.Invites.Resend.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Invites.Resend.route) }
            Self.record("MedusaContracts2.Admin.Layouts.Configurations.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Layouts.Configurations.List.route) }
            Self.record("MedusaContracts2.Admin.Layouts.Configuration.Get.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Layouts.Configuration.Get.route) }
            Self.record("MedusaContracts2.Admin.Layouts.Configuration.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Layouts.Configuration.Update.route) }
            Self.record("MedusaContracts2.Admin.Layouts.Configuration.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.Layouts.Configuration.Delete.route) }
            Self.record("MedusaContracts2.Admin.Locales.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Locales.List.route) }
            Self.record("MedusaContracts2.Admin.Locales.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Locales.Get.route) }
            Self.record("MedusaContracts2.Admin.Modules.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Modules.Get.route) }
            Self.record("MedusaContracts2.Admin.Notifications.List.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Notifications.List.route) }
            Self.record("MedusaContracts2.Admin.Notifications.Get.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.Notifications.Get.route) }
            Self.record("MedusaContracts2.Admin.OrderChanges.Update.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.OrderChanges.Update.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.Items.Item.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Items.Item.Update.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.Items.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Items.Create.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.Items.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Items.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("MedusaContracts2.Admin.OrderEdits.Items.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Items.Delete.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.ShippingMethod.Create.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.ShippingMethod.Create.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.ShippingMethod.Update.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.ShippingMethod.Update.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.ShippingMethod.Delete.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.ShippingMethod.Delete.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.Create.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Create.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.Delete.route", expected: 2) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Delete.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.Confirm.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Confirm.route) }
            Self.record("MedusaContracts2.Admin.OrderEdits.Request.route", expected: 3) { Benchmark.consume(MedusaContracts2.Admin.OrderEdits.Request.route) }
        }
    }
#endif
