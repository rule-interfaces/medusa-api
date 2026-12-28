public import Medusa_Contracts_5
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct ShippingOptionTypes: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var shippingOptionTypes: Medusa.Path.Admin.ShippingOptionTypes { .init(contract: contract) }
}

extension Medusa.Path.Admin.ShippingOptionTypes {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        q: String? = nil,
        id: MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Id? = nil,
        label: MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Label? = nil,
        code: MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Code? = nil,
        createdAt: MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        description: MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery.Description? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionTypeListResponse {
        try await self.contract.admin.shippingOptionTypes.list(
            MedusaContracts5.Admin.ShippingOptionTypes.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                withDeleted: withDeleted,
                q: q,
                id: id,
                label: label,
                code: code,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                description: description
            )
        )
    }

    public func create(
        _ query: MedusaContracts5.Admin.ShippingOptionTypes.Request.CreateQuery,
        _ request: MedusaContracts5.Admin.ShippingOptionTypes.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminShippingOptionTypeResponse {
        try await self.contract.admin.shippingOptionTypes.create(query, request)
    }
}
