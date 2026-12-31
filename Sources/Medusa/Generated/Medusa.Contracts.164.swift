public import Medusa_Contracts_1
public import Medusa_Types_2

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
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery.DeletedAt? = nil,
        quantity: Double? = nil,
        reasonId: String? = nil,
        internalNote: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.claimItems.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.ClaimItems.Request.UpdateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt),
            MedusaContracts1.Admin.Claims.ClaimItems.Request.Update(quantity: quantity, reasonId: reasonId, internalNote: internalNote)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.claimItems.delete(id: self.id, actionId: self.actionId, MedusaContracts1.Admin.Claims.ClaimItems.Request.DeleteQuery(fields: fields))
    }
}
