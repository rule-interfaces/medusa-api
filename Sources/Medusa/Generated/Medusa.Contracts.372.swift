public import Medusa_Types

extension Medusa.Path.Store.Cart {
    public struct LineItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Cart {
    public var lineItems: Medusa.Path.Store.Cart.LineItems { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Cart.LineItems {
    public func create(
        _ query: MedusaContracts.API.Store.Carts.LineItems.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Carts.LineItems.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Carts.LineItems.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.lineItems.create(id: self.id, query, headers, request)
    }
}
