public import Medusa_Contracts_1
public import Medusa_Types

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
        _ query: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.CreateQuery,
        _ request: MedusaContracts1.Admin.Claims.Outbound.ShippingMethod.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.shippingMethod.create(id: self.id, query, request)
    }
}
