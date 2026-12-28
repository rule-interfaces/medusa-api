public import Medusa_Types

extension Medusa.Path.Store {
    public struct Orders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var orders: Medusa.Path.Store.Orders { .init(contract: contract) }
}

extension Medusa.Path.Store.Orders {
    public func list(
        _ query: MedusaContracts.API.Store.Orders.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.Orders.Request.ListHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Orders.Reply.List {
        try await self.contract.store.orders.list(query, headers)
    }
}
