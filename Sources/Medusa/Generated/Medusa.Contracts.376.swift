public import Medusa_Types

extension Medusa.Path.Store {
    public struct GiftCard: Sendable {
        package let contract: MedusaContracts.API
        package let idOrCode: String
    }
}

extension Medusa.Path.Store {
    public func giftCard(_ idOrCode: String) -> Medusa.Path.Store.GiftCard { .init(contract: contract, idOrCode: idOrCode) }
}

extension Medusa.Path.Store.GiftCard {
    public func get(fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) {
        try await self.contract.store.giftCards.get(
            idOrCode: self.idOrCode,
            MedusaContracts.API.Store.GiftCards.Request.GetQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.GiftCards.Request.GetHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
