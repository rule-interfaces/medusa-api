public import Medusa_Types

extension Medusa.Path.Store.Order.Transfer {
    public struct Cancel: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order.Transfer {
    public var cancel: Medusa.Path.Store.Order.Transfer.Cancel { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Order.Transfer.Cancel {
    public func create(
        _ query: MedusaContracts.API.Store.Orders.Transfer.Cancel.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Orders.Transfer.Cancel.Request.CreateHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreOrderResponse {
        try await self.contract.store.orders.transfer.cancel.create(id: self.id, query, headers)
    }
}
