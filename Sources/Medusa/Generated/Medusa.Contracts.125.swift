public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct SalesChannels: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var salesChannels: Medusa.Path.Admin.SalesChannels { .init(contract: contract) }
}

extension Medusa.Path.Admin.SalesChannels {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts5.Admin.SalesChannels.Request.ListQuery.Id? = nil,
        name: MedusaContracts5.Admin.SalesChannels.Request.ListQuery.Name? = nil,
        description: String? = nil,
        isDisabled: Bool? = nil,
        createdAt: MedusaContracts5.Admin.SalesChannels.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.SalesChannels.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts5.Admin.SalesChannels.Request.ListQuery.DeletedAt? = nil,
        locationId: MedusaContracts5.Admin.SalesChannels.Request.ListQuery.LocationId? = nil,
        publishableKeyId: MedusaContracts5.Admin.SalesChannels.Request.ListQuery.PublishableKeyId? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts5.Admin.SalesChannels.Reply.List {
        try await self.contract.admin.salesChannels.list(
            MedusaContracts5.Admin.SalesChannels.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                name: name,
                description: description,
                isDisabled: isDisabled,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                locationId: locationId,
                publishableKeyId: publishableKeyId,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts5.Admin.SalesChannels.Request.CreateQuery,
        _ request: MedusaContracts5.Admin.SalesChannels.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminSalesChannelResponse {
        try await self.contract.admin.salesChannels.create(query, request)
    }
}
