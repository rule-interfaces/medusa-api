public import Medusa_Types

extension Medusa.Path.Auth.Mfa {
    public struct RecoveryCodes: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Mfa {
    public var recoveryCodes: Medusa.Path.Auth.Mfa.RecoveryCodes { .init(contract: contract) }
}

extension Medusa.Path.Auth.Mfa.RecoveryCodes {
    public func create(count: Double? = nil) async throws(Medusa.Failure) {
        try await self.contract.auth.mfa.recoveryCodes.create(MedusaContracts.API.Auth.Mfa.RecoveryCodes.Request.Create(count: count))
    }
}
