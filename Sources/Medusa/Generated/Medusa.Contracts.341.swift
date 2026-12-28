public import Medusa_Types

extension Medusa.Path.Auth {
    public struct Verification: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth {
    public var verification: Medusa.Path.Auth.Verification { .init(contract: contract) }
}
