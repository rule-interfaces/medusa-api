public import Medusa_Contracts_1
public import Medusa_Types

extension Medusa.Path.Admin.Claim {
    public struct ClaimItem: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Claim {
    public func claimItem(_ actionId: String) -> Medusa.Path.Admin.Claim.ClaimItem { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Claim.ClaimItem {
    public func update(
        _ query: MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.Claims.ClaimItems.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.claimItems.update(id: self.id, actionId: self.actionId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.claimItems.delete(id: self.id, actionId: self.actionId, MedusaContracts1.Admin.Claims.ClaimItems.Request.DeleteQuery(fields: fields))
    }
}
