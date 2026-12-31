public import Medusa_Types

extension Medusa.Path {
    public struct Store: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path {
    public var store: Medusa.Path.Store { .init(contract: contract) }
}
