public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct ProductTags: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var productTags: Medusa.Path.Admin.ProductTags { .init(contract: contract) }
}

extension Medusa.Path.Admin.ProductTags {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.ProductTags.Request.ListQuery.Id? = nil,
        value: MedusaContracts3.Admin.ProductTags.Request.ListQuery.Value? = nil,
        createdAt: MedusaContracts3.Admin.ProductTags.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.ProductTags.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.ProductTags.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        externalId: MedusaContracts3.Admin.ProductTags.Request.ListQuery.ExternalId? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductTagListResponse {
        try await self.contract.admin.productTags.list(
            MedusaContracts3.Admin.ProductTags.Request.ListQuery(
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

    public func create(value: String, fields: String? = nil, metadata: JSON? = nil, externalId: String? = nil) async throws(Medusa.Failure) -> Medusa.AdminProductTagResponse {
        try await self.contract.admin.productTags.create(
            MedusaContracts3.Admin.ProductTags.Request.CreateQuery(fields: fields),
            MedusaContracts3.Admin.ProductTags.Request.Create(value: value, metadata: metadata, externalId: externalId)
        )
    }
}
