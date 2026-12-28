public import JSON
public import Medusa_Types

extension Medusa.Path.Auth.Mfa {
    public struct Factors: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Mfa {
    public var factors: Medusa.Path.Auth.Mfa.Factors { .init(contract: contract) }
}

extension Medusa.Path.Auth.Mfa.Factors {
    public func get() async throws(Medusa.Failure) { try await self.contract.auth.mfa.factors.get() }

    public func create(provider: String, label: String? = nil, issuer: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) {
        try await self.contract.auth.mfa.factors.create(MedusaContracts.API.Auth.Mfa.Factors.Request.Create(provider: provider, label: label, issuer: issuer, metadata: metadata))
    }
}
