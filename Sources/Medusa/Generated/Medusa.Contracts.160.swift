public import Medusa_Contracts_1
public import Medusa_Types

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
        _ query: MedusaContracts1.Admin.Claims.Outbound.Items.Request.CreateQuery,
        _ request: MedusaContracts1.Admin.Claims.Outbound.Items.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminClaimPreviewResponse {
        try await self.contract.admin.claims.outbound.items.create(id: self.id, query, request)
    }
}
