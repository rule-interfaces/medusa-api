public import JSON
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Auth.User {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let authProvider: String
    }
}

extension Medusa.Path.Auth.User {
    public func callAsFunction(_ authProvider: String) -> Medusa.Path.Auth.User.Item { .init(contract: contract, authProvider: authProvider) }
}

extension Medusa.Path.Auth.User.Item {
    public func authenticate(_ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.User.Reply.Authenticate {
        try await self.contract.auth.user.authenticate(authProvider: self.authProvider, request)
    }

    public func callback() async throws(Medusa.Failure) -> Medusa.AuthResponse { try await self.contract.auth.user.callback(authProvider: self.authProvider) }

    public func register(_ request: JSON) async throws(Medusa.Failure) -> Medusa.AuthResponse { try await self.contract.auth.user.register(authProvider: self.authProvider, request) }

    public func resetPassword(identifier: String, metadata: JSON? = nil) async throws(Medusa.Failure) -> String {
        try await self.contract.auth.user.resetPassword(authProvider: self.authProvider, MedusaContracts.API.Auth.User.Request.ResetPassword(identifier: identifier, metadata: metadata))
    }

    public func update(_ request: JSON) async throws(Medusa.Failure) -> MedusaContracts.API.Auth.User.Reply.Update {
        try await self.contract.auth.user.update(authProvider: self.authProvider, request)
    }
}
