public import Medusa_Types

extension Medusa.Path.Store.Cart {
    public struct GiftCards: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Cart {
    public var giftCards: Medusa.Path.Store.Cart.GiftCards { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Cart.GiftCards {
    public func create(
        _ query: MedusaContracts.API.Store.Carts.GiftCards.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Carts.GiftCards.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.giftCards.create(id: self.id, query, headers, request)
    }

    public func delete(
        _ query: MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteQuery,
        _ headers: MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders,
        _ request: MedusaContracts.API.Store.Carts.GiftCards.Request.Delete
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.giftCards.delete(id: self.id, query, headers, request)
    }
}
