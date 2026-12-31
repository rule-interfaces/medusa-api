public import Medusa_Types

extension Medusa.Path {
    public struct Admin: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path {
    public var admin: Medusa.Path.Admin { .init(contract: contract) }
}
