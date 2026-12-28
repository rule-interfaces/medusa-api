public import JSON
public import Medusa_Contracts_3
public import Medusa_Types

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

    public func markAsDelivered(
        _ query: MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDeliveredQuery,
        _ request: MedusaContracts3.Admin.Orders.Fulfillments.Request.MarkAsDelivered
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.fulfillments.markAsDelivered(id: self.id, fulfillmentId: self.fulfillmentId, query, request)
    }

    public func shipments(
        _ query: MedusaContracts3.Admin.Orders.Fulfillments.Request.ShipmentsQuery,
        _ request: MedusaContracts3.Admin.Orders.Fulfillments.Request.Shipments
    ) async throws(Medusa.Failure) -> Medusa.AdminOrderResponse {
        try await self.contract.admin.orders.fulfillments.shipments(id: self.id, fulfillmentId: self.fulfillmentId, query, request)
    }
}
