public import Medusa_Types

extension Medusa.Path.Auth.Customer {
    public struct Emailpass: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Customer {
    public var emailpass: Medusa.Path.Auth.Customer.Emailpass { .init(contract: contract) }
}
