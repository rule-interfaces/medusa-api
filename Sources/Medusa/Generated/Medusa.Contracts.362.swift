public import Medusa_Types

extension Medusa.Path.Store {
    public struct Products: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var products: Medusa.Path.Store.Products { .init(contract: contract) }
}

extension Medusa.Path.Store.Products {
    public func list(
        _ query: MedusaContracts.API.Store.Products.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.Products.Request.ListHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductListResponse {
        try await self.contract.store.products.list(query, headers)
    }
}
