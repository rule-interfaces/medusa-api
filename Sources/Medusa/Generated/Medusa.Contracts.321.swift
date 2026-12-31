public import Medusa_Types

extension Medusa.Path {
    public struct Auth: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path {
    public var auth: Medusa.Path.Auth { .init(contract: contract) }
}
