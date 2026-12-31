public import JSON
public import Medusa_Contracts_4
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Promotions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var promotions: Medusa.Path.Admin.Promotions { .init(contract: contract) }
}

extension Medusa.Path.Admin.Promotions {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        code: MedusaContracts4.Admin.Promotions.Request.ListQuery.Code? = nil,
        campaignId: MedusaContracts4.Admin.Promotions.Request.ListQuery.CampaignId? = nil,
        applicationMethod: MedusaContracts4.Admin.Promotions.Request.ListQuery.ApplicationMethod? = nil,
        createdAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts4.Admin.Promotions.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        id: MedusaContracts4.Admin.Promotions.Request.ListQuery.Id? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Promotions.Reply.List {
        try await self.contract.admin.promotions.list(
            MedusaContracts4.Admin.Promotions.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                code: code,
                campaignId: campaignId,
                applicationMethod: applicationMethod,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted,
                id: id
            )
        )
    }

    public func create(
        code: String,
        type: MedusaContracts4.Admin.Promotions.Request.Create.TypeValue,
        campaignId: String,
        applicationMethod: MedusaContracts4.Admin.Promotions.Request.Create.ApplicationMethod,
        fields: String? = nil,
        isAutomatic: Bool? = nil,
        campaign: MedusaContracts4.Admin.Promotions.Request.Create.Campaign? = nil,
        rules: [MedusaContracts4.Admin.Promotions.Request.Create.Rules]? = nil,
        additionalData: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminPromotionResponse {
        try await self.contract.admin.promotions.create(
            MedusaContracts4.Admin.Promotions.Request.CreateQuery(fields: fields),
            MedusaContracts4.Admin.Promotions.Request.Create(
                code: code,
                type: type,
                campaignId: campaignId,
                applicationMethod: applicationMethod,
                isAutomatic: isAutomatic,
                campaign: campaign,
                rules: rules,
                additionalData: additionalData
            )
        )
    }
}
