public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim.Inbound {
    public struct ShippingMethodStep: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Claim.Inbound {
    public func shippingMethod(_ actionId: String) -> Medusa.Path.Admin.Claim.Inbound.ShippingMethodStep { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Claim.Inbound.ShippingMethodStep {
    public func update(
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery.DeletedAt? = nil,
        customAmount: Double? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.inbound.shippingMethod.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt),
            MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.Update(customAmount: customAmount, internalNote: internalNote, metadata: metadata)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse {
        try await self.contract.admin.claims.inbound.shippingMethod.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.DeleteQuery(fields: fields)
        )
    }
}
