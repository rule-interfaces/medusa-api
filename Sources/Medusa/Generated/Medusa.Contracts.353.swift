public import Medusa_Types

extension Medusa.Path.Store {
    public struct Locales: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var locales: Medusa.Path.Store.Locales { .init(contract: contract) }
}

extension Medusa.Path.Store.Locales {
    public func get(
        _ query: MedusaContracts.API.Store.Locales.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Locales.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreLocaleListResponse {
        try await self.contract.store.locales.get(query, headers)
    }
}
