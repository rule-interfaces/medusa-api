public import Medusa_Contracts_4
public import Medusa_Types

extension Medusa.Path.Admin {
    public struct Products: Sendable {
        package let contract: MedusaContracts.API
    }
}

extension Medusa.Path.Admin {
    public var products: Medusa.Path.Admin.Products { .init(contract: contract) }
}

extension Medusa.Path.Admin.Products {
    public func list(
        fields: String? = nil,
        offset: Double? = nil,
        limit: Double? = nil,
        order: String? = nil,
        priceListId: MedusaContracts4.Admin.Products.Request.ListQuery.PriceListId? = nil,
        q: String? = nil,
        status: [MedusaContracts4.Admin.Products.Request.ListQuery.Status]? = nil,
        salesChannelId: MedusaContracts4.Admin.Products.Request.ListQuery.SalesChannelId? = nil,
        title: MedusaContracts4.Admin.Products.Request.ListQuery.Title? = nil,
        handle: MedusaContracts4.Admin.Products.Request.ListQuery.Handle? = nil,
        id: MedusaContracts4.Admin.Products.Request.ListQuery.Id? = nil,
        isGiftcard: Bool? = nil,
        typeId: MedusaContracts4.Admin.Products.Request.ListQuery.TypeId? = nil,
        categoryId: MedusaContracts4.Admin.Products.Request.ListQuery.CategoryId? = nil,
        createdAt: MedusaContracts4.Admin.Products.Request.ListQuery.CreatedAt? = nil,
        updatedAt: MedusaContracts4.Admin.Products.Request.ListQuery.UpdatedAt? = nil,
        deletedAt: MedusaContracts4.Admin.Products.Request.ListQuery.DeletedAt? = nil,
        and: [[String: String]]? = nil,
        or: [[String: String]]? = nil,
        collectionId: MedusaContracts4.Admin.Products.Request.ListQuery.CollectionId? = nil,
        variants: MedusaContracts4.Admin.Products.Request.ListQuery.Variants? = nil,
        withDeleted: Bool? = nil,
        externalId: MedusaContracts4.Admin.Products.Request.ListQuery.ExternalId? = nil,
        tagId: MedusaContracts4.Admin.Products.Request.ListQuery.TagId? = nil,
        optionId: MedusaContracts4.Admin.Products.Request.ListQuery.OptionId? = nil,
        optionValueId: MedusaContracts4.Admin.Products.Request.ListQuery.OptionValueId? = nil
    ) async throws(Medusa.Failure) -> MedusaContracts4.Admin.Products.Reply.List {
        try await self.contract.admin.products.list(
            MedusaContracts4.Admin.Products.Request.ListQuery(
                fields: fields,
                offset: offset,
                limit: limit,
                order: order,
                priceListId: priceListId,
                q: q,
                status: status,
                salesChannelId: salesChannelId,
                title: title,
                handle: handle,
                id: id,
                isGiftcard: isGiftcard,
                typeId: typeId,
                categoryId: categoryId,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                and: and,
                or: or,
                collectionId: collectionId,
                variants: variants,
                withDeleted: withDeleted,
                externalId: externalId,
                tagId: tagId,
                optionId: optionId,
                optionValueId: optionValueId
            )
        )
    }

    public func create(
        _ query: MedusaContracts4.Admin.Products.Request.CreateQuery,
        _ request: MedusaContracts4.Admin.Products.Request.Create
    ) async throws(Medusa.Failure) -> Medusa.AdminProductResponse {
        try await self.contract.admin.products.create(query, request)
    }
}
