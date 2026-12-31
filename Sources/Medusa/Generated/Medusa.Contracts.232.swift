public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_2

extension Medusa.Path.Admin.Order {
    public struct Fulfillment: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let fulfillmentId: String
    }
}

extension Medusa.Path.Admin.Order {
    public func fulfillment(_ fulfillmentId: String) -> Medusa.Path.Admin.Order.Fulfillment { .init(contract: contract, id: id, fulfillmentId: fulfillmentId) }
}

extension Medusa.Path.Admin.Order.Fulfillment {
    public func cancel(noNotification: Bool? = nil, additionalData: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.fulfillments.cancel(
            id: self.id,
            fulfillmentId: self.fulfillmentId,
            MedusaContracts3.Admin.Orders.Fulfillments.Request.Cancel(noNotification: noNotification, additionalData: additionalData)
        )
    }

    public func markAsDelivered(fields: String? = nil, version: Double? = nil, noNotification: Bool? = nil) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.fulfillments.markAsDelivered(
            id: self.id,
            fulfillmentId: self.fulfillmentId,
            MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDeliveredQuery(fields: fields, version: version),
            MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDelivered(noNotification: noNotification)
        )
    }

    public func shipments(
        items: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Items],
        metadata: JSON,
        fields: String? = nil,
        version: Double? = nil,
        labels: [MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments.Labels]? = nil,
        noNotification: Bool? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.fulfillments.shipments(
            id: self.id,
            fulfillmentId: self.fulfillmentId,
            MedusaContracts3.Admin.Orders.Fulfillments.Request.ShipmentsQuery(fields: fields, version: version),
            MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments(items: items, metadata: metadata, labels: labels, noNotification: noNotification, additionalData: additionalData)
        )
    }
}
