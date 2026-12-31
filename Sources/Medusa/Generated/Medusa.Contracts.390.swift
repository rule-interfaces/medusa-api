public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Product: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func product(_ id: String) -> Medusa.Path.Store.Product { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Product {
    public func get(
        fields: String? = nil,
        regionId: String? = nil,
        countryCode: String? = nil,
        province: String? = nil,
        cartId: String? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreProductResponse {
        try await self.contract.store.products.get(
            id: self.id,
            MedusaContracts.API.Store.Products.Request.GetQuery(fields: fields, regionId: regionId, countryCode: countryCode, province: province, cartId: cartId, locale: locale),
            MedusaContracts.API.Store.Products.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
