public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin.Claim.Inbound {
    public struct Items: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin.Claim.Inbound {
    public var items: Medusa.Path.Admin.Claim.Inbound.Items { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Claim.Inbound.Items {
    public func create(items: [MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create.Items]? = nil) async throws(Medusa.Failure) -> Medusa.AdminClaimReturnPreviewResponse {
        try await self.contract.admin.claims.inbound.items.create(id: self.id, MedusaContracts1.Admin.Claims.Inbound.Items.Request.Create(items: items))
    }
}
