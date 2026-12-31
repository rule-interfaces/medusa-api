public import Medusa_Types

extension Medusa.Path.Store.Order {
    public struct Transfer: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Store.Order {
    public var transfer: Medusa.Path.Store.Order.Transfer { .init(contract: contract, id: id) }
}
