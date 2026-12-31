public import JSON
public import Medusa_Contracts_3
public import Medusa_Types_1

extension Medusa.Path.Admin {
    public struct ProductCategory: Sendable {
        package let contract: MedusaContracts.API
        package let id: String
    }
}

extension Medusa.Path.Admin {
    public func productCategory(_ id: String) -> Medusa.Path.Admin.ProductCategory { .init(contract: contract, id: id) }
}

extension Medusa.Path.Admin.ProductCategory {
    public func get(
        fields: String? = nil,
        includeAncestorsTree: Bool? = nil,
        includeDescendantsTree: Bool? = nil,
        isInternal: Bool? = nil,
        isActive: Bool? = nil,
        q: String? = nil,
        id: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.Id? = nil,
        description: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.Description? = nil,
        parentCategoryId: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.ParentCategoryId? = nil,
        handle: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.Handle? = nil,
        createdAt: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.DeletedAt? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        order: String? = nil,
        withDeleted: Bool? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        externalId: MedusaContracts3.Admin.ProductCategories.Request.GetQuery.ExternalId? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductCategoryResponse {
        try await self.contract.admin.productCategories.get(
            id: self.id,
            MedusaContracts3.Admin.ProductCategories.Request.GetQuery(
                fields: fields,
                includeAncestorsTree: includeAncestorsTree,
                includeDescendantsTree: includeDescendantsTree,
                isInternal: isInternal,
                isActive: isActive,
                q: q,
                id: id,
                description: description,
                parentCategoryId: parentCategoryId,
                handle: handle,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                limit: limit,
                offset: offset,
                order: order,
                withDeleted: withDeleted,
                and: and,
                or: or,
                externalId: externalId
            )
        )
    }

    public func update(
        fields: String? = nil,
        includeAncestorsTree: Bool? = nil,
        includeDescendantsTree: Bool? = nil,
        name: String? = nil,
        description: String? = nil,
        handle: String? = nil,
        isInternal: Bool? = nil,
        isActive: Bool? = nil,
        parentCategoryId: String? = nil,
        metadata: JSON? = nil,
        rank: Double? = nil,
        externalId: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductCategoryResponse {
        try await self.contract.admin.productCategories.update(
            id: self.id,
            MedusaContracts3.Admin.ProductCategories.Request.UpdateQuery(fields: fields, includeAncestorsTree: includeAncestorsTree, includeDescendantsTree: includeDescendantsTree),
            MedusaContracts3.Admin.ProductCategories.Request.Update(
                name: name,
                description: description,
                handle: handle,
                isInternal: isInternal,
                isActive: isActive,
                parentCategoryId: parentCategoryId,
                metadata: metadata,
                rank: rank,
                externalId: externalId
            )
        )
    }

    public func delete() async throws(Medusa.Failure) -> Medusa.AdminProductCategoryDeleteResponse { try await self.contract.admin.productCategories.delete(id: self.id) }

    public func products(
        fields: String? = nil,
        includeAncestorsTree: Bool? = nil,
        includeDescendantsTree: Bool? = nil,
        add: [String]? = nil,
        remove: [String]? = nil
    ) async throws(Medusa.Failure) -> Medusa.AdminProductCategoryResponse {
        try await self.contract.admin.productCategories.products(
            id: self.id,
            MedusaContracts3.Admin.ProductCategories.Request.ProductsQuery(fields: fields, includeAncestorsTree: includeAncestorsTree, includeDescendantsTree: includeDescendantsTree),
            MedusaContracts3.Admin.ProductCategories.Request.Products(add: add, remove: remove)
        )
    }
}
