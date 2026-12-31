public import Medusa_Types

extension Medusa.Path.Auth.Mfa {
    public struct Challenge: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Auth.Mfa {
    public func challenge(_ id: String) -> Medusa.Path.Auth.Mfa.Challenge { .init(contract: contract, id: id) }
}

extension Medusa.Path.Auth.Mfa.Challenge {
    public func verify(method: String, code: String) async throws(Medusa.Failure) {
        try await self.contract.auth.mfa.challenges.verify(id: self.id, MedusaContracts.API.Auth.Mfa.Challenges.Request.Verify(method: method, code: code))
    }
}
