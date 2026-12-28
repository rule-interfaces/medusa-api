public import Medusa_Contracts_1
public import Medusa_Types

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
        _ query: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.inbound.shippingMethod.update(id: self.id, actionId: self.actionId, query, request)
    }

    public func delete(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse {
        try await self.contract.admin.claims.inbound.shippingMethod.delete(
            id: self.id,
            actionId: self.actionId,
            MedusaContracts1.Admin.Claims.Inbound.ShippingMethod.Request.DeleteQuery(fields: fields)
        )
    }
}
