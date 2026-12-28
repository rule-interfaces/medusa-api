public import Medusa_Types

extension Medusa.Path.Store.Order.Transfer {
    public struct Request: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var request: Medusa.Path.Store.Order.Transfer.Request { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Request {
    public func create(
        _ query: MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Orders.Transfer.Request.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Orders.Transfer.Request.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.request.create(id: self.id, query, headers, request)
    }
}
