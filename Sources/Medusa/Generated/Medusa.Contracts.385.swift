public import Medusa_Types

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
        _ query: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.PaymentCollections.PaymentSessions.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse {
        try await self.contract.store.paymentCollections.paymentSessions.create(id: self.id, query, headers, request)
    }
}
