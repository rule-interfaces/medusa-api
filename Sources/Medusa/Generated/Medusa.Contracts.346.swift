public import Medusa_Types

extension Medusa.Path.Store {
    public struct Collections: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var collections: Medusa.Path.Store.Collections { .init(contract: contract) }
}

extension Medusa.Path.Store.Collections {
    public func list(
        _ query: MedusaContracts.API.Store.Collections.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.Collections.Request.ListHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Collections.Reply.List {
        try await self.contract.store.collections.list(query, headers)
    }
}
