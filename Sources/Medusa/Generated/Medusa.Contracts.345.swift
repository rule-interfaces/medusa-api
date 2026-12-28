public import Medusa_Types

extension Medusa.Path.Store {
    public struct Carts: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var carts: Medusa.Path.Store.Carts { .init(contract: contract) }
}

extension Medusa.Path.Store.Carts {
    public func create(
        _ query: MedusaContracts.API.Store.Carts.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.Carts.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.Carts.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StoreCartResponse {
        try await self.contract.store.carts.create(query, headers, request)
    }
}
