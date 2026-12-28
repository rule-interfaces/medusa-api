public import Medusa_Types

extension Medusa.Path.Store {
    public struct PaymentCollections: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var paymentCollections: Medusa.Path.Store.PaymentCollections { .init(contract: contract) }
}

extension Medusa.Path.Store.PaymentCollections {
    public func create(
        _ query: MedusaContracts.API.Store.PaymentCollections.Request.CreateQuery,
        _ headers: MedusaContracts.API.Store.PaymentCollections.Request.CreateHeaders,
        _ request: MedusaContracts.API.Store.PaymentCollections.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.StorePaymentCollectionResponse {
        try await self.contract.store.paymentCollections.create(query, headers, request)
    }
}
