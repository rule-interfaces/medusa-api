public import Medusa_Types

extension Medusa.Path.Auth {
    public struct Token: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth {
    public var token: Medusa.Path.Auth.Token { .init(contract: contract) }
}
