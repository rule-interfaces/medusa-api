public import Coder
public import IETF_RFC_3339
public import JSON
public import Medusa_Contracts_1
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
        description: String,
        startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        fields: String? = nil,
        name: String? = nil,
        campaignIdentifier: String? = nil,
        budget: MedusaContracts1.Admin.Campaigns.Request.Update.Budget? = nil,
        promotions: [MedusaContracts1.Admin.Campaigns.Request.Update.Promotions]? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse {
        try await self.contract.admin.campaigns.update(
            id: self.id,
            MedusaContracts1.Admin.Campaigns.Request.UpdateQuery(fields: fields),
            MedusaContracts1.Admin.Campaigns.Request.Update(
                description: description,
                startsAt: startsAt,
                endsAt: endsAt,
                name: name,
                campaignIdentifier: campaignIdentifier,
                budget: budget,
                promotions: promotions,
                additionalData: additionalData
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> MedusaContracts1.Admin.Campaigns.Reply.Delete { try await self.contract.admin.campaigns.delete(id: self.id) }

    public func promotions(fields: String? = nil, add: [String]? = nil, remove: [String]? = nil) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse {
        try await self.contract.admin.campaigns.promotions(
            id: self.id,
            MedusaContracts1.Admin.Campaigns.Request.PromotionsQuery(fields: fields),
            MedusaContracts1.Admin.Campaigns.Request.Promotions(add: add, remove: remove)
        )
    }
}
