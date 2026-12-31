public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct Locales: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var locales: Medusa.Path.Store.Locales { .init(contract: contract) }
}

extension Medusa.Path.Store.Locales {
    public func get(locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StoreLocaleListResponse {
        try await self.contract.store.locales.get(
            MedusaContracts.API.Store.Locales.Request.GetQuery(locale: locale),
            MedusaContracts.API.Store.Locales.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
