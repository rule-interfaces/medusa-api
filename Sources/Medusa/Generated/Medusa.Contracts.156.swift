public import JSON
import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim.Inbound {
    public struct Item: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
        package let actionId: String
    }
}

extension Medusa.Path.Admin.Claim.Inbound {
    public func item(_ actionId: String) -> Medusa.Path.Admin.Claim.Inbound.Item { .init(contract: contract, id: id, actionId: actionId) }
}

extension Medusa.Path.Admin.Claim.Inbound.Item {
    public func update(quantity: Double? = nil, internalNote: String? = nil, reasonId: String? = nil, metadata: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse {
        try await self.contract.admin.claims.inbound.items.update(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.Inbound.Items.Request.Update(quantity: quantity, internalNote: internalNote, reasonId: reasonId, metadata: metadata)
        )
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse {
        try await self.contract.admin.claims.inbound.items.delete(id: self.id, actionId: self.actionId, MedusaContracts1.Admin.Claims.Inbound.Items.Request.DeleteQuery(fields: fields))
    }
}
