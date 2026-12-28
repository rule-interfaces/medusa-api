public import Medusa_Types

extension Medusa.Path.Store {
    public struct Returns: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var returns: Medusa.Path.Store.Returns { .init(contract: contract) }
}

extension Medusa.Path.Store.Returns {
    public func create(
        _ query: MedusaContracts.API.Store.Returns.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Returns.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Returns.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreReturnResponse {
        try await self.contract.store.returns.create(query, headers, request)
    }
}
