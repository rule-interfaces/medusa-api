public import Medusa_Types

extension Medusa.Path.Auth.Mfa {
    public struct Factor: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Auth.Mfa {
    public func factor(_ id: String) -> Medusa.Path.Auth.Mfa.Factor { .init(contract: contract, id: id) }
}

extension Medusa.Path.Auth.Mfa.Factor {
    public func delete(method: String? = nil, code: String? = nil) async throws(Medusa.Failure) {
        try await self.contract.auth.mfa.factors.delete(id: self.id, MedusaContracts.API.Auth.Mfa.Factors.Request.Delete(method: method, code: code))
    }

    public func verify(code: String) async throws(Medusa.Failure) { try await self.contract.auth.mfa.factors.verify(id: self.id, MedusaContracts.API.Auth.Mfa.Factors.Request.Verify(code: code)) }
}
