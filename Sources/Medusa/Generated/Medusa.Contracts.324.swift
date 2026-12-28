public import Medusa_Types

extension Medusa.Path.Auth.Mfa {
    public struct Challenges: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Mfa {
    public var challenges: Medusa.Path.Auth.Mfa.Challenges { .init(contract: contract) }
}
