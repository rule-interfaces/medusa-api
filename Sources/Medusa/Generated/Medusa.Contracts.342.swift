public import JSON
public import Medusa_Types

extension Medusa.Path.Auth.Verification {
    public struct Request: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Auth.Verification {
    public var request: Medusa.Path.Auth.Verification.Request { .init(contract: contract) }
}

extension Medusa.Path.Auth.Verification.Request {
    public func create(entityId: String, entityType: String, codeProvider: String, metadata: JSON? = nil) async throws(Medusa.Failure) {
        try await self.contract.auth.verification.request.create(
            MedusaContracts.API.Auth.Verification.Request.Request.Create(entityId: entityId, entityType: entityType, codeProvider: codeProvider, metadata: metadata)
        )
    }
}
