public import Medusa_Contracts_1
public import Medusa_Types

extension Medusa.Path.Admin.Claim {
    public struct ClaimItems: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Claim {
    public var claimItems: Medusa.Path.Admin.Claim.ClaimItems { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Claim.ClaimItems {
    public func create(
        _ query: MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery,
        _ request: MedusaContracts1.Admin.Claims.ClaimItems.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.claimItems.create(id: self.id, query, request)
    }
}
