public import Medusa_Types

extension Medusa.Path.Store.Cart {
    public struct LineItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let lineId: String
    }
}

extension Medusa.Path.Store.Cart {
    public func lineItem(_ lineId: String) -> Medusa.Path.Store.Cart.LineItem { .init(contract: contract, id: id, lineId: lineId) }
}

extension Medusa.Path.Store.Cart.LineItem {
    public func update(
        _ query: MedusaContracts.API.Store.Carts.LineItems.Request.UpdateQuery,
        _ headers: MedusaContracts.API.Store.Carts.LineItems.Request.UpdateHeaders,
        _ request: MedusaContracts.API.Store.Carts.LineItems.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.lineItems.update(id: self.id, lineId: self.lineId, query, headers, request)
    }

    public func delete(
        _ query: MedusaContracts.API.Store.Carts.LineItems.Request.DeleteQuery,
        _ headers: MedusaContracts.API.Store.Carts.LineItems.Request.DeleteHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.LineItems.Reply.Delete {
        try await self.contract.store.carts.lineItems.delete(id: self.id, lineId: self.lineId, query, headers)
    }
}
