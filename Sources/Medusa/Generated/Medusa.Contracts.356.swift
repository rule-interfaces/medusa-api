public import Medusa_Types

extension Medusa.Path.Store {
    public struct PaymentProviders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var paymentProviders: Medusa.Path.Store.PaymentProviders { .init(contract: contract) }
}

extension Medusa.Path.Store.PaymentProviders {
    public func list(
        _ query: MedusaContracts.API.Store.PaymentProviders.Request.ListQuery,
        _ headers: MedusaContracts.API.Store.PaymentProviders.Request.ListHeaders
    ) async throws(Medusa.Failure) -> MedusaContracts.API.Store.PaymentProviders.Reply.List {
        try await self.contract.store.paymentProviders.list(query, headers)
    }
}
