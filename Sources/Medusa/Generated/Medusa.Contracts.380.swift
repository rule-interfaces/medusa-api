public import Medusa_Types

extension Medusa.Path.Store.Order.Transfer {
    public struct Accept: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var accept: Medusa.Path.Store.Order.Transfer.Accept { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Accept {
    public func create(
        _ query: MedusaContracts.API.Store.Orders.Transfer.Accept.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Orders.Transfer.Accept.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Orders.Transfer.Accept.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.accept.create(id: self.id, query, headers, request)
    }
}
