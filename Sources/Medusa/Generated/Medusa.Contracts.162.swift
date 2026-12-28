public import Medusa_Contracts_1
public import Medusa_Types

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
        _ query: MedusaContracts1.Admin.Claims.Outbound.Items.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.Claims.Outbound.Items.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.items.update(id: self.id, actionId: self.actionId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.items.delete(id: self.id, actionId: self.actionId, MedusaContracts1.Admin.Claims.Outbound.Items.Request.DeleteQuery(fields: fields))
    }
}
