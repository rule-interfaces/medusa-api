public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Events: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var events: Medusa.Path.Admin.Events { .init(contract: contract) }
}
