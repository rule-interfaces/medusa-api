public import Medusa_Types

extension Medusa.Path.Store {
    public struct ProductVariants: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productVariants: Medusa.Path.Store.ProductVariants { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductVariants {
    public func list(
        _ query: MedusaContracts.API.Store.ProductVariants.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.ProductVariants.Request.ListHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.ProductVariants.Reply.List {
        try await self.contract.store.productVariants.list(query, headers)
    }
}
