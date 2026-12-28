public import Medusa_Types

extension Medusa.Path.Store.Order.Transfer {
    public struct Decline: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var decline: Medusa.Path.Store.Order.Transfer.Decline { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Decline {
    public func create(
        _ query: MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Orders.Transfer.Decline.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Orders.Transfer.Decline.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.decline.create(id: self.id, query, headers, request)
    }
}
