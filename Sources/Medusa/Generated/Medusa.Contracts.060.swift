public import Medusa_Contracts_2
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct DraftOrders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var draftOrders: Medusa.Path.Admin.DraftOrders { .init(contract: contract) }
}

extension Medusa.Path.Admin.DraftOrders {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.Id? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        salesChannelId: [String]? = nil,
        regionId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.RegionId? = nil,
        q: String? = nil,
        createdAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.UpdatedAt? = nil,
        customerId: MedusaContracts2.Admin.DraftOrders.Request.ListQuery.CustomerId? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderListResponse {
        try await self.contract.admin.draftOrders.list(
            MedusaContracts2.Admin.DraftOrders.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                and: and,
                or: or,
                salesChannelId: salesChannelId,
                regionId: regionId,
                q: q,
                createdAt: createdAt,
                updatedAt: updatedAt,
                customerId: customerId,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts2.Admin.DraftOrders.Request.CreateQuery,
        _ request: MedusaContracts2.Admin.DraftOrders.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminDraftOrderResponse {
        try await self.contract.admin.draftOrders.create(query, request)
    }
}
