public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ProductTypes: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var productTypes: Medusa.Path.Admin.ProductTypes { .init(contract: contract) }
}

extension Medusa.Path.Admin.ProductTypes {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.ProductTypes.Request.ListQuery.Id? = nil,
        value: MedusaContracts3.Admin.ProductTypes.Request.ListQuery.Value? = nil,
        createdAt: MedusaContracts3.Admin.ProductTypes.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.ProductTypes.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.ProductTypes.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        externalId: MedusaContracts3.Admin.ProductTypes.Request.ListQuery.ExternalId? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductTypeListResponse {
        try await self.contract.admin.productTypes.list(
            MedusaContracts3.Admin.ProductTypes.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                value: value,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                withDeleted: withDeleted,
                externalId: externalId
            )
        )
    }

    public func create(value: String, fields: String? = nil, metadata: JSON? = nil, externalId: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductTypeResponse {
        try await self.contract.admin.productTypes.create(
            MedusaContracts3.Admin.ProductTypes.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.ProductTypes.Request.Create(value: value, metadata: metadata, externalId: externalId)
        )
    }
}
