public import Medusa_Contracts_1
public import Medusa_Types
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
        _ query: MedusaContracts1.Admin.Campaigns.Request.CreateQuery,
        _ request: MedusaContracts1.Admin.Campaigns.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminCampaignResponse {
        try await self.contract.admin.campaigns.create(query, request)
    }
}
