public import Medusa_Types

extension Medusa.Path.Store {
    public struct ProductTypes: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productTypes: Medusa.Path.Store.ProductTypes { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductTypes {
    public func list(
        _ query: MedusaContracts.API.Store.ProductTypes.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.ProductTypes.Request.ListHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreProductTypeListResponse {
        try await self.contract.store.productTypes.list(query, headers)
    }
}
