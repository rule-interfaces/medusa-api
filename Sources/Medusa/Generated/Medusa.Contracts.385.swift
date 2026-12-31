public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store.PaymentCollection {
    public struct PaymentSession: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let sessionId: String
    }
}

extension Medusa.Path.Store.PaymentCollection {
    public func paymentSession(_ sessionId: String) -> Medusa.Path.Store.PaymentCollection.PaymentSession { .init(contract: contract, id: id, sessionId: sessionId) }
}

extension Medusa.Path.Store.PaymentCollection.PaymentSession {
    public func update(clientData: JSON, locale: String? = nil, fields: String? = nil, xMedusaLocale: String? = nil) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse {
        try await self.contract.store.paymentCollections.paymentSessions.update(
            id: self.id,
            sessionId: self.sessionId,
            MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateQuery(locale: locale, fields: fields),
            MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders(xMedusaLocale: xMedusaLocale),
            MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Update(clientData: clientData)
        )
    }
}
