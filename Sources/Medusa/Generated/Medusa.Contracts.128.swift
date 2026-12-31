public import Medusa_Contracts_4
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ShippingOptions: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var shippingOptions: Medusa.Path.Admin.ShippingOptions { .init(contract: contract) }
}

extension Medusa.Path.Admin.ShippingOptions {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        id: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.Id? = nil,
        q: String? = nil,
        serviceZoneId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ServiceZoneId? = nil,
        shippingProfileId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingProfileId? = nil,
        providerId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ProviderId? = nil,
        shippingOptionTypeId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.ShippingOptionTypeId? = nil,
        createdAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.DeletedAt? = nil,
        stockLocationId: MedusaContracts4.Admin.ShippingOptions.Request.ListQuery.StockLocationId? = nil,
        isReturn: Bool? = nil,
        adminOnly: Bool? = nil,
        withDeleted: Bool? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.ShippingOptions.Reply.List {
        try await self.contract.admin.shippingOptions.list(
            MedusaContracts4.Admin.ShippingOptions.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                id: id,
                q: q,
                serviceZoneId: serviceZoneId,
                shippingProfileId: shippingProfileId,
                providerId: providerId,
                shippingOptionTypeId: shippingOptionTypeId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                stockLocationId: stockLocationId,
                isReturn: isReturn,
                adminOnly: adminOnly,
                withDeleted: withDeleted
            )
        )
    }

    public func create(
        _ query: MedusaContracts4.Admin.ShippingOptions.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.ShippingOptions.Request.CreateBody
    ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionResponse {
        try await self.contract.admin.shippingOptions.create(query, request)
    }
}
