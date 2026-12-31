public import Medusa_Types

extension Medusa.Path.Store {
    public struct Search: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var search: Medusa.Path.Store.Search { .init(contract: contract) }
}

extension Medusa.Path.Store.Search {
    public func create(
        _ query: MedusaContracts.API.Store.Search.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Search.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Search.Request.CreateBody
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Search.Reply.Create {
        try await self.contract.store.search.create(query, headers, request)
    }
}
