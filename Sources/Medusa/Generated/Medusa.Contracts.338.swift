public import Medusa_Types

extension Medusa.Path.Auth.Customer.Emailpass.Verification {
    public struct Confirm: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Customer.Emailpass.Verification {
    public var confirm: Medusa.Path.Auth.Customer.Emailpass.Verification.Confirm { .init(contract: contract) }
}

extension Medusa.Path.Auth.Customer.Emailpass.Verification.Confirm {
    public func create(token: String) async throws(Medusa.Failure) {
        try await self.contract.auth.customer.emailpass.verification.confirm.create(MedusaContracts.API.Auth.Customer.Emailpass.Verification.Confirm.Request.Create(token: token))
    }
}
