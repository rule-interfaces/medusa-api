public import Coder
public import IETF_RFC_3339
public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct Campaigns: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var campaigns: Medusa.Path.Admin.Campaigns { .init(contract: contract) }
}

extension Medusa.Path.Admin.Campaigns {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        q: String? = nil,
        campaignIdentifier: String? = nil,
        budget: MedusaContracts1.Admin.Campaigns.Request.ListQuery.Budget? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts1.Admin.Campaigns.Reply.List {
        try await self.contract.admin.campaigns.list(
            MedusaContracts1.Admin.Campaigns.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                withDeleted: withDeleted,
                q: q,
                campaignIdentifier: campaignIdentifier,
                budget: budget,
                and: and,
                or: or
            )
        )
    }

    public func create(
        name: String,
        campaignIdentifier: String,
        description: String,
        budget: MedusaContracts1.Admin.Campaigns.Request.Create.Budget,
        startsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endsAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        fields: String? = nil,
        promotions: [MedusaContracts1.Admin.Campaigns.Request.Create.Promotions]? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse {
        try await self.contract.admin.campaigns.create(
            MedusaContracts1.Admin.Campaigns.Request.CreateQuery(fields: fields),
            MedusaContracts1.Admin.Campaigns.Request.Create(
                name: name,
                campaignIdentifier: campaignIdentifier,
                description: description,
                budget: budget,
                startsAt: startsAt,
                endsAt: endsAt,
                promotions: promotions,
                additionalData: additionalData
            )
        )
    }
}
