public import Medusa_Types

extension Medusa.Path.Store {
    public struct PaymentCollection: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store {
    public func paymentCollection(_ id: String) -> Medusa.Path.Store.PaymentCollection { .init(contract: contract, id: id) }
}
