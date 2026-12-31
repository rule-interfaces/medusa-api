public import Medusa_Types
public import Medusa_Types_2

extension Medusa.Path.Store {
    public struct ProductCategories: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Store {
    public var productCategories: Medusa.Path.Store.ProductCategories { .init(contract: contract) }
}

extension Medusa.Path.Store.ProductCategories {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        q: String? = nil,
        id: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Id? = nil,
        description: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Description? = nil,
        handle: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Handle? = nil,
        parentCategoryId: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.ParentCategoryId? = nil,
        includeAncestorsTree: Bool? = nil,
        includeDescendantsTree: Bool? = nil,
        createdAt: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.UpdatedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        name: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.Name? = nil,
        withDeleted: Bool? = nil,
        locale: String? = nil,
        externalId: MedusaContracts.API.Store.ProductCategories.Request.ListQuery.ExternalId? = nil,
        xMedusaLocale: String? = nil
    ) async throws(Medusa.Failure) -> Medusa.StoreProductCategoryListResponse {
        try await self.contract.store.productCategories.list(
            MedusaContracts.API.Store.ProductCategories.Request.ListQuery(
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
                createdAt: createdAt,
                updatedAt: updatedAt,
                and: and,
                or: or,
                name: name,
                withDeleted: withDeleted,
                locale: locale,
                externalId: externalId
            ),
            MedusaContracts.API.Store.ProductCategories.Request.ListHeaders(xMedusaLocale: xMedusaLocale)
        )
    }
}
