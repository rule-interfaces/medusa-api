public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ProductCategories: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var productCategories: Medusa.Path.Admin.ProductCategories { .init(contract: contract) }
}

extension Medusa.Path.Admin.ProductCategories {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.Id? = nil,
        description: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.Description? = nil,
        handle: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.Handle? = nil,
        parentCategoryId: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.ParentCategoryId? = nil,
        includeAncestorsTree: Bool? = nil,
        includeDescendantsTree: Bool? = nil,
        isInternal: Bool? = nil,
        isActive: Bool? = nil,
        createdAt: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        withDeleted: Bool? = nil,
        externalId: MedusaContracts3.Admin.ProductCategories.Request.ListQuery.ExternalId? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductCategoryListResponse {
        try await self.contract.admin.productCategories.list(
            MedusaContracts3.Admin.ProductCategories.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                q: q,
                id: id,
                description: description,
                handle: handle,
                parentCategoryId: parentCategoryId,
                includeAncestorsTree: includeAncestorsTree,
                includeDescendantsTree: includeDescendantsTree,
                isInternal: isInternal,
                isActive: isActive,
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

    public func create(
        name: String,
        fields: String? = nil,
        includeAncestorsTree: Bool? = nil,
        includeDescendantsTree: Bool? = nil,
        description: String? = nil,
        handle: String? = nil,
        isInternal: Bool? = nil,
        isActive: Bool? = nil,
        parentCategoryId: String? = nil,
        rank: Double? = nil,
        metadata: JSON? = nil,
        externalId: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductCategoryResponse {
        try await self.contract.admin.productCategories.create(
            MedusaContracts3.Admin.ProductCategories.Request.CreateQuery(fields: fields, includeAncestorsTree: includeAncestorsTree, includeDescendantsTree: includeDescendantsTree),
            MedusaContracts3.Admin.ProductCategories.Request.Create(
                name: name,
                description: description,
                handle: handle,
                isInternal: isInternal,
                isActive: isActive,
                parentCategoryId: parentCategoryId,
                rank: rank,
                metadata: metadata,
                externalId: externalId
            )
        )
    }
}
