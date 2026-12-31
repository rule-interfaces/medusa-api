public import Medusa_Types
public import Medusa_Types_2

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
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreCurrencyResponse {
        try await self.contract.store.currencies.get(
            code: self.code,
            MedusaContracts.API.Store.Currencies.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.Currencies.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
