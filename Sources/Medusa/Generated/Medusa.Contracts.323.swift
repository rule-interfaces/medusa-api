public import Medusa_Types

extension Medusa.Path.Auth {
    public struct Mfa: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth {
    public var mfa: Medusa.Path.Auth.Mfa { .init(contract: contract) }
}
