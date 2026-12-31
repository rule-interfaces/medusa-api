public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ProductOption: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func productOption(_ id: String) -> Medusa.Path.Store.ProductOption { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.ProductOption {
    public func get(locale: String? = nil, fields: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreProductOptionResponse {
        try await self.contract.store.productOptions.get(
            id: self.id,
            MedusaContracts.API.Store.ProductOptions.Request.GetQuery(locale: locale, fields: fields),
            MedusaContracts.API.Store.ProductOptions.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
