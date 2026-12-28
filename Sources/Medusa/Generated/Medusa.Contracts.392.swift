public import Medusa_Types

extension Medusa.Path.Store {
    public struct Region: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func region(_ id: String) -> Medusa.Path.Store.Region { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.Region {
    public func get(
        _ query: MedusaContracts.API.Store.Regions.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Regions.Request.GetHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Regions.Reply.Get {
        try await self.contract.store.regions.get(id: self.id, query, headers)
    }
}
