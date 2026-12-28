public import Medusa_Types

extension Medusa.Path.Store {
    public struct ProductCategories: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productCategories: Medusa.Path.Store.ProductCategories { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductCategories {
    public func list(
        _ query: MedusaContracts.API.Store.ProductCategories.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.ProductCategories.Request.ListHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductCategoryListResponse {
        try await self.contract.store.productCategories.list(query, headers)
    }
}
