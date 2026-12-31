public import Medusa_Types

extension Medusa.Path.Admin.Order {
    public struct PaymentSessions: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Order {
    public var paymentSessions: Medusa.Path.Admin.Order.PaymentSessions { .init(contract: contract, id: id) }
}
