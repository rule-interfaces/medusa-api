public import Medusa_Types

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
    public func get(
        _ query: MedusaContracts.API.Store.ProductOptions.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.ProductOptions.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductOptionResponse {
        try await self.contract.store.productOptions.get(id: self.id, query, headers)
    }
}
