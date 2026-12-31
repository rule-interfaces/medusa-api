public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ProductTag: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func productTag(_ id: String) -> Medusa.Path.Store.ProductTag { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.ProductTag {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreProductTagResponse {
        try await self.contract.store.productTags.get(
            id: self.id,
            MedusaContracts.API.Store.ProductTags.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.ProductTags.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
