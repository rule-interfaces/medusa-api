public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim.Outbound {
    public struct ShippingMethodStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Claim.Outbound {
    public func shippingMethod(_ actionId: String) -> Medusa.Path.Admin.Claim.Outbound.ShippingMethodStep { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Claim.Outbound.ShippingMethodStep {
    public func update(
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery.DeletedAt? = nil,
        customAmount: Double? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.shippingMethod.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.UpdateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt),
            MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.Update(customAmount: customAmount, internalNote: internalNote, metadata: metadata)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.shippingMethod.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.DeleteQuery(fields: fields)
        )
    }
}
