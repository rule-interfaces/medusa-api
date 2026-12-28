public import Medusa_Types

extension Medusa.Path.Store {
    public struct Product: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func product(_ id: String) -> Medusa.Path.Store.Product { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Product {
    public func get(
        _ query: MedusaContracts.API.Store.Products.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Products.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductResponse {
        try await self.contract.store.products.get(id: self.id, query, headers)
    }
}
