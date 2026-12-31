public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ProductType: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func productType(_ id: String) -> Medusa.Path.Store.ProductType { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.ProductType {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreProductTypeResponse {
        try await self.contract.store.productTypes.get(
            id: self.id,
            MedusaContracts.API.Store.ProductTypes.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.ProductTypes.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
