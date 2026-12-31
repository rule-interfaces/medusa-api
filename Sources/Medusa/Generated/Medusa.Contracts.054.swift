public import JSON
public import Medusa_Contracts_1
public import Medusa_Types_2

extension Medusa.Path.Admin {
    public struct Collections: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var collections: Medusa.Path.Admin.Collections { .init(contract: contract) }
}

extension Medusa.Path.Admin.Collections {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        deletedAt: MedusaContracts1.Admin.Collections.Request.ListQuery.DeletedAt? = nil,
        q: String? = nil,
        id: MedusaContracts1.Admin.Collections.Request.ListQuery.Id? = nil,
        handle: MedusaContracts1.Admin.Collections.Request.ListQuery.Handle? = nil,
        title: MedusaContracts1.Admin.Collections.Request.ListQuery.Title? = nil,
        createdAt: MedusaContracts1.Admin.Collections.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts1.Admin.Collections.Request.ListQuery.UpdatedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        externalId: MedusaContracts1.Admin.Collections.Request.ListQuery.ExternalId? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminCollectionListResponse {
        try await self.contract.admin.collections.list(
            MedusaContracts1.Admin.Collections.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                deletedAt: deletedAt,
                q: q,
                id: id,
                handle: handle,
                title: title,
                createdAt: createdAt,
                updatedAt: updatedAt,
                and: and,
                or: or,
                withDeleted: withDeleted,
                externalId: externalId
            )
        )
    }

    public func create(title: String, fields: String? = nil, handle: String? = nil, metadata: JSON? = nil, additionalData: JSON? = nil) async throws(Medusa.Failure) -> Medusa.AdminCollectionResponse {
        try await self.contract.admin.collections.create(
            MedusaContracts1.Admin.Collections.Request.CreateQuery(fields: fields),
            MedusaContracts1.Admin.Collections.Request.Create(title: title, handle: handle, metadata: metadata, additionalData: additionalData)
        )
    }
}
