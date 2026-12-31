public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Auth.Customer {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let authProvider: String
    }
}

extension Medusa.Path.Auth.Customer {
    public func callAsFunction(_ authProvider: String) -> Medusa.Path.Auth.Customer.Item { .init(contract: contract, authProvider: authProvider) }
}

extension Medusa.Path.Auth.Customer.Item {
    public func authenticate(_ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Customer.Reply.Authenticate {
        try await self.contract.auth.customer.authenticate(authProvider: self.authProvider, request)
    }

    public func callback() async throws(Medusa.Failure) -> Medusa.AuthResponse { try await self.contract.auth.customer.callback(authProvider: self.authProvider) }

    public func register(_ request: JSON) async throws(Medusa.Failure) -> Medusa.AuthResponse { try await self.contract.auth.customer.register(authProvider: self.authProvider, request) }

    public func resetPassword(identifier: String, metadata: JSON? = nil) async throws(Medusa.Failure) -> String {
        try await self.contract.auth.customer.resetPassword(authProvider: self.authProvider, MedusaContracts.API.Auth.Customer.Request.ResetPassword(identifier: identifier, metadata: metadata))
    }

    public func update(_ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.Customer.Reply.Update {
        try await self.contract.auth.customer.update(authProvider: self.authProvider, request)
    }
}
