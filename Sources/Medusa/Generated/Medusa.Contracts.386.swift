public import Medusa_Types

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
    public func update(
        _ query: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateQuery,
        _ headers: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.UpdateHeaders,
        _ request: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse {
        try await self.contract.store.paymentCollections.paymentSessions.update(id: self.id, sessionId: self.sessionId, query, headers, request)
    }
}
