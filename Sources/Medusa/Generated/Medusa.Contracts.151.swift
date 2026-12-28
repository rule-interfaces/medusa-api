public import Medusa_Contracts_1
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Campaign: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func campaign(_ id: String) -> Medusa.Path.Admin.Campaign { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.Campaign {
    public func get(fields: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse {
        try await self.contract.admin.campaigns.get(id: self.id, MedusaContracts1.Admin.Campaigns.Request.GetQuery(fields: fields))
    }

    public func update(
        _ query: MedusaContracts1.Admin.Campaigns.Request.UpdateQuery,
        _ request: MedusaContracts1.Admin.Campaigns.Request.Update
    ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse {
        try await self.contract.admin.campaigns.update(id: self.id, query, request)
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.Campaigns.Reply.Delete { try await self.contract.admin.campaigns.delete(id: self.id) }

    public func promotions(
        _ query: MedusaContracts1.Admin.Campaigns.Request.PromotionsQuery,
        _ request: MedusaContracts1.Admin.Campaigns.Request.Promotions
    ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse {
        try await self.contract.admin.campaigns.promotions(id: self.id, query, request)
    }
}
