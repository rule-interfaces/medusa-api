public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim.Outbound {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Claim.Outbound {
    public func item(_ actionId: String) -> Medusa.Path.Admin.Claim.Outbound.Item { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Claim.Outbound.Item {
    public func update(
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery.DeletedAt? = nil,
        quantity: Double? = nil,
        reasonId: String? = nil,
        internalNote: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.items.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt),
            MedusaContracts1.Admin.Claims.Outbound.Items.Request.Update(quantity: quantity, reasonId: reasonId, internalNote: internalNote)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.items.delete(id: self.id, actionId: self.actionId, MedusaContracts1.Admin.Claims.Outbound.Items.Request.DeleteQuery(fields: fields))
    }
}
