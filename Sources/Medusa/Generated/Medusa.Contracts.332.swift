public import Medusa_Types

extension Medusa.Path.Auth {
    public struct User: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth {
    public var user: Medusa.Path.Auth.User { .init(contract: contract) }
}
