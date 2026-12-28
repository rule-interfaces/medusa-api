public import Medusa_Types

extension Medusa.Path.Store {
    public struct Currencies: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var currencies: Medusa.Path.Store.Currencies { .init(contract: contract) }
}

extension Medusa.Path.Store.Currencies {
    public func list(
        _ query: MedusaContracts.API.Store.Currencies.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.Currencies.Request.ListHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreCurrencyListResponse {
        try await self.contract.store.currencies.list(query, headers)
    }
}
