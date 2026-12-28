public import Medusa_Types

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
        _ query: MedusaContracts.API.Store.ProductCategories.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.ProductCategories.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductCategoryResponse {
        try await self.contract.store.productCategories.get(id: self.id, query, headers)
    }
}
