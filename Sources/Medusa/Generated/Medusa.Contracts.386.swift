public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ProductCategory: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func productCategory(_ id: String) -> Medusa.Path.Store.ProductCategory { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.ProductCategory {
    public func get(
        fields: String? = nil,
        includeAncestorsTree: Bool? = nil,
        includeDescendantsTree: Bool? = nil,
        locale: String? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreProductCategoryResponse {
        try await self.contract.store.productCategories.get(
            id: self.id,
            MedusaContracts.API.Store.ProductCategories.Request.GetQuery(fields: fields, includeAncestorsTree: includeAncestorsTree, includeDescendantsTree: includeDescendantsTree, locale: locale),
            MedusaContracts.API.Store.ProductCategories.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
