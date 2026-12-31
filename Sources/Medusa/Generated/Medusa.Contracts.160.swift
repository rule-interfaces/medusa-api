public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim.Outbound {
    public struct ShippingMethod: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Claim.Outbound {
    public var shippingMethod: Medusa.Path.Admin.Claim.Outbound.ShippingMethod { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Claim.Outbound.ShippingMethod {
    public func create(
        shippingOptionId: String,
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery.DeletedAt? = nil,
        customAmount: Double? = nil,
        description: String? = nil,
        internalNote: String? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.shippingMethod.create(
            id: self.id,
            MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt),
            MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.Create(
                shippingOptionId: shippingOptionId,
                customAmount: customAmount,
                description: description,
                internalNote: internalNote,
                metadata: metadata
            )
        )
    }
}
