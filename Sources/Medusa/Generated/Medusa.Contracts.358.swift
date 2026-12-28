public import Medusa_Types

extension Medusa.Path.Store {
    public struct ProductOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productOptions: Medusa.Path.Store.ProductOptions { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductOptions {
    public func list(
        _ query: MedusaContracts.API.Store.ProductOptions.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.ProductOptions.Request.ListHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.ProductOptions.Reply.List {
        try await self.contract.store.productOptions.list(query, headers)
    }
}
