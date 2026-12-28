public import Medusa_Types

extension Medusa.Path.Store {
    public struct ProductTags: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productTags: Medusa.Path.Store.ProductTags { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductTags {
    public func list(
        _ query: MedusaContracts.API.Store.ProductTags.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.ProductTags.Request.ListHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductTagListResponse {
        try await self.contract.store.productTags.list(query, headers)
    }
}
