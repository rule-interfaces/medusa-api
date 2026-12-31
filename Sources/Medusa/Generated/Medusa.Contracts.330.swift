public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Auth.Token {
    public struct Refresh: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Token {
    public var refresh: Medusa.Path.Auth.Token.Refresh { .init(contract: contract) }
}

extension Medusa.Path.Auth.Token.Refresh {
    public func create() async throws(Medusa.Failure) -> Medusa.AuthResponse { try await self.contract.auth.token.refresh.create() }
}
