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
    public func create(code: String, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.giftCards.create(
            id: self.id,
            MedusaContracts.API.Store.Carts.GiftCards.Request.CreateQuery(locale: locale),
            MedusaContracts.API.Store.Carts.GiftCards.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.GiftCards.Request.Create(code: code)
        )
    }

    public func delete(code: String, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.giftCards.delete(
            id: self.id,
            MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteQuery(locale: locale),
            MedusaContracts.API.Store.Carts.GiftCards.Request.DeleteHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.GiftCards.Request.Delete(code: code)
        )
    }
}
