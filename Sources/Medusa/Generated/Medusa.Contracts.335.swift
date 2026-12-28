public import Medusa_Types

extension Medusa.Path.Auth {
    public struct Customer: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth {
    public var customer: Medusa.Path.Auth.Customer { .init(contract: contract) }
}
