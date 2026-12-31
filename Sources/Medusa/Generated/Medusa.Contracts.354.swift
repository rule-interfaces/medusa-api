public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct PaymentCollections: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var paymentCollections: Medusa.Path.Store.PaymentCollections { .init(contract: contract) }
}

extension Medusa.Path.Store.PaymentCollections {
    public func create(cartId: String, fields: String? = nil, locale: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse {
        try await self.contract.store.paymentCollections.create(
            MedusaContracts.API.Store.PaymentCollections.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.PaymentCollections.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.PaymentCollections.Request.Create(cartId: cartId)
        )
    }
}
