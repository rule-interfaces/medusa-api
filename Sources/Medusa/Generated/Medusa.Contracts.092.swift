public import Medusa_Types

extension Medusa.Path.Admin {
    public struct OrderChanges: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var orderChanges: Medusa.Path.Admin.OrderChanges { .init(contract: contract) }
}
