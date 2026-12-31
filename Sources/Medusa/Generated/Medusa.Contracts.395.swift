public import Medusa_Types

extension Medusa.Path {
    public struct AuthProvider: Sendable {
        package let contract: MedusaContracts.API
        package let authProvider: String
    }
}

extension Medusa.Path {
    public func authProvider(_ authProvider: String) -> Medusa.Path.AuthProvider { .init(contract: contract, authProvider: authProvider) }
}

extension Medusa.Path.AuthProvider {
    public func user() async throws(Medusa.Failure) { try await self.contract.auth.userAuthProvider(authProvider: self.authProvider) }
}
