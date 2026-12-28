public import Medusa_Contracts_3
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Orders: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var orders: Medusa.Path.Admin.Orders { .init(contract: contract) }
}

extension Medusa.Path.Admin.Orders {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts3.Admin.Orders.Request.ListQuery.Id? = nil,
        status: MedusaContracts3.Admin.Orders.Request.ListQuery.Status? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        salesChannelId: [String]? = nil,
        regionId: MedusaContracts3.Admin.Orders.Request.ListQuery.RegionId? = nil,
        q: String? = nil,
        createdAt: MedusaContracts3.Admin.Orders.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.Orders.Request.ListQuery.UpdatedAt? = nil,
        customerId: MedusaContracts3.Admin.Orders.Request.ListQuery.CustomerId? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts3.Admin.Orders.Reply.List {
        try await self.contract.admin.orders.list(
            MedusaContracts3.Admin.Orders.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                status: status,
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
}
