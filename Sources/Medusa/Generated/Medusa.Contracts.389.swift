public import Medusa_Types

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
    public func get(
        _ query: MedusaContracts.API.Store.ProductTags.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.ProductTags.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductTagResponse {
        try await self.contract.store.productTags.get(id: self.id, query, headers)
    }
}
