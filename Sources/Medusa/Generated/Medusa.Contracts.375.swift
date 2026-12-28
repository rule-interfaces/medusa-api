public import Medusa_Types

extension Medusa.Path.Store {
    public struct Collection: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func collection(_ id: String) -> Medusa.Path.Store.Collection { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Collection {
    public func get(
        _ query: MedusaContracts.API.Store.Collections.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Collections.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreCollectionResponse {
        try await self.contract.store.collections.get(id: self.id, query, headers)
    }
}
