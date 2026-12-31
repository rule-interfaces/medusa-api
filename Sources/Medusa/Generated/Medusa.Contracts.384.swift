public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.PaymentCollection {
    public struct PaymentSessions: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.PaymentCollection {
    public var paymentSessions: Medusa.Path.Store.PaymentCollection.PaymentSessions { .init(contract: contract, id: id) }
}

extension Medusa.Path.Store.PaymentCollection.PaymentSessions {
    public func create(
        providerId: String,
        fields: String? = nil,
        locale: String? = nil,
        data: JSON? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse {
        try await self.contract.store.paymentCollections.paymentSessions.create(
            id: self.id,
            MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateQuery(fields: fields, locale: locale),
            MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Create(providerId: providerId, data: data)
        )
    }
}
