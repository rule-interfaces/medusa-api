public import Medusa_Contracts_1
public import Medusa_Types_2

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
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery.DeletedAt? = nil,
        items: [MedusaContracts1.Admin.Claims.ClaimItems.Request.Create.Items]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.claimItems.create(
            id: self.id,
            MedusaContracts1.Admin.Claims.ClaimItems.Request.CreateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt),
            MedusaContracts1.Admin.Claims.ClaimItems.Request.Create(items: items)
        )
    }
}
