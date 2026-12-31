public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim.Outbound {
    public struct Items: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Claim.Outbound {
    public var items: Medusa.Path.Admin.Claim.Outbound.Items { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Claim.Outbound.Items {
    public func create(
        fields: String? = nil,
        id: MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.Id? = nil,
        status: MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.Status? = nil,
        createdAt: MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery.DeletedAt? = nil,
        items: [MedusaContracts1.Admin.Claims.Outbound.Items.Request.Create.Items]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.items.create(
            id: self.id,
            MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery(fields: fields, id: id, status: status, createdAt: createdAt, updatedAt: updatedAt, deletedAt: deletedAt),
            MedusaContracts1.Admin.Claims.Outbound.Items.Request.Create(items: items)
        )
    }
}
