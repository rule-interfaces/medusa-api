public import JSON
public import Medusa_Contracts_5
public import Medusa_Types_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct StockLocations: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var stockLocations: Medusa.Path.Admin.StockLocations { .init(contract: contract) }
}

extension Medusa.Path.Admin.StockLocations {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts5.Admin.StockLocations.Request.ListQuery.Id? = nil,
        name: MedusaContracts5.Admin.StockLocations.Request.ListQuery.Name? = nil,
        addressId: MedusaContracts5.Admin.StockLocations.Request.ListQuery.AddressId? = nil,
        salesChannelId: MedusaContracts5.Admin.StockLocations.Request.ListQuery.SalesChannelId? = nil,
        createdAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts5.Admin.StockLocations.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationListResponse {
        try await self.contract.admin.stockLocations.list(
            MedusaContracts5.Admin.StockLocations.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                name: name,
                addressId: addressId,
                salesChannelId: salesChannelId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        name: String,
        fields: String? = nil,
        addressId: String? = nil,
        address: Medusa.AdminUpsertStockLocationAddress? = nil,
        metadata: JSON? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminStockLocationResponse {
        try await self.contract.admin.stockLocations.create(
            MedusaContracts5.Admin.StockLocations.Request.CreateQuery(fields: fields),
            MedusaContracts5.Admin.StockLocations.Request.Create(name: name, addressId: addressId, address: address, metadata: metadata)
        )
    }
}
