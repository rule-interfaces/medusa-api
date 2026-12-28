public import Medusa_Types

extension Medusa.Path.Store {
    public struct Order: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func order(_ id: String) -> Medusa.Path.Store.Order { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order {
    public func get(
        _ query: MedusaContracts.API.Store.Orders.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Orders.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.get(id: self.id, query, headers)
    }
}
