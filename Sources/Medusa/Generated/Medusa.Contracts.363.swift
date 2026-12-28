public import Medusa_Types

extension Medusa.Path.Store {
    public struct Regions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var regions: Medusa.Path.Store.Regions { .init(contract: contract) }
}

extension Medusa.Path.Store.Regions {
    public func list(
        _ query: MedusaContracts.API.Store.Regions.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.Regions.Request.ListHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.Regions.Reply.List {
        try await self.contract.store.regions.list(query, headers)
    }
}
