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
    public func create(promoCodes: [String], fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.promotions.create(
            id: self.id,
            MedusaContracts.API.Store.Carts.Promotions.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.Promotions.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.Promotions.Request.Create(promoCodes: promoCodes)
        )
    }

    public func delete(
        promoCodes: [String],
        fields: String? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Carts.Promotions.Reply.Delete {
        try await self.contract.store.carts.promotions.delete(
            id: self.id,
            MedusaContracts.API.Store.Carts.Promotions.Request.DeleteQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Carts.Promotions.Request.DeleteHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.Carts.Promotions.Request.Delete(promoCodes: promoCodes)
        )
    }
}
