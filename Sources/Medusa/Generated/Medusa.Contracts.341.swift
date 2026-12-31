public import Medusa_Types

extension Medusa.Path.Auth.Verification {
    public struct Confirm: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Verification {
    public var confirm: Medusa.Path.Auth.Verification.Confirm { .init(contract: contract) }
}

extension Medusa.Path.Auth.Verification.Confirm {
    public func create(code: String, codeProvider: String? = nil) async throws(Medusa.Failure) {
        try await self.contract.auth.verification.confirm.create(MedusaContracts.API.Auth.Verification.Confirm.Request.Create(code: code, codeProvider: codeProvider))
    }
}
