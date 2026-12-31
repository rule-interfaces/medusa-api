public import Medusa_Types

extension Medusa.Path.Auth.Customer.Emailpass {
    public struct Verification: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Customer.Emailpass {
    public var verification: Medusa.Path.Auth.Customer.Emailpass.Verification { .init(contract: contract) }
}
