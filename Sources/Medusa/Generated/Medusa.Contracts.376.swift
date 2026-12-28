public import Medusa_Types

extension Medusa.Path.Store {
    public struct Currency: Sendable {
        package let contract: MedusaContracts.API
        package let code: String
    }
}

extension Medusa.Path.Store {
    public func currency(_ code: String) -> Medusa.Path.Store.Currency { .init(contract: contract, code: code) }
}

extension Medusa.Path.Store.Currency {
    public func get(
        _ query: MedusaContracts.API.Store.Currencies.Request.GetQuery,
        _ headers: MedusaContracts.API.Store.Currencies.Request.GetHeaders
    ) async throws(Medusa.Failure) -> Medusa.StoreCurrencyResponse {
        try await self.contract.store.currencies.get(code: self.code, query, headers)
    }
}
