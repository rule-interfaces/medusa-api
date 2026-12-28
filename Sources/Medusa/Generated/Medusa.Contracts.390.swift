public import Medusa_Types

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
    public func get(
        _ query: MedusaContracts.API.Store.ProductTypes.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.ProductTypes.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductTypeResponse {
        try await self.contract.store.productTypes.get(id: self.id, query, headers)
    }
}
