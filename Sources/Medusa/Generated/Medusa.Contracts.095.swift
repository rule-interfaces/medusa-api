public import Medusa_Contracts_3
public import Medusa_Types
public import Medusa_Types_1

extension Medusa.Path.Admin.Orders {
    public struct Export: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin.Orders {
    public var export: Medusa.Path.Admin.Orders.Export { .init(contract: contract) }
}

extension Medusa.Path.Admin.Orders.Export {
    public func create(
        id: MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.Id? = nil,
        salesChannelId: [String]? = nil,
        regionId: MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.RegionId? = nil,
        customerId: MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.CustomerId? = nil,
        q: String? = nil,
        createdAt: MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.UpdatedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        fields: String? = nil,
        status: MedusaContracts3.Admin.Orders.Export.Request.CreateQuery.Status? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminExportOrderResponse {
        try await self.contract.admin.orders.export.create(
            MedusaContracts3.Admin.Orders.Export.Request.CreateQuery(
                id: id,
                salesChannelId: salesChannelId,
                regionId: regionId,
                customerId: customerId,
                q: q,
                createdAt: createdAt,
                updatedAt: updatedAt,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                fields: fields,
                status: status,
                and: and,
                or: or
            )
        )
    }
}
