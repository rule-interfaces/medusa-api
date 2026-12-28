public import Medusa_Types

extension Medusa.Path.Store.Cart {
    public struct Promotions: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Cart {
    public var promotions: Medusa.Path.Store.Cart.Promotions { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Cart.Promotions {
    public func create(
        _ query: MedusaContracts.API.Store.Carts.Promotions.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Carts.Promotions.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.promotions.create(id: self.id, query, headers, request)
    }

    public func delete(
        _ query: MedusaContracts.API.Store.Carts.Promotions.Request.DeleteQuery,
        _ headers: MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders,
        _ request: MedusaContracts.API.Store.Carts.Promotions.Request.Delete
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Promotions.Reply.Delete {
        try await self.contract.store.carts.promotions.delete(id: self.id, query, headers, request)
    }
}
